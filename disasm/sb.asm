; Module: sb (Main Simulation Body (physics, AI, radar, weapons, 3D))
; File:   data/extract/sb (19068 bytes, PRG header=$8000)
; Base:   $8503-$CF7D (19066 bytes)
; Symbols: disasm/symbols/side2.json
; Mode:   flow-based recursive descent (group: sb, s, m, i, n, mr)
; Stats:  8111 instructions, 18098 B code (94.9%), 968 B data/unreached
; Notice: indirect JMP(s) at $9357, $9365, $946B, $94D0

D_8503:
  $8503:  .byte $50, $D8                               ; |P.|
D_8505:
  $8505:  .byte $B0, $B0                               ; |..|
D_8507:
  $8507:  .byte $40, $60, $00                          ; |@`.|
D_850A:
  $850A:  .byte $00                                    ; |.|
D_850B:
  $850B:  .byte $00                                    ; |.|
D_850C:
  $850C:  .byte $D7, $B7                               ; |..|
D_850E:
  $850E:  .byte $D0, $B0                               ; |..|
D_8510:
  $8510:  .byte $02, $08, $07, $0A                     ; |....|
D_8514:
  $8514:  .byte $00, $0B, $0C, $0F, $01                ; |.....|
D_8519:
  $8519:  .byte $00, $00, $00                          ; |...|
SIM_FRAME_RENDER_TICK:
  $851C: A5 38     LDA VIEWPORT_BUF_IDX  
  $851E: A8        TAY                   
  $851F: 49 01     EOR #$01              
  $8521: 85 38     STA VIEWPORT_BUF_IDX  
  $8523: B9 07 85  LDA D_8507,Y          
  $8526: 85 44     STA $44               
  $8528: B9 62 90  LDA D_9062,Y          
  $852B: 85 2E     STA $2E               
  $852D: 85 71     STA VSYNC_WAIT_FLAG   
  $852F: 60        RTS                   
  $8530:  .byte $09, $0A, $07                          ; |...|
D_8533:
  $8533:  .byte $08, $01, $08, $01, $01, $01, $08, $01 ; |........|
D_853B:
  $853B:  .byte $00, $00, $00, $00, $00                ; |.....|
D_8540:
  $8540:  .byte $00, $00, $00, $00, $00                ; |.....|
L_8545:
  $8545: 85 72     STA $72               
  $8547: 84 73     STY $73               
  $8549: 86 74     STX $74               
  $854B: A5 01     LDA CPU_PORT          
  $854D: 8D C7 87  STA D_87C7            
  $8550: A9 35     LDA #$35               ; '5'
  $8552: 85 01     STA CPU_PORT          
  $8554: A9 31     LDA #$31               ; '1'
  $8556: 8D 12 D0  STA VIC_RASTER        
  $8559: A9 01     LDA #$01              
  $855B: 8D 30 D0  STA $D030             
  $855E: AD 2C F1  LDA $F12C             
  $8561: 8D 21 D0  STA VIC_BG0           
  $8564: A4 38     LDY VIEWPORT_BUF_IDX  
  $8566: B9 03 85  LDA D_8503,Y          
  $8569: 8D 18 D0  STA VIC_MEMPTR        
  $856C: A9 96     LDA #$96              
  $856E: 8D 00 DD  STA CIA2_PRA          
  $8571: 4C 9A 85  JMP L_859A            
  $8574:  .byte $AD, $04, $DD, $29, $03, $AA, $BD, $30 ; |...)...0|
  $857C:  .byte $85, $A0                               ; |..|
D_857E:
  $857E:  .byte $00, $99, $EF, $85                     ; |....|
D_8582:
  $8582:  .byte $4C, $9A, $85, $A0                     ; |L...|
D_8586:
  $8586:  .byte $00, $99, $EF, $85                     ; |....|
D_858A:
  $858A:  .byte $4C, $9A, $85, $A0                     ; |L...|
D_858E:
  $858E:  .byte $00, $99, $EF, $85                     ; |....|
D_8592:
  $8592:  .byte $4C, $9A, $85, $A0                     ; |L...|
D_8596:
  $8596:  .byte $00, $99, $EF, $85                     ; |....|
L_859A:
  $859A: A9 00     LDA #$00              
  $859C: 8D 15 D0  STA VIC_SPENA         
  $859F: A9 00     LDA #$00              
  $85A1: 8D 00 D0  STA VIC_SP0X          
  $85A4: A9 00     LDA #$00              
  $85A6: 8D 02 D0  STA VIC_SP1X          
  $85A9: A9 00     LDA #$00              
  $85AB: 8D 04 D0  STA VIC_SP2X          
  $85AE: A9 00     LDA #$00              
  $85B0: 8D 06 D0  STA VIC_SP3X          
  $85B3: A9 00     LDA #$00              
  $85B5: 8D 08 D0  STA VIC_SP4X          
  $85B8: A9 00     LDA #$00              
  $85BA: 8D 0A D0  STA VIC_SP5X          
  $85BD: A9 00     LDA #$00              
  $85BF: 8D 0C D0  STA VIC_SP6X          
  $85C2: A9 00     LDA #$00              
  $85C4: 8D 0E D0  STA VIC_SP7X          
  $85C7: A9 00     LDA #$00              
  $85C9: 8D 01 D0  STA VIC_SP0Y          
  $85CC: A9 00     LDA #$00              
  $85CE: 8D 03 D0  STA VIC_SP1Y          
  $85D1: A9 00     LDA #$00              
  $85D3: 8D 05 D0  STA VIC_SP2Y          
  $85D6: A9 00     LDA #$00              
  $85D8: 8D 07 D0  STA VIC_SP3Y          
  $85DB: A9 00     LDA #$00              
  $85DD: 8D 09 D0  STA VIC_SP4Y          
  $85E0: A9 00     LDA #$00              
  $85E2: 8D 0B D0  STA VIC_SP5Y          
  $85E5: A9 00     LDA #$00              
  $85E7: 8D 0D D0  STA VIC_SP6Y          
  $85EA: A9 00     LDA #$00              
  $85EC: 8D 0F D0  STA VIC_SP7Y          
  $85EF: A9 00     LDA #$00              
  $85F1: 8D 27 D0  STA VIC_SP0COL        
  $85F4: A9 00     LDA #$00              
  $85F6: 8D 28 D0  STA VIC_SP1COL        
  $85F9: A9 00     LDA #$00              
  $85FB: 8D 29 D0  STA VIC_SP2COL        
  $85FE: A9 00     LDA #$00              
  $8600: 8D 2A D0  STA VIC_SP3COL        
  $8603: A9 00     LDA #$00              
  $8605: 8D 2B D0  STA VIC_SP4COL        
  $8608: A9 00     LDA #$00              
  $860A: 8D 2C D0  STA VIC_SP5COL        
  $860D: A9 00     LDA #$00              
  $860F: 8D 2D D0  STA VIC_SP6COL        
  $8612: A9 00     LDA #$00              
  $8614: 8D 2E D0  STA VIC_SP7COL        
  $8617: A9 00     LDA #$00              
  $8619: 8D 10 D0  STA VIC_MSIGX         
  $861C: A9 00     LDA #$00              
  $861E: 8D 1D D0  STA VIC_XXPAND        
  $8621: A9 00     LDA #$00              
  $8623: 8D 17 D0  STA VIC_YXPAND        
  $8626: A9 00     LDA #$00              
  $8628: 8D 25 D0  STA VIC_SPMC0         
  $862B: A9 00     LDA #$00              
  $862D: 8D 26 D0  STA VIC_SPMC1         
  $8630: A9 00     LDA #$00              
  $8632: 8D 1C D0  STA VIC_SPMC          
  $8635: 20 F0 C5  JSR SFX_IRQ_TICK      
  $8638: AD 5D 28  LDA $285D             
  $863B: F0 03     BEQ L_8640            
  $863D: CE 5D 28  DEC $285D             
L_8640:
  $8640: AD BE 34  LDA $34BE             
  $8643: F0 03     BEQ L_8648            
  $8645: CE BE 34  DEC $34BE             
L_8648:
  $8648: E6 FD     INC $FD               
  $864A: A5 FD     LDA $FD               
  $864C: 29 03     AND #$03              
  $864E: D0 12     BNE L_8662            
  $8650: A2 00     LDX #$00              
  $8652: BD 14 85  LDA D_8514,X          
  $8655: 8D 9C 88  STA D_889C            
  $8658: E8        INX                   
  $8659: E0 06     CPX #$06              
  $865B: 90 02     BCC L_865F            
  $865D: A2 00     LDX #$00              
L_865F:
  $865F: 8E 51 86  STX D_8651            
L_8662:
  $8662: 20 E9 B6  JSR SCAN_KEYBOARD_MATRIX
  $8665: AD E7 83  LDA $83E7             
  $8668: F0 03     BEQ L_866D            
  $866A: 4C 2F 87  JMP L_872F            
L_866D:
  $866D: AD 00 DC  LDA CIA1_PRA          
  $8670: 29 10     AND #$10              
  $8672: D0 03     BNE L_8677            
  $8674: A9 01     LDA #$01              
  $8676: 2C        .byte $2C              ; BIT-skip next instruction
L_8677:
  $8677: A9 00     LDA #$00              
  $8679: 8D E7 83  STA $83E7             
  $867C: AD F6 83  LDA $83F6             
  $867F: D0 03     BNE L_8684            
  $8681: 4C 2F 87  JMP L_872F            
L_8684:
  $8684: A5 FD     LDA $FD               
  $8686: 29 03     AND #$03              
  $8688: F0 03     BEQ L_868D            
  $868A: 4C 7D 87  JMP L_877D            
L_868D:
  $868D: A6 FF     LDX AUTOPILOT_FLAG    
  $868F: A9 01     LDA #$01              
  $8691: 2C 00 DC  BIT CIA1_PRA          
  $8694: F0 0E     BEQ L_86A4            
  $8696: A9 02     LDA #$02              
  $8698: 2C 00 DC  BIT CIA1_PRA          
  $869B: F0 24     BEQ L_86C1            
  $869D: A9 00     LDA #$00              
  $869F: 8D 0B 85  STA D_850B            
  $86A2: F0 38     BEQ L_86DC            
L_86A4:
  $86A4: AD 0B 85  LDA D_850B            
  $86A7: F0 09     BEQ L_86B2            
  $86A9: C9 0A     CMP #$0A              
  $86AB: F0 08     BEQ L_86B5            
  $86AD: EE 0B 85  INC D_850B            
  $86B0: D0 2A     BNE L_86DC            
L_86B2:
  $86B2: EE 0B 85  INC D_850B            
L_86B5:
  $86B5: BD 29 E9  LDA $E929,X           
  $86B8: C9 19     CMP #$19              
  $86BA: B0 20     BCS L_86DC            
  $86BC: FE 29 E9  INC $E929,X           
  $86BF: D0 1B     BNE L_86DC            
L_86C1:
  $86C1: AD 0B 85  LDA D_850B            
  $86C4: F0 09     BEQ L_86CF            
  $86C6: C9 0A     CMP #$0A              
  $86C8: F0 08     BEQ L_86D2            
  $86CA: EE 0B 85  INC D_850B            
  $86CD: D0 0D     BNE L_86DC            
L_86CF:
  $86CF: EE 0B 85  INC D_850B            
L_86D2:
  $86D2: BD 29 E9  LDA $E929,X           
  $86D5: C9 07     CMP #$07              
  $86D7: 90 03     BCC L_86DC            
  $86D9: DE 29 E9  DEC $E929,X           
L_86DC:
  $86DC: A9 08     LDA #$08              
  $86DE: 2C 00 DC  BIT CIA1_PRA          
  $86E1: F0 0E     BEQ L_86F1            
  $86E3: A9 04     LDA #$04              
  $86E5: 2C 00 DC  BIT CIA1_PRA          
  $86E8: F0 24     BEQ L_870E            
  $86EA: A9 00     LDA #$00              
  $86EC: 8D 0A 85  STA D_850A            
  $86EF: F0 38     BEQ L_8729            
L_86F1:
  $86F1: AD 0A 85  LDA D_850A            
  $86F4: F0 09     BEQ L_86FF            
  $86F6: C9 0A     CMP #$0A              
  $86F8: F0 08     BEQ L_8702            
  $86FA: EE 0A 85  INC D_850A            
  $86FD: D0 2A     BNE L_8729            
L_86FF:
  $86FF: EE 0A 85  INC D_850A            
L_8702:
  $8702: BD 27 E9  LDA $E927,X           
  $8705: C9 19     CMP #$19              
  $8707: B0 20     BCS L_8729            
  $8709: FE 27 E9  INC $E927,X           
  $870C: D0 1B     BNE L_8729            
L_870E:
  $870E: AD 0A 85  LDA D_850A            
  $8711: F0 09     BEQ L_871C            
  $8713: C9 0A     CMP #$0A              
  $8715: F0 08     BEQ L_871F            
  $8717: EE 0A 85  INC D_850A            
  $871A: D0 0D     BNE L_8729            
L_871C:
  $871C: EE 0A 85  INC D_850A            
L_871F:
  $871F: BD 27 E9  LDA $E927,X           
  $8722: C9 07     CMP #$07              
  $8724: 90 03     BCC L_8729            
  $8726: DE 27 E9  DEC $E927,X           
L_8729:
  $8729: 20 3D 7B  JSR UPDATE_WAYPOINT_MARKER_SPR
  $872C: 4C 7D 87  JMP L_877D            
L_872F:
  $872F: A9 01     LDA #$01              
  $8731: 2C 00 DC  BIT CIA1_PRA          
  $8734: F0 0D     BEQ L_8743            
  $8736: A9 02     LDA #$02              
  $8738: 2C 00 DC  BIT CIA1_PRA          
  $873B: F0 03     BEQ L_8740            
  $873D: A2 00     LDX #$00              
  $873F: 2C        .byte $2C              ; BIT-skip next instruction
L_8740:
  $8740: A2 01     LDX #$01              
  $8742: 2C        .byte $2C              ; BIT-skip next instruction
L_8743:
  $8743: A2 FF     LDX #$FF              
  $8745: AD EA 83  LDA $83EA             
  $8748: D0 09     BNE L_8753            
  $874A: AD E8 83  LDA JOY_X_LATCH       
  $874D: F0 04     BEQ L_8753            
  $874F: E0 00     CPX #$00              
  $8751: F0 03     BEQ L_8756            
L_8753:
  $8753: 8E E8 83  STX JOY_X_LATCH       
L_8756:
  $8756: A9 04     LDA #$04              
  $8758: 2C 00 DC  BIT CIA1_PRA          
  $875B: F0 0D     BEQ L_876A            
  $875D: A9 08     LDA #$08              
  $875F: 2C 00 DC  BIT CIA1_PRA          
  $8762: F0 03     BEQ L_8767            
  $8764: A2 00     LDX #$00              
  $8766: 2C        .byte $2C              ; BIT-skip next instruction
L_8767:
  $8767: A2 01     LDX #$01              
  $8769: 2C        .byte $2C              ; BIT-skip next instruction
L_876A:
  $876A: A2 FF     LDX #$FF              
  $876C: AD EB 83  LDA $83EB             
  $876F: D0 09     BNE L_877A            
  $8771: AD E9 83  LDA JOY_Y_LATCH       
  $8774: F0 04     BEQ L_877A            
  $8776: E0 00     CPX #$00              
  $8778: F0 03     BEQ L_877D            
L_877A:
  $877A: 8E E9 83  STX JOY_Y_LATCH       
L_877D:
  $877D: A9 3B     LDA #$3B               ; ';'
  $877F: 8D 11 D0  STA VIC_CTRL1         
  $8782: A9 00     LDA #$00              
  $8784: F0 16     BEQ L_879C            
  $8786: CE 83 87  DEC D_8783            
  $8789: AD 04 DD  LDA CIA2_TALO         
  $878C: 29 07     AND #$07              
  $878E: 09 38     ORA #$38               ; '8'
  $8790: 8D 11 D0  STA VIC_CTRL1         
  $8793: AD 04 DD  LDA CIA2_TALO         
  $8796: 29 03     AND #$03              
  $8798: AA        TAX                   
  $8799: BD 10 85  LDA D_8510,X          
L_879C:
  $879C: 8D 20 D0  STA VIC_BORDER        
  $879F: A9 00     LDA #$00              
  $87A1: F0 11     BEQ L_87B4            
  $87A3: A5 FD     LDA $FD               
  $87A5: 29 03     AND #$03              
  $87A7: D0 0B     BNE L_87B4            
  $87A9: AD 04 DD  LDA CIA2_TALO         
  $87AC: 18        CLC                   
  $87AD: 29 03     AND #$03              
  $87AF: 69 3B     ADC #$3B               ; ';'
  $87B1: 8D 11 D0  STA VIC_CTRL1         
L_87B4:
  $87B4: A9 D1     LDA #$D1              
SIM_IRQ_SET_RASTER:
  $87B6: 8D FE FF  STA HW_IRQ_LO         
  $87B9: A9 87     LDA #$87              
  $87BB: 8D FF FF  STA HW_IRQ_HI         
  $87BE: 20 B1 8F  JSR RESET_COCKPIT_SPRITE_PTRS
  $87C1: A9 01     LDA #$01              
  $87C3: 8D 19 D0  STA VIC_IRR           
  $87C6: A9 00     LDA #$00              
  $87C8: 85 01     STA CPU_PORT          
  $87CA: A5 72     LDA $72               
  $87CC: A4 73     LDY $73               
  $87CE: A6 74     LDX $74               
  $87D0: 40        RTI                   
L_87D1:
  $87D1: 86 74     STX $74               
  $87D3: A6 01     LDX CPU_PORT          
  $87D5: 8E F5 87  STX D_87F5            
  $87D8: A2 35     LDX #$35               ; '5'
  $87DA: 86 01     STX CPU_PORT          
  $87DC: A2 00     LDX #$00              
  $87DE: 8E 30 D0  STX $D030             
  $87E1: E8        INX                   
  $87E2: 8E 19 D0  STX VIC_IRR           
  $87E5: A2 9A     LDX #$9A              
  $87E7: 8E 12 D0  STX VIC_RASTER        
  $87EA: A2 FB     LDX #$FB              
  $87EC: 8E FE FF  STX HW_IRQ_LO         
  $87EF: A2 87     LDX #$87              
  $87F1: 8E FF FF  STX HW_IRQ_HI         
  $87F4: A2 00     LDX #$00              
  $87F6: 86 01     STX CPU_PORT          
  $87F8: A6 74     LDX $74               
  $87FA: 40        RTI                   
L_87FB:
  $87FB: 85 72     STA $72               
  $87FD: A5 01     LDA CPU_PORT          
  $87FF: 8D 3B 8B  STA D_8B3B            
  $8802: A9 35     LDA #$35               ; '5'
  $8804: 85 01     STA CPU_PORT          
  $8806: A5 00     LDA CPU_DDR           
  $8808: EA        NOP                   
  $8809: EA        NOP                   
  $880A: A5 00     LDA CPU_DDR           
  $880C: A5 00     LDA CPU_DDR           
  $880E: A5 00     LDA CPU_DDR           
  $8810: A9 B0     LDA #$B0              
  $8812: 84 73     STY $73               
  $8814: 86 74     STX $74               
  $8816: A9 00     LDA #$00              
  $8818: 8D 21 D0  STA VIC_BG0           
  $881B: A4 38     LDY VIEWPORT_BUF_IDX  
  $881D: B9 05 85  LDA D_8505,Y          
  $8820: 8D 18 D0  STA VIC_MEMPTR        
  $8823: A9 94     LDA #$94              
  $8825: 8D 00 DD  STA CIA2_PRA          
  $8828: A9 FB     LDA #$FB              
  $882A: 8D 12 D0  STA VIC_RASTER        
  $882D: A9 01     LDA #$01              
  $882F: 8D 19 D0  STA VIC_IRR           
  $8832: A9 03     LDA #$03              
  $8834: 8D 15 D0  STA VIC_SPENA         
  $8837: A9 00     LDA #$00              
  $8839: 8D 00 D0  STA VIC_SP0X          
  $883C: A9 00     LDA #$00              
  $883E: 8D 02 D0  STA VIC_SP1X          
  $8841: A9 00     LDA #$00              
  $8843: 8D 04 D0  STA VIC_SP2X          
  $8846: A9 00     LDA #$00              
  $8848: 8D 06 D0  STA VIC_SP3X          
  $884B: A9 00     LDA #$00              
  $884D: 8D 08 D0  STA VIC_SP4X          
  $8850: A9 00     LDA #$00              
  $8852: 8D 0A D0  STA VIC_SP5X          
  $8855: A9 00     LDA #$00              
  $8857: 8D 0C D0  STA VIC_SP6X          
  $885A: A9 BE     LDA #$BE              
  $885C: 8D 0E D0  STA VIC_SP7X          
  $885F: A9 00     LDA #$00              
  $8861: 8D 01 D0  STA VIC_SP0Y          
  $8864: A9 00     LDA #$00              
  $8866: 8D 03 D0  STA VIC_SP1Y          
  $8869: A9 00     LDA #$00              
  $886B: 8D 05 D0  STA VIC_SP2Y          
  $886E: A9 00     LDA #$00              
  $8870: 8D 07 D0  STA VIC_SP3Y          
  $8873: A9 00     LDA #$00              
  $8875: 8D 09 D0  STA VIC_SP4Y          
  $8878: A9 00     LDA #$00              
  $887A: 8D 0B D0  STA VIC_SP5Y          
  $887D: A9 00     LDA #$00              
  $887F: 8D 0D D0  STA VIC_SP6Y          
  $8882: A9 ED     LDA #$ED              
  $8884: 8D 0F D0  STA VIC_SP7Y          
  $8887: A9 00     LDA #$00              
  $8889: 8D 27 D0  STA VIC_SP0COL        
  $888C: A9 00     LDA #$00              
  $888E: 8D 28 D0  STA VIC_SP1COL        
  $8891: A9 00     LDA #$00              
  $8893: 8D 29 D0  STA VIC_SP2COL        
  $8896: A9 01     LDA #$01              
  $8898: 8D 2A D0  STA VIC_SP3COL        
  $889B: A9 00     LDA #$00              
  $889D: 8D 2B D0  STA VIC_SP4COL        
  $88A0: A9 07     LDA #$07              
  $88A2: 8D 2C D0  STA VIC_SP5COL        
  $88A5: A9 07     LDA #$07              
  $88A7: 8D 2D D0  STA VIC_SP6COL        
  $88AA: A9 01     LDA #$01              
  $88AC: 8D 2E D0  STA VIC_SP7COL        
  $88AF: A9 00     LDA #$00              
  $88B1: 8D 10 D0  STA VIC_MSIGX         
  $88B4: A9 00     LDA #$00              
  $88B6: 8D 1D D0  STA VIC_XXPAND        
  $88B9: A9 00     LDA #$00              
  $88BB: 8D 17 D0  STA VIC_YXPAND        
  $88BE: A9 01     LDA #$01              
  $88C0: 8D 25 D0  STA VIC_SPMC0         
  $88C3: A9 00     LDA #$00              
  $88C5: 8D 26 D0  STA VIC_SPMC1         
  $88C8: A9 80     LDA #$80              
  $88CA: 8D 1C D0  STA VIC_SPMC          
  $88CD: AD E5 83  LDA $83E5             
  $88D0: C9 04     CMP #$04              
  $88D2: D0 2B     BNE L_88FF            
  $88D4: AD F5 83  LDA $83F5             
  $88D7: D0 26     BNE L_88FF            
  $88D9: A6 FF     LDX AUTOPILOT_FLAG    
  $88DB: A5 FD     LDA $FD               
  $88DD: 29 3F     AND #$3F               ; '?'
  $88DF: D0 0C     BNE L_88ED            
  $88E1: AD 33 88  LDA D_8833            
  $88E4: 3D 0C 85  AND D_850C,X          
  $88E7: 8D 33 88  STA D_8833            
  $88EA: 4C FF 88  JMP L_88FF            
L_88ED:
  $88ED: A5 FD     LDA $FD               
  $88EF: 29 08     AND #$08              
  $88F1: D0 04     BNE L_88F7            
  $88F3: BD 0E 85  LDA D_850E,X          
  $88F6: 2C        .byte $2C              ; BIT-skip next instruction
L_88F7:
  $88F7: A9 F0     LDA #$F0              
  $88F9: 0D 33 88  ORA D_8833            
  $88FC: 8D 33 88  STA D_8833            
L_88FF:
  $88FF: A5 71     LDA VSYNC_WAIT_FLAG   
  $8901: F0 03     BEQ L_8906            
  $8903: 20 45 8B  JSR L_8B45            
L_8906:
  $8906: A5 A2     LDA $A2               
  $8908: 10 03     BPL L_890D            
  $890A: 4C 38 8A  JMP L_8A38            
L_890D:
  $890D: A6 A3     LDX $A3               
  $890F: E0 04     CPX #$04              
  $8911: B0 0F     BCS L_8922            
  $8913: BD 7F EB  LDA $EB7F,X           
  $8916: C9 FF     CMP #$FF              
  $8918: D0 03     BNE L_891D            
  $891A: 4C 47 89  JMP L_8947            
L_891D:
  $891D: BD 22 C5  LDA D_C522,X          
  $8920: F0 0C     BEQ L_892E            
L_8922:
  $8922: AD 7B EB  LDA $EB7B             
  $8925: D0 03     BNE L_892A            
  $8927: 4C 47 89  JMP L_8947            
L_892A:
  $892A: A2 00     LDX #$00              
  $892C: F0 21     BEQ L_894F            
L_892E:
  $892E: A6 7D     LDX $7D               
  $8930: 10 03     BPL L_8935            
  $8932: 4C 47 89  JMP L_8947            
L_8935:
  $8935: BD 62 EB  LDA $EB62,X           
  $8938: C5 A3     CMP $A3               
  $893A: F0 06     BEQ L_8942            
  $893C: CA        DEX                   
  $893D: 10 F6     BPL L_8935            
  $893F: 4C 47 89  JMP L_8947            
L_8942:
  $8942: BD 7C EB  LDA $EB7C,X           
  $8945: D0 07     BNE L_894E            
L_8947:
  $8947: A9 00     LDA #$00              
  $8949: 85 A2     STA $A2               
  $894B: 4C 20 8A  JMP L_8A20            
L_894E:
  $894E: E8        INX                   
L_894F:
  $894F: 8E 8C 89  STX D_898C            
  $8952: A5 A2     LDA $A2               
  $8954: 29 03     AND #$03              
  $8956: D0 0C     BNE L_8964            
  $8958: AD 04 DD  LDA CIA2_TALO         
  $895B: 29 07     AND #$07              
  $895D: AA        TAX                   
  $895E: BD 33 85  LDA D_8533,X          
  $8961: 8D 0E 8A  STA D_8A0E            
L_8964:
  $8964: A5 A2     LDA $A2               
  $8966: 4A        LSR A                 
  $8967: AA        TAX                   
  $8968: 18        CLC                   
  $8969: BD 00 5B  LDA $5B00,X           
  $896C: 69 21     ADC #$21               ; '!'
  $896E: 8D 78 89  STA D_8978            
  $8971: A6 7A     LDX $7A               
  $8973: 20 29 8D  JSR LOAD_HUD_SPRITE_SHAPE
  $8976: 18        CLC                   
  $8977: A9 00     LDA #$00              
  $8979: 69 07     ADC #$07              
  $897B: A6 7A     LDX $7A               
  $897D: E8        INX                   
  $897E: 20 29 8D  JSR LOAD_HUD_SPRITE_SHAPE
  $8981: AD 9B 85  LDA D_859B            
  $8984: 05 7C     ORA $7C               
  $8986: 8D 9B 85  STA D_859B            
  $8989: 85 99     STA $99               
  $898B: A2 00     LDX #$00              
  $898D: BD 6B EB  LDA $EB6B,X           
  $8990: 8D DA 89  STA D_89DA            
  $8993: 8D A7 89  STA D_89A7            
  $8996: BD 73 EB  LDA $EB73,X           
  $8999: 8D 17 8A  STA D_8A17            
  $899C: A6 7A     LDX $7A               
  $899E: BC 1A 8D  LDY D_8D1A,X          
  $89A1: E8        INX                   
  $89A2: BD 1A 8D  LDA D_8D1A,X          
  $89A5: AA        TAX                   
  $89A6: A9 00     LDA #$00              
  $89A8: 0A        ASL A                 
  $89A9: 9D 9F 85  STA $859F,X           
  $89AC: B0 03     BCS L_89B1            
  $89AE: A9 00     LDA #$00              
  $89B0: 2C        .byte $2C              ; BIT-skip next instruction
L_89B1:
  $89B1: A9 01     LDA #$01              
  $89B3: 8D C5 89  STA D_89C5            
  $89B6: 18        CLC                   
  $89B7: BD 9F 85  LDA $859F,X           
  $89BA: 69 18     ADC #$18              
  $89BC: 9D 9F 85  STA $859F,X           
  $89BF: 90 03     BCC L_89C4            
  $89C1: EE C5 89  INC D_89C5            
L_89C4:
  $89C4: A9 00     LDA #$00              
  $89C6: 4A        LSR A                 
  $89C7: A5 BF     LDA $BF               
  $89C9: 90 05     BCC L_89D0            
  $89CB: 0D 18 86  ORA D_8618            
  $89CE: D0 05     BNE L_89D5            
L_89D0:
  $89D0: 49 FF     EOR #$FF              
  $89D2: 2D 18 86  AND D_8618            
L_89D5:
  $89D5: 8D 18 86  STA D_8618            
  $89D8: 38        SEC                   
  $89D9: A9 00     LDA #$00              
  $89DB: E9 0C     SBC #$0C              
  $89DD: 0A        ASL A                 
  $89DE: 99 9F 85  STA $859F,Y           
  $89E1: B0 03     BCS L_89E6            
  $89E3: A9 00     LDA #$00              
  $89E5: 2C        .byte $2C              ; BIT-skip next instruction
L_89E6:
  $89E6: A9 01     LDA #$01              
  $89E8: 8D FA 89  STA D_89FA            
  $89EB: 18        CLC                   
  $89EC: B9 9F 85  LDA $859F,Y           
  $89EF: 69 18     ADC #$18              
  $89F1: 99 9F 85  STA $859F,Y           
  $89F4: 90 03     BCC L_89F9            
  $89F6: EE FA 89  INC D_89FA            
L_89F9:
  $89F9: A9 00     LDA #$00              
  $89FB: 4A        LSR A                 
  $89FC: A5 C0     LDA $C0               
  $89FE: 90 05     BCC L_8A05            
  $8A00: 0D 18 86  ORA D_8618            
  $8A03: D0 05     BNE L_8A0A            
L_8A05:
  $8A05: 49 FF     EOR #$FF              
  $8A07: 2D 18 86  AND D_8618            
L_8A0A:
  $8A0A: 8D 18 86  STA D_8618            
  $8A0D: A9 00     LDA #$00              
  $8A0F: 9D EF 85  STA $85EF,X           
  $8A12: 99 EF 85  STA $85EF,Y           
  $8A15: 18        CLC                   
  $8A16: A9 00     LDA #$00              
  $8A18: 69 25     ADC #$25               ; '%'
  $8A1A: 9D C7 85  STA $85C7,X           
  $8A1D: 99 C7 85  STA $85C7,Y           
L_8A20:
  $8A20: C6 A2     DEC $A2               
  $8A22: 30 03     BMI L_8A27            
  $8A24: 4C 38 8A  JMP L_8A38            
L_8A27:
  $8A27: A9 01     LDA #$01              
  $8A29: 8D B1 8E  STA D_8EB1            
  $8A2C: A5 7C     LDA $7C               
  $8A2E: 49 FF     EOR #$FF              
  $8A30: 2D 9B 85  AND D_859B            
  $8A33: 8D 9B 85  STA D_859B            
  $8A36: 85 99     STA $99               
L_8A38:
  $8A38: AD 42 5B  LDA $5B42             
  $8A3B: 10 03     BPL L_8A40            
  $8A3D: 4C D6 8A  JMP L_8AD6            
L_8A40:
  $8A40: 4A        LSR A                 
  $8A41: AA        TAX                   
  $8A42: 8E 73 8A  STX D_8A73            
  $8A45: 18        CLC                   
  $8A46: BD 20 5B  LDA $5B20,X           
  $8A49: 69 07     ADC #$07              
  $8A4B: 8D 55 8A  STA D_8A55            
  $8A4E: A6 77     LDX $77               
  $8A50: 20 29 8D  JSR LOAD_HUD_SPRITE_SHAPE
  $8A53: 18        CLC                   
  $8A54: A9 00     LDA #$00              
  $8A56: 69 0A     ADC #$0A              
  $8A58: A6 77     LDX $77               
  $8A5A: E8        INX                   
  $8A5B: 20 29 8D  JSR LOAD_HUD_SPRITE_SHAPE
  $8A5E: AD 9B 85  LDA D_859B            
  $8A61: 05 79     ORA $79               
  $8A63: 8D 9B 85  STA D_859B            
  $8A66: 85 99     STA $99               
  $8A68: A5 79     LDA $79               
  $8A6A: 49 FF     EOR #$FF              
  $8A6C: 2D 18 86  AND D_8618            
  $8A6F: 8D 18 86  STA D_8618            
  $8A72: A2 00     LDX #$00              
  $8A74: BD 64 01  LDA $0164,X           
  $8A77: 8D 98 8A  STA D_8A98            
  $8A7A: A6 77     LDX $77               
  $8A7C: BC 1A 8D  LDY D_8D1A,X          
  $8A7F: E8        INX                   
  $8A80: BD 1A 8D  LDA D_8D1A,X          
  $8A83: AA        TAX                   
  $8A84: A9 01     LDA #$01              
  $8A86: 9D EF 85  STA $85EF,X           
  $8A89: 99 EF 85  STA $85EF,Y           
  $8A8C: A9 AA     LDA #$AA              
  $8A8E: 9D 9F 85  STA $859F,X           
  $8A91: 99 9F 85  STA $859F,Y           
  $8A94: 8D BA 8A  STA D_8ABA            
  $8A97: A9 00     LDA #$00              
  $8A99: 9D C7 85  STA $85C7,X           
  $8A9C: 38        SEC                   
  $8A9D: E9 15     SBC #$15              
  $8A9F: 99 C7 85  STA $85C7,Y           
  $8AA2: CE 42 5B  DEC $5B42             
  $8AA5: 10 2F     BPL L_8AD6            
  $8AA7: A6 77     LDX $77               
  $8AA9: A9 02     LDA #$02              
  $8AAB: 99 EF 85  STA $85EF,Y           
  $8AAE: 9D FA 8C  STA D_8CFA,X          
  $8AB1: A9 54     LDA #$54               ; 'T'
  $8AB3: 99 C7 85  STA $85C7,Y           
  $8AB6: 9D F2 8C  STA D_8CF2,X          
  $8AB9: A9 00     LDA #$00              
  $8ABB: 9D EA 8C  STA D_8CEA,X          
  $8ABE: A9 01     LDA #$01              
  $8AC0: 8D 41 5B  STA $5B41             
  $8AC3: A9 1B     LDA #$1B              
  $8AC5: 20 29 8D  JSR LOAD_HUD_SPRITE_SHAPE
  $8AC8: A5 79     LDA $79               
  $8ACA: 49 FF     EOR #$FF              
  $8ACC: 2D 9B 85  AND D_859B            
  $8ACF: 05 EA     ORA $EA               
  $8AD1: 8D 9B 85  STA D_859B            
  $8AD4: 85 99     STA $99               
L_8AD6:
  $8AD6: A5 82     LDA $82               
  $8AD8: 30 56     BMI L_8B30            
  $8ADA: A4 80     LDY $80               
  $8ADC: 10 06     BPL L_8AE4            
  $8ADE: 84 82     STY $82               
  $8AE0: A6 57     LDX $57               
  $8AE2: D0 34     BNE L_8B18            
L_8AE4:
  $8AE4: 29 03     AND #$03              
  $8AE6: D0 15     BNE L_8AFD            
  $8AE8: A0 00     LDY #$00              
  $8AEA: C8        INY                   
  $8AEB: C0 04     CPY #$04              
  $8AED: 90 02     BCC L_8AF1            
  $8AEF: A0 01     LDY #$01              
L_8AF1:
  $8AF1: 8C E9 8A  STY D_8AE9            
  $8AF4: 98        TYA                   
  $8AF5: 18        CLC                   
  $8AF6: 69 3A     ADC #$3A               ; ':'
  $8AF8: A6 57     LDX $57               
  $8AFA: 20 29 8D  JSR LOAD_HUD_SPRITE_SHAPE
L_8AFD:
  $8AFD: A6 57     LDX $57               
  $8AFF: BC 1A 8D  LDY D_8D1A,X          
  $8B02: A9 00     LDA #$00              
  $8B04: 99 EF 85  STA $85EF,Y           
  $8B07: AD 9B 85  LDA D_859B            
  $8B0A: A6 57     LDX $57               
  $8B0C: 1D 96 E9  ORA $E996,X           
  $8B0F: 8D 9B 85  STA D_859B            
  $8B12: 85 99     STA $99               
  $8B14: C6 82     DEC $82               
  $8B16: 10 18     BPL L_8B30            
L_8B18:
  $8B18: BD F7 04  LDA $04F7,X           
  $8B1B: 2D 9B 85  AND D_859B            
  $8B1E: 8D 9B 85  STA D_859B            
  $8B21: 85 99     STA $99               
  $8B23: AD EE 83  LDA CANNON_AMMO_LO    
  $8B26: 0D EF 83  ORA CANNON_AMMO_HI    
  $8B29: D0 05     BNE L_8B30            
  $8B2B: A9 01     LDA #$01              
  $8B2D: 8D A5 8E  STA D_8EA5            
L_8B30:
  $8B30: A9 45     LDA #$45               ; 'E'
  $8B32: 8D FE FF  STA HW_IRQ_LO         
  $8B35: A9 85     LDA #$85              
  $8B37: 8D FF FF  STA HW_IRQ_HI         
  $8B3A: A9 00     LDA #$00              
  $8B3C: 85 01     STA CPU_PORT          
  $8B3E: A4 73     LDY $73               
  $8B40: A6 74     LDX $74               
  $8B42: A5 72     LDA $72               
  $8B44: 40        RTI                   
L_8B45:
  $8B45: A9 00     LDA #$00              
  $8B47: 10 07     BPL L_8B50            
  $8B49: A5 80     LDA $80               
  $8B4B: 10 03     BPL L_8B50            
  $8B4D: A9 FF     LDA #$FF              
  $8B4F: 2C        .byte $2C              ; BIT-skip next instruction
L_8B50:
  $8B50: A9 01     LDA #$01              
  $8B52: 8D 56 8B  STA D_8B56            
  $8B55: A9 00     LDA #$00              
  $8B57: 10 07     BPL L_8B60            
  $8B59: A9 FC     LDA #$FC              
  $8B5B: 8D 31 86  STA D_8631            
  $8B5E: D0 42     BNE L_8BA2            
L_8B60:
  $8B60: A0 F8     LDY #$F8              
  $8B62: 8C 31 86  STY D_8631            
  $8B65: A5 80     LDA $80               
  $8B67: 30 05     BMI L_8B6E            
  $8B69: A2 02     LDX #$02              
  $8B6B: 20 29 8D  JSR LOAD_HUD_SPRITE_SHAPE
L_8B6E:
  $8B6E: AD 46 8B  LDA D_8B46            
  $8B71: 30 05     BMI L_8B78            
  $8B73: A2 02     LDX #$02              
  $8B75: 20 29 8D  JSR LOAD_HUD_SPRITE_SHAPE
L_8B78:
  $8B78: A5 82     LDA $82               
  $8B7A: C9 FF     CMP #$FF              
  $8B7C: F0 24     BEQ L_8BA2            
  $8B7E: A6 57     LDX $57               
  $8B80: AD 39 7A  LDA $7A39             
  $8B83: 9D EA 8C  STA D_8CEA,X          
  $8B86: AD 3B 7A  LDA $7A3B             
  $8B89: 9D F2 8C  STA D_8CF2,X          
  $8B8C: AD 3A 7A  LDA $7A3A             
  $8B8F: F0 08     BEQ L_8B99            
  $8B91: BD 96 E9  LDA $E996,X           
  $8B94: 0D E4 8C  ORA D_8CE4            
  $8B97: D0 06     BNE L_8B9F            
L_8B99:
  $8B99: BD F7 04  LDA $04F7,X           
  $8B9C: 2D E4 8C  AND D_8CE4            
L_8B9F:
  $8B9F: 8D E4 8C  STA D_8CE4            
L_8BA2:
  $8BA2: A2 07     LDX #$07              
L_8BA4:
  $8BA4: BC 1A 8D  LDY D_8D1A,X          
  $8BA7: BD EA 8C  LDA D_8CEA,X          
  $8BAA: 99 9F 85  STA $859F,Y           
  $8BAD: BD F2 8C  LDA D_8CF2,X          
  $8BB0: 99 C7 85  STA $85C7,Y           
  $8BB3: BD FA 8C  LDA D_8CFA,X          
  $8BB6: 99 EF 85  STA $85EF,Y           
  $8BB9: CA        DEX                   
  $8BBA: 10 E8     BPL L_8BA4            
  $8BBC: A5 99     LDA $99               
  $8BBE: 29 00     AND #$00              
  $8BC0: 8D 9B 85  STA D_859B            
  $8BC3: AD E4 8C  LDA D_8CE4            
  $8BC6: 8D 18 86  STA D_8618            
  $8BC9: AD E5 8C  LDA D_8CE5            
  $8BCC: 8D 1D 86  STA D_861D            
  $8BCF: AD E6 8C  LDA D_8CE6            
  $8BD2: 8D 22 86  STA D_8622            
  $8BD5: AD E8 8C  LDA D_8CE8            
  $8BD8: 8D 27 86  STA D_8627            
  $8BDB: AD E9 8C  LDA D_8CE9            
  $8BDE: 8D 2C 86  STA D_862C            
  $8BE1: AD 45 5B  LDA $5B45             
  $8BE4: F0 0B     BEQ L_8BF1            
  $8BE6: 8D 83 87  STA D_8783            
  $8BE9: 20 22 7C  JSR SFX_PLAY_EXPLOSION_RUMBLE
  $8BEC: A9 00     LDA #$00              
  $8BEE: 8D 45 5B  STA $5B45             
L_8BF1:
  $8BF1: 85 71     STA VSYNC_WAIT_FLAG   
  $8BF3: A5 82     LDA $82               
  $8BF5: C9 F0     CMP #$F0              
  $8BF7: D0 04     BNE L_8BFD            
  $8BF9: A9 28     LDA #$28               ; '('
  $8BFB: 85 82     STA $82               
L_8BFD:
  $8BFD: A5 A2     LDA $A2               
  $8BFF: C9 F0     CMP #$F0              
  $8C01: D0 07     BNE L_8C0A            
  $8C03: 20 22 7C  JSR SFX_PLAY_EXPLOSION_RUMBLE
  $8C06: A9 3F     LDA #$3F               ; '?'
  $8C08: 85 A2     STA $A2               
L_8C0A:
  $8C0A: AD 42 5B  LDA $5B42             
  $8C0D: C9 F0     CMP #$F0              
  $8C0F: D0 1B     BNE L_8C2C            
  $8C11: A9 27     LDA #$27               ; '''
  $8C13: 8D 42 5B  STA $5B42             
  $8C16: 20 16 7C  JSR SFX_PLAY_MISSILE_SWEEP
  $8C19: A5 88     LDA TARGET_MODE_STATE 
  $8C1B: C9 02     CMP #$02              
  $8C1D: D0 05     BNE L_8C24            
  $8C1F: A9 01     LDA #$01              
  $8C21: 4C 2A 8C  JMP L_8C2A            
L_8C24:
  $8C24: C9 06     CMP #$06              
  $8C26: D0 04     BNE L_8C2C            
  $8C28: A9 05     LDA #$05              
L_8C2A:
  $8C2A: 85 88     STA TARGET_MODE_STATE 
L_8C2C:
  $8C2C: A9 00     LDA #$00              
  $8C2E: F0 08     BEQ L_8C38            
  $8C30: 20 32 C7  JSR SFX_PLAY_TOUCHDOWN_SCREECH
  $8C33: A9 00     LDA #$00              
  $8C35: 8D 2D 8C  STA D_8C2D            
L_8C38:
  $8C38: A9 00     LDA #$00              
  $8C3A: 8D A0 87  STA D_87A0            
  $8C3D: D0 05     BNE L_8C44            
  $8C3F: A9 3B     LDA #$3B               ; ';'
  $8C41: 8D 11 D0  STA VIC_CTRL1         
L_8C44:
  $8C44: A4 81     LDY $81               
  $8C46: 30 11     BMI L_8C59            
L_8C48:
  $8C48: B9 3B 85  LDA D_853B,Y          
  $8C4B: BE 40 85  LDX D_8540,Y          
  $8C4E: 8C 55 8C  STY D_8C55            
  $8C51: 20 29 8D  JSR LOAD_HUD_SPRITE_SHAPE
  $8C54: A0 00     LDY #$00              
  $8C56: 88        DEY                   
  $8C57: 10 EF     BPL L_8C48            
L_8C59:
  $8C59: A9 00     LDA #$00              
  $8C5B: D0 08     BNE L_8C65            
  $8C5D: A9 4C     LDA #$4C               ; 'L'
  $8C5F: 8D 71 85  STA $8571             
  $8C62: 4C C6 8C  JMP L_8CC6            
L_8C65:
  $8C65: A0 2C     LDY #$2C               ; ','
  $8C67: 8C 71 85  STY $8571             
  $8C6A: A2 00     LDX #$00              
  $8C6C: BC 1A 8D  LDY D_8D1A,X          
  $8C6F: 8C 7E 85  STY D_857E            
  $8C72: C9 01     CMP #$01              
  $8C74: D0 08     BNE L_8C7E            
L_8C76:
  $8C76: A9 4C     LDA #$4C               ; 'L'
  $8C78: 8D 82 85  STA D_8582            
  $8C7B: 4C C6 8C  JMP L_8CC6            
L_8C7E:
  $8C7E: E0 07     CPX #$07              
  $8C80: F0 F4     BEQ L_8C76            
  $8C82: A0 2C     LDY #$2C               ; ','
  $8C84: 8C 82 85  STY D_8582            
  $8C87: E8        INX                   
  $8C88: BC 1A 8D  LDY D_8D1A,X          
  $8C8B: 8C 86 85  STY D_8586            
  $8C8E: C9 02     CMP #$02              
  $8C90: D0 08     BNE L_8C9A            
L_8C92:
  $8C92: A9 4C     LDA #$4C               ; 'L'
  $8C94: 8D 8A 85  STA D_858A            
  $8C97: 4C C6 8C  JMP L_8CC6            
L_8C9A:
  $8C9A: E0 07     CPX #$07              
  $8C9C: F0 F4     BEQ L_8C92            
  $8C9E: A0 2C     LDY #$2C               ; ','
  $8CA0: 8C 8A 85  STY D_858A            
  $8CA3: E8        INX                   
  $8CA4: BC 1A 8D  LDY D_8D1A,X          
  $8CA7: 8C 8E 85  STY D_858E            
  $8CAA: C9 03     CMP #$03              
  $8CAC: D0 08     BNE L_8CB6            
L_8CAE:
  $8CAE: A9 4C     LDA #$4C               ; 'L'
  $8CB0: 8D 92 85  STA D_8592            
  $8CB3: 4C C6 8C  JMP L_8CC6            
L_8CB6:
  $8CB6: E0 07     CPX #$07              
  $8CB8: F0 F4     BEQ L_8CAE            
  $8CBA: A0 2C     LDY #$2C               ; ','
  $8CBC: 8C 92 85  STY D_8592            
  $8CBF: E8        INX                   
  $8CC0: BC 1A 8D  LDY D_8D1A,X          
  $8CC3: 8C 96 85  STY D_8596            
L_8CC6:
  $8CC6: A4 88     LDY TARGET_MODE_STATE 
  $8CC8: 30 10     BMI L_8CDA            
  $8CCA: CC 7C 5B  CPY $5B7C             
  $8CCD: F0 0B     BEQ L_8CDA            
  $8CCF: 8C 7C 5B  STY $5B7C             
  $8CD2: B9 85 EB  LDA $EB85,Y           
  $8CD5: A2 01     LDX #$01              
  $8CD7: 20 29 8D  JSR LOAD_HUD_SPRITE_SHAPE
L_8CDA:
  $8CDA: AD FF 07  LDA $07FF             
  $8CDD: 8D FB 8C  STA D_8CFB            
  $8CE0: 8D F5 85  STA D_85F5            
  $8CE3: 60        RTS                   
D_8CE4:
  $8CE4:  .byte $00                                    ; |.|
D_8CE5:
  $8CE5:  .byte $00                                    ; |.|
D_8CE6:
  $8CE6:  .byte $00, $FC                               ; |..|
D_8CE8:
  $8CE8:  .byte $07                                    ; |.|
D_8CE9:
  $8CE9:  .byte $0C                                    ; |.|
D_8CEA:
  $8CEA:  .byte $AC                                    ; |.|
D_8CEB:
  $8CEB:  .byte $00                                    ; |.|
D_8CEC:
  $8CEC:  .byte $00, $00, $00, $00, $00, $00           ; |......|
D_8CF2:
  $8CF2:  .byte $5D                                    ; |]|
D_8CF3:
  $8CF3:  .byte $00                                    ; |.|
D_8CF4:
  $8CF4:  .byte $00, $00, $00, $00, $00, $00           ; |......|
D_8CFA:
  $8CFA:  .byte $01                                    ; |.|
D_8CFB:
  $8CFB:  .byte $01                                    ; |.|
D_8CFC:
  $8CFC:  .byte $01, $00, $00, $00, $00, $00, $41, $00 ; |......A.|
  $8D04:  .byte $00, $00, $00, $00, $00, $00           ; |......|
D_8D0A:
  $8D0A:  .byte $40, $80, $C0, $00, $40, $80, $C0, $00 ; |@...@...|
D_8D12:
  $8D12:  .text "PPPQQQQR"
D_8D1A:
  $8D1A:  .byte $01, $06, $0B, $10, $15, $1A           ; |......|
D_8D20:
  $8D20:  .byte $1F, $24, $03, $07, $0F, $1F, $3F, $7F ; |.$....?.|
  $8D28:  .byte $FF                                    ; |.|
LOAD_HUD_SPRITE_SHAPE:
  $8D29: 0A        ASL A                 
  $8D2A: A8        TAY                   
  $8D2B: A9 00     LDA #$00              
  $8D2D: 85 8A     STA $8A               
  $8D2F: A9 E0     LDA #$E0              
  $8D31: 85 8B     STA $8B               
  $8D33: B1 8A     LDA ($8A),Y           
  $8D35: 85 8C     STA $8C               
  $8D37: 18        CLC                   
  $8D38: 69 03     ADC #$03              
  $8D3A: 85 8E     STA $8E               
  $8D3C: C8        INY                   
  $8D3D: B1 8A     LDA ($8A),Y           
  $8D3F: 85 8D     STA $8D               
  $8D41: 69 00     ADC #$00              
  $8D43: 85 8F     STA $8F               
  $8D45: BD 0A 8D  LDA D_8D0A,X          
  $8D48: 85 8A     STA $8A               
  $8D4A: BD 12 8D  LDA D_8D12,X          
  $8D4D: 85 8B     STA $8B               
  $8D4F: A0 00     LDY #$00              
  $8D51: B1 8C     LDA ($8C),Y           
  $8D53: F0 14     BEQ L_8D69            
  $8D55: AA        TAX                   
  $8D56: A9 00     LDA #$00              
  $8D58: A8        TAY                   
L_8D59:
  $8D59: 91 8A     STA ($8A),Y           
  $8D5B: C8        INY                   
  $8D5C: CA        DEX                   
  $8D5D: D0 FA     BNE L_8D59            
  $8D5F: 18        CLC                   
  $8D60: 98        TYA                   
  $8D61: 65 8A     ADC $8A               
  $8D63: 85 8A     STA $8A               
  $8D65: 90 02     BCC L_8D69            
  $8D67: E6 8B     INC $8B               
L_8D69:
  $8D69: A0 01     LDY #$01              
  $8D6B: B1 8C     LDA ($8C),Y           
  $8D6D: F0 24     BEQ L_8D93            
  $8D6F: AA        TAX                   
  $8D70: 88        DEY                   
L_8D71:
  $8D71: B1 8E     LDA ($8E),Y           
  $8D73: 91 8A     STA ($8A),Y           
  $8D75: C8        INY                   
  $8D76: CA        DEX                   
  $8D77: D0 F8     BNE L_8D71            
  $8D79: 18        CLC                   
  $8D7A: 98        TYA                   
  $8D7B: 65 8A     ADC $8A               
  $8D7D: 85 8A     STA $8A               
  $8D7F: 90 02     BCC L_8D83            
  $8D81: E6 8B     INC $8B               
L_8D83:
  $8D83: A0 02     LDY #$02              
  $8D85: B1 8C     LDA ($8C),Y           
  $8D87: F0 0A     BEQ L_8D93            
  $8D89: AA        TAX                   
  $8D8A: A9 00     LDA #$00              
  $8D8C: A8        TAY                   
L_8D8D:
  $8D8D: 91 8A     STA ($8A),Y           
  $8D8F: C8        INY                   
  $8D90: CA        DEX                   
  $8D91: D0 FA     BNE L_8D8D            
L_8D93:
  $8D93: 60        RTS                   
TICK_WEAPON_IMPACT_TIMER:
  $8D94: AD 0F F2  LDA $F20F             
  $8D97: C9 FF     CMP #$FF              
  $8D99: F0 05     BEQ L_8DA0            
  $8D9B: CE 0F F2  DEC $F20F             
  $8D9E: F0 03     BEQ CHECK_GROUND_TARGET_HIT
L_8DA0:
  $8DA0: 4C 8C 8E  JMP L_8E8C            
CHECK_GROUND_TARGET_HIT:
  $8DA3: AD 14 83  LDA NUM_TARGETS_MINUS1
  $8DA6: 85 3D     STA $3D               
L_8DA8:
  $8DA8: A6 3D     LDX $3D               
  $8DAA: BD C0 82  LDA TARGET_TYPE_FLAGS,X
  $8DAD: 4A        LSR A                 
  $8DAE: 4A        LSR A                 
  $8DAF: 4A        LSR A                 
  $8DB0: A8        TAY                   
  $8DB1: 38        SEC                   
  $8DB2: BD 5A 81  LDA TARGET_X_LO,X     
  $8DB5: F9 8D 83  SBC TARGET_HITBOX_X,Y 
  $8DB8: 85 4E     STA $4E               
  $8DBA: BD 86 81  LDA TARGET_X_HI,X     
  $8DBD: E9 00     SBC #$00              
  $8DBF: CD 18 F2  CMP $F218             
  $8DC2: 90 09     BCC L_8DCD            
  $8DC4: D0 5E     BNE L_8E24            
  $8DC6: A5 4E     LDA $4E               
  $8DC8: CD 17 F2  CMP $F217             
  $8DCB: B0 57     BCS L_8E24            
L_8DCD:
  $8DCD: 18        CLC                   
  $8DCE: BD 5A 81  LDA TARGET_X_LO,X     
  $8DD1: 79 8D 83  ADC TARGET_HITBOX_X,Y 
  $8DD4: 85 4E     STA $4E               
  $8DD6: BD 86 81  LDA TARGET_X_HI,X     
  $8DD9: 69 00     ADC #$00              
  $8DDB: CD 18 F2  CMP $F218             
  $8DDE: 90 44     BCC L_8E24            
  $8DE0: D0 07     BNE L_8DE9            
  $8DE2: A5 4E     LDA $4E               
  $8DE4: CD 17 F2  CMP $F217             
  $8DE7: 90 3B     BCC L_8E24            
L_8DE9:
  $8DE9: 38        SEC                   
  $8DEA: BD B2 81  LDA TARGET_Y_LO,X     
  $8DED: F9 95 83  SBC TARGET_HITBOX_Y,Y 
  $8DF0: 85 4E     STA $4E               
  $8DF2: BD DE 81  LDA TARGET_Y_HI,X     
  $8DF5: E9 00     SBC #$00              
  $8DF7: CD 1A F2  CMP $F21A             
  $8DFA: 90 09     BCC L_8E05            
  $8DFC: D0 26     BNE L_8E24            
  $8DFE: A5 4E     LDA $4E               
  $8E00: CD 19 F2  CMP $F219             
  $8E03: B0 1F     BCS L_8E24            
L_8E05:
  $8E05: 18        CLC                   
  $8E06: BD B2 81  LDA TARGET_Y_LO,X     
  $8E09: 79 95 83  ADC TARGET_HITBOX_Y,Y 
  $8E0C: 85 4E     STA $4E               
  $8E0E: BD DE 81  LDA TARGET_Y_HI,X     
  $8E11: 69 00     ADC #$00              
  $8E13: CD 1A F2  CMP $F21A             
  $8E16: 90 0C     BCC L_8E24            
  $8E18: D0 11     BNE L_8E2B            
  $8E1A: A5 4E     LDA $4E               
  $8E1C: CD 19 F2  CMP $F219             
  $8E1F: 90 03     BCC L_8E24            
  $8E21: 4C 2B 8E  JMP L_8E2B            
L_8E24:
  $8E24: C6 3D     DEC $3D               
  $8E26: 30 56     BMI L_8E7E            
  $8E28: 4C A8 8D  JMP L_8DA8            
L_8E2B:
  $8E2B: AC 12 F2  LDY $F212             
  $8E2E: BD C0 82  LDA TARGET_TYPE_FLAGS,X
  $8E31: 8E 3B 8E  STX D_8E3B            
  $8E34: 29 07     AND #$07              
  $8E36: AA        TAX                   
  $8E37: BD 96 E9  LDA $E996,X           
  $8E3A: A2 00     LDX #$00              
  $8E3C: 39 6C F1  AND $F16C,Y           
  $8E3F: F0 40     BEQ L_8E81            
  $8E41: AD 10 F2  LDA $F210             
  $8E44: D9 5B F1  CMP $F15B,Y           
  $8E47: AD 11 F2  LDA $F211             
  $8E4A: F9 5F F1  SBC $F15F,Y           
  $8E4D: 90 2F     BCC L_8E7E            
  $8E4F: AD 10 F2  LDA $F210             
  $8E52: D9 63 F1  CMP $F163,Y           
  $8E55: AD 11 F2  LDA $F211             
  $8E58: F9 67 F1  SBC $F167,Y           
  $8E5B: B0 21     BCS L_8E7E            
  $8E5D: A9 02     LDA #$02              
  $8E5F: 8D F9 83  STA $83F9             
  $8E62: A6 3D     LDX $3D               
  $8E64: E8        INX                   
  $8E65: E8        INX                   
  $8E66: E8        INX                   
  $8E67: E8        INX                   
  $8E68: 20 95 8F  JSR CHECK_PRIMARY_TARGET_HIT
  $8E6B: A6 3D     LDX $3D               
  $8E6D: BD 72 82  LDA TARGET_STATUS,X   
  $8E70: 29 7F     AND #$7F              
  $8E72: 9D 72 82  STA TARGET_STATUS,X   
  $8E75: 8D 68 8F  STA D_8F68            
  $8E78: 20 67 8F  JSR MARK_TILE_OBJECT_DESTROYED
  $8E7B: 4C 89 8E  JMP L_8E89            
L_8E7E:
  $8E7E: A9 03     LDA #$03              
  $8E80: 2C        .byte $2C              ; BIT-skip next instruction
L_8E81:
  $8E81: A9 04     LDA #$04              
  $8E83: 8D F9 83  STA $83F9             
  $8E86: 20 AB 8F  JSR TRIGGER_DAMAGE_CHECK
L_8E89:
  $8E89: 20 22 7C  JSR SFX_PLAY_EXPLOSION_RUMBLE
L_8E8C:
  $8E8C: A9 00     LDA #$00              
  $8E8E: 8D E0 A7  STA D_A7E0            
  $8E91: AD 41 5B  LDA $5B41             
  $8E94: F0 0E     BEQ L_8EA4            
  $8E96: CE 41 5B  DEC $5B41             
  $8E99: C6 F7     DEC $F7               
  $8E9B: A9 00     LDA #$00              
  $8E9D: 8D E7 83  STA $83E7             
  $8EA0: A9 FF     LDA #$FF              
  $8EA2: 85 A1     STA $A1               
L_8EA4:
  $8EA4: A9 00     LDA #$00              
  $8EA6: F0 08     BEQ L_8EB0            
  $8EA8: 20 30 F3  JSR MR_CHECK_BAY_AMMO 
  $8EAB: A9 00     LDA #$00              
  $8EAD: 8D A5 8E  STA D_8EA5            
L_8EB0:
  $8EB0: A9 00     LDA #$00              
  $8EB2: D0 03     BNE L_8EB7            
  $8EB4: 4C 5B 8F  JMP L_8F5B            
L_8EB7:
  $8EB7: A9 02     LDA #$02              
  $8EB9: 8D F9 83  STA $83F9             
  $8EBC: A6 A3     LDX $A3               
  $8EBE: E0 04     CPX #$04              
  $8EC0: 90 5F     BCC L_8F21            
  $8EC2: AC 12 F2  LDY $F212             
  $8EC5: BD BC 82  LDA $82BC,X           
  $8EC8: 8E D2 8E  STX D_8ED2            
  $8ECB: 29 07     AND #$07              
  $8ECD: AA        TAX                   
  $8ECE: BD 96 E9  LDA $E996,X           
  $8ED1: A2 00     LDX #$00              
  $8ED3: 39 6C F1  AND $F16C,Y           
  $8ED6: D0 0B     BNE L_8EE3            
  $8ED8: A9 04     LDA #$04              
  $8EDA: 8D F9 83  STA $83F9             
  $8EDD: 20 AB 8F  JSR TRIGGER_DAMAGE_CHECK
  $8EE0: 4C 56 8F  JMP L_8F56            
L_8EE3:
  $8EE3: 20 95 8F  JSR CHECK_PRIMARY_TARGET_HIT
  $8EE6: BD 6E 82  LDA ENEMY_ACTIVE_FLAGS,X
  $8EE9: 2C 97 E9  BIT $E997             
  $8EEC: F0 1B     BEQ L_8F09            
  $8EEE: 8E 06 8F  STX D_8F06            
  $8EF1: 8D 08 8F  STA D_8F08            
L_8EF4:
  $8EF4: CA        DEX                   
  $8EF5: BD 6E 82  LDA ENEMY_ACTIVE_FLAGS,X
  $8EF8: 29 0C     AND #$0C              
  $8EFA: F0 F8     BEQ L_8EF4            
  $8EFC: 38        SEC                   
  $8EFD: BD 6E 82  LDA ENEMY_ACTIVE_FLAGS,X
  $8F00: E9 04     SBC #$04              
  $8F02: 9D 6E 82  STA ENEMY_ACTIVE_FLAGS,X
  $8F05: A2 00     LDX #$00              
  $8F07: A9 00     LDA #$00              
L_8F09:
  $8F09: 29 7F     AND #$7F              
  $8F0B: 9D 6E 82  STA ENEMY_ACTIVE_FLAGS,X
  $8F0E: 8D 68 8F  STA D_8F68            
  $8F11: 8A        TXA                   
  $8F12: 38        SEC                   
  $8F13: E9 04     SBC #$04              
  $8F15: AA        TAX                   
  $8F16: 20 67 8F  JSR MARK_TILE_OBJECT_DESTROYED
  $8F19: A9 01     LDA #$01              
  $8F1B: CD E5 83  CMP $83E5             
  $8F1E: 4C 42 8F  JMP L_8F42            
L_8F21:
  $8F21: BD 6E 82  LDA ENEMY_ACTIVE_FLAGS,X
  $8F24: 29 7F     AND #$7F              
  $8F26: 9D 6E 82  STA ENEMY_ACTIVE_FLAGS,X
  $8F29: 29 40     AND #$40               ; '@'
  $8F2B: F0 03     BEQ L_8F30            
  $8F2D: 20 A1 8F  JSR MARK_PRIMARY_TARGET_DONE
L_8F30:
  $8F30: EE 33 F1  INC $F133             
  $8F33: AD 08 56  LDA $5608             
  $8F36: D0 06     BNE L_8F3E            
  $8F38: AD B0 F0  LDA $F0B0             
  $8F3B: 8D 08 56  STA $5608             
L_8F3E:
  $8F3E: E6 C5     INC $C5               
  $8F40: C6 67     DEC $67               
L_8F42:
  $8F42: A0 04     LDY #$04              
L_8F44:
  $8F44: A5 A3     LDA $A3               
  $8F46: D9 80 01  CMP $0180,Y           
  $8F49: D0 08     BNE L_8F53            
  $8F4B: B9 8C 01  LDA $018C,Y           
  $8F4E: 09 80     ORA #$80              
  $8F50: 99 8C 01  STA $018C,Y           
L_8F53:
  $8F53: 88        DEY                   
  $8F54: 10 EE     BPL L_8F44            
L_8F56:
  $8F56: A9 00     LDA #$00              
  $8F58: 8D B1 8E  STA D_8EB1            
L_8F5B:
  $8F5B: A2 02     LDX #$02              
L_8F5D:
  $8F5D: BD 6E 82  LDA ENEMY_ACTIVE_FLAGS,X
  $8F60: 9D 19 85  STA D_8519,X          
  $8F63: CA        DEX                   
  $8F64: 10 F7     BPL L_8F5D            
  $8F66: 60        RTS                   
MARK_TILE_OBJECT_DESTROYED:
  $8F67: A9 00     LDA #$00              
  $8F69: 29 40     AND #$40               ; '@'
  $8F6B: D0 05     BNE L_8F72            
  $8F6D: EE 35 F1  INC $F135             
  $8F70: D0 03     BNE L_8F75            
L_8F72:
  $8F72: EE 34 F1  INC $F134             
L_8F75:
  $8F75: BD 15 83  LDA TARGET_TILE_PTR_LO,X
  $8F78: 85 6F     STA $6F               
  $8F7A: 38        SEC                   
  $8F7B: BD 3D 83  LDA TARGET_TILE_PTR_HI,X
  $8F7E: E9 04     SBC #$04              
  $8F80: 85 70     STA $70               
  $8F82: BD 65 83  LDA TARGET_MASK_BIT_IDX,X
  $8F85: AA        TAX                   
  $8F86: BD 90 8F  LDA D_8F90,X          
  $8F89: A0 00     LDY #$00              
  $8F8B: 31 6F     AND ($6F),Y           
  $8F8D: 91 6F     STA ($6F),Y           
  $8F8F: 60        RTS                   
D_8F90:
  $8F90:  .byte $7F, $BF, $DF, $EF, $F7                ; |.....|
CHECK_PRIMARY_TARGET_HIT:
  $8F95: EC 32 F1  CPX $F132             
  $8F98: D0 11     BNE TRIGGER_DAMAGE_CHECK
  $8F9A: A9 00     LDA #$00              
  $8F9C: F0 03     BEQ MARK_PRIMARY_TARGET_DONE
  $8F9E: 4C 2A 28  JMP KEY_EJECT         
MARK_PRIMARY_TARGET_DONE:
  $8FA1: A9 FF     LDA #$FF              
  $8FA3: 8D 32 F1  STA $F132             
  $8FA6: A9 01     LDA #$01              
  $8FA8: 8D F9 83  STA $83F9             
TRIGGER_DAMAGE_CHECK:
  $8FAB: A9 01     LDA #$01              
  $8FAD: 8D 0C 3D  STA $3D0C             
  $8FB0: 60        RTS                   
RESET_COCKPIT_SPRITE_PTRS:
  $8FB1: 78        SEI                   
  $8FB2: A2 06     LDX #$06              
  $8FB4: 8E 8E B7  STX D_B78E            
  $8FB7: E8        INX                   
  $8FB8: 8E 8D B7  STX D_B78D            
  $8FBB: E8        INX                   
  $8FBC: 8E 8C B7  STX D_B78C            
  $8FBF: E8        INX                   
  $8FC0: 8E 8F B7  STX D_B78F            
  $8FC3: 58        CLI                   
  $8FC4: EA        NOP                   
  $8FC5: A9 2C     LDA #$2C               ; ','
  $8FC7: 8D BE 87  STA $87BE             
  $8FCA: 60        RTS                   
  $8FCB:  .byte $EA, $EA, $EA, $EA, $EA, $EA, $EA, $EA ; |........|
  $8FD3:  .byte $CA, $D0, $F7, $40                     ; |...@|
D_8FD7:
  $8FD7:  .byte $00, $03, $06, $09, $0D, $10, $13, $16 ; |........|
  $8FDF:  .byte $1A, $1D, $20, $23, $27, $2A, $2D, $30 ; |.. #'*-0|
  $8FE7:  .text "47:=ADGJNQTW[^adh"
D_8FF8:
  $8FF8:  .byte $00, $40, $80, $C0, $00, $40, $80, $C0 ; |.@...@..|
  $9000:  .byte $00, $40, $80, $C0, $00                ; |.@...|
D_9005:
  $9005:  .byte $00, $01, $02, $03, $05, $06, $07, $08 ; |........|
  $900D:  .byte $0A, $0B, $0C, $0D, $0F                ; |.....|
D_9012:
  $9012:  .byte $00, $08, $10, $18, $20                ; |.... |
  $9017:  .text "(08@HPX`hpx"
  $9022:  .byte $80, $88, $90, $98, $A0, $A8, $B0, $B8 ; |........|
  $902A:  .byte $C0, $C8, $D0, $D8, $E0, $E8, $F0, $F8 ; |........|
  $9032:  .byte $00, $08, $10, $18, $20, $28, $30, $38 ; |.... (08|
D_903A:
  $903A:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $9042:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $904A:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $9052:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $905A:  .byte $01, $01, $01, $01, $01, $01, $01, $01 ; |........|
D_9062:
  $9062:  .byte $54, $74                               ; |Tt|
D_9064:
  $9064:  .byte $00, $28, $50, $78, $A0, $C8, $F0, $18 ; |.(Px....|
  $906C:  .byte $40, $68, $90, $B8, $E0, $08           ; |@h....|
D_9072:
  $9072:  .byte $00, $00, $00, $00, $00, $00, $00, $01 ; |........|
  $907A:  .byte $01, $01, $01, $01, $01, $02           ; |......|
D_9080:
  $9080:  .byte $C0, $30, $0C, $03, $03, $0C, $30, $C0 ; |.0....0.|
D_9088:
  $9088:  .byte $D5, $F5, $FD, $FF, $57, $5F, $7F, $FF ; |....W_..|
COMPUTE_HORIZON_LINE:
  $9090: AE 38 81  LDX CAM_PITCH         
  $9093: 10 05     BPL L_909A            
  $9095: 8A        TXA                   
  $9096: 49 FF     EOR #$FF              
  $9098: AA        TAX                   
  $9099: E8        INX                   
L_909A:
  $909A: 8A        TXA                   
  $909B: 29 E0     AND #$E0              
  $909D: F0 03     BEQ L_90A2            
  $909F: 4C E9 91  JMP L_91E9            
L_90A2:
  $90A2: A9 60     LDA #$60               ; '`'
  $90A4: 8D 0E 3A  STA $3A0E             
  $90A7: BD D7 8F  LDA D_8FD7,X          
  $90AA: 8D 27 91  STA D_9127            
  $90AD: 85 A5     STA $A5               
  $90AF: A9 00     LDA #$00              
  $90B1: 4D 38 81  EOR CAM_PITCH         
  $90B4: 85 50     STA $50               
  $90B6: 8D 03 91  STA D_9103            
  $90B9: A2 00     LDX #$00              
  $90BB: 86 AA     STX $AA               
  $90BD: 86 08     STX $08               
  $90BF: 86 0C     STX $0C               
  $90C1: 86 0A     STX $0A               
  $90C3: 86 0E     STX $0E               
  $90C5: A0 00     LDY #$00              
  $90C7: 20 C8 39  JSR MATH_MUL8X8_HI    
  $90CA: 85 4E     STA $4E               
  $90CC: 8D FF 90  STA D_90FF            
  $90CF: A9 00     LDA #$00              
  $90D1: 49 FF     EOR #$FF              
  $90D3: 85 1E     STA $1E               
  $90D5: A9 6E     LDA #$6E               ; 'n'
  $90D7: 85 A5     STA $A5               
  $90D9: A0 00     LDY #$00              
  $90DB: 20 C8 39  JSR MATH_MUL8X8_HI    
  $90DE: 85 20     STA $20               
  $90E0: A8        TAY                   
  $90E1: A5 1E     LDA $1E               
  $90E3: 20 B8 AF  JSR MATH_ADD_SIGN_MAG 
  $90E6: A4 50     LDY $50               
  $90E8: 10 12     BPL L_90FC            
  $90EA: C9 00     CMP #$00              
  $90EC: F0 0E     BEQ L_90FC            
  $90EE: 8D F5 90  STA D_90F5            
  $90F1: 38        SEC                   
  $90F2: A9 00     LDA #$00              
  $90F4: E9 00     SBC #$00              
  $90F6: 85 07     STA $07               
  $90F8: C6 08     DEC $08               
  $90FA: D0 02     BNE L_90FE            
L_90FC:
  $90FC: 85 07     STA $07               
L_90FE:
  $90FE: A9 00     LDA #$00              
  $9100: 85 4E     STA $4E               
  $9102: A9 00     LDA #$00              
  $9104: 85 50     STA $50               
  $9106: AD D0 90  LDA D_90D0            
  $9109: A4 20     LDY $20               
  $910B: 20 B8 AF  JSR MATH_ADD_SIGN_MAG 
  $910E: A4 50     LDY $50               
  $9110: 10 12     BPL L_9124            
  $9112: C9 00     CMP #$00              
  $9114: F0 0E     BEQ L_9124            
  $9116: 8D 1D 91  STA D_911D            
  $9119: 38        SEC                   
  $911A: A9 00     LDA #$00              
  $911C: E9 00     SBC #$00              
  $911E: 85 0B     STA $0B               
  $9120: C6 0C     DEC $0C               
  $9122: D0 02     BNE L_9126            
L_9124:
  $9124: 85 0B     STA $0B               
L_9126:
  $9126: A9 00     LDA #$00              
  $9128: 85 A5     STA $A5               
  $912A: A0 00     LDY #$00              
  $912C: A9 00     LDA #$00              
  $912E: 49 FF     EOR #$FF              
  $9130: 4D 38 81  EOR CAM_PITCH         
  $9133: 85 50     STA $50               
  $9135: 8D 74 91  STA D_9174            
  $9138: 20 C8 39  JSR MATH_MUL8X8_HI    
  $913B: 85 4E     STA $4E               
  $913D: 8D 70 91  STA D_9170            
  $9140: A9 00     LDA #$00              
  $9142: 49 FF     EOR #$FF              
  $9144: 85 1E     STA $1E               
  $9146: A9 6E     LDA #$6E               ; 'n'
  $9148: 85 A5     STA $A5               
  $914A: A0 00     LDY #$00              
  $914C: 20 C8 39  JSR MATH_MUL8X8_HI    
  $914F: 85 20     STA $20               
  $9151: A8        TAY                   
  $9152: A5 1E     LDA $1E               
  $9154: 20 B8 AF  JSR MATH_ADD_SIGN_MAG 
  $9157: A4 50     LDY $50               
  $9159: 10 12     BPL L_916D            
  $915B: C9 00     CMP #$00              
  $915D: F0 0E     BEQ L_916D            
  $915F: 8D 66 91  STA D_9166            
  $9162: 38        SEC                   
  $9163: A9 00     LDA #$00              
  $9165: E9 00     SBC #$00              
  $9167: 85 09     STA $09               
  $9169: C6 0A     DEC $0A               
  $916B: D0 02     BNE L_916F            
L_916D:
  $916D: 85 09     STA $09               
L_916F:
  $916F: A9 00     LDA #$00              
  $9171: 85 4E     STA $4E               
  $9173: A9 00     LDA #$00              
  $9175: 85 50     STA $50               
  $9177: AD 41 91  LDA D_9141            
  $917A: A4 20     LDY $20               
  $917C: 20 B8 AF  JSR MATH_ADD_SIGN_MAG 
  $917F: A4 50     LDY $50               
  $9181: 10 12     BPL L_9195            
  $9183: C9 00     CMP #$00              
  $9185: F0 0E     BEQ L_9195            
  $9187: 8D 8E 91  STA D_918E            
  $918A: 38        SEC                   
  $918B: A9 00     LDA #$00              
  $918D: E9 00     SBC #$00              
  $918F: 85 0D     STA $0D               
  $9191: C6 0E     DEC $0E               
  $9193: D0 02     BNE L_9197            
L_9195:
  $9195: 85 0D     STA $0D               
L_9197:
  $9197: 18        CLC                   
  $9198: A9 50     LDA #$50               ; 'P'
  $919A: 65 07     ADC $07               
  $919C: 85 07     STA $07               
  $919E: 90 02     BCC L_91A2            
  $91A0: E6 08     INC $08               
L_91A2:
  $91A2: 18        CLC                   
  $91A3: A9 50     LDA #$50               ; 'P'
  $91A5: 65 0B     ADC $0B               
  $91A7: 85 0B     STA $0B               
  $91A9: 90 02     BCC L_91AD            
  $91AB: E6 0C     INC $0C               
L_91AD:
  $91AD: 38        SEC                   
  $91AE: A9 34     LDA #$34               ; '4'
  $91B0: E5 09     SBC $09               
  $91B2: 85 09     STA $09               
  $91B4: A9 00     LDA #$00              
  $91B6: E5 0A     SBC $0A               
  $91B8: 85 0A     STA $0A               
  $91BA: 38        SEC                   
  $91BB: A9 33     LDA #$33               ; '3'
  $91BD: E5 0D     SBC $0D               
  $91BF: 85 0D     STA $0D               
  $91C1: A9 00     LDA #$00              
  $91C3: E5 0E     SBC $0E               
  $91C5: 85 0E     STA $0E               
  $91C7: A9 85     LDA #$85              
  $91C9: 8D 0E 3A  STA $3A0E             
  $91CC: A9 2C     LDA #$2C               ; ','
  $91CE: 8D E8 35  STA $35E8             
  $91D1: 20 ED 36  JSR CLIP_COMPUTE_OUTCODE
  $91D4: 85 02     STA $02               
  $91D6: A2 04     LDX #$04              
  $91D8: 20 ED 36  JSR CLIP_COMPUTE_OUTCODE
  $91DB: 85 06     STA $06               
  $91DD: 20 EE 35  JSR CLIP_BOTH_OUTSIDE_BISECT
  $91E0: A9 20     LDA #$20               ; ' '
  $91E2: 8D E8 35  STA $35E8             
  $91E5: A5 03     LDA $03               
  $91E7: F0 09     BEQ L_91F2            
L_91E9:
  $91E9: AD 38 81  LDA CAM_PITCH         
  $91EC: 30 03     BMI L_91F1            
  $91EE: 4C 63 95  JMP L_9563            
L_91F1:
  $91F1: 60        RTS                   
L_91F2:
  $91F2: A5 0B     LDA $0B               
  $91F4: C5 07     CMP $07               
  $91F6: B0 10     BCS L_9208            
  $91F8: A5 07     LDA $07               
  $91FA: A4 0B     LDY $0B               
  $91FC: 84 07     STY $07               
  $91FE: 85 0B     STA $0B               
  $9200: A5 09     LDA $09               
  $9202: A4 0D     LDY $0D               
  $9204: 84 09     STY $09               
  $9206: 85 0D     STA $0D               
L_9208:
  $9208: A0 0C     LDY #$0C              
  $920A: A9 28     LDA #$28               ; '('
L_920C:
  $920C: 99 00 0C  STA $0C00,Y           
  $920F: 88        DEY                   
  $9210: 10 FA     BPL L_920C            
  $9212: A0 0C     LDY #$0C              
  $9214: A9 FF     LDA #$FF              
L_9216:
  $9216: 99 0D 0C  STA $0C0D,Y           
  $9219: 88        DEY                   
  $921A: 10 FA     BPL L_9216            
  $921C: A5 09     LDA $09               
  $921E: 4A        LSR A                 
  $921F: 4A        LSR A                 
  $9220: 4A        LSR A                 
  $9221: AA        TAX                   
  $9222: 85 F5     STA $F5               
  $9224: A5 07     LDA $07               
  $9226: 4A        LSR A                 
  $9227: 4A        LSR A                 
  $9228: 9D 00 0C  STA $0C00,X           
  $922B: 9D 0D 0C  STA $0C0D,X           
  $922E: A9 03     LDA #$03              
  $9230: 20 D4 7F  JSR SET_DRAW_COLOR    
  $9233: A9 60     LDA #$60               ; '`'
  $9235: 8D EC 7C  STA $7CEC             
  $9238: 20 9D 7C  JSR DRAW_LINE_3D      
  $923B: A9 B0     LDA #$B0              
  $923D: 8D EC 7C  STA $7CEC             
  $9240: 84 F3     STY $F3               
  $9242: B0 03     BCS L_9247            
  $9244: 4C B3 92  JMP L_92B3            
L_9247:
  $9247: A5 12     LDA $12               
  $9249: 30 34     BMI L_927F            
  $924B: A0 03     LDY #$03              
L_924D:
  $924D: B9 93 95  LDA D_9593,Y          
  $9250: 99 84 7F  STA $7F84,Y           
  $9253: 88        DEY                   
  $9254: 10 F7     BPL L_924D            
  $9256: A0 03     LDY #$03              
L_9258:
  $9258: B9 97 95  LDA D_9597,Y          
  $925B: 99 73 7F  STA $7F73,Y           
  $925E: 88        DEY                   
  $925F: 10 F7     BPL L_9258            
  $9261: A4 F3     LDY $F3               
  $9263: 20 2A 7F  JSR TRACE_POLY_EDGE_B 
  $9266: A0 03     LDY #$03              
L_9268:
  $9268: B9 9F 95  LDA D_959F,Y          
  $926B: 99 84 7F  STA $7F84,Y           
  $926E: 88        DEY                   
  $926F: 10 F7     BPL L_9268            
  $9271: A0 03     LDY #$03              
L_9273:
  $9273: B9 A3 95  LDA D_95A3,Y          
  $9276: 99 73 7F  STA $7F73,Y           
  $9279: 88        DEY                   
  $927A: 10 F7     BPL L_9273            
  $927C: 4C 1B 93  JMP DRAW_HORIZON_AND_SKY
L_927F:
  $927F: A0 03     LDY #$03              
L_9281:
  $9281: B9 93 95  LDA D_9593,Y          
  $9284: 99 C2 7F  STA $7FC2,Y           
  $9287: 88        DEY                   
  $9288: 10 F7     BPL L_9281            
  $928A: A0 03     LDY #$03              
L_928C:
  $928C: B9 9B 95  LDA D_959B,Y          
  $928F: 99 B0 7F  STA $7FB0,Y           
  $9292: 88        DEY                   
  $9293: 10 F7     BPL L_928C            
  $9295: A4 F3     LDY $F3               
  $9297: 20 2A 7F  JSR TRACE_POLY_EDGE_B 
  $929A: A0 03     LDY #$03              
L_929C:
  $929C: B9 9F 95  LDA D_959F,Y          
  $929F: 99 C2 7F  STA $7FC2,Y           
  $92A2: 88        DEY                   
  $92A3: 10 F7     BPL L_929C            
  $92A5: A0 03     LDY #$03              
L_92A7:
  $92A7: B9 A7 95  LDA D_95A7,Y          
  $92AA: 99 B0 7F  STA $7FB0,Y           
  $92AD: 88        DEY                   
  $92AE: 10 F7     BPL L_92A7            
  $92B0: 4C 1B 93  JMP DRAW_HORIZON_AND_SKY
L_92B3:
  $92B3: A5 12     LDA $12               
  $92B5: 30 33     BMI L_92EA            
  $92B7: A0 03     LDY #$03              
L_92B9:
  $92B9: B9 93 95  LDA D_9593,Y          
  $92BC: 99 C8 7E  STA $7EC8,Y           
  $92BF: 88        DEY                   
  $92C0: 10 F7     BPL L_92B9            
  $92C2: A0 03     LDY #$03              
L_92C4:
  $92C4: B9 97 95  LDA D_9597,Y          
  $92C7: 99 D9 7E  STA $7ED9,Y           
  $92CA: 88        DEY                   
  $92CB: 10 F7     BPL L_92C4            
  $92CD: A4 F3     LDY $F3               
  $92CF: 20 7D 7E  JSR TRACE_POLY_EDGE_A 
  $92D2: A0 03     LDY #$03              
L_92D4:
  $92D4: B9 9F 95  LDA D_959F,Y          
  $92D7: 99 C8 7E  STA $7EC8,Y           
  $92DA: 88        DEY                   
  $92DB: 10 F7     BPL L_92D4            
  $92DD: A0 03     LDY #$03              
L_92DF:
  $92DF: B9 A3 95  LDA D_95A3,Y          
  $92E2: 99 D9 7E  STA $7ED9,Y           
  $92E5: 88        DEY                   
  $92E6: 10 F7     BPL L_92DF            
  $92E8: 30 31     BMI DRAW_HORIZON_AND_SKY
L_92EA:
  $92EA: A0 03     LDY #$03              
L_92EC:
  $92EC: B9 93 95  LDA D_9593,Y          
  $92EF: 99 06 7F  STA $7F06,Y           
  $92F2: 88        DEY                   
  $92F3: 10 F7     BPL L_92EC            
  $92F5: A0 03     LDY #$03              
L_92F7:
  $92F7: B9 9B 95  LDA D_959B,Y          
  $92FA: 99 16 7F  STA $7F16,Y           
  $92FD: 88        DEY                   
  $92FE: 10 F7     BPL L_92F7            
  $9300: A4 F3     LDY $F3               
  $9302: 20 7D 7E  JSR TRACE_POLY_EDGE_A 
  $9305: A0 03     LDY #$03              
L_9307:
  $9307: B9 9F 95  LDA D_959F,Y          
  $930A: 99 06 7F  STA $7F06,Y           
  $930D: 88        DEY                   
  $930E: 10 F7     BPL L_9307            
  $9310: A0 03     LDY #$03              
L_9312:
  $9312: B9 A7 95  LDA D_95A7,Y          
  $9315: 99 16 7F  STA $7F16,Y           
  $9318: 88        DEY                   
  $9319: 10 F7     BPL L_9312            
DRAW_HORIZON_AND_SKY:
  $931B: AE 39 81  LDX CAM_ROLL          
  $931E: 10 0D     BPL L_932D            
  $9320: A9 A4     LDA #$A4              
  $9322: 8D 1E 95  STA HORIZON_DRAW_VEC_LO
  $9325: A9 93     LDA #$93              
  $9327: 8D 1F 95  STA HORIZON_DRAW_VEC_HI
  $932A: 4C 68 93  JMP L_9368            
L_932D:
  $932D: A9 80     LDA #$80              
  $932F: 8D 1E 95  STA HORIZON_DRAW_VEC_LO
  $9332: A9 93     LDA #$93              
  $9334: 8D 1F 95  STA HORIZON_DRAW_VEC_HI
  $9337: A0 00     LDY #$00              
L_9339:
  $9339: B9 00 0C  LDA $0C00,Y           
  $933C: F0 05     BEQ L_9343            
  $933E: C8        INY                   
  $933F: C0 0D     CPY #$0D              
  $9341: D0 F6     BNE L_9339            
L_9343:
  $9343: E0 00     CPX #$00              
  $9345: F0 13     BEQ L_935A            
  $9347: A5 12     LDA $12               
  $9349: 30 0F     BMI L_935A            
L_934B:
  $934B: C0 0D     CPY #$0D              
  $934D: D0 02     BNE L_9351            
  $934F: A0 00     LDY #$00              
L_9351:
  $9351: 84 2B     STY $2B               
  $9353: A9 0C     LDA #$0C              
  $9355: 85 F4     STA $F4               
  $9357: 6C 1E 95  JMP (HORIZON_DRAW_VEC_LO) ; indirect jump
L_935A:
  $935A: A9 00     LDA #$00              
  $935C: 85 2B     STA $2B               
  $935E: C0 0D     CPY #$0D              
  $9360: D0 01     BNE L_9363            
  $9362: 88        DEY                   
L_9363:
  $9363: 84 F4     STY $F4               
  $9365: 6C 1E 95  JMP (HORIZON_DRAW_VEC_LO) ; indirect jump
L_9368:
  $9368: A0 00     LDY #$00              
L_936A:
  $936A: B9 0D 0C  LDA $0C0D,Y           
  $936D: C9 27     CMP #$27               ; '''
  $936F: F0 05     BEQ L_9376            
  $9371: C8        INY                   
  $9372: C0 0D     CPY #$0D              
  $9374: D0 F4     BNE L_936A            
L_9376:
  $9376: E0 80     CPX #$80              
  $9378: F0 D1     BEQ L_934B            
  $937A: A5 12     LDA $12               
  $937C: 30 CD     BMI L_934B            
  $937E: 10 DA     BPL L_935A            
L_9380:
  $9380: A6 2B     LDX $2B               
L_9382:
  $9382: BD 64 90  LDA D_9064,X          
  $9385: 85 6F     STA $6F               
  $9387: 18        CLC                   
  $9388: BD 72 90  LDA D_9072,X          
  $938B: 65 2E     ADC $2E               
  $938D: 85 70     STA $70               
  $938F: AD 2F F1  LDA $F12F             
  $9392: BC 00 0C  LDY $0C00,X           
  $9395: 88        DEY                   
  $9396: 30 05     BMI L_939D            
L_9398:
  $9398: 91 6F     STA ($6F),Y           
  $939A: 88        DEY                   
  $939B: 10 FB     BPL L_9398            
L_939D:
  $939D: E4 F4     CPX $F4               
  $939F: F0 2B     BEQ L_93CC            
  $93A1: E8        INX                   
  $93A2: D0 DE     BNE L_9382            
L_93A4:
  $93A4: A6 2B     LDX $2B               
L_93A6:
  $93A6: BD 64 90  LDA D_9064,X          
  $93A9: 85 6F     STA $6F               
  $93AB: 18        CLC                   
  $93AC: BD 72 90  LDA D_9072,X          
  $93AF: 65 2E     ADC $2E               
  $93B1: 85 70     STA $70               
  $93B3: AD 2F F1  LDA $F12F             
  $93B6: BC 0D 0C  LDY $0C0D,X           
  $93B9: C8        INY                   
  $93BA: C0 28     CPY #$28               ; '('
  $93BC: B0 07     BCS L_93C5            
L_93BE:
  $93BE: 91 6F     STA ($6F),Y           
  $93C0: C8        INY                   
  $93C1: C0 28     CPY #$28               ; '('
  $93C3: 90 F9     BCC L_93BE            
L_93C5:
  $93C5: E4 F4     CPX $F4               
  $93C7: F0 03     BEQ L_93CC            
  $93C9: E8        INX                   
  $93CA: D0 DA     BNE L_93A6            
L_93CC:
  $93CC: AD 39 81  LDA CAM_ROLL          
  $93CF: 30 32     BMI L_9403            
  $93D1: A4 12     LDY $12               
  $93D3: 30 19     BMI L_93EE            
  $93D5: C9 00     CMP #$00              
  $93D7: F0 15     BEQ L_93EE            
  $93D9: A9 80     LDA #$80              
  $93DB: 8D F5 94  STA D_94F5            
  $93DE: 8D F8 94  STA D_94F8            
  $93E1: A9 88     LDA #$88              
  $93E3: 8D FD 94  STA D_94FD            
  $93E6: A9 F0     LDA #$F0              
  $93E8: 8D E4 94  STA $94E4             
  $93EB: 4C 3C 94  JMP L_943C            
L_93EE:
  $93EE: A9 80     LDA #$80              
  $93F0: 8D 92 94  STA D_9492            
  $93F3: 8D 95 94  STA D_9495            
  $93F6: A9 88     LDA #$88              
  $93F8: 8D 9A 94  STA D_949A            
  $93FB: A9 F0     LDA #$F0              
  $93FD: 8D 81 94  STA $9481             
  $9400: 4C 1D 94  JMP L_941D            
L_9403:
  $9403: A4 12     LDY $12               
  $9405: 30 23     BMI L_942A            
  $9407: C9 80     CMP #$80              
  $9409: F0 1F     BEQ L_942A            
  $940B: A9 D0     LDA #$D0              
  $940D: 8D 81 94  STA $9481             
  $9410: A9 84     LDA #$84              
  $9412: 8D 92 94  STA D_9492            
  $9415: 8D 95 94  STA D_9495            
  $9418: A9 8C     LDA #$8C              
  $941A: 8D 9A 94  STA D_949A            
L_941D:
  $941D: A9 6E     LDA #$6E               ; 'n'
  $941F: 8D 1E 95  STA HORIZON_DRAW_VEC_LO
  $9422: A9 94     LDA #$94              
  $9424: 8D 1F 95  STA HORIZON_DRAW_VEC_HI
  $9427: 4C 46 94  JMP L_9446            
L_942A:
  $942A: A9 84     LDA #$84              
  $942C: 8D F5 94  STA D_94F5            
  $942F: 8D F8 94  STA D_94F8            
  $9432: A9 8C     LDA #$8C              
  $9434: 8D FD 94  STA D_94FD            
  $9437: A9 D0     LDA #$D0              
  $9439: 8D E4 94  STA $94E4             
L_943C:
  $943C: A9 D3     LDA #$D3              
  $943E: 8D 1E 95  STA HORIZON_DRAW_VEC_LO
  $9441: A9 94     LDA #$94              
  $9443: 8D 1F 95  STA HORIZON_DRAW_VEC_HI
L_9446:
  $9446: A0 00     LDY #$00              
  $9448: 84 2B     STY $2B               
L_944A:
  $944A: BE 00 0C  LDX $0C00,Y           
  $944D: 86 3D     STX $3D               
  $944F: E0 28     CPX #$28               ; '('
  $9451: D0 03     BNE L_9456            
  $9453: 4C 12 95  JMP L_9512            
L_9456:
  $9456: 18        CLC                   
  $9457: B9 F8 8F  LDA D_8FF8,Y          
  $945A: 7D 12 90  ADC D_9012,X          
  $945D: 85 6F     STA $6F               
  $945F: B9 05 90  LDA D_9005,Y          
  $9462: 7D 3A 90  ADC D_903A,X          
  $9465: 05 44     ORA $44               
  $9467: 85 70     STA $70               
  $9469: 85 F2     STA $F2               
  $946B: 6C 1E 95  JMP (HORIZON_DRAW_VEC_LO) ; indirect jump
L_946E:
  $946E: A0 00     LDY #$00              
L_9470:
  $9470: B1 6F     LDA ($6F),Y           
  $9472: C9 55     CMP #$55               ; 'U'
  $9474: D0 10     BNE L_9486            
  $9476: A9 FF     LDA #$FF              
  $9478: 91 6F     STA ($6F),Y           
  $947A: C8        INY                   
  $947B: C0 08     CPY #$08              
  $947D: 90 F1     BCC L_9470            
  $947F: A5 F2     LDA $F2               
  $9481: D0 2E     BNE L_94B1            
  $9483: 4C BA 94  JMP L_94BA            
L_9486:
  $9486: A2 00     LDX #$00              
  $9488: 86 F2     STX $F2               
L_948A:
  $948A: 8D 90 94  STA D_9490            
  $948D: A2 03     LDX #$03              
L_948F:
  $948F: A9 00     LDA #$00              
  $9491: 3D 80 90  AND D_9080,X          
  $9494: DD 80 90  CMP D_9080,X          
  $9497: D0 08     BNE L_94A1            
  $9499: BD 88 90  LDA D_9088,X          
  $949C: 91 6F     STA ($6F),Y           
  $949E: 4C A4 94  JMP L_94A4            
L_94A1:
  $94A1: CA        DEX                   
  $94A2: 10 EB     BPL L_948F            
L_94A4:
  $94A4: C8        INY                   
  $94A5: C0 08     CPY #$08              
  $94A7: F0 11     BEQ L_94BA            
  $94A9: B1 6F     LDA ($6F),Y           
  $94AB: C9 55     CMP #$55               ; 'U'
  $94AD: D0 DB     BNE L_948A            
  $94AF: F0 09     BEQ L_94BA            
L_94B1:
  $94B1: A0 07     LDY #$07              
  $94B3: A9 55     LDA #$55               ; 'U'
L_94B5:
  $94B5: 91 6F     STA ($6F),Y           
  $94B7: 88        DEY                   
  $94B8: 10 FB     BPL L_94B5            
L_94BA:
  $94BA: A4 2B     LDY $2B               
  $94BC: A5 3D     LDA $3D               
  $94BE: D9 0D 0C  CMP $0C0D,Y           
  $94C1: F0 4F     BEQ L_9512            
  $94C3: E6 3D     INC $3D               
  $94C5: 18        CLC                   
  $94C6: A9 08     LDA #$08              
  $94C8: 65 6F     ADC $6F               
  $94CA: 85 6F     STA $6F               
  $94CC: 90 02     BCC L_94D0            
  $94CE: E6 70     INC $70               
L_94D0:
  $94D0: 6C 1E 95  JMP (HORIZON_DRAW_VEC_LO) ; indirect jump
L_94D3:
  $94D3: A0 07     LDY #$07              
L_94D5:
  $94D5: B1 6F     LDA ($6F),Y           
  $94D7: C9 55     CMP #$55               ; 'U'
  $94D9: D0 0E     BNE L_94E9            
  $94DB: A9 FF     LDA #$FF              
  $94DD: 91 6F     STA ($6F),Y           
  $94DF: 88        DEY                   
  $94E0: 10 F3     BPL L_94D5            
  $94E2: A5 F2     LDA $F2               
  $94E4: D0 CB     BNE L_94B1            
  $94E6: 4C BA 94  JMP L_94BA            
L_94E9:
  $94E9: A2 00     LDX #$00              
  $94EB: 86 F2     STX $F2               
L_94ED:
  $94ED: 8D F3 94  STA D_94F3            
  $94F0: A2 03     LDX #$03              
L_94F2:
  $94F2: A9 00     LDA #$00              
  $94F4: 3D 80 90  AND D_9080,X          
  $94F7: DD 80 90  CMP D_9080,X          
  $94FA: D0 08     BNE L_9504            
  $94FC: BD 88 90  LDA D_9088,X          
  $94FF: 91 6F     STA ($6F),Y           
  $9501: 4C 07 95  JMP L_9507            
L_9504:
  $9504: CA        DEX                   
  $9505: 10 EB     BPL L_94F2            
L_9507:
  $9507: 88        DEY                   
  $9508: 30 B0     BMI L_94BA            
  $950A: B1 6F     LDA ($6F),Y           
  $950C: C9 55     CMP #$55               ; 'U'
  $950E: D0 DD     BNE L_94ED            
  $9510: F0 A8     BEQ L_94BA            
L_9512:
  $9512: E6 2B     INC $2B               
  $9514: A4 2B     LDY $2B               
  $9516: C0 0D     CPY #$0D              
  $9518: B0 03     BCS L_951D            
  $951A: 4C 4A 94  JMP L_944A            
L_951D:
  $951D: 60        RTS                   
HORIZON_DRAW_VEC_LO:
  $951E:  .byte $00                                    ; |.|
HORIZON_DRAW_VEC_HI:
  $951F:  .byte $00, $08, $A6, $F5, $BD, $0D, $0C, $C9 ; |........|
  $9527:  .byte $27, $B0, $03, $FE, $0D, $0C, $28, $A2 ; |'.....(.|
  $952F:  .byte $03, $A5, $6F, $60, $08, $A4, $F5, $C0 ; |..o`....|
  $9537:  .byte $0C, $B0, $0C, $B9, $0D, $0C, $C8, $84 ; |........|
  $953F:  .byte $F5, $99, $00, $0C, $99, $0D, $0C, $28 ; |.......(|
  $9547:  .byte $A0, $00, $A5, $6F, $60, $08, $A4, $F5 ; |...o`...|
  $954F:  .byte $F0, $0C, $B9, $0D, $0C, $88, $84, $F5 ; |........|
  $9557:  .byte $99, $00, $0C, $99, $0D, $0C, $28, $A0 ; |......(.|
  $955F:  .byte $07, $A5, $6F, $60                     ; |..o`|
L_9563:
  $9563: A0 82     LDY #$82              
  $9565: A5 38     LDA VIEWPORT_BUF_IDX  
  $9567: F0 15     BEQ L_957E            
  $9569: AD 2F F1  LDA $F12F             
L_956C:
  $956C: 88        DEY                   
  $956D: 99 00 54  STA $5400,Y           
  $9570: 99 82 54  STA $5482,Y           
  $9573: 99 04 55  STA $5504,Y           
  $9576: 99 86 55  STA $5586,Y           
  $9579: C0 00     CPY #$00              
  $957B: D0 EF     BNE L_956C            
  $957D: 60        RTS                   
L_957E:
  $957E: AD 2F F1  LDA $F12F             
L_9581:
  $9581: 88        DEY                   
  $9582: 99 00 74  STA $7400,Y           
  $9585: 99 82 74  STA $7482,Y           
  $9588: 99 04 75  STA $7504,Y           
  $958B: 99 86 75  STA $7586,Y           
  $958E: C0 00     CPY #$00              
  $9590: D0 EF     BNE L_9581            
  $9592: 60        RTS                   
D_9593:
  $9593:  .byte $20, $20, $95, $EA                     ; |  ..|
D_9597:
  $9597:  .byte $20, $33, $95, $EA                     ; | 3..|
D_959B:
  $959B:  .byte $20, $4C, $95, $EA                     ; | L..|
D_959F:
  $959F:  .byte $A2, $03, $A5, $6F                     ; |...o|
D_95A3:
  $95A3:  .byte $A0, $00, $A5, $6F                     ; |...o|
D_95A7:
  $95A7:  .byte $A0, $07, $A5, $6F                     ; |...o|
D_95AB:
  $95AB:  .byte $41, $40, $42, $04, $05, $03, $87, $88 ; |A@B.....|
  $95B3:  .byte $86, $40, $43, $41, $04, $86, $82, $87 ; |.@CA....|
  $95BB:  .byte $85, $88, $43, $46, $40, $04, $07, $01 ; |..CF@...|
  $95C3:  .byte $85, $88, $82, $46, $47, $43, $04, $88 ; |...FGC..|
  $95CB:  .byte $80, $85, $81, $82, $47, $48, $46, $04 ; |....GHF.|
  $95D3:  .byte $05, $03, $81, $82, $80, $48, $45, $47 ; |.....HEG|
  $95DB:  .byte $04, $82, $86, $81, $83, $80, $45, $42 ; |......EB|
  $95E3:  .byte $48, $04, $01, $07, $83, $80, $86, $42 ; |H......B|
  $95EB:  .byte $41, $45, $04, $80, $88, $83, $87, $86 ; |AE......|
RENDER_WORLD_TILES_PASS:
  $95F3: A9 00     LDA #$00              
  $95F5: 85 AB     STA $AB               
  $95F7: 85 48     STA $48               
  $95F9: A5 56     LDA $56               
  $95FB: 18        CLC                   
  $95FC: 69 00     ADC #$00              
  $95FE: AA        TAX                   
  $95FF: BD AB 95  LDA D_95AB,X          
  $9602: 30 0C     BMI L_9610            
  $9604: 2C 9C E9  BIT $E99C             
  $9607: F0 0B     BEQ L_9614            
  $9609: 85 48     STA $48               
  $960B: 29 3F     AND #$3F               ; '?'
  $960D: 4C 14 96  JMP L_9614            
L_9610:
  $9610: 85 AB     STA $AB               
  $9612: 29 7F     AND #$7F              
L_9614:
  $9614: A8        TAY                   
  $9615: 85 65     STA $65               
  $9617: B9 19 EB  LDA $EB19,Y           
  $961A: 85 B4     STA $B4               
  $961C: 85 B6     STA $B6               
  $961E: B9 22 EB  LDA $EB22,Y           
  $9621: 85 B5     STA $B5               
  $9623: 38        SEC                   
  $9624: E9 04     SBC #$04              
  $9626: 85 B7     STA $B7               
  $9628: A9 00     LDA #$00              
  $962A: 8D 2E 96  STA D_962E            
L_962D:
  $962D: A9 00     LDA #$00              
  $962F: 18        CLC                   
  $9630: 69 00     ADC #$00              
  $9632: AA        TAX                   
  $9633: BC 83 25  LDY $2583,X           
  $9636: 8C 17 A2  STY D_A217            
  $9639: B1 B6     LDA ($B6),Y           
  $963B: 85 EB     STA $EB               
  $963D: 29 00     AND #$00              
  $963F: F0 35     BEQ L_9676            
  $9641: A5 EB     LDA $EB               
  $9643: 09 07     ORA #$07              
  $9645: 85 EB     STA $EB               
  $9647: B1 B4     LDA ($B4),Y           
  $9649: AA        TAX                   
  $964A: BD 91 1A  LDA TILE_P2_COUNT,X   
  $964D: F0 27     BEQ L_9676            
  $964F: 85 41     STA $41               
  $9651: 8D 22 A2  STA D_A222            
  $9654: BD 01 1A  LDA TILE_P2_PTR_LO,X  
  $9657: 85 30     STA $30               
  $9659: BD 25 1A  LDA TILE_P2_PTR_HI,X  
  $965C: 85 31     STA $31               
  $965E: A9 00     LDA #$00              
  $9660: 85 59     STA $59               
  $9662: 85 86     STA $86               
  $9664: A6 65     LDX $65               
  $9666: A4 96     LDY $96               
  $9668: D0 06     BNE L_9670            
  $966A: 20 82 96  JSR LOAD_TILE_GRID_ORIGIN
  $966D: 4C 73 96  JMP L_9673            
L_9670:
  $9670: 20 A1 96  JSR ADD_SUBTILE_GRID_OFFSET
L_9673:
  $9673: 20 7D A0  JSR RENDER_TILE_PLACEMENTS
L_9676:
  $9676: CE 2E 96  DEC D_962E            
  $9679: 10 B2     BPL L_962D            
  $967B: C6 56     DEC $56               
  $967D: 30 21     BMI L_96A0            
  $967F: 4C F3 95  JMP RENDER_WORLD_TILES_PASS
LOAD_TILE_GRID_ORIGIN:
  $9682: BD 00 02  LDA $0200,X           
  $9685: 85 B8     STA $B8               
  $9687: BD 00 03  LDA $0300,X           
  $968A: 85 B9     STA $B9               
  $968C: BD 00 04  LDA $0400,X           
  $968F: 85 BA     STA $BA               
  $9691: BD 00 05  LDA $0500,X           
  $9694: 85 BB     STA $BB               
  $9696: BD 00 06  LDA $0600,X           
  $9699: 85 BC     STA $BC               
  $969B: BD 00 07  LDA $0700,X           
  $969E: 85 BD     STA $BD               
L_96A0:
  $96A0: 60        RTS                   
ADD_SUBTILE_GRID_OFFSET:
  $96A1: AD 2E 96  LDA D_962E            
  $96A4: 18        CLC                   
  $96A5: 69 00     ADC #$00              
  $96A7: A8        TAY                   
  $96A8: BD 00 02  LDA $0200,X           
  $96AB: 18        CLC                   
  $96AC: 79 00 02  ADC $0200,Y           
  $96AF: 85 B8     STA $B8               
  $96B1: BD 00 03  LDA $0300,X           
  $96B4: 79 00 03  ADC $0300,Y           
  $96B7: 85 B9     STA $B9               
  $96B9: BD 00 04  LDA $0400,X           
  $96BC: 18        CLC                   
  $96BD: 79 00 04  ADC $0400,Y           
  $96C0: 85 BA     STA $BA               
  $96C2: BD 00 05  LDA $0500,X           
  $96C5: 79 00 05  ADC $0500,Y           
  $96C8: 85 BB     STA $BB               
  $96CA: BD 00 06  LDA $0600,X           
  $96CD: 18        CLC                   
  $96CE: 79 00 06  ADC $0600,Y           
  $96D1: 85 BC     STA $BC               
  $96D3: BD 00 07  LDA $0700,X           
  $96D6: 79 00 07  ADC $0700,Y           
  $96D9: 85 BD     STA $BD               
  $96DB: 60        RTS                   
IS_TARGET_IN_HUD_BOX:
  $96DC: BD 70 EB  LDA $EB70,X           
  $96DF: D0 1E     BNE L_96FF            
  $96E1: BD 6C EB  LDA $EB6C,X           
  $96E4: C9 19     CMP #$19              
  $96E6: 90 17     BCC L_96FF            
  $96E8: C9 89     CMP #$89              
  $96EA: B0 13     BCS L_96FF            
  $96EC: BD 78 EB  LDA $EB78,X           
  $96EF: D0 0E     BNE L_96FF            
  $96F1: BD 74 EB  LDA $EB74,X           
  $96F4: C9 0B     CMP #$0B              
  $96F6: 90 07     BCC L_96FF            
  $96F8: C9 65     CMP #$65               ; 'e'
  $96FA: B0 03     BCS L_96FF            
  $96FC: A9 00     LDA #$00              
  $96FE: 60        RTS                   
L_96FF:
  $96FF: A9 FF     LDA #$FF              
  $9701: 60        RTS                   
PROJECT_ENTITY_TO_SCREEN:
  $9702: A2 04     LDX #$04              
  $9704: 20 82 96  JSR LOAD_TILE_GRID_ORIGIN
  $9707: A9 60     LDA #$60               ; '`'
  $9709: 8D 0C A1  STA L_A10C            
  $970C: A9 00     LDA #$00              
  $970E: 85 55     STA $55               
  $9710: 85 AB     STA $AB               
  $9712: BE 5C EB  LDX $EB5C,Y           
  $9715: 20 C4 A0  JSR TRANSFORM_AND_DRAW_3D_OBJ
  $9718: A9 A4     LDA #$A4              
  $971A: 8D 0C A1  STA L_A10C            
  $971D: A5 90     LDA $90               
  $971F: 8D 9E E9  STA $E99E             
  $9722: A5 91     LDA $91               
  $9724: 8D C3 E9  STA $E9C3             
  $9727: A5 92     LDA $92               
  $9729: 8D E8 E9  STA $E9E8             
  $972C: A5 93     LDA $93               
  $972E: 8D 0D EA  STA $EA0D             
  $9731: A5 94     LDA $94               
  $9733: 8D 32 EA  STA $EA32             
  $9736: A5 95     LDA $95               
  $9738: 8D 57 EA  STA $EA57             
  $973B: 8C 47 97  STY D_9747            
  $973E: 8E 49 97  STX D_9749            
  $9741: A0 00     LDY #$00              
  $9743: 20 0F A4  JSR PROJECT_VERTEX_3D 
  $9746: A0 00     LDY #$00              
  $9748: A2 00     LDX #$00              
  $974A: 60        RTS                   
IS_ENTITY_IN_HUD_BOX:
  $974B: 20 02 97  JSR PROJECT_ENTITY_TO_SCREEN
  $974E: AD A1 EA  LDA $EAA1             
  $9751: D0 1E     BNE L_9771            
  $9753: AD 7C EA  LDA $EA7C             
  $9756: C9 19     CMP #$19              
  $9758: 90 17     BCC L_9771            
  $975A: C9 89     CMP #$89              
  $975C: B0 13     BCS L_9771            
  $975E: AD EB EA  LDA $EAEB             
  $9761: D0 0E     BNE L_9771            
  $9763: AD C6 EA  LDA $EAC6             
  $9766: C9 0B     CMP #$0B              
  $9768: 90 07     BCC L_9771            
  $976A: C9 65     CMP #$65               ; 'e'
  $976C: B0 03     BCS L_9771            
  $976E: A9 01     LDA #$01              
  $9770: 60        RTS                   
L_9771:
  $9771: A9 00     LDA #$00              
  $9773: 60        RTS                   
CLAMP_HUD_TARGET_BOX_X:
  $9774: 38        SEC                   
  $9775: A5 1E     LDA $1E               
  $9777: F9 8D EB  SBC $EB8D,Y           
  $977A: C9 19     CMP #$19              
  $977C: B0 04     BCS L_9782            
  $977E: A9 19     LDA #$19              
  $9780: D0 08     BNE L_978A            
L_9782:
  $9782: D9 9B EB  CMP $EB9B,Y           
  $9785: 90 03     BCC L_978A            
  $9787: B9 A2 EB  LDA $EBA2,Y           
L_978A:
  $978A: 0A        ASL A                 
  $978B: 8D 9B 97  STA D_979B            
  $978E: 90 06     BCC L_9796            
  $9790: A9 01     LDA #$01              
  $9792: 85 4E     STA $4E               
  $9794: D0 04     BNE L_979A            
L_9796:
  $9796: A9 00     LDA #$00              
  $9798: 85 4E     STA $4E               
L_979A:
  $979A: A9 00     LDA #$00              
  $979C: 18        CLC                   
  $979D: 69 18     ADC #$18              
  $979F: 8D EB 8C  STA D_8CEB            
  $97A2: 90 02     BCC L_97A6            
  $97A4: E6 4E     INC $4E               
L_97A6:
  $97A6: A5 4E     LDA $4E               
  $97A8: F0 0A     BEQ L_97B4            
  $97AA: AD E4 8C  LDA D_8CE4            
  $97AD: 09 02     ORA #$02              
  $97AF: 8D E4 8C  STA D_8CE4            
  $97B2: D0 08     BNE L_97BC            
L_97B4:
  $97B4: AD E4 8C  LDA D_8CE4            
  $97B7: 29 FD     AND #$FD              
  $97B9: 8D E4 8C  STA D_8CE4            
L_97BC:
  $97BC: A5 20     LDA $20               
  $97BE: 38        SEC                   
  $97BF: F9 94 EB  SBC $EB94,Y           
  $97C2: 10 02     BPL L_97C6            
  $97C4: A9 00     LDA #$00              
L_97C6:
  $97C6: D9 A9 EB  CMP $EBA9,Y           
  $97C9: B0 05     BCS L_97D0            
  $97CB: B9 A9 EB  LDA $EBA9,Y           
  $97CE: D0 06     BNE L_97D6            
L_97D0:
  $97D0: C9 50     CMP #$50               ; 'P'
  $97D2: 90 02     BCC L_97D6            
  $97D4: A9 4F     LDA #$4F               ; 'O'
L_97D6:
  $97D6: 18        CLC                   
  $97D7: 69 32     ADC #$32               ; '2'
  $97D9: 8D F3 8C  STA D_8CF3            
  $97DC: A5 99     LDA $99               
  $97DE: 09 02     ORA #$02              
  $97E0: 85 99     STA $99               
  $97E2: 60        RTS                   
RENDER_SINGLE_3D_OBJECT:
  $97E3: A9 01     LDA #$01              
  $97E5: 85 41     STA $41               
  $97E7: A2 04     LDX #$04              
  $97E9: 20 82 96  JSR LOAD_TILE_GRID_ORIGIN
  $97EC: A9 00     LDA #$00              
  $97EE: 85 AB     STA $AB               
  $97F0: 85 48     STA $48               
  $97F2: 85 59     STA $59               
  $97F4: 85 96     STA $96               
  $97F6: 85 86     STA $86               
  $97F8: A9 FF     LDA #$FF              
  $97FA: 85 EB     STA $EB               
  $97FC: 4C 7D A0  JMP RENDER_TILE_PLACEMENTS
D_97FF:
  $97FF:  .byte $13, $14, $15, $16, $17                ; |.....|
D_9804:
  $9804:  .byte $00                                    ; |.|
D_9805:
  $9805:  .byte $00                                    ; |.|
L_9806:
  $9806: 20 90 90  JSR COMPUTE_HORIZON_LINE
  $9809: A9 01     LDA #$01              
  $980B: 8D FF 07  STA $07FF             
  $980E: AD 09 82  LDA PLAYER_Z_LO       
  $9811: 0A        ASL A                 
  $9812: AD 35 82  LDA PLAYER_Z_HI       
  $9815: 2A        ROL A                 
  $9816: AA        TAX                   
  $9817: BD B0 EB  LDA $EBB0,X           
  $981A: 85 50     STA $50               
  $981C: F0 13     BEQ L_9831            
  $981E: AA        TAX                   
  $981F: A0 00     LDY #$00              
  $9821: F0 0E     BEQ L_9831            
  $9823: 18        CLC                   
  $9824: BD 00 09  LDA LOG2_TABLE,X      
  $9827: 79 00 09  ADC LOG2_TABLE,Y      
  $982A: A8        TAY                   
  $982B: 90 04     BCC L_9831            
  $982D: B9 00 0B  LDA EXP2_TABLE_HI,Y   
  $9830: 2C        .byte $2C              ; BIT-skip next instruction
L_9831:
  $9831: A9 00     LDA #$00              
  $9833: 85 4E     STA $4E               
  $9835: A9 00     LDA #$00              
  $9837: 49 FF     EOR #$FF              
  $9839: 30 0B     BMI L_9846            
  $983B: 18        CLC                   
  $983C: A9 34     LDA #$34               ; '4'
  $983E: 65 4E     ADC $4E               
  $9840: 8D 6C A4  STA D_A46C            
  $9843: 4C 4E 98  JMP L_984E            
L_9846:
  $9846: 38        SEC                   
  $9847: A9 34     LDA #$34               ; '4'
  $9849: E5 4E     SBC $4E               
  $984B: 8D 6C A4  STA D_A46C            
L_984E:
  $984E: A0 00     LDY #$00              
  $9850: F0 12     BEQ L_9864            
  $9852: A6 50     LDX $50               
  $9854: F0 0E     BEQ L_9864            
  $9856: 18        CLC                   
  $9857: BD 00 09  LDA LOG2_TABLE,X      
  $985A: 79 00 09  ADC LOG2_TABLE,Y      
  $985D: A8        TAY                   
  $985E: 90 04     BCC L_9864            
  $9860: B9 00 0B  LDA EXP2_TABLE_HI,Y   
  $9863: 2C        .byte $2C              ; BIT-skip next instruction
L_9864:
  $9864: A9 00     LDA #$00              
  $9866: 85 4E     STA $4E               
  $9868: A9 00     LDA #$00              
  $986A: 49 FF     EOR #$FF              
  $986C: 30 0B     BMI L_9879            
  $986E: 18        CLC                   
  $986F: A9 50     LDA #$50               ; 'P'
  $9871: 65 4E     ADC $4E               
  $9873: 8D 5F A4  STA D_A45F            
  $9876: 4C 81 98  JMP L_9881            
L_9879:
  $9879: 38        SEC                   
  $987A: A9 50     LDA #$50               ; 'P'
  $987C: E5 4E     SBC $4E               
  $987E: 8D 5F A4  STA D_A45F            
L_9881:
  $9881: A0 02     LDY #$02              
  $9883: AD 56 8B  LDA D_8B56            
  $9886: 30 01     BMI L_9889            
  $9888: C8        INY                   
L_9889:
  $9889: A5 82     LDA $82               
  $988B: C9 F0     CMP #$F0              
  $988D: F0 04     BEQ L_9893            
  $988F: C9 00     CMP #$00              
  $9891: 30 03     BMI L_9896            
L_9893:
  $9893: 84 57     STY $57               
  $9895: C8        INY                   
L_9896:
  $9896: AD 42 5B  LDA $5B42             
  $9899: C9 F0     CMP #$F0              
  $989B: F0 09     BEQ L_98A6            
  $989D: C9 00     CMP #$00              
  $989F: 10 05     BPL L_98A6            
  $98A1: AD 41 5B  LDA $5B41             
  $98A4: F0 0E     BEQ L_98B4            
L_98A6:
  $98A6: B9 E4 77  LDA $77E4,Y           
  $98A9: 85 79     STA $79               
  $98AB: B9 EE 77  LDA $77EE,Y           
  $98AE: 85 EA     STA $EA               
  $98B0: 84 77     STY $77               
  $98B2: C8        INY                   
  $98B3: C8        INY                   
L_98B4:
  $98B4: A5 A2     LDA $A2               
  $98B6: C9 F0     CMP #$F0              
  $98B8: F0 04     BEQ L_98BE            
  $98BA: C9 00     CMP #$00              
  $98BC: 30 58     BMI L_9916            
L_98BE:
  $98BE: A5 A3     LDA $A3               
  $98C0: C9 04     CMP #$04              
  $98C2: B0 06     BCS L_98CA            
  $98C4: A5 7B     LDA $7B               
  $98C6: C9 1D     CMP #$1D              
  $98C8: B0 2D     BCS L_98F7            
L_98CA:
  $98CA: B9 E4 77  LDA $77E4,Y           
  $98CD: 85 7C     STA $7C               
  $98CF: B9 E9 77  LDA $77E9,Y           
  $98D2: 85 BF     STA $BF               
  $98D4: B9 EE 77  LDA $77EE,Y           
  $98D7: 85 C0     STA $C0               
  $98D9: 84 7A     STY $7A               
  $98DB: C8        INY                   
  $98DC: C8        INY                   
  $98DD: A9 21     LDA #$21               ; '!'
  $98DF: 8D 6D 89  STA D_896D            
  $98E2: A9 69     LDA #$69               ; 'i'
  $98E4: 8D 79 89  STA $8979             
  $98E7: A9 E8     LDA #$E8              
  $98E9: A2 0C     LDX #$0C              
L_98EB:
  $98EB: 8D 7D 89  STA $897D             
  $98EE: 8D A1 89  STA $89A1             
  $98F1: 8E DC 89  STX D_89DC            
  $98F4: 4C 16 99  JMP L_9916            
L_98F7:
  $98F7: B9 96 E9  LDA $E996,Y           
  $98FA: 85 7C     STA $7C               
  $98FC: B9 EE 77  LDA $77EE,Y           
  $98FF: 85 BF     STA $BF               
  $9901: 85 C0     STA $C0               
  $9903: 84 7A     STY $7A               
  $9905: C8        INY                   
  $9906: A9 2F     LDA #$2F               ; '/'
  $9908: 8D 6D 89  STA D_896D            
  $990B: A9 24     LDA #$24               ; '$'
  $990D: 8D 79 89  STA $8979             
  $9910: A9 EA     LDA #$EA              
  $9912: A2 06     LDX #$06              
  $9914: D0 D5     BNE L_98EB            
L_9916:
  $9916: A9 00     LDA #$00              
  $9918: 8D 5A 8C  STA D_8C5A            
  $991B: A5 A1     LDA $A1               
  $991D: 8D 25 9A  STA D_9A25            
  $9920: 8D 39 99  STA D_9939            
  $9923: A5 9F     LDA $9F               
  $9925: F0 51     BEQ L_9978            
  $9927: 0A        ASL A                 
  $9928: 0A        ASL A                 
  $9929: 0A        ASL A                 
  $992A: 85 4E     STA $4E               
  $992C: 8D 56 99  STA D_9956            
  $992F: 8C 6B 8C  STY D_8C6B            
  $9932: A2 04     LDX #$04              
L_9934:
  $9934: 06 4E     ASL $4E               
  $9936: 90 1A     BCC L_9952            
  $9938: E0 00     CPX #$00              
  $993A: F0 16     BEQ L_9952            
  $993C: BD 8C 01  LDA $018C,X           
  $993F: 29 01     AND #$01              
  $9941: D0 0F     BNE L_9952            
  $9943: BD F0 03  LDA $03F0,X           
  $9946: C9 02     CMP #$02              
  $9948: 90 08     BCC L_9952            
  $994A: EE 5A 8C  INC D_8C5A            
  $994D: 98        TYA                   
  $994E: 9D AC 01  STA $01AC,X           
  $9951: C8        INY                   
L_9952:
  $9952: CA        DEX                   
  $9953: 10 DF     BPL L_9934            
  $9955: A9 00     LDA #$00              
  $9957: 85 4E     STA $4E               
  $9959: A2 04     LDX #$04              
L_995B:
  $995B: 06 4E     ASL $4E               
  $995D: 90 16     BCC L_9975            
  $995F: BD 8C 01  LDA $018C,X           
  $9962: 29 01     AND #$01              
  $9964: F0 0F     BEQ L_9975            
  $9966: BD F0 03  LDA $03F0,X           
  $9969: C9 02     CMP #$02              
  $996B: 90 08     BCC L_9975            
  $996D: EE 5A 8C  INC D_8C5A            
  $9970: 98        TYA                   
  $9971: 9D AC 01  STA $01AC,X           
  $9974: C8        INY                   
L_9975:
  $9975: CA        DEX                   
  $9976: 10 E3     BPL L_995B            
L_9978:
  $9978: C0 09     CPY #$09              
  $997A: 90 02     BCC L_997E            
  $997C: A0 08     LDY #$08              
L_997E:
  $997E: B9 20 8D  LDA D_8D20,Y          
  $9981: 8D BF 8B  STA D_8BBF            
  $9984: A2 08     LDX #$08              
  $9986: 86 56     STX $56               
  $9988: A6 96     LDX $96               
  $998A: BD F5 06  LDA $06F5,X           
  $998D: 8D 29 96  STA D_9629            
  $9990: BD F2 06  LDA $06F2,X           
  $9993: 8D 31 96  STA D_9631            
  $9996: BD 3A 5B  LDA $5B3A,X           
  $9999: 8D A6 96  STA D_96A6            
  $999C: BD EF 06  LDA $06EF,X           
  $999F: 8D 82 A0  STA D_A082            
  $99A2: 8D 3E 96  STA D_963E            
  $99A5: A9 00     LDA #$00              
  $99A7: 85 9A     STA $9A               
  $99A9: A9 FF     LDA #$FF              
  $99AB: 85 C8     STA $C8               
  $99AD: A9 B5     LDA #$B5              
  $99AF: 8D 4B 96  STA D_964B            
  $99B2: A9 1A     LDA #$1A              
  $99B4: 8D 4C 96  STA D_964C            
  $99B7: A9 49     LDA #$49               ; 'I'
  $99B9: 8D 55 96  STA D_9655            
  $99BC: A9 1A     LDA #$1A              
  $99BE: 8D 56 96  STA D_9656            
  $99C1: A9 6D     LDA #$6D               ; 'm'
  $99C3: 8D 5A 96  STA D_965A            
  $99C6: A9 1A     LDA #$1A              
  $99C8: 8D 5B 96  STA D_965B            
  $99CB: 20 F3 95  JSR RENDER_WORLD_TILES_PASS
  $99CE: A9 08     LDA #$08              
  $99D0: 85 56     STA $56               
  $99D2: A9 01     LDA #$01              
  $99D4: 85 9A     STA $9A               
  $99D6: A9 91     LDA #$91              
  $99D8: 8D 4B 96  STA D_964B            
  $99DB: A9 1A     LDA #$1A              
  $99DD: 8D 4C 96  STA D_964C            
  $99E0: A9 01     LDA #$01              
  $99E2: 8D 55 96  STA D_9655            
  $99E5: A9 1A     LDA #$1A              
  $99E7: 8D 56 96  STA D_9656            
  $99EA: A9 25     LDA #$25               ; '%'
  $99EC: 8D 5A 96  STA D_965A            
  $99EF: A9 1A     LDA #$1A              
  $99F1: 8D 5B 96  STA D_965B            
  $99F4: 20 F3 95  JSR RENDER_WORLD_TILES_PASS
  $99F7: A9 FF     LDA #$FF              
  $99F9: 85 81     STA $81               
  $99FB: A5 9F     LDA $9F               
  $99FD: D0 03     BNE L_9A02            
  $99FF: 4C C0 9A  JMP L_9AC0            
L_9A02:
  $9A02: 0A        ASL A                 
  $9A03: 0A        ASL A                 
  $9A04: 0A        ASL A                 
  $9A05: 0A        ASL A                 
  $9A06: 85 1B     STA $1B               
  $9A08: A9 24     LDA #$24               ; '$'
  $9A0A: 8D AD A1  STA $A1AD             
  $9A0D: A9 01     LDA #$01              
  $9A0F: 8D 82 A0  STA D_A082            
  $9A12: A9 03     LDA #$03              
  $9A14: 85 68     STA $68               
  $9A16: A9 60     LDA #$60               ; '`'
  $9A18: 8D D9 A2  STA $A2D9             
L_9A1B:
  $9A1B: 06 1B     ASL $1B               
  $9A1D: B0 03     BCS L_9A22            
  $9A1F: 4C AF 9A  JMP L_9AAF            
L_9A22:
  $9A22: A6 68     LDX $68               
  $9A24: E0 00     CPX #$00              
  $9A26: D0 03     BNE L_9A2B            
  $9A28: 4C AF 9A  JMP L_9AAF            
L_9A2B:
  $9A2B: BD 3F 57  LDA $573F,X           
  $9A2E: 85 30     STA $30               
  $9A30: BD 43 57  LDA $5743,X           
  $9A33: 85 31     STA $31               
  $9A35: 20 E3 97  JSR RENDER_SINGLE_3D_OBJECT
  $9A38: A4 68     LDY $68               
  $9A3A: A5 86     LDA $86               
  $9A3C: 30 11     BMI L_9A4F            
  $9A3E: BE AC 01  LDX $01AC,Y           
  $9A41: E0 08     CPX #$08              
  $9A43: B0 6A     BCS L_9AAF            
  $9A45: BD F7 04  LDA $04F7,X           
  $9A48: 25 99     AND $99               
  $9A4A: 85 99     STA $99               
  $9A4C: 4C AF 9A  JMP L_9AAF            
L_9A4F:
  $9A4F: BE AC 01  LDX $01AC,Y           
  $9A52: E0 08     CPX #$08              
  $9A54: B0 59     BCS L_9AAF            
  $9A56: B9 90 01  LDA $0190,Y           
  $9A59: E6 81     INC $81               
  $9A5B: A4 81     LDY $81               
  $9A5D: 99 3B 85  STA D_853B,Y          
  $9A60: 8A        TXA                   
  $9A61: 99 40 85  STA D_8540,Y          
  $9A64: A5 09     LDA $09               
  $9A66: C9 64     CMP #$64               ; 'd'
  $9A68: 90 02     BCC L_9A6C            
  $9A6A: A9 63     LDA #$63               ; 'c'
L_9A6C:
  $9A6C: 18        CLC                   
  $9A6D: 69 1F     ADC #$1F              
  $9A6F: 9D F2 8C  STA D_8CF2,X          
  $9A72: A5 07     LDA $07               
  $9A74: 0A        ASL A                 
  $9A75: 9D EA 8C  STA D_8CEA,X          
  $9A78: 90 03     BCC L_9A7D            
  $9A7A: A9 01     LDA #$01              
  $9A7C: 2C        .byte $2C              ; BIT-skip next instruction
L_9A7D:
  $9A7D: A9 00     LDA #$00              
  $9A7F: 85 4E     STA $4E               
  $9A81: 18        CLC                   
  $9A82: BD EA 8C  LDA D_8CEA,X          
  $9A85: 69 0C     ADC #$0C              
  $9A87: 9D EA 8C  STA D_8CEA,X          
  $9A8A: 90 02     BCC L_9A8E            
  $9A8C: E6 4E     INC $4E               
L_9A8E:
  $9A8E: A5 4E     LDA $4E               
  $9A90: 4A        LSR A                 
  $9A91: BD 96 E9  LDA $E996,X           
  $9A94: 90 05     BCC L_9A9B            
  $9A96: 0D E4 8C  ORA D_8CE4            
  $9A99: D0 05     BNE L_9AA0            
L_9A9B:
  $9A9B: 49 FF     EOR #$FF              
  $9A9D: 2D E4 8C  AND D_8CE4            
L_9AA0:
  $9AA0: 8D E4 8C  STA D_8CE4            
  $9AA3: BD 96 E9  LDA $E996,X           
  $9AA6: 05 99     ORA $99               
  $9AA8: 85 99     STA $99               
  $9AAA: A9 07     LDA #$07              
  $9AAC: 9D FA 8C  STA D_8CFA,X          
L_9AAF:
  $9AAF: C6 68     DEC $68               
  $9AB1: 30 03     BMI L_9AB6            
  $9AB3: 4C 1B 9A  JMP L_9A1B            
L_9AB6:
  $9AB6: A9 A9     LDA #$A9              
  $9AB8: 8D D9 A2  STA $A2D9             
  $9ABB: A9 B0     LDA #$B0              
  $9ABD: 8D AD A1  STA $A1AD             
L_9AC0:
  $9AC0: A5 7D     LDA $7D               
  $9AC2: 10 03     BPL L_9AC7            
  $9AC4: 4C 12 9B  JMP L_9B12            
L_9AC7:
  $9AC7: A0 01     LDY #$01              
  $9AC9: 8C 82 A0  STY D_A082            
  $9ACC: 88        DEY                   
  $9ACD: 84 68     STY $68               
  $9ACF: A9 24     LDA #$24               ; '$'
  $9AD1: 8D AD A1  STA $A1AD             
L_9AD4:
  $9AD4: A6 68     LDX $68               
  $9AD6: BD 65 EB  LDA $EB65,X           
  $9AD9: 85 30     STA $30               
  $9ADB: BD 68 EB  LDA $EB68,X           
  $9ADE: 85 31     STA $31               
  $9AE0: 20 E3 97  JSR RENDER_SINGLE_3D_OBJECT
  $9AE3: A6 68     LDX $68               
  $9AE5: AD 7C EA  LDA $EA7C             
  $9AE8: 9D 6C EB  STA $EB6C,X           
  $9AEB: AD A1 EA  LDA $EAA1             
  $9AEE: 9D 70 EB  STA $EB70,X           
  $9AF1: AD C6 EA  LDA $EAC6             
  $9AF4: 9D 74 EB  STA $EB74,X           
  $9AF7: AD EB EA  LDA $EAEB             
  $9AFA: 9D 78 EB  STA $EB78,X           
  $9AFD: A5 86     LDA $86               
  $9AFF: 9D 7C EB  STA $EB7C,X           
  $9B02: A5 7D     LDA $7D               
  $9B04: C5 68     CMP $68               
  $9B06: F0 05     BEQ L_9B0D            
  $9B08: E6 68     INC $68               
  $9B0A: 4C D4 9A  JMP L_9AD4            
L_9B0D:
  $9B0D: A9 B0     LDA #$B0              
  $9B0F: 8D AD A1  STA $A1AD             
L_9B12:
  $9B12: A5 A2     LDA $A2               
  $9B14: C9 F0     CMP #$F0              
  $9B16: F0 07     BEQ L_9B1F            
  $9B18: C9 00     CMP #$00              
  $9B1A: 10 03     BPL L_9B1F            
L_9B1C:
  $9B1C: 4C AD 9B  JMP L_9BAD            
L_9B1F:
  $9B1F: A5 A3     LDA $A3               
  $9B21: C9 04     CMP #$04              
  $9B23: B0 3C     BCS L_9B61            
  $9B25: A6 7D     LDX $7D               
  $9B27: 30 0A     BMI L_9B33            
L_9B29:
  $9B29: BD 62 EB  LDA $EB62,X           
  $9B2C: C5 A3     CMP $A3               
  $9B2E: F0 EC     BEQ L_9B1C            
  $9B30: CA        DEX                   
  $9B31: 10 F6     BPL L_9B29            
L_9B33:
  $9B33: A4 A3     LDY $A3               
  $9B35: 20 02 97  JSR PROJECT_ENTITY_TO_SCREEN
  $9B38: AD A1 EA  LDA $EAA1             
  $9B3B: D0 1C     BNE L_9B59            
  $9B3D: AD 7C EA  LDA $EA7C             
  $9B40: 8D 6B EB  STA $EB6B             
  $9B43: C9 A0     CMP #$A0              
  $9B45: B0 12     BCS L_9B59            
  $9B47: AD EB EA  LDA $EAEB             
  $9B4A: D0 0D     BNE L_9B59            
  $9B4C: AD C6 EA  LDA $EAC6             
  $9B4F: 8D 73 EB  STA $EB73             
  $9B52: C9 5B     CMP #$5B               ; '['
  $9B54: B0 03     BCS L_9B59            
  $9B56: A9 01     LDA #$01              
  $9B58: 2C        .byte $2C              ; BIT-skip next instruction
L_9B59:
  $9B59: A9 00     LDA #$00              
  $9B5B: 8D 7B EB  STA $EB7B             
  $9B5E: 4C AD 9B  JMP L_9BAD            
L_9B61:
  $9B61: 38        SEC                   
  $9B62: A5 A3     LDA $A3               
  $9B64: E9 04     SBC #$04              
  $9B66: A8        TAY                   
  $9B67: A6 C8     LDX $C8               
  $9B69: 30 3D     BMI L_9BA8            
L_9B6B:
  $9B6B: B9 15 83  LDA TARGET_TILE_PTR_LO,Y
  $9B6E: DD 08 0E  CMP $0E08,X           
  $9B71: D0 32     BNE L_9BA5            
  $9B73: B9 3D 83  LDA TARGET_TILE_PTR_HI,Y
  $9B76: DD 1C 0E  CMP $0E1C,X           
  $9B79: D0 2A     BNE L_9BA5            
  $9B7B: B9 65 83  LDA TARGET_MASK_BIT_IDX,Y
  $9B7E: DD 30 0E  CMP $0E30,X           
  $9B81: D0 22     BNE L_9BA5            
  $9B83: BD 58 0E  LDA $0E58,X           
  $9B86: D0 20     BNE L_9BA8            
  $9B88: BD 44 0E  LDA $0E44,X           
  $9B8B: C9 A0     CMP #$A0              
  $9B8D: B0 19     BCS L_9BA8            
  $9B8F: 8D 6B EB  STA $EB6B             
  $9B92: BD 80 0E  LDA $0E80,X           
  $9B95: D0 11     BNE L_9BA8            
  $9B97: BD 6C 0E  LDA $0E6C,X           
  $9B9A: C9 5B     CMP #$5B               ; '['
  $9B9C: B0 0A     BCS L_9BA8            
  $9B9E: 8D 73 EB  STA $EB73             
  $9BA1: A9 01     LDA #$01              
  $9BA3: D0 05     BNE L_9BAA            
L_9BA5:
  $9BA5: CA        DEX                   
  $9BA6: 10 C3     BPL L_9B6B            
L_9BA8:
  $9BA8: A9 00     LDA #$00              
L_9BAA:
  $9BAA: 8D 7B EB  STA $EB7B             
L_9BAD:
  $9BAD: A5 88     LDA TARGET_MODE_STATE 
  $9BAF: C9 05     CMP #$05              
  $9BB1: B0 06     BCS L_9BB9            
  $9BB3: 20 69 A0  JSR CLEAR_HUD_TARGET_MARKERS
  $9BB6: 4C E6 9C  JMP L_9CE6            
L_9BB9:
  $9BB9: A9 00     LDA #$00              
  $9BBB: 85 4E     STA $4E               
  $9BBD: A5 C8     LDA $C8               
  $9BBF: 85 50     STA $50               
  $9BC1: E6 50     INC $50               
  $9BC3: A5 CE     LDA $CE               
  $9BC5: 10 07     BPL L_9BCE            
L_9BC7:
  $9BC7: A9 00     LDA #$00              
  $9BC9: 85 3D     STA $3D               
  $9BCB: 4C 7B 9C  JMP L_9C7B            
L_9BCE:
  $9BCE: A5 A4     LDA $A4               
  $9BD0: 10 03     BPL L_9BD5            
  $9BD2: 4C 7B 9C  JMP L_9C7B            
L_9BD5:
  $9BD5: A5 C8     LDA $C8               
  $9BD7: 85 3D     STA $3D               
L_9BD9:
  $9BD9: A6 3D     LDX $3D               
  $9BDB: A5 C9     LDA $C9               
  $9BDD: DD 08 0E  CMP $0E08,X           
  $9BE0: D0 0E     BNE L_9BF0            
  $9BE2: A5 78     LDA $78               
  $9BE4: DD 1C 0E  CMP $0E1C,X           
  $9BE7: D0 07     BNE L_9BF0            
  $9BE9: A5 CE     LDA $CE               
  $9BEB: DD 30 0E  CMP $0E30,X           
  $9BEE: F0 10     BEQ L_9C00            
L_9BF0:
  $9BF0: C6 3D     DEC $3D               
  $9BF2: 10 E5     BPL L_9BD9            
  $9BF4: 30 D1     BMI L_9BC7            
L_9BF6:
  $9BF6: A4 89     LDY FIRE_TRIGGER      
  $9BF8: F0 2E     BEQ L_9C28            
  $9BFA: 88        DEY                   
  $9BFB: 84 89     STY FIRE_TRIGGER      
  $9BFD: 4C 7B 9C  JMP L_9C7B            
L_9C00:
  $9C00: BD 58 0E  LDA $0E58,X           
  $9C03: F0 03     BEQ L_9C08            
  $9C05: 4C 77 9C  JMP L_9C77            
L_9C08:
  $9C08: BD 44 0E  LDA $0E44,X           
  $9C0B: C9 19     CMP #$19              
  $9C0D: B0 03     BCS L_9C12            
  $9C0F: 4C 77 9C  JMP L_9C77            
L_9C12:
  $9C12: C9 89     CMP #$89              
  $9C14: B0 61     BCS L_9C77            
  $9C16: BD 80 0E  LDA $0E80,X           
  $9C19: D0 5C     BNE L_9C77            
  $9C1B: BD 6C 0E  LDA $0E6C,X           
  $9C1E: C9 0B     CMP #$0B              
  $9C20: 90 55     BCC L_9C77            
  $9C22: C9 65     CMP #$65               ; 'e'
  $9C24: B0 51     BCS L_9C77            
  $9C26: 90 CE     BCC L_9BF6            
L_9C28:
  $9C28: 86 A4     STX $A4               
  $9C2A: A5 CE     LDA $CE               
  $9C2C: CD 68 A0  CMP D_A068            
  $9C2F: F0 02     BEQ L_9C33            
  $9C31: D0 0C     BNE L_9C3F            
L_9C33:
  $9C33: A5 C9     LDA $C9               
  $9C35: CD 66 A0  CMP D_A066            
  $9C38: D0 05     BNE L_9C3F            
  $9C3A: A5 78     LDA $78               
  $9C3C: CD 67 A0  CMP D_A067            
L_9C3F:
  $9C3F: A5 CE     LDA $CE               
  $9C41: 8D 68 A0  STA D_A068            
  $9C44: A5 C9     LDA $C9               
  $9C46: 8D 66 A0  STA D_A066            
  $9C49: A5 78     LDA $78               
  $9C4B: 8D 67 A0  STA D_A067            
  $9C4E: BD 94 0E  LDA $0E94,X           
  $9C51: 85 4E     STA $4E               
  $9C53: BD A8 0E  LDA $0EA8,X           
  $9C56: 85 50     STA $50               
  $9C58: BD 44 0E  LDA $0E44,X           
  $9C5B: 85 1E     STA $1E               
  $9C5D: BD 6C 0E  LDA $0E6C,X           
  $9C60: 85 20     STA $20               
  $9C62: 20 20 C4  JSR HUD_PRINT_TARGET_RANGE
  $9C65: A4 88     LDY TARGET_MODE_STATE 
  $9C67: 20 74 97  JSR CLAMP_HUD_TARGET_BOX_X
  $9C6A: AD EC 83  LDA ACTIVE_WEAPON     
  $9C6D: C9 FF     CMP #$FF              
  $9C6F: F0 03     BEQ L_9C74            
  $9C71: 4C E6 9C  JMP L_9CE6            
L_9C74:
  $9C74: 4C D8 9E  JMP L_9ED8            
L_9C77:
  $9C77: A9 01     LDA #$01              
  $9C79: 85 4E     STA $4E               
L_9C7B:
  $9C7B: A5 C8     LDA $C8               
  $9C7D: 10 14     BPL L_9C93            
L_9C7F:
  $9C7F: 20 69 A0  JSR CLEAR_HUD_TARGET_MARKERS
  $9C82: A9 06     LDA #$06              
  $9C84: 85 C7     STA $C7               
  $9C86: AD EC 83  LDA ACTIVE_WEAPON     
  $9C89: C9 FF     CMP #$FF              
  $9C8B: F0 03     BEQ L_9C90            
  $9C8D: 4C E6 9C  JMP L_9CE6            
L_9C90:
  $9C90: 4C FA 9D  JMP L_9DFA            
L_9C93:
  $9C93: D0 1F     BNE L_9CB4            
  $9C95: A5 4E     LDA $4E               
  $9C97: D0 E6     BNE L_9C7F            
  $9C99: AD 08 0E  LDA $0E08             
  $9C9C: 85 C9     STA $C9               
  $9C9E: AD 1C 0E  LDA $0E1C             
  $9CA1: 85 78     STA $78               
  $9CA3: AD 30 0E  LDA $0E30             
  $9CA6: 85 CE     STA $CE               
  $9CA8: A9 00     LDA #$00              
  $9CAA: AA        TAX                   
  $9CAB: 85 4E     STA $4E               
  $9CAD: 85 3D     STA $3D               
  $9CAF: 85 A4     STA $A4               
  $9CB1: 4C 00 9C  JMP L_9C00            
L_9CB4:
  $9CB4: C6 3D     DEC $3D               
  $9CB6: 10 04     BPL L_9CBC            
  $9CB8: A6 C8     LDX $C8               
  $9CBA: 86 3D     STX $3D               
L_9CBC:
  $9CBC: A6 3D     LDX $3D               
  $9CBE: C6 50     DEC $50               
  $9CC0: 10 08     BPL L_9CCA            
  $9CC2: A5 4E     LDA $4E               
  $9CC4: D0 B9     BNE L_9C7F            
  $9CC6: A9 FF     LDA #$FF              
  $9CC8: 85 C7     STA $C7               
L_9CCA:
  $9CCA: BD 08 0E  LDA $0E08,X           
  $9CCD: 85 C9     STA $C9               
  $9CCF: BD 1C 0E  LDA $0E1C,X           
  $9CD2: 85 78     STA $78               
  $9CD4: BD 30 0E  LDA $0E30,X           
  $9CD7: 85 CE     STA $CE               
  $9CD9: 86 A4     STX $A4               
  $9CDB: A9 06     LDA #$06              
  $9CDD: 85 C7     STA $C7               
  $9CDF: A9 00     LDA #$00              
  $9CE1: 85 4E     STA $4E               
  $9CE3: 4C 00 9C  JMP L_9C00            
L_9CE6:
  $9CE6: AD EC 83  LDA ACTIVE_WEAPON     
  $9CE9: C9 FF     CMP #$FF              
  $9CEB: D0 03     BNE L_9CF0            
  $9CED: 4C E1 9D  JMP L_9DE1            
L_9CF0:
  $9CF0: 29 E3     AND #$E3              
  $9CF2: CD 7B 5B  CMP $5B7B             
  $9CF5: D0 03     BNE L_9CFA            
  $9CF7: 4C 76 9D  JMP L_9D76            
L_9CFA:
  $9CFA: 8D 7B 5B  STA $5B7B             
  $9CFD: 29 E0     AND #$E0              
  $9CFF: 85 17     STA $17               
  $9D01: 20 70 9E  JSR RESET_WEAPON_LOCK 
  $9D04: AC 04 98  LDY D_9804            
  $9D07: BE FF 97  LDX D_97FF,Y          
  $9D0A: 20 85 C4  JSR SET_COCKPIT_LAMP_OFF
  $9D0D: A5 17     LDA $17               
  $9D0F: F0 09     BEQ L_9D1A            
  $9D11: AD EC 83  LDA ACTIVE_WEAPON     
  $9D14: 29 03     AND #$03              
  $9D16: A8        TAY                   
  $9D17: C8        INY                   
  $9D18: D0 02     BNE L_9D1C            
L_9D1A:
  $9D1A: A0 00     LDY #$00              
L_9D1C:
  $9D1C: 8C 04 98  STY D_9804            
  $9D1F: BE FF 97  LDX D_97FF,Y          
  $9D22: 20 82 C4  JSR SET_COCKPIT_LAMP_ON
  $9D25: AD E6 83  LDA $83E6             
  $9D28: 29 08     AND #$08              
  $9D2A: D0 05     BNE L_9D31            
  $9D2C: A9 01     LDA #$01              
  $9D2E: 8D ED 83  STA HUD_REDRAW_FLAG   
L_9D31:
  $9D31: A5 17     LDA $17               
  $9D33: F0 24     BEQ L_9D59            
  $9D35: AD F0 83  LDA BAY_DOOR_STATE    
  $9D38: D0 0A     BNE L_9D44            
  $9D3A: A9 06     LDA #$06              
  $9D3C: 8D F0 83  STA BAY_DOOR_STATE    
  $9D3F: A9 07     LDA #$07              
  $9D41: 8D 0D F2  STA $F20D             
L_9D44:
  $9D44: AD EC 83  LDA ACTIVE_WEAPON     
  $9D47: 30 0A     BMI L_9D53            
  $9D49: 29 20     AND #$20               ; ' '
  $9D4B: F0 03     BEQ L_9D50            
  $9D4D: 4C D2 9F  JMP L_9FD2            
L_9D50:
  $9D50: 4C F7 9F  JMP L_9FF7            
L_9D53:
  $9D53: A9 01     LDA #$01              
  $9D55: 85 88     STA TARGET_MODE_STATE 
  $9D57: D0 03     BNE L_9D5C            
L_9D59:
  $9D59: 20 5F FD  JSR RESET_TARGET_MODE_PHASE
L_9D5C:
  $9D5C: AE 05 98  LDX D_9805            
  $9D5F: F0 03     BEQ L_9D64            
  $9D61: 20 85 C4  JSR SET_COCKPIT_LAMP_OFF
L_9D64:
  $9D64: A5 17     LDA $17               
  $9D66: F0 03     BEQ L_9D6B            
  $9D68: A2 07     LDX #$07              
  $9D6A: 2C        .byte $2C              ; BIT-skip next instruction
L_9D6B:
  $9D6B: A2 05     LDX #$05              
  $9D6D: 8E 05 98  STX D_9805            
  $9D70: 20 82 C4  JSR SET_COCKPIT_LAMP_ON
  $9D73: AD EC 83  LDA ACTIVE_WEAPON     
L_9D76:
  $9D76: 29 E0     AND #$E0              
  $9D78: 85 17     STA $17               
  $9D7A: C9 40     CMP #$40               ; '@'
  $9D7C: D0 03     BNE L_9D81            
  $9D7E: 4C 07 A0  JMP L_A007            
L_9D81:
  $9D81: C9 20     CMP #$20               ; ' '
  $9D83: D0 03     BNE L_9D88            
  $9D85: 4C F4 9F  JMP L_9FF4            
L_9D88:
  $9D88: A5 17     LDA $17               
  $9D8A: F0 55     BEQ L_9DE1            
  $9D8C: AD 0D F2  LDA $F20D             
  $9D8F: 30 05     BMI L_9D96            
  $9D91: CE 0D F2  DEC $F20D             
  $9D94: 10 4B     BPL L_9DE1            
L_9D96:
  $9D96: A5 C7     LDA $C7               
  $9D98: 30 04     BMI L_9D9E            
  $9D9A: C6 C7     DEC $C7               
  $9D9C: 10 43     BPL L_9DE1            
L_9D9E:
  $9D9E: A6 87     LDX $87               
  $9DA0: E0 FF     CPX #$FF              
  $9DA2: F0 3D     BEQ L_9DE1            
  $9DA4: A5 88     LDA TARGET_MODE_STATE 
  $9DA6: F0 39     BEQ L_9DE1            
  $9DA8: AC 04 98  LDY D_9804            
  $9DAB: BD 1C C5  LDA D_C51C,X          
  $9DAE: D9 61 F0  CMP $F061,Y           
  $9DB1: BD 1F C5  LDA D_C51F,X          
  $9DB4: F9 66 F0  SBC $F066,Y           
  $9DB7: 90 0A     BCC L_9DC3            
  $9DB9: 20 70 9E  JSR RESET_WEAPON_LOCK 
  $9DBC: A9 01     LDA #$01              
  $9DBE: 85 88     STA TARGET_MODE_STATE 
  $9DC0: 4C E1 9D  JMP L_9DE1            
L_9DC3:
  $9DC3: A5 C7     LDA $C7               
  $9DC5: 10 1A     BPL L_9DE1            
  $9DC7: A9 02     LDA #$02              
  $9DC9: 85 88     STA TARGET_MODE_STATE 
  $9DCB: BD 1C C5  LDA D_C51C,X          
  $9DCE: D9 93 F1  CMP $F193,Y           
  $9DD1: BD 1F C5  LDA D_C51F,X          
  $9DD4: F9 97 F1  SBC $F197,Y           
  $9DD7: B0 08     BCS L_9DE1            
  $9DD9: AD BA F1  LDA $F1BA             
  $9DDC: 8D FF 07  STA $07FF             
  $9DDF: E6 7F     INC $7F               
L_9DE1:
  $9DE1: A5 88     LDA TARGET_MODE_STATE 
  $9DE3: C9 05     CMP #$05              
  $9DE5: 90 07     BCC L_9DEE            
  $9DE7: A5 A4     LDA $A4               
  $9DE9: 30 0F     BMI L_9DFA            
  $9DEB: 4C D8 9E  JMP L_9ED8            
L_9DEE:
  $9DEE: A5 87     LDA $87               
  $9DF0: 10 14     BPL L_9E06            
  $9DF2: A5 88     LDA TARGET_MODE_STATE 
  $9DF4: F0 04     BEQ L_9DFA            
  $9DF6: A9 01     LDA #$01              
  $9DF8: 85 88     STA TARGET_MODE_STATE 
L_9DFA:
  $9DFA: A5 99     LDA $99               
  $9DFC: 29 FD     AND #$FD              
  $9DFE: 85 99     STA $99               
  $9E00: 20 70 9E  JSR RESET_WEAPON_LOCK 
  $9E03: 4C D8 9E  JMP L_9ED8            
L_9E06:
  $9E06: A5 88     LDA TARGET_MODE_STATE 
  $9E08: 30 F0     BMI L_9DFA            
  $9E0A: A4 89     LDY FIRE_TRIGGER      
  $9E0C: F0 06     BEQ L_9E14            
  $9E0E: 88        DEY                   
  $9E0F: 84 89     STY FIRE_TRIGGER      
  $9E11: 4C 79 9E  JMP L_9E79            
L_9E14:
  $9E14: A5 7D     LDA $7D               
  $9E16: 30 10     BMI L_9E28            
  $9E18: A2 00     LDX #$00              
L_9E1A:
  $9E1A: BD 62 EB  LDA $EB62,X           
  $9E1D: C5 87     CMP $87               
  $9E1F: F0 16     BEQ L_9E37            
  $9E21: E4 7D     CPX $7D               
  $9E23: F0 03     BEQ L_9E28            
  $9E25: E8        INX                   
  $9E26: D0 F2     BNE L_9E1A            
L_9E28:
  $9E28: A4 87     LDY $87               
  $9E2A: B9 22 C5  LDA D_C522,Y          
  $9E2D: F0 4A     BEQ L_9E79            
  $9E2F: 20 4B 97  JSR IS_ENTITY_IN_HUD_BOX
  $9E32: D0 6A     BNE L_9E9E            
  $9E34: 4C 79 9E  JMP L_9E79            
L_9E37:
  $9E37: BD 7C EB  LDA $EB7C,X           
  $9E3A: D0 03     BNE L_9E3F            
  $9E3C: 4C 79 9E  JMP L_9E79            
L_9E3F:
  $9E3F: 20 DC 96  JSR IS_TARGET_IN_HUD_BOX
  $9E42: 30 35     BMI L_9E79            
L_9E44:
  $9E44: BD 6C EB  LDA $EB6C,X           
  $9E47: 85 1E     STA $1E               
  $9E49: BD 74 EB  LDA $EB74,X           
  $9E4C: 85 20     STA $20               
L_9E4E:
  $9E4E: A4 88     LDY TARGET_MODE_STATE 
  $9E50: 20 74 97  JSR CLAMP_HUD_TARGET_BOX_X
  $9E53: A6 87     LDX $87               
  $9E55: BD 1C C5  LDA D_C51C,X          
  $9E58: 85 4E     STA $4E               
  $9E5A: BD 1F C5  LDA D_C51F,X          
  $9E5D: 85 50     STA $50               
  $9E5F: 20 20 C4  JSR HUD_PRINT_TARGET_RANGE
  $9E62: 4C D8 9E  JMP L_9ED8            
CLOSE_BAY_AND_RESET_LOCK:
  $9E65: A5 88     LDA TARGET_MODE_STATE 
  $9E67: F0 07     BEQ RESET_WEAPON_LOCK 
  $9E69: A9 01     LDA #$01              
  $9E6B: 85 88     STA TARGET_MODE_STATE 
  $9E6D: 8D FF 07  STA $07FF             
RESET_WEAPON_LOCK:
  $9E70: A9 06     LDA #$06              
  $9E72: 85 C7     STA $C7               
  $9E74: A9 00     LDA #$00              
  $9E76: 85 7F     STA $7F               
  $9E78: 60        RTS                   
L_9E79:
  $9E79: A9 FE     LDA #$FE              
  $9E7B: 85 69     STA $69               
  $9E7D: A4 87     LDY $87               
  $9E7F: 88        DEY                   
  $9E80: 10 04     BPL L_9E86            
  $9E82: E6 69     INC $69               
L_9E84:
  $9E84: A0 02     LDY #$02              
L_9E86:
  $9E86: B9 7F EB  LDA $EB7F,Y           
  $9E89: 30 39     BMI L_9EC4            
  $9E8B: B9 22 C5  LDA D_C522,Y          
  $9E8E: F0 1B     BEQ L_9EAB            
  $9E90: 20 4B 97  JSR IS_ENTITY_IN_HUD_BOX
  $9E93: F0 2F     BEQ L_9EC4            
  $9E95: C4 87     CPY $87               
  $9E97: F0 05     BEQ L_9E9E            
  $9E99: 20 65 9E  JSR CLOSE_BAY_AND_RESET_LOCK
  $9E9C: 84 87     STY $87               
L_9E9E:
  $9E9E: AD 7C EA  LDA $EA7C             
  $9EA1: 85 1E     STA $1E               
  $9EA3: AD C6 EA  LDA $EAC6             
  $9EA6: 85 20     STA $20               
  $9EA8: 4C 4E 9E  JMP L_9E4E            
L_9EAB:
  $9EAB: BE 82 EB  LDX $EB82,Y           
  $9EAE: BD 7C EB  LDA $EB7C,X           
  $9EB1: F0 11     BEQ L_9EC4            
  $9EB3: 20 DC 96  JSR IS_TARGET_IN_HUD_BOX
  $9EB6: 30 0C     BMI L_9EC4            
  $9EB8: C4 87     CPY $87               
  $9EBA: F0 05     BEQ L_9EC1            
  $9EBC: 20 65 9E  JSR CLOSE_BAY_AND_RESET_LOCK
  $9EBF: 84 87     STY $87               
L_9EC1:
  $9EC1: 4C 44 9E  JMP L_9E44            
L_9EC4:
  $9EC4: 88        DEY                   
  $9EC5: 10 BF     BPL L_9E86            
  $9EC7: E6 69     INC $69               
  $9EC9: D0 B9     BNE L_9E84            
  $9ECB: A5 99     LDA $99               
  $9ECD: 29 FD     AND #$FD              
  $9ECF: 85 99     STA $99               
  $9ED1: A9 FF     LDA #$FF              
  $9ED3: 85 87     STA $87               
  $9ED5: 20 65 9E  JSR CLOSE_BAY_AND_RESET_LOCK
L_9ED8:
  $9ED8: A9 FF     LDA #$FF              
  $9EDA: 8D 46 8B  STA D_8B46            
  $9EDD: AD EC 83  LDA ACTIVE_WEAPON     
  $9EE0: C9 FF     CMP #$FF              
  $9EE2: F0 04     BEQ L_9EE8            
  $9EE4: 29 20     AND #$20               ; ' '
  $9EE6: D0 03     BNE L_9EEB            
L_9EE8:
  $9EE8: 4C BB 9F  JMP L_9FBB            
L_9EEB:
  $9EEB: AC 04 98  LDY D_9804            
  $9EEE: B9 56 F0  LDA $F056,Y           
  $9EF1: 29 04     AND #$04              
  $9EF3: D0 F3     BNE L_9EE8            
  $9EF5: AD F7 83  LDA VIEW_FRONT_FLAG   
  $9EF8: F0 EE     BEQ L_9EE8            
  $9EFA: AD 35 82  LDA PLAYER_Z_HI       
  $9EFD: C9 02     CMP #$02              
  $9EFF: B0 E7     BCS L_9EE8            
  $9F01: AD 6D 82  LDA PLAYER_ROLL       
  $9F04: 30 06     BMI L_9F0C            
  $9F06: C9 41     CMP #$41               ; 'A'
  $9F08: B0 DE     BCS L_9EE8            
  $9F0A: 90 04     BCC L_9F10            
L_9F0C:
  $9F0C: C9 C0     CMP #$C0              
  $9F0E: 90 D8     BCC L_9EE8            
L_9F10:
  $9F10: A9 18     LDA #$18              
  $9F12: 8D AD A1  STA $A1AD             
  $9F15: A9 01     LDA #$01              
  $9F17: 8D 82 A0  STA D_A082            
  $9F1A: A9 60     LDA #$60               ; '`'
  $9F1C: 8D D9 A2  STA $A2D9             
  $9F1F: A9 72     LDA #$72               ; 'r'
  $9F21: 85 30     STA $30               
  $9F23: A9 5B     LDA #$5B               ; '['
  $9F25: 85 31     STA $31               
  $9F27: 20 E3 97  JSR RENDER_SINGLE_3D_OBJECT
  $9F2A: A5 86     LDA $86               
  $9F2C: 30 0D     BMI L_9F3B            
  $9F2E: 08        PHP                   
  $9F2F: A5 99     LDA $99               
  $9F31: 29 FB     AND #$FB              
  $9F33: 85 99     STA $99               
  $9F35: 28        PLP                   
  $9F36: D0 59     BNE L_9F91            
  $9F38: 4C BB 9F  JMP L_9FBB            
L_9F3B:
  $9F3B: A9 06     LDA #$06              
  $9F3D: 8D 46 8B  STA D_8B46            
  $9F40: A5 09     LDA $09               
  $9F42: C9 60     CMP #$60               ; '`'
  $9F44: 90 08     BCC L_9F4E            
  $9F46: A5 99     LDA $99               
  $9F48: 29 FB     AND #$FB              
  $9F4A: 85 99     STA $99               
  $9F4C: D0 43     BNE L_9F91            
L_9F4E:
  $9F4E: 18        CLC                   
  $9F4F: 69 26     ADC #$26               ; '&'
  $9F51: 8D F4 8C  STA D_8CF4            
  $9F54: A5 07     LDA $07               
  $9F56: 0A        ASL A                 
  $9F57: 8D EC 8C  STA D_8CEC            
  $9F5A: 90 03     BCC L_9F5F            
  $9F5C: A9 01     LDA #$01              
  $9F5E: 2C        .byte $2C              ; BIT-skip next instruction
L_9F5F:
  $9F5F: A9 00     LDA #$00              
  $9F61: 85 4E     STA $4E               
  $9F63: 18        CLC                   
  $9F64: AD EC 8C  LDA D_8CEC            
  $9F67: 69 0D     ADC #$0D              
  $9F69: 8D EC 8C  STA D_8CEC            
  $9F6C: 90 02     BCC L_9F70            
  $9F6E: E6 4E     INC $4E               
L_9F70:
  $9F70: A5 4E     LDA $4E               
  $9F72: 4A        LSR A                 
  $9F73: AD 98 E9  LDA $E998             
  $9F76: 90 05     BCC L_9F7D            
  $9F78: 0D E4 8C  ORA D_8CE4            
  $9F7B: D0 05     BNE L_9F82            
L_9F7D:
  $9F7D: 49 FF     EOR #$FF              
  $9F7F: 2D E4 8C  AND D_8CE4            
L_9F82:
  $9F82: 8D E4 8C  STA D_8CE4            
  $9F85: AD 98 E9  LDA $E998             
  $9F88: 05 99     ORA $99               
  $9F8A: 85 99     STA $99               
  $9F8C: A9 01     LDA #$01              
  $9F8E: 8D FC 8C  STA D_8CFC            
L_9F91:
  $9F91: AD 7C EA  LDA $EA7C             
  $9F94: 85 07     STA $07               
  $9F96: AD A1 EA  LDA $EAA1             
  $9F99: 85 08     STA $08               
  $9F9B: AD C6 EA  LDA $EAC6             
  $9F9E: 85 09     STA $09               
  $9FA0: AD EB EA  LDA $EAEB             
  $9FA3: 85 0A     STA $0A               
  $9FA5: A9 34     LDA #$34               ; '4'
  $9FA7: 85 0D     STA $0D               
  $9FA9: A9 50     LDA #$50               ; 'P'
  $9FAB: 85 0B     STA $0B               
  $9FAD: A9 00     LDA #$00              
  $9FAF: 85 0E     STA $0E               
  $9FB1: 85 0C     STA $0C               
  $9FB3: A9 00     LDA #$00              
  $9FB5: 20 D4 7F  JSR SET_DRAW_COLOR    
  $9FB8: 20 B7 35  JSR CLIP_AND_DRAW_LINE_2D
L_9FBB:
  $9FBB: A9 A9     LDA #$A9              
  $9FBD: 8D D9 A2  STA $A2D9             
  $9FC0: A9 B0     LDA #$B0              
  $9FC2: 8D AD A1  STA $A1AD             
  $9FC5: A5 7F     LDA $7F               
  $9FC7: C9 0B     CMP #$0B              
  $9FC9: 90 04     BCC L_9FCF            
  $9FCB: A9 0A     LDA #$0A              
  $9FCD: 85 7F     STA $7F               
L_9FCF:
  $9FCF: 4C C6 3B  JMP $3BC6             
L_9FD2:
  $9FD2: AE 05 98  LDX D_9805            
  $9FD5: F0 03     BEQ L_9FDA            
  $9FD7: 20 85 C4  JSR SET_COCKPIT_LAMP_OFF
L_9FDA:
  $9FDA: AC 04 98  LDY D_9804            
  $9FDD: B9 56 F0  LDA $F056,Y           
  $9FE0: 29 04     AND #$04              
  $9FE2: F0 08     BEQ L_9FEC            
  $9FE4: A9 00     LDA #$00              
  $9FE6: 8D 05 98  STA D_9805            
  $9FE9: 4C E1 9D  JMP L_9DE1            
L_9FEC:
  $9FEC: A2 06     LDX #$06              
  $9FEE: 8E 05 98  STX D_9805            
  $9FF1: 20 82 C4  JSR SET_COCKPIT_LAMP_ON
L_9FF4:
  $9FF4: 4C E1 9D  JMP L_9DE1            
L_9FF7:
  $9FF7: AE 05 98  LDX D_9805            
  $9FFA: F0 03     BEQ L_9FFF            
  $9FFC: 20 85 C4  JSR SET_COCKPIT_LAMP_OFF
L_9FFF:
  $9FFF: A2 07     LDX #$07              
  $A001: 8E 05 98  STX D_9805            
  $A004: 20 82 C4  JSR SET_COCKPIT_LAMP_ON
L_A007:
  $A007: A5 A4     LDA $A4               
  $A009: 10 03     BPL L_A00E            
  $A00B: 4C FA 9D  JMP L_9DFA            
L_A00E:
  $A00E: AD 0D F2  LDA $F20D             
  $A011: 30 08     BMI L_A01B            
  $A013: CE 0D F2  DEC $F20D             
  $A016: 30 03     BMI L_A01B            
  $A018: 4C D8 9E  JMP L_9ED8            
L_A01B:
  $A01B: A5 C7     LDA $C7               
  $A01D: 30 04     BMI L_A023            
  $A01F: C6 C7     DEC $C7               
  $A021: 10 1F     BPL L_A042            
L_A023:
  $A023: A6 A4     LDX $A4               
  $A025: 10 03     BPL L_A02A            
  $A027: 4C D8 9E  JMP L_9ED8            
L_A02A:
  $A02A: AD EC 83  LDA ACTIVE_WEAPON     
  $A02D: 29 03     AND #$03              
  $A02F: A8        TAY                   
  $A030: C8        INY                   
  $A031: BD 94 0E  LDA $0E94,X           
  $A034: D9 61 F0  CMP $F061,Y           
  $A037: BD A8 0E  LDA $0EA8,X           
  $A03A: F9 66 F0  SBC $F066,Y           
  $A03D: 90 0A     BCC L_A049            
  $A03F: 20 70 9E  JSR RESET_WEAPON_LOCK 
L_A042:
  $A042: A9 05     LDA #$05              
  $A044: 85 88     STA TARGET_MODE_STATE 
  $A046: 4C D8 9E  JMP L_9ED8            
L_A049:
  $A049: A9 06     LDA #$06              
  $A04B: 85 88     STA TARGET_MODE_STATE 
  $A04D: BD 94 0E  LDA $0E94,X           
  $A050: D9 93 F1  CMP $F193,Y           
  $A053: BD A8 0E  LDA $0EA8,X           
  $A056: F9 97 F1  SBC $F197,Y           
  $A059: B0 08     BCS L_A063            
  $A05B: AD BA F1  LDA $F1BA             
  $A05E: 8D FF 07  STA $07FF             
  $A061: E6 7F     INC $7F               
L_A063:
  $A063: 4C D8 9E  JMP L_9ED8            
D_A066:
  $A066:  .byte $FF                                    ; |.|
D_A067:
  $A067:  .byte $FF                                    ; |.|
D_A068:
  $A068:  .byte $FF                                    ; |.|
CLEAR_HUD_TARGET_MARKERS:
  $A069: A9 FF     LDA #$FF              
  $A06B: 85 CE     STA $CE               
  $A06D: 85 C9     STA $C9               
  $A06F: 85 78     STA $78               
  $A071: 85 A4     STA $A4               
  $A073: 8D 68 A0  STA D_A068            
  $A076: 8D 66 A0  STA D_A066            
  $A079: 8D 67 A0  STA D_A067            
  $A07C: 60        RTS                   
RENDER_TILE_PLACEMENTS:
  $A07D: A0 00     LDY #$00              
  $A07F: B1 30     LDA ($30),Y           
  $A081: 29 00     AND #$00              
  $A083: F0 5D     BEQ L_A0E2            
  $A085: C8        INY                   
  $A086: B1 30     LDA ($30),Y           
  $A088: AA        TAX                   
  $A089: C8        INY                   
  $A08A: B1 30     LDA ($30),Y           
  $A08C: 85 9B     STA $9B               
  $A08E: C8        INY                   
  $A08F: B1 30     LDA ($30),Y           
  $A091: 85 9C     STA $9C               
  $A093: A0 00     LDY #$00              
  $A095: B1 9B     LDA ($9B),Y           
  $A097: 85 55     STA $55               
  $A099: 29 F8     AND #$F8              
  $A09B: 8D ED A1  STA D_A1ED            
  $A09E: A5 55     LDA $55               
  $A0A0: 29 07     AND #$07              
  $A0A2: 85 55     STA $55               
  $A0A4: 38        SEC                   
  $A0A5: 26 EB     ROL $EB               
  $A0A7: B0 1B     BCS TRANSFORM_AND_DRAW_3D_OBJ
  $A0A9: 8E C3 A0  STX D_A0C3            
  $A0AC: AD ED A1  LDA D_A1ED            
  $A0AF: 4A        LSR A                 
  $A0B0: 4A        LSR A                 
  $A0B1: 4A        LSR A                 
  $A0B2: AA        TAX                   
  $A0B3: BD D9 1A  LDA DESTROYED_MODEL_LO,X
  $A0B6: 85 9B     STA $9B               
  $A0B8: BD E8 1A  LDA DESTROYED_MODEL_HI,X
  $A0BB: 85 9C     STA $9C               
  $A0BD: A9 00     LDA #$00              
  $A0BF: 8D ED A1  STA D_A1ED            
  $A0C2: A2 00     LDX #$00              
TRANSFORM_AND_DRAW_3D_OBJ:
  $A0C4: A5 BC     LDA $BC               
  $A0C6: 18        CLC                   
  $A0C7: 7D 00 06  ADC $0600,X           
  $A0CA: 85 94     STA $94               
  $A0CC: A5 BD     LDA $BD               
  $A0CE: 7D 00 07  ADC $0700,X           
  $A0D1: 85 95     STA $95               
  $A0D3: 10 10     BPL L_A0E5            
  $A0D5: C9 E0     CMP #$E0              
  $A0D7: 90 0C     BCC L_A0E5            
  $A0D9: A4 55     LDY $55               
  $A0DB: D9 48 EB  CMP $EB48,Y           
  $A0DE: F0 02     BEQ L_A0E2            
  $A0E0: B0 03     BCS L_A0E5            
L_A0E2:
  $A0E2: 4C DF A1  JMP L_A1DF            
L_A0E5:
  $A0E5: A5 BA     LDA $BA               
  $A0E7: 18        CLC                   
  $A0E8: 7D 00 04  ADC $0400,X           
  $A0EB: 85 92     STA $92               
  $A0ED: A5 BB     LDA $BB               
  $A0EF: 7D 00 05  ADC $0500,X           
  $A0F2: 85 93     STA $93               
  $A0F4: A5 B8     LDA $B8               
  $A0F6: 18        CLC                   
  $A0F7: 7D 00 02  ADC $0200,X           
  $A0FA: 85 90     STA $90               
  $A0FC: A5 B9     LDA $B9               
  $A0FE: 7D 00 03  ADC $0300,X           
  $A101: 85 91     STA $91               
  $A103: A5 AB     LDA $AB               
  $A105: F0 05     BEQ L_A10C            
  $A107: A0 07     LDY #$07              
  $A109: 4C C7 A1  JMP L_A1C7            
L_A10C:
  $A10C: A4 55     LDY $55               
  $A10E: A5 94     LDA $94               
  $A110: 18        CLC                   
  $A111: 79 39 EB  ADC $EB39,Y           
  $A114: 8D 50 A1  STA D_A150            
  $A117: A5 95     LDA $95               
  $A119: 79 3E EB  ADC $EB3E,Y           
  $A11C: C9 E0     CMP #$E0              
  $A11E: B0 2C     BCS L_A14C            
  $A120: 4A        LSR A                 
  $A121: 8D 47 A1  STA D_A147            
  $A124: 8D 6A A1  STA D_A16A            
  $A127: 6E 50 A1  ROR D_A150            
  $A12A: AD 50 A1  LDA D_A150            
  $A12D: 8D 73 A1  STA D_A173            
  $A130: A4 90     LDY $90               
  $A132: A5 91     LDA $91               
  $A134: 10 0A     BPL L_A140            
  $A136: A9 00     LDA #$00              
  $A138: 38        SEC                   
  $A139: E5 90     SBC $90               
  $A13B: A8        TAY                   
  $A13C: A9 00     LDA #$00              
  $A13E: E5 91     SBC $91               
L_A140:
  $A140: 8C 77 A1  STY D_A177            
  $A143: 8D 82 A1  STA D_A182            
  $A146: C9 00     CMP #$00              
  $A148: 90 09     BCC L_A153            
  $A14A: F0 03     BEQ L_A14F            
L_A14C:
  $A14C: 4C DF A1  JMP L_A1DF            
L_A14F:
  $A14F: C0 00     CPY #$00              
  $A151: B0 F9     BCS L_A14C            
L_A153:
  $A153: A4 92     LDY $92               
  $A155: A5 93     LDA $93               
  $A157: 10 0A     BPL L_A163            
  $A159: A9 00     LDA #$00              
  $A15B: 38        SEC                   
  $A15C: E5 92     SBC $92               
  $A15E: A8        TAY                   
  $A15F: A9 00     LDA #$00              
  $A161: E5 93     SBC $93               
L_A163:
  $A163: 8C 7A A1  STY D_A17A            
  $A166: 8D 84 A1  STA D_A184            
  $A169: C9 00     CMP #$00              
  $A16B: 90 09     BCC L_A176            
  $A16D: F0 03     BEQ L_A172            
L_A16F:
  $A16F: 4C DF A1  JMP L_A1DF            
L_A172:
  $A172: C0 00     CPY #$00              
  $A174: B0 F9     BCS L_A16F            
L_A176:
  $A176: A9 00     LDA #$00              
  $A178: 18        CLC                   
  $A179: 69 00     ADC #$00              
  $A17B: 85 A5     STA $A5               
  $A17D: A9 01     LDA #$01              
  $A17F: 85 86     STA $86               
  $A181: A9 00     LDA #$00              
  $A183: 69 00     ADC #$00              
  $A185: 4A        LSR A                 
  $A186: 66 A5     ROR $A5               
  $A188: 4A        LSR A                 
  $A189: 66 A5     ROR $A5               
  $A18B: AA        TAX                   
  $A18C: A5 A5     LDA $A5               
  $A18E: A4 95     LDY $95               
  $A190: 10 0B     BPL L_A19D            
  $A192: 38        SEC                   
  $A193: E5 94     SBC $94               
  $A195: 85 4A     STA $4A               
  $A197: 8A        TXA                   
  $A198: E5 95     SBC $95               
  $A19A: 4C A5 A1  JMP L_A1A5            
L_A19D:
  $A19D: 18        CLC                   
  $A19E: 65 94     ADC $94               
  $A1A0: 85 4A     STA $4A               
  $A1A2: 8A        TXA                   
  $A1A3: 65 95     ADC $95               
L_A1A5:
  $A1A5: 85 4B     STA $4B               
  $A1A7: AE 35 82  LDX PLAYER_Z_HI       
  $A1AA: DD D0 EB  CMP $EBD0,X           
  $A1AD: B0 04     BCS L_A1B3            
  $A1AF: A0 01     LDY #$01              
  $A1B1: D0 14     BNE L_A1C7            
L_A1B3:
  $A1B3: DD E0 EB  CMP $EBE0,X           
  $A1B6: B0 04     BCS L_A1BC            
  $A1B8: A0 03     LDY #$03              
  $A1BA: D0 0B     BNE L_A1C7            
L_A1BC:
  $A1BC: DD F0 EB  CMP $EBF0,X           
  $A1BF: B0 04     BCS L_A1C5            
  $A1C1: A0 05     LDY #$05              
  $A1C3: D0 02     BNE L_A1C7            
L_A1C5:
  $A1C5: A0 07     LDY #$07              
L_A1C7:
  $A1C7: B1 9B     LDA ($9B),Y           
  $A1C9: 85 6C     STA $6C               
  $A1CB: C8        INY                   
  $A1CC: B1 9B     LDA ($9B),Y           
  $A1CE: C9 01     CMP #$01              
  $A1D0: 90 05     BCC L_A1D7            
  $A1D2: D0 06     BNE L_A1DA            
  $A1D4: 4C 81 A2  JMP L_A281            
L_A1D7:
  $A1D7: 4C DF A1  JMP L_A1DF            
L_A1DA:
  $A1DA: 85 6D     STA $6D               
  $A1DC: 20 E4 A2  JSR TRANSLATE_3D_OBJECT_VERTS
L_A1DF:
  $A1DF: A5 30     LDA $30               
  $A1E1: 18        CLC                   
  $A1E2: 69 04     ADC #$04              
  $A1E4: 85 30     STA $30               
  $A1E6: 90 02     BCC L_A1EA            
  $A1E8: E6 31     INC $31               
L_A1EA:
  $A1EA: E6 59     INC $59               
  $A1EC: A9 00     LDA #$00              
  $A1EE: D0 03     BNE L_A1F3            
L_A1F0:
  $A1F0: 4C 79 A2  JMP L_A279            
L_A1F3:
  $A1F3: A4 48     LDY $48               
  $A1F5: F0 F9     BEQ L_A1F0            
  $A1F7: A4 86     LDY $86               
  $A1F9: F0 7E     BEQ L_A279            
  $A1FB: A4 4B     LDY $4B               
  $A1FD: C0 0C     CPY #$0C              
  $A1FF: B0 78     BCS L_A279            
  $A201: 8E 78 A2  STX D_A278            
  $A204: 4A        LSR A                 
  $A205: 4A        LSR A                 
  $A206: 4A        LSR A                 
  $A207: E6 C8     INC $C8               
  $A209: A6 C8     LDX $C8               
  $A20B: 9D F4 0D  STA $0DF4,X           
  $A20E: A5 B5     LDA $B5               
  $A210: 9D 1C 0E  STA $0E1C,X           
  $A213: 18        CLC                   
  $A214: A5 B4     LDA $B4               
  $A216: 69 00     ADC #$00              
  $A218: 9D 08 0E  STA $0E08,X           
  $A21B: 90 03     BCC L_A220            
  $A21D: FE 1C 0E  INC $0E1C,X           
L_A220:
  $A220: 38        SEC                   
  $A221: A9 00     LDA #$00              
  $A223: E5 41     SBC $41               
  $A225: 9D 30 0E  STA $0E30,X           
  $A228: AC 14 83  LDY NUM_TARGETS_MINUS1
L_A22B:
  $A22B: BD 30 0E  LDA $0E30,X           
  $A22E: D9 65 83  CMP TARGET_MASK_BIT_IDX,Y
  $A231: D0 15     BNE L_A248            
  $A233: BD 08 0E  LDA $0E08,X           
  $A236: D9 15 83  CMP TARGET_TILE_PTR_LO,Y
  $A239: D0 0D     BNE L_A248            
  $A23B: BD 1C 0E  LDA $0E1C,X           
  $A23E: D9 3D 83  CMP TARGET_TILE_PTR_HI,Y
  $A241: 98        TYA                   
  $A242: 9D BC 0E  STA $0EBC,X           
  $A245: 4C 50 A2  JMP L_A250            
L_A248:
  $A248: 88        DEY                   
  $A249: 10 E0     BPL L_A22B            
  $A24B: C6 C8     DEC $C8               
  $A24D: 4C 72 A2  JMP L_A272            
L_A250:
  $A250: AD 7C EA  LDA $EA7C             
  $A253: 9D 44 0E  STA $0E44,X           
  $A256: AD A1 EA  LDA $EAA1             
  $A259: 9D 58 0E  STA $0E58,X           
  $A25C: AD C6 EA  LDA $EAC6             
  $A25F: 9D 6C 0E  STA $0E6C,X           
  $A262: AD EB EA  LDA $EAEB             
  $A265: 9D 80 0E  STA $0E80,X           
  $A268: A5 4A     LDA $4A               
  $A26A: 9D 94 0E  STA $0E94,X           
  $A26D: A5 4B     LDA $4B               
  $A26F: 9D A8 0E  STA $0EA8,X           
L_A272:
  $A272: A9 00     LDA #$00              
  $A274: 8D ED A1  STA D_A1ED            
  $A277: A2 00     LDX #$00              
L_A279:
  $A279: C6 41     DEC $41               
  $A27B: F0 03     BEQ L_A280            
  $A27D: 4C 7D A0  JMP RENDER_TILE_PLACEMENTS
L_A280:
  $A280: 60        RTS                   
L_A281:
  $A281: A5 6C     LDA $6C               
  $A283: 8D DA A2  STA D_A2DA            
  $A286: A5 95     LDA $95               
  $A288: 8D 57 EA  STA $EA57             
  $A28B: F0 08     BEQ L_A295            
  $A28D: 10 0C     BPL L_A29B            
L_A28F:
  $A28F: A9 00     LDA #$00              
  $A291: 85 86     STA $86               
  $A293: F0 4C     BEQ L_A2E1            
L_A295:
  $A295: A5 94     LDA $94               
  $A297: C9 08     CMP #$08              
  $A299: 90 F4     BCC L_A28F            
L_A29B:
  $A29B: A5 94     LDA $94               
  $A29D: 8D 32 EA  STA $EA32             
  $A2A0: A5 92     LDA $92               
  $A2A2: 8D E8 E9  STA $E9E8             
  $A2A5: A5 93     LDA $93               
  $A2A7: 8D 0D EA  STA $EA0D             
  $A2AA: A5 90     LDA $90               
  $A2AC: 8D 9E E9  STA $E99E             
  $A2AF: A5 91     LDA $91               
  $A2B1: 8D C3 E9  STA $E9C3             
  $A2B4: A0 00     LDY #$00              
  $A2B6: 20 0F A4  JSR PROJECT_VERTEX_3D 
  $A2B9: AD A1 EA  LDA $EAA1             
  $A2BC: D0 23     BNE L_A2E1            
  $A2BE: AD 7C EA  LDA $EA7C             
  $A2C1: C9 A0     CMP #$A0              
  $A2C3: B0 1C     BCS L_A2E1            
  $A2C5: 85 07     STA $07               
  $A2C7: AD EB EA  LDA $EAEB             
  $A2CA: D0 15     BNE L_A2E1            
  $A2CC: AD C6 EA  LDA $EAC6             
  $A2CF: C9 68     CMP #$68               ; 'h'
  $A2D1: B0 0E     BCS L_A2E1            
  $A2D3: 85 09     STA $09               
  $A2D5: A9 FF     LDA #$FF              
  $A2D7: 85 86     STA $86               
  $A2D9: A9 00     LDA #$00              
  $A2DB: 20 D4 7F  JSR SET_DRAW_COLOR    
  $A2DE: 20 47 7C  JSR PLOT_PIXEL_3D     
L_A2E1:
  $A2E1: 4C DF A1  JMP L_A1DF            
TRANSLATE_3D_OBJECT_VERTS:
  $A2E4: A0 00     LDY #$00              
  $A2E6: B1 6C     LDA ($6C),Y           
  $A2E8: 85 3D     STA $3D               
  $A2EA: E6 6C     INC $6C               
  $A2EC: D0 02     BNE L_A2F0            
  $A2EE: E6 6D     INC $6D               
L_A2F0:
  $A2F0: B1 6C     LDA ($6C),Y           
  $A2F2: AA        TAX                   
  $A2F3: BD 00 02  LDA $0200,X           
  $A2F6: 18        CLC                   
  $A2F7: 65 90     ADC $90               
  $A2F9: 99 9E E9  STA $E99E,Y           
  $A2FC: BD 00 03  LDA $0300,X           
  $A2FF: 65 91     ADC $91               
  $A301: 99 C3 E9  STA $E9C3,Y           
  $A304: BD 00 04  LDA $0400,X           
  $A307: 18        CLC                   
  $A308: 65 92     ADC $92               
  $A30A: 99 E8 E9  STA $E9E8,Y           
  $A30D: BD 00 05  LDA $0500,X           
  $A310: 65 93     ADC $93               
  $A312: 99 0D EA  STA $EA0D,Y           
  $A315: BD 00 06  LDA $0600,X           
  $A318: 18        CLC                   
  $A319: 65 94     ADC $94               
  $A31B: 99 32 EA  STA $EA32,Y           
  $A31E: BD 00 07  LDA $0700,X           
  $A321: 65 95     ADC $95               
  $A323: 99 57 EA  STA $EA57,Y           
  $A326: C9 B0     CMP #$B0              
  $A328: B0 0B     BCS L_A335            
  $A32A: C9 00     CMP #$00              
  $A32C: D0 18     BNE L_A346            
  $A32E: B9 32 EA  LDA $EA32,Y           
  $A331: C9 08     CMP #$08              
  $A333: B0 11     BCS L_A346            
L_A335:
  $A335: A9 FF     LDA #$FF              
  $A337: 99 7C EA  STA $EA7C,Y           
  $A33A: 99 A1 EA  STA $EAA1,Y           
  $A33D: 99 C6 EA  STA $EAC6,Y           
  $A340: 99 EB EA  STA $EAEB,Y           
  $A343: 4C 49 A3  JMP L_A349            
L_A346:
  $A346: 20 0F A4  JSR PROJECT_VERTEX_3D 
L_A349:
  $A349: C8        INY                   
  $A34A: C6 3D     DEC $3D               
  $A34C: 10 A2     BPL L_A2F0            
DRAW_3D_PRIMITIVES:
  $A34E: B1 6C     LDA ($6C),Y           
  $A350: 20 D4 7F  JSR SET_DRAW_COLOR    
  $A353: C8        INY                   
  $A354: B1 6C     LDA ($6C),Y           
  $A356: 85 40     STA $40               
L_A358:
  $A358: C8        INY                   
  $A359: B1 6C     LDA ($6C),Y           
  $A35B: 29 7F     AND #$7F              
  $A35D: AA        TAX                   
  $A35E: BD 57 EA  LDA $EA57,X           
  $A361: 85 A5     STA $A5               
  $A363: BD 32 EA  LDA $EA32,X           
  $A366: 85 4E     STA $4E               
  $A368: B1 6C     LDA ($6C),Y           
  $A36A: 10 31     BPL L_A39D            
  $A36C: A5 A5     LDA $A5               
  $A36E: C9 E0     CMP #$E0              
  $A370: B0 28     BCS L_A39A            
  $A372: A5 4E     LDA $4E               
  $A374: C9 08     CMP #$08              
  $A376: 90 22     BCC L_A39A            
  $A378: BD A1 EA  LDA $EAA1,X           
  $A37B: 1D EB EA  ORA $EAEB,X           
  $A37E: D0 1A     BNE L_A39A            
  $A380: BD 7C EA  LDA $EA7C,X           
  $A383: 85 07     STA $07               
  $A385: C9 A0     CMP #$A0              
  $A387: B0 7E     BCS L_A407            
  $A389: BD C6 EA  LDA $EAC6,X           
  $A38C: C9 68     CMP #$68               ; 'h'
  $A38E: B0 77     BCS L_A407            
  $A390: 85 09     STA $09               
  $A392: 84 42     STY $42               
  $A394: 20 47 7C  JSR PLOT_PIXEL_3D     
  $A397: 4C 05 A4  JMP L_A405            
L_A39A:
  $A39A: 4C 07 A4  JMP L_A407            
L_A39D:
  $A39D: BD 7C EA  LDA $EA7C,X           
  $A3A0: 85 07     STA $07               
  $A3A2: BD A1 EA  LDA $EAA1,X           
  $A3A5: 85 08     STA $08               
  $A3A7: BD C6 EA  LDA $EAC6,X           
  $A3AA: 85 09     STA $09               
  $A3AC: BD EB EA  LDA $EAEB,X           
  $A3AF: 85 0A     STA $0A               
  $A3B1: 86 A6     STX $A6               
  $A3B3: C8        INY                   
  $A3B4: 84 42     STY $42               
  $A3B6: B1 6C     LDA ($6C),Y           
  $A3B8: AA        TAX                   
  $A3B9: BD 7C EA  LDA $EA7C,X           
  $A3BC: 85 0B     STA $0B               
  $A3BE: BD A1 EA  LDA $EAA1,X           
  $A3C1: 85 0C     STA $0C               
  $A3C3: BD C6 EA  LDA $EAC6,X           
  $A3C6: 85 0D     STA $0D               
  $A3C8: BD EB EA  LDA $EAEB,X           
  $A3CB: 85 0E     STA $0E               
  $A3CD: A9 00     LDA #$00              
  $A3CF: 85 50     STA $50               
  $A3D1: BD 57 EA  LDA $EA57,X           
  $A3D4: C9 B0     CMP #$B0              
  $A3D6: B0 0B     BCS L_A3E3            
  $A3D8: C9 00     CMP #$00              
  $A3DA: D0 09     BNE L_A3E5            
  $A3DC: BD 32 EA  LDA $EA32,X           
  $A3DF: C9 08     CMP #$08              
  $A3E1: B0 02     BCS L_A3E5            
L_A3E3:
  $A3E3: E6 50     INC $50               
L_A3E5:
  $A3E5: A5 A5     LDA $A5               
  $A3E7: C9 B0     CMP #$B0              
  $A3E9: B0 0A     BCS L_A3F5            
  $A3EB: C9 00     CMP #$00              
  $A3ED: D0 08     BNE L_A3F7            
  $A3EF: A5 4E     LDA $4E               
  $A3F1: C9 08     CMP #$08              
  $A3F3: B0 02     BCS L_A3F7            
L_A3F5:
  $A3F5: E6 50     INC $50               
L_A3F7:
  $A3F7: A5 50     LDA $50               
  $A3F9: F0 07     BEQ L_A402            
  $A3FB: C9 02     CMP #$02              
  $A3FD: F0 08     BEQ L_A407            
  $A3FF: 20 7A A4  JSR CLIP_3D_SEGMENT_NEAR_Z
L_A402:
  $A402: 20 B7 35  JSR CLIP_AND_DRAW_LINE_2D
L_A405:
  $A405: A4 42     LDY $42               
L_A407:
  $A407: C6 40     DEC $40               
  $A409: 30 03     BMI L_A40E            
  $A40B: 4C 58 A3  JMP L_A358            
L_A40E:
  $A40E: 60        RTS                   
PROJECT_VERTEX_3D:
  $A40F: B9 9E E9  LDA $E99E,Y           
  $A412: 85 A9     STA $A9               
  $A414: B9 C3 E9  LDA $E9C3,Y           
  $A417: 85 AA     STA $AA               
  $A419: B9 32 EA  LDA $EA32,Y           
  $A41C: 85 A5     STA $A5               
  $A41E: B9 57 EA  LDA $EA57,Y           
  $A421: 85 4D     STA $4D               
  $A423: 8C 2F A4  STY D_A42F            
  $A426: A5 A5     LDA $A5               
  $A428: 8D 43 A4  STA D_A443            
  $A42B: 20 18 3A  JSR MATH_DIV16_SIGNED 
  $A42E: A0 00     LDY #$00              
  $A430: A5 A7     LDA $A7               
  $A432: 85 C2     STA $C2               
  $A434: A5 A6     LDA $A6               
  $A436: 85 C1     STA $C1               
  $A438: B9 E8 E9  LDA $E9E8,Y           
  $A43B: 85 A9     STA $A9               
  $A43D: B9 0D EA  LDA $EA0D,Y           
  $A440: 85 AA     STA $AA               
  $A442: A9 00     LDA #$00              
  $A444: 85 A5     STA $A5               
  $A446: B9 57 EA  LDA $EA57,Y           
  $A449: 85 4D     STA $4D               
  $A44B: 8C 54 A4  STY D_A454            
  $A44E: 20 18 3A  JSR MATH_DIV16_SIGNED 
  $A451: A5 A6     LDA $A6               
  $A453: A0 00     LDY #$00              
  $A455: 85 C3     STA $C3               
  $A457: A5 A7     LDA $A7               
  $A459: 85 C4     STA $C4               
  $A45B: 18        CLC                   
  $A45C: A5 C1     LDA $C1               
  $A45E: 69 50     ADC #$50               ; 'P'
  $A460: 99 7C EA  STA $EA7C,Y           
  $A463: A5 C2     LDA $C2               
  $A465: 69 00     ADC #$00              
  $A467: 99 A1 EA  STA $EAA1,Y           
  $A46A: 18        CLC                   
  $A46B: A9 34     LDA #$34               ; '4'
  $A46D: 65 C3     ADC $C3               
  $A46F: 99 C6 EA  STA $EAC6,Y           
  $A472: A9 00     LDA #$00              
  $A474: 65 C4     ADC $C4               
  $A476: 99 EB EA  STA $EAEB,Y           
  $A479: 60        RTS                   
CLIP_3D_SEGMENT_NEAR_Z:
  $A47A: A9 04     LDA #$04              
  $A47C: 85 A7     STA $A7               
  $A47E: 20 BE A5  JSR COPY_VERTEX_TO_CLIP_BUF
  $A481: A6 A6     LDX $A6               
  $A483: A9 00     LDA #$00              
  $A485: 85 A7     STA $A7               
  $A487: 20 BE A5  JSR COPY_VERTEX_TO_CLIP_BUF
  $A48A: 38        SEC                   
  $A48B: AD 55 EA  LDA $EA55             
  $A48E: ED 56 EA  SBC $EA56             
  $A491: 8D 3E A5  STA D_A53E            
  $A494: 85 F0     STA $F0               
  $A496: AD 7A EA  LDA $EA7A             
  $A499: ED 7B EA  SBC $EA7B             
  $A49C: 8D 42 A5  STA D_A542            
  $A49F: 85 F1     STA $F1               
  $A4A1: 38        SEC                   
  $A4A2: AD 0B EA  LDA $EA0B             
  $A4A5: ED 0C EA  SBC $EA0C             
  $A4A8: 8D 27 A5  STA D_A527            
  $A4AB: AD 30 EA  LDA $EA30             
  $A4AE: ED 31 EA  SBC $EA31             
  $A4B1: 8D 2B A5  STA D_A52B            
  $A4B4: 38        SEC                   
  $A4B5: AD C1 E9  LDA $E9C1             
  $A4B8: ED C2 E9  SBC $E9C2             
  $A4BB: 8D 10 A5  STA D_A510            
  $A4BE: AD E6 E9  LDA $E9E6             
  $A4C1: ED E7 E9  SBC $E9E7             
  $A4C4: 8D 14 A5  STA D_A514            
  $A4C7: 38        SEC                   
  $A4C8: AD 55 EA  LDA $EA55             
  $A4CB: E9 08     SBC #$08              
  $A4CD: 85 CF     STA $CF               
  $A4CF: AD 7A EA  LDA $EA7A             
  $A4D2: E9 00     SBC #$00              
  $A4D4: 85 D0     STA $D0               
  $A4D6: A5 F1     LDA $F1               
  $A4D8: F0 16     BEQ L_A4F0            
L_A4DA:
  $A4DA: C9 00     CMP #$00              
  $A4DC: F0 0A     BEQ L_A4E8            
  $A4DE: 4A        LSR A                 
  $A4DF: 66 F0     ROR $F0               
  $A4E1: 46 D0     LSR $D0               
  $A4E3: 66 CF     ROR $CF               
  $A4E5: 4C DA A4  JMP L_A4DA            
L_A4E8:
  $A4E8: A5 F0     LDA $F0               
  $A4EA: C9 FF     CMP #$FF              
  $A4EC: F0 02     BEQ L_A4F0            
  $A4EE: E6 F0     INC $F0               
L_A4F0:
  $A4F0: A6 F0     LDX $F0               
  $A4F2: A4 CF     LDY $CF               
  $A4F4: F0 0E     BEQ L_A504            
  $A4F6: 38        SEC                   
  $A4F7: B9 00 09  LDA LOG2_TABLE,Y      
  $A4FA: FD 00 09  SBC LOG2_TABLE,X      
  $A4FD: F0 08     BEQ L_A507            
  $A4FF: A8        TAY                   
  $A500: B9 00 0B  LDA EXP2_TABLE_HI,Y   
  $A503: 2C        .byte $2C              ; BIT-skip next instruction
L_A504:
  $A504: A9 00     LDA #$00              
  $A506: 2C        .byte $2C              ; BIT-skip next instruction
L_A507:
  $A507: A9 FF     LDA #$FF              
  $A509: 85 4E     STA $4E               
  $A50B: A9 00     LDA #$00              
  $A50D: 85 A8     STA $A8               
  $A50F: A9 00     LDA #$00              
  $A511: 85 A9     STA $A9               
  $A513: A9 00     LDA #$00              
  $A515: 85 AA     STA $AA               
  $A517: A5 4E     LDA $4E               
  $A519: 20 DE 38  JSR MATH_MUL16X8_SIGNED
  $A51C: A5 A6     LDA $A6               
  $A51E: 8D 96 A5  STA D_A596            
  $A521: A5 A7     LDA $A7               
  $A523: 8D 9E A5  STA D_A59E            
  $A526: A9 00     LDA #$00              
  $A528: 85 A9     STA $A9               
  $A52A: A9 00     LDA #$00              
  $A52C: 85 AA     STA $AA               
  $A52E: A5 4E     LDA $4E               
  $A530: 20 DE 38  JSR MATH_MUL16X8_SIGNED
  $A533: A5 A6     LDA $A6               
  $A535: 8D 85 A5  STA D_A585            
  $A538: A5 A7     LDA $A7               
  $A53A: 8D 8D A5  STA D_A58D            
  $A53D: A9 00     LDA #$00              
  $A53F: 85 A9     STA $A9               
  $A541: A9 00     LDA #$00              
  $A543: 85 AA     STA $AA               
  $A545: A5 4E     LDA $4E               
  $A547: 20 DE 38  JSR MATH_MUL16X8_SIGNED
  $A54A: A5 A6     LDA $A6               
  $A54C: 8D 62 A5  STA D_A562            
  $A54F: A5 A7     LDA $A7               
  $A551: 8D 6A A5  STA D_A56A            
  $A554: 05 A6     ORA $A6               
  $A556: D0 05     BNE L_A55D            
  $A558: 68        PLA                   
  $A559: 68        PLA                   
  $A55A: 4C 05 A4  JMP L_A405            
L_A55D:
  $A55D: 38        SEC                   
  $A55E: AD 55 EA  LDA $EA55             
  $A561: E9 00     SBC #$00              
  $A563: 8D 56 EA  STA $EA56             
  $A566: AD 7A EA  LDA $EA7A             
  $A569: E9 00     SBC #$00              
  $A56B: 8D 7B EA  STA $EA7B             
  $A56E: 30 09     BMI L_A579            
  $A570: D0 0E     BNE L_A580            
  $A572: AD 56 EA  LDA $EA56             
  $A575: C9 08     CMP #$08              
  $A577: B0 07     BCS L_A580            
L_A579:
  $A579: C6 CF     DEC $CF               
  $A57B: A5 F0     LDA $F0               
  $A57D: 4C F0 A4  JMP L_A4F0            
L_A580:
  $A580: 38        SEC                   
  $A581: AD 0B EA  LDA $EA0B             
  $A584: E9 00     SBC #$00              
  $A586: 8D 0C EA  STA $EA0C             
  $A589: AD 30 EA  LDA $EA30             
  $A58C: E9 00     SBC #$00              
  $A58E: 8D 31 EA  STA $EA31             
  $A591: 38        SEC                   
  $A592: AD C1 E9  LDA $E9C1             
  $A595: E9 00     SBC #$00              
  $A597: 8D C2 E9  STA $E9C2             
  $A59A: AD E6 E9  LDA $E9E6             
  $A59D: E9 00     SBC #$00              
  $A59F: 8D E7 E9  STA $E9E7             
  $A5A2: A0 24     LDY #$24               ; '$'
  $A5A4: 20 0F A4  JSR PROJECT_VERTEX_3D 
  $A5A7: A2 00     LDX #$00              
  $A5A9: B9 7C EA  LDA $EA7C,Y           
  $A5AC: 95 07     STA $07,X             
  $A5AE: B9 A1 EA  LDA $EAA1,Y           
  $A5B1: 95 08     STA $08,X             
  $A5B3: B9 C6 EA  LDA $EAC6,Y           
  $A5B6: 95 09     STA $09,X             
  $A5B8: B9 EB EA  LDA $EAEB,Y           
  $A5BB: 95 0A     STA $0A,X             
  $A5BD: 60        RTS                   
COPY_VERTEX_TO_CLIP_BUF:
  $A5BE: A0 00     LDY #$00              
  $A5C0: BD 57 EA  LDA $EA57,X           
  $A5C3: C9 B0     CMP #$B0              
  $A5C5: B0 1A     BCS L_A5E1            
  $A5C7: C9 00     CMP #$00              
  $A5C9: D0 17     BNE L_A5E2            
  $A5CB: 8D DA A5  STA D_A5DA            
  $A5CE: BD 32 EA  LDA $EA32,X           
  $A5D1: C9 08     CMP #$08              
  $A5D3: B0 01     BCS L_A5D6            
  $A5D5: C8        INY                   
L_A5D6:
  $A5D6: 99 55 EA  STA $EA55,Y           
  $A5D9: A9 00     LDA #$00              
  $A5DB: 99 7A EA  STA $EA7A,Y           
  $A5DE: 4C EB A5  JMP L_A5EB            
L_A5E1:
  $A5E1: C8        INY                   
L_A5E2:
  $A5E2: 99 7A EA  STA $EA7A,Y           
  $A5E5: BD 32 EA  LDA $EA32,X           
  $A5E8: 99 55 EA  STA $EA55,Y           
L_A5EB:
  $A5EB: BD 9E E9  LDA $E99E,X           
  $A5EE: 99 C1 E9  STA $E9C1,Y           
  $A5F1: BD C3 E9  LDA $E9C3,X           
  $A5F4: 99 E6 E9  STA $E9E6,Y           
  $A5F7: BD E8 E9  LDA $E9E8,X           
  $A5FA: 99 0B EA  STA $EA0B,Y           
  $A5FD: BD 0D EA  LDA $EA0D,X           
  $A600: 99 30 EA  STA $EA30,Y           
  $A603: C0 01     CPY #$01              
  $A605: F0 01     BEQ L_A608            
  $A607: 60        RTS                   
L_A608:
  $A608: A5 A7     LDA $A7               
  $A60A: 8D A8 A5  STA D_A5A8            
  $A60D: 60        RTS                   
D_A60E:
  $A60E:  .byte $02, $01, $00                          ; |...|
L_A611:
  $A611: A2 02     LDX #$02              
  $A613: 30 2B     BMI L_A640            
  $A615: BC 0E A6  LDY D_A60E,X          
L_A618:
  $A618: BD 56 81  LDA $8156,X           
  $A61B: 99 FA 1A  STA $1AFA,Y           
  $A61E: BD 82 81  LDA $8182,X           
  $A621: 99 53 1B  STA $1B53,Y           
  $A624: BD AE 81  LDA $81AE,X           
  $A627: 99 AC 1B  STA $1BAC,Y           
  $A62A: BD DA 81  LDA $81DA,X           
  $A62D: 99 08 1C  STA $1C08,Y           
  $A630: BD 06 82  LDA $8206,X           
  $A633: 99 62 1C  STA $1C62,Y           
  $A636: BD 32 82  LDA $8232,X           
  $A639: 99 A9 1C  STA $1CA9,Y           
  $A63C: C8        INY                   
  $A63D: CA        DEX                   
  $A63E: 10 D8     BPL L_A618            
L_A640:
  $A640: A0 01     LDY #$01              
  $A642: AD 36 81  LDA CAM_Z_HI          
  $A645: C9 06     CMP #$06              
  $A647: 90 01     BCC L_A64A            
  $A649: C8        INY                   
L_A64A:
  $A64A: 84 96     STY $96               
  $A64C: A9 02     LDA #$02              
  $A64E: 38        SEC                   
  $A64F: E5 96     SBC $96               
  $A651: 85 B0     STA $B0               
  $A653: 38        SEC                   
  $A654: A9 0F     LDA #$0F              
  $A656: ED 37 81  SBC CAM_YAW           
  $A659: 4A        LSR A                 
  $A65A: 4A        LSR A                 
  $A65B: 4A        LSR A                 
  $A65C: 4A        LSR A                 
  $A65D: 4A        LSR A                 
  $A65E: AA        TAX                   
  $A65F: BC 2B EB  LDY $EB2B,X           
  $A662: 8C FD 95  STY D_95FD            
  $A665: A9 03     LDA #$03              
  $A667: 38        SEC                   
  $A668: ED 37 81  SBC CAM_YAW           
  $A66B: 4A        LSR A                 
  $A66C: 4A        LSR A                 
  $A66D: 4A        LSR A                 
  $A66E: AA        TAX                   
  $A66F: 8E 15 A7  STX D_A715            
  $A672: 20 6C B5  JSR COMPUTE_VISIBLE_GROUND_RANGE
  $A675: AD 32 81  LDA CAM_X_HI          
  $A678: 18        CLC                   
  $A679: 65 B2     ADC $B2               
  $A67B: 18        CLC                   
  $A67C: 69 04     ADC #$04              
  $A67E: 4A        LSR A                 
  $A67F: 4A        LSR A                 
  $A680: 4A        LSR A                 
  $A681: 85 B1     STA $B1               
  $A683: AD 34 81  LDA CAM_Y_HI          
  $A686: 18        CLC                   
  $A687: 65 B3     ADC $B3               
  $A689: 18        CLC                   
  $A68A: 69 04     ADC #$04              
  $A68C: 4A        LSR A                 
  $A68D: 4A        LSR A                 
  $A68E: 4A        LSR A                 
  $A68F: A0 00     LDY #$00              
  $A691: 84 98     STY $98               
  $A693: 0A        ASL A                 
  $A694: 0A        ASL A                 
  $A695: 0A        ASL A                 
  $A696: 26 98     ROL $98               
  $A698: 0A        ASL A                 
  $A699: 26 98     ROL $98               
  $A69B: 0A        ASL A                 
  $A69C: 26 98     ROL $98               
  $A69E: 18        CLC                   
  $A69F: 65 B1     ADC $B1               
  $A6A1: 85 97     STA $97               
  $A6A3: 90 03     BCC L_A6A8            
  $A6A5: E6 98     INC $98               
  $A6A7: 18        CLC                   
L_A6A8:
  $A6A8: 69 00     ADC #$00              
  $A6AA: 85 97     STA $97               
  $A6AC: A5 98     LDA $98               
  $A6AE: 69 16     ADC #$16              
  $A6B0: 85 98     STA $98               
  $A6B2: A0 00     LDY #$00              
  $A6B4: B1 97     LDA ($97),Y           
  $A6B6: 8D FC 83  STA CURRENT_TILE_ID   
  $A6B9: BD B7 25  LDA $25B7,X           
  $A6BC: 85 BE     STA $BE               
  $A6BE: BD D7 25  LDA $25D7,X           
  $A6C1: A4 B0     LDY $B0               
  $A6C3: F0 06     BEQ L_A6CB            
L_A6C5:
  $A6C5: 4A        LSR A                 
  $A6C6: 46 BE     LSR $BE               
  $A6C8: 88        DEY                   
  $A6C9: D0 FA     BNE L_A6C5            
L_A6CB:
  $A6CB: A8        TAY                   
  $A6CC: B9 CF 06  LDA $06CF,Y           
  $A6CF: 18        CLC                   
  $A6D0: 65 BE     ADC $BE               
  $A6D2: 8D E1 A6  STA D_A6E1            
  $A6D5: A9 00     LDA #$00              
  $A6D7: 79 CF 07  ADC $07CF,Y           
  $A6DA: 8D E7 A6  STA D_A6E7            
  $A6DD: A5 97     LDA $97               
  $A6DF: 38        SEC                   
  $A6E0: E9 00     SBC #$00              
  $A6E2: 85 97     STA $97               
  $A6E4: A5 98     LDA $98               
  $A6E6: E9 00     SBC #$00              
  $A6E8: 85 98     STA $98               
  $A6EA: A2 07     LDX #$07              
L_A6EC:
  $A6EC: BD 35 F2  LDA $F235,X           
  $A6EF: 18        CLC                   
  $A6F0: A4 96     LDY $96               
  $A6F2: F0 04     BEQ L_A6F8            
L_A6F4:
  $A6F4: 0A        ASL A                 
  $A6F5: 88        DEY                   
  $A6F6: D0 FC     BNE L_A6F4            
L_A6F8:
  $A6F8: 90 02     BCC L_A6FC            
  $A6FA: C8        INY                   
  $A6FB: 18        CLC                   
L_A6FC:
  $A6FC: 65 97     ADC $97               
  $A6FE: 9D 1A EB  STA $EB1A,X           
  $A701: 98        TYA                   
  $A702: 65 98     ADC $98               
  $A704: 9D 23 EB  STA $EB23,X           
  $A707: CA        DEX                   
  $A708: 10 E2     BPL L_A6EC            
  $A70A: A5 97     LDA $97               
  $A70C: 8D 19 EB  STA $EB19             
  $A70F: A5 98     LDA $98               
  $A711: 8D 22 EB  STA $EB22             
  $A714: A2 00     LDX #$00              
  $A716: BC 97 25  LDY $2597,X           
  $A719: 8C 3E A7  STY D_A73E            
  $A71C: B9 19 EB  LDA $EB19,Y           
  $A71F: 29 E0     AND #$E0              
  $A721: 8D DD B5  STA D_B5DD            
  $A724: C8        INY                   
  $A725: C8        INY                   
  $A726: C8        INY                   
  $A727: B9 19 EB  LDA $EB19,Y           
  $A72A: 29 E0     AND #$E0              
  $A72C: 8D 38 B6  STA D_B638            
  $A72F: C8        INY                   
  $A730: C8        INY                   
  $A731: C8        INY                   
  $A732: B9 19 EB  LDA $EB19,Y           
  $A735: 29 E0     AND #$E0              
  $A737: 8D 93 B6  STA D_B693            
  $A73A: 8E 51 A7  STX D_A751            
  $A73D: A2 00     LDX #$00              
  $A73F: A0 01     LDY #$01              
  $A741: 20 D7 B5  JSR CLAMP_WORLD_TILE_WINDOW
  $A744: A2 01     LDX #$01              
  $A746: A0 00     LDY #$00              
  $A748: 20 D7 B5  JSR CLAMP_WORLD_TILE_WINDOW
  $A74B: A0 02     LDY #$02              
  $A74D: 20 D7 B5  JSR CLAMP_WORLD_TILE_WINDOW
  $A750: A2 00     LDX #$00              
  $A752: A4 96     LDY $96               
  $A754: 8A        TXA                   
  $A755: 18        CLC                   
  $A756: 79 CF 06  ADC $06CF,Y           
  $A759: AA        TAX                   
  $A75A: AD 32 81  LDA CAM_X_HI          
  $A75D: 18        CLC                   
  $A75E: 69 04     ADC #$04              
  $A760: 85 A5     STA $A5               
  $A762: 29 07     AND #$07              
  $A764: 38        SEC                   
  $A765: E9 04     SBC #$04              
  $A767: 18        CLC                   
  $A768: 7D F7 25  ADC $25F7,X           
  $A76B: 38        SEC                   
  $A76C: E5 B2     SBC $B2               
  $A76E: 8D 32 81  STA CAM_X_HI          
  $A771: AD 34 81  LDA CAM_Y_HI          
  $A774: 18        CLC                   
  $A775: 69 04     ADC #$04              
  $A777: 85 A6     STA $A6               
  $A779: 29 07     AND #$07              
  $A77B: 38        SEC                   
  $A77C: E9 04     SBC #$04              
  $A77E: 18        CLC                   
  $A77F: 7D 57 26  ADC $2657,X           
  $A782: 38        SEC                   
  $A783: E5 B3     SBC $B3               
  $A785: 8D 34 81  STA CAM_Y_HI          
  $A788: B9 33 EB  LDA $EB33,Y           
  $A78B: 8D 50 1B  STA WORLD_X_BASIS_HI  
  $A78E: B9 36 EB  LDA $EB36,Y           
  $A791: 8D 52 1B  STA $1B52             
  $A794: 8D 06 1C  STA $1C06             
  $A797: B9 33 EB  LDA $EB33,Y           
  $A79A: 8D 07 1C  STA $1C07             
  $A79D: A5 A5     LDA $A5               
  $A79F: 29 F8     AND #$F8              
  $A7A1: 8D B4 A7  STA D_A7B4            
  $A7A4: A5 A6     LDA $A6               
  $A7A6: 29 F8     AND #$F8              
  $A7A8: 8D C4 A7  STA D_A7C4            
  $A7AB: A0 07     LDY #$07              
L_A7AD:
  $A7AD: B9 53 1B  LDA $1B53,Y           
  $A7B0: F0 1D     BEQ L_A7CF            
  $A7B2: 38        SEC                   
  $A7B3: E9 00     SBC #$00              
  $A7B5: 18        CLC                   
  $A7B6: 7D F7 25  ADC $25F7,X           
  $A7B9: 38        SEC                   
  $A7BA: E5 B2     SBC $B2               
  $A7BC: 99 53 1B  STA $1B53,Y           
  $A7BF: B9 08 1C  LDA $1C08,Y           
  $A7C2: 38        SEC                   
  $A7C3: E9 00     SBC #$00              
  $A7C5: 18        CLC                   
  $A7C6: 7D 57 26  ADC $2657,X           
  $A7C9: 38        SEC                   
  $A7CA: E5 B3     SBC $B3               
  $A7CC: 99 08 1C  STA $1C08,Y           
L_A7CF:
  $A7CF: 88        DEY                   
  $A7D0: 10 DB     BPL L_A7AD            
  $A7D2: 20 80 B3  JSR RENDER_ENEMY_AIRCRAFT_3D
  $A7D5: AD E7 83  LDA $83E7             
  $A7D8: F0 26     BEQ L_A800            
  $A7DA: AD F7 83  LDA VIEW_FRONT_FLAG   
  $A7DD: F0 29     BEQ L_A808            
  $A7DF: A9 00     LDA #$00              
  $A7E1: D0 25     BNE L_A808            
  $A7E3: A9 00     LDA #$00              
  $A7E5: 8D E7 83  STA $83E7             
  $A7E8: AD EC 83  LDA ACTIVE_WEAPON     
  $A7EB: C9 FF     CMP #$FF              
  $A7ED: F0 16     BEQ L_A805            
  $A7EF: AC 04 98  LDY D_9804            
  $A7F2: 8C 12 F2  STY $F212             
  $A7F5: 29 E0     AND #$E0              
  $A7F7: F0 16     BEQ L_A80F            
  $A7F9: 29 20     AND #$20               ; ' '
  $A7FB: D0 49     BNE L_A846            
  $A7FD: 20 7F F2  JSR CHECK_MISSILE_RELEASE_READY
L_A800:
  $A800: A9 00     LDA #$00              
  $A802: 8D 10 A8  STA D_A810            
L_A805:
  $A805: 4C ED A8  JMP L_A8ED            
L_A808:
  $A808: A9 00     LDA #$00              
  $A80A: 8D E7 83  STA $83E7             
  $A80D: F0 F1     BEQ L_A800            
L_A80F:
  $A80F: A9 00     LDA #$00              
  $A811: EE 10 A8  INC D_A810            
  $A814: 29 01     AND #$01              
  $A816: D0 ED     BNE L_A805            
  $A818: AD EE 83  LDA CANNON_AMMO_LO    
  $A81B: 0D EF 83  ORA CANNON_AMMO_HI    
  $A81E: F0 E5     BEQ L_A805            
  $A820: A2 02     LDX #$02              
L_A822:
  $A822: BD 34 7A  LDA $7A34,X           
  $A825: 30 03     BMI L_A82A            
  $A827: CA        DEX                   
  $A828: 10 F8     BPL L_A822            
L_A82A:
  $A82A: A9 00     LDA #$00              
  $A82C: 9D 34 7A  STA $7A34,X           
  $A82F: 20 08 C7  JSR SFX_PLAY_VULCAN_CANNON
  $A832: 38        SEC                   
  $A833: AD EE 83  LDA CANNON_AMMO_LO    
  $A836: E9 19     SBC #$19              
  $A838: 8D EE 83  STA CANNON_AMMO_LO    
  $A83B: B0 03     BCS L_A840            
  $A83D: CE EF 83  DEC CANNON_AMMO_HI    
L_A840:
  $A840: 20 84 F3  JSR CHECK_HUD_REFRESH_BIT
  $A843: 4C ED A8  JMP L_A8ED            
L_A846:
  $A846: AC 04 98  LDY D_9804            
  $A849: B9 56 F0  LDA $F056,Y           
  $A84C: 29 04     AND #$04              
  $A84E: F0 51     BEQ L_A8A1            
  $A850: AD 30 7A  LDA CAMERA_FILM_LO    
  $A853: 0D 31 7A  ORA CAMERA_FILM_HI    
  $A856: F0 46     BEQ L_A89E            
  $A858: 38        SEC                   
  $A859: AD 30 7A  LDA CAMERA_FILM_LO    
  $A85C: E9 0A     SBC #$0A              
  $A85E: 8D 30 7A  STA CAMERA_FILM_LO    
  $A861: B0 03     BCS L_A866            
  $A863: CE 31 7A  DEC CAMERA_FILM_HI    
L_A866:
  $A866: AD FF 05  LDA IN_RECON_AREA     
  $A869: F0 33     BEQ L_A89E            
  $A86B: AD 35 82  LDA PLAYER_Z_HI       
  $A86E: C9 05     CMP #$05              
  $A870: D0 2C     BNE L_A89E            
  $A872: AD 6D 82  LDA PLAYER_ROLL       
  $A875: 30 06     BMI L_A87D            
  $A877: C9 0E     CMP #$0E              
  $A879: B0 23     BCS L_A89E            
  $A87B: 90 04     BCC L_A881            
L_A87D:
  $A87D: C9 F2     CMP #$F2              
  $A87F: 90 1D     BCC L_A89E            
L_A881:
  $A881: AD 69 82  LDA PLAYER_PITCH      
  $A884: 30 06     BMI L_A88C            
  $A886: C9 0E     CMP #$0E              
  $A888: B0 14     BCS L_A89E            
  $A88A: 90 04     BCC L_A890            
L_A88C:
  $A88C: C9 F2     CMP #$F2              
  $A88E: 90 0E     BCC L_A89E            
L_A890:
  $A890: 18        CLC                   
  $A891: AD 8A F1  LDA RECON_TARGET_FILM_LO
  $A894: 69 0A     ADC #$0A              
  $A896: 8D 8A F1  STA RECON_TARGET_FILM_LO
  $A899: 90 03     BCC L_A89E            
  $A89B: EE 8B F1  INC RECON_TARGET_FILM_HI
L_A89E:
  $A89E: 4C ED A8  JMP L_A8ED            
L_A8A1:
  $A8A1: AD 0F F2  LDA $F20F             
  $A8A4: 10 47     BPL L_A8ED            
  $A8A6: AD 6D 82  LDA PLAYER_ROLL       
  $A8A9: 30 06     BMI L_A8B1            
  $A8AB: C9 41     CMP #$41               ; 'A'
  $A8AD: B0 3E     BCS L_A8ED            
  $A8AF: 90 04     BCC L_A8B5            
L_A8B1:
  $A8B1: C9 C0     CMP #$C0              
  $A8B3: 90 38     BCC L_A8ED            
L_A8B5:
  $A8B5: 20 71 F3  JSR MR_UPDATE_WEAPON_COUNT
  $A8B8: 20 30 F3  JSR MR_CHECK_BAY_AMMO 
  $A8BB: AD 09 82  LDA PLAYER_Z_LO       
  $A8BE: 8D 10 F2  STA $F210             
  $A8C1: AD 35 82  LDA PLAYER_Z_HI       
  $A8C4: 8D 11 F2  STA $F211             
  $A8C7: A9 00     LDA #$00              
  $A8C9: 0A        ASL A                 
  $A8CA: 8D 0F F2  STA $F20F             
  $A8CD: 20 2A C7  JSR SFX_PLAY_BOMB_DROP
  $A8D0: A9 03     LDA #$03              
  $A8D2: 8D 30 BA  STA D_BA30            
  $A8D5: AD 13 F2  LDA $F213             
  $A8D8: 8D 17 F2  STA $F217             
  $A8DB: AD 14 F2  LDA $F214             
  $A8DE: 8D 18 F2  STA $F218             
  $A8E1: AD 15 F2  LDA $F215             
  $A8E4: 8D 19 F2  STA $F219             
  $A8E7: AD 16 F2  LDA $F216             
  $A8EA: 8D 1A F2  STA $F21A             
L_A8ED:
  $A8ED: A5 85     LDA $85               
  $A8EF: D0 09     BNE L_A8FA            
  $A8F1: A5 DA     LDA FRAME_COUNTER     
  $A8F3: 29 01     AND #$01              
  $A8F5: F0 07     BEQ L_A8FE            
  $A8F7: 4C 31 AB  JMP L_AB31            
L_A8FA:
  $A8FA: A9 00     LDA #$00              
  $A8FC: 85 85     STA $85               
L_A8FE:
  $A8FE: A4 7D     LDY $7D               
COPY_AIRCRAFT_VERTS:
  $A900: 10 03     BPL L_A905            
  $A902: 4C 31 AB  JMP L_AB31            
L_A905:
  $A905: A2 00     LDX #$00              
  $A907: F0 27     BEQ L_A930            
L_A909:
  $A909: BD 00 71  LDA $7100,X           
  $A90C: 9D 1C 1B  STA $1B1C,X           
  $A90F: BD 00 71  LDA $7100,X           
  $A912: 9D 75 1B  STA $1B75,X           
  $A915: BD 54 71  LDA $7154,X           
  $A918: 9D D0 1B  STA $1BD0,X           
  $A91B: BD 54 71  LDA $7154,X           
  $A91E: 9D 2C 1C  STA $1C2C,X           
  $A921: BD A8 71  LDA $71A8,X           
  $A924: 9D 73 1C  STA $1C73,X           
  $A927: BD A8 71  LDA $71A8,X           
  $A92A: 9D BA 1C  STA $1CBA,X           
  $A92D: CA        DEX                   
  $A92E: 10 D9     BPL L_A909            
L_A930:
  $A930: C0 00     CPY #$00              
  $A932: F0 5A     BEQ L_A98E            
  $A934: A2 00     LDX #$00              
  $A936: F0 27     BEQ L_A95F            
L_A938:
  $A938: BD 00 71  LDA $7100,X           
  $A93B: 9D 1C 1B  STA $1B1C,X           
  $A93E: BD 00 71  LDA $7100,X           
  $A941: 9D 75 1B  STA $1B75,X           
  $A944: BD 54 71  LDA $7154,X           
  $A947: 9D D0 1B  STA $1BD0,X           
  $A94A: BD 54 71  LDA $7154,X           
  $A94D: 9D 2C 1C  STA $1C2C,X           
  $A950: BD A8 71  LDA $71A8,X           
  $A953: 9D 73 1C  STA $1C73,X           
  $A956: BD A8 71  LDA $71A8,X           
  $A959: 9D BA 1C  STA $1CBA,X           
  $A95C: CA        DEX                   
  $A95D: 10 D9     BPL L_A938            
L_A95F:
  $A95F: C0 01     CPY #$01              
  $A961: F0 2B     BEQ L_A98E            
  $A963: A2 00     LDX #$00              
  $A965: F0 27     BEQ L_A98E            
L_A967:
  $A967: BD 00 71  LDA $7100,X           
  $A96A: 9D 1C 1B  STA $1B1C,X           
  $A96D: BD 00 71  LDA $7100,X           
  $A970: 9D 75 1B  STA $1B75,X           
  $A973: BD 54 71  LDA $7154,X           
  $A976: 9D D0 1B  STA $1BD0,X           
  $A979: BD 54 71  LDA $7154,X           
  $A97C: 9D 2C 1C  STA $1C2C,X           
  $A97F: BD A8 71  LDA $71A8,X           
  $A982: 9D 73 1C  STA $1C73,X           
  $A985: BD A8 71  LDA $71A8,X           
  $A988: 9D BA 1C  STA $1CBA,X           
  $A98B: CA        DEX                   
  $A98C: 10 D9     BPL L_A967            
L_A98E:
  $A98E: A6 7D     LDX $7D               
  $A990: 86 68     STX $68               
L_A992:
  $A992: A6 68     LDX $68               
  $A994: BD 00 72  LDA $7200,X           
  $A997: D0 03     BNE L_A99C            
  $A999: 4C AB AA  JMP L_AAAB            
L_A99C:
  $A99C: 85 EE     STA $EE               
  $A99E: 85 EF     STA $EF               
  $A9A0: 85 F2     STA $F2               
  $A9A2: BD 03 72  LDA $7203,X           
  $A9A5: 85 60     STA $60               
  $A9A7: BD 06 72  LDA $7206,X           
  $A9AA: 85 B6     STA $B6               
  $A9AC: BD 09 72  LDA $7209,X           
  $A9AF: 85 B7     STA $B7               
  $A9B1: BC 62 EB  LDY $EB62,X           
  $A9B4: B9 62 82  LDA $8262,Y           
  $A9B7: 85 4E     STA $4E               
  $A9B9: B9 5E 82  LDA $825E,Y           
  $A9BC: 46 4E     LSR $4E               
  $A9BE: 6A        ROR A                 
  $A9BF: 46 4E     LSR $4E               
  $A9C1: 6A        ROR A                 
  $A9C2: 49 80     EOR #$80              
  $A9C4: 85 54     STA $54               
  $A9C6: B9 66 82  LDA $8266,Y           
  $A9C9: 85 53     STA $53               
  $A9CB: 38        SEC                   
  $A9CC: A9 00     LDA #$00              
  $A9CE: F9 6A 82  SBC $826A,Y           
  $A9D1: 85 52     STA $52               
  $A9D3: A9 60     LDA #$60               ; '`'
  $A9D5: 8D 0E 3A  STA $3A0E             
  $A9D8: 8D D0 AE  STA $AED0             
  $A9DB: 20 93 AB  JSR BUILD_ROT_MATRIX_TRIG
  $A9DE: A9 A5     LDA #$A5              
  $A9E0: 8D D0 AE  STA $AED0             
  $A9E3: A5 EF     LDA $EF               
  $A9E5: 85 40     STA $40               
  $A9E7: A5 B6     LDA $B6               
  $A9E9: 85 3D     STA $3D               
L_A9EB:
  $A9EB: A6 3D     LDX $3D               
  $A9ED: BD A9 1B  LDA WORLD_Y_BASIS_LO,X
  $A9F0: 85 A9     STA $A9               
  $A9F2: BD 05 1C  LDA WORLD_Y_BASIS_HI,X
  $A9F5: 85 AA     STA $AA               
  $A9F7: AD 6D AF  LDA D_AF6D            
  $A9FA: 85 A8     STA $A8               
  $A9FC: AD 71 AF  LDA D_AF71            
  $A9FF: A4 18     LDY $18               
  $AA01: 20 B6 38  JSR MATH_TRIG_MUL16   
  $AA04: A6 3D     LDX $3D               
  $AA06: A5 A6     LDA $A6               
  $AA08: 9D 16 0E  STA $0E16,X           
  $AA0B: A5 A7     LDA $A7               
  $AA0D: 9D 72 0E  STA $0E72,X           
  $AA10: AD 84 AF  LDA D_AF84            
  $AA13: 85 A8     STA $A8               
  $AA15: AD 88 AF  LDA D_AF88            
  $AA18: A4 19     LDY $19               
  $AA1A: 20 B6 38  JSR MATH_TRIG_MUL16   
  $AA1D: A6 3D     LDX $3D               
  $AA1F: A5 A6     LDA $A6               
  $AA21: 9D CE 0E  STA $0ECE,X           
  $AA24: A5 A7     LDA $A7               
  $AA26: 9D 2A 0F  STA $0F2A,X           
  $AA29: A5 53     LDA $53               
  $AA2B: 85 A8     STA $A8               
  $AA2D: A5 32     LDA $32               
  $AA2F: A4 04     LDY $04               
  $AA31: 20 B6 38  JSR MATH_TRIG_MUL16   
  $AA34: A6 3D     LDX $3D               
  $AA36: A5 A6     LDA $A6               
  $AA38: 9D 86 0F  STA $0F86,X           
  $AA3B: A5 A7     LDA $A7               
  $AA3D: 9D E2 0F  STA $0FE2,X           
  $AA40: C6 3D     DEC $3D               
  $AA42: C6 40     DEC $40               
  $AA44: 10 A5     BPL L_A9EB            
  $AA46: A5 F2     LDA $F2               
  $AA48: 85 40     STA $40               
  $AA4A: A5 B7     LDA $B7               
  $AA4C: 85 3D     STA $3D               
L_AA4E:
  $AA4E: A6 3D     LDX $3D               
  $AA50: BD 61 1C  LDA WORLD_Z_BASIS_LO,X
  $AA53: 85 A9     STA $A9               
  $AA55: BD A8 1C  LDA WORLD_Z_BASIS_HI,X
  $AA58: 85 AA     STA $AA               
  $AA5A: AD FA AE  LDA D_AEFA            
  $AA5D: 85 A8     STA $A8               
  $AA5F: AD FE AE  LDA D_AEFE            
  $AA62: A4 13     LDY $13               
  $AA64: 20 B6 38  JSR MATH_TRIG_MUL16   
  $AA67: A6 3D     LDX $3D               
  $AA69: A5 A6     LDA $A6               
  $AA6B: 9D 3E 10  STA $103E,X           
  $AA6E: A5 A7     LDA $A7               
  $AA70: 9D 85 10  STA $1085,X           
  $AA73: AD 11 AF  LDA D_AF11            
  $AA76: 85 A8     STA $A8               
  $AA78: AD 15 AF  LDA D_AF15            
  $AA7B: A4 14     LDY $14               
  $AA7D: 20 B6 38  JSR MATH_TRIG_MUL16   
  $AA80: A6 3D     LDX $3D               
  $AA82: A5 A6     LDA $A6               
  $AA84: 9D CC 10  STA $10CC,X           
  $AA87: A5 A7     LDA $A7               
  $AA89: 9D 13 11  STA $1113,X           
  $AA8C: AD 28 AF  LDA D_AF28            
  $AA8F: 85 A8     STA $A8               
  $AA91: AD 2C AF  LDA D_AF2C            
  $AA94: A4 17     LDY $17               
  $AA96: 20 B6 38  JSR MATH_TRIG_MUL16   
  $AA99: A6 3D     LDX $3D               
  $AA9B: A5 A6     LDA $A6               
  $AA9D: 9D 5A 11  STA $115A,X           
  $AAA0: A5 A7     LDA $A7               
  $AAA2: 9D A1 11  STA $11A1,X           
  $AAA5: C6 3D     DEC $3D               
  $AAA7: C6 40     DEC $40               
  $AAA9: 10 A3     BPL L_AA4E            
L_AAAB:
  $AAAB: C6 68     DEC $68               
  $AAAD: 30 03     BMI L_AAB2            
  $AAAF: 4C 92 A9  JMP L_A992            
L_AAB2:
  $AAB2: A6 6A     LDX $6A               
  $AAB4: D0 03     BNE L_AAB9            
  $AAB6: 4C 31 AB  JMP L_AB31            
L_AAB9:
  $AAB9: CA        DEX                   
L_AABA:
  $AABA: A9 00     LDA #$00              
  $AABC: 8D E4 AA  STA D_AAE4            
  $AABF: 8D 07 AB  STA D_AB07            
  $AAC2: 8D 2A AB  STA D_AB2A            
  $AAC5: BD 25 0C  LDA $0C25,X           
  $AAC8: 18        CLC                   
  $AAC9: 7D 3D 0E  ADC $0E3D,X           
  $AACC: 90 04     BCC L_AAD2            
  $AACE: EE E4 AA  INC D_AAE4            
  $AAD1: 18        CLC                   
L_AAD2:
  $AAD2: 7D 50 10  ADC $1050,X           
  $AAD5: 9D 1C 1B  STA $1B1C,X           
  $AAD8: BD 97 10  LDA $1097,X           
  $AADB: 7D 99 0E  ADC $0E99,X           
  $AADE: 18        CLC                   
  $AADF: 7D 7E 0C  ADC $0C7E,X           
  $AAE2: 18        CLC                   
  $AAE3: 69 00     ADC #$00              
  $AAE5: 9D 75 1B  STA $1B75,X           
  $AAE8: BD D7 0C  LDA $0CD7,X           
  $AAEB: 18        CLC                   
  $AAEC: 7D F5 0E  ADC $0EF5,X           
  $AAEF: 90 04     BCC L_AAF5            
  $AAF1: EE 07 AB  INC D_AB07            
  $AAF4: 18        CLC                   
L_AAF5:
  $AAF5: 7D DE 10  ADC $10DE,X           
  $AAF8: 9D D0 1B  STA $1BD0,X           
  $AAFB: BD 25 11  LDA $1125,X           
  $AAFE: 7D 51 0F  ADC $0F51,X           
  $AB01: 18        CLC                   
  $AB02: 7D 30 0D  ADC $0D30,X           
  $AB05: 18        CLC                   
  $AB06: 69 00     ADC #$00              
  $AB08: 9D 2C 1C  STA $1C2C,X           
  $AB0B: BD 89 0D  LDA $0D89,X           
  $AB0E: 18        CLC                   
  $AB0F: 7D AD 0F  ADC $0FAD,X           
  $AB12: 90 04     BCC L_AB18            
  $AB14: EE 2A AB  INC D_AB2A            
  $AB17: 18        CLC                   
L_AB18:
  $AB18: 7D 6C 11  ADC $116C,X           
  $AB1B: 9D 73 1C  STA $1C73,X           
  $AB1E: BD B3 11  LDA $11B3,X           
  $AB21: 7D 09 10  ADC $1009,X           
  $AB24: 18        CLC                   
  $AB25: 7D E2 0D  ADC $0DE2,X           
  $AB28: 18        CLC                   
  $AB29: 69 00     ADC #$00              
  $AB2B: 9D BA 1C  STA $1CBA,X           
  $AB2E: CA        DEX                   
  $AB2F: 10 89     BPL L_AABA            
L_AB31:
  $AB31: 18        CLC                   
  $AB32: A9 24     LDA #$24               ; '$'
  $AB34: 65 6A     ADC $6A               
  $AB36: 85 EE     STA $EE               
  $AB38: 85 60     STA $60               
  $AB3A: A9 26     LDA #$26               ; '&'
  $AB3C: 65 6A     ADC $6A               
  $AB3E: 85 EF     STA $EF               
  $AB40: 85 B6     STA $B6               
  $AB42: A9 11     LDA #$11              
  $AB44: 65 6A     ADC $6A               
  $AB46: 85 F2     STA $F2               
  $AB48: 85 B7     STA $B7               
  $AB4A: A9 62     LDA #$62               ; 'b'
  $AB4C: 8D DC AF  STA D_AFDC            
  $AB4F: A9 60     LDA #$60               ; '`'
  $AB51: 8D 0E 3A  STA $3A0E             
  $AB54: AD 37 81  LDA CAM_YAW           
  $AB57: 85 52     STA $52               
  $AB59: AD 38 81  LDA CAM_PITCH         
  $AB5C: 85 53     STA $53               
  $AB5E: AD 39 81  LDA CAM_ROLL          
  $AB61: 85 54     STA $54               
  $AB63: 8D B0 90  STA D_90B0            
  $AB66: 8D 41 91  STA D_9141            
  $AB69: 8D 69 98  STA D_9869            
  $AB6C: 20 93 AB  JSR BUILD_ROT_MATRIX_TRIG
  $AB6F: A5 45     LDA $45               
  $AB71: 8D C6 90  STA D_90C6            
  $AB74: 8D 4B 91  STA D_914B            
  $AB77: 8D 4F 98  STA D_984F            
  $AB7A: A5 47     LDA $47               
  $AB7C: 8D DA 90  STA D_90DA            
  $AB7F: 8D 2B 91  STA D_912B            
  $AB82: 8D 20 98  STA D_9820            
  $AB85: A5 46     LDA $46               
  $AB87: 8D D0 90  STA D_90D0            
  $AB8A: 8D 2D 91  STA D_912D            
  $AB8D: 8D 36 98  STA D_9836            
  $AB90: 4C DB AF  JMP BUILD_SHARED_WORLD_VERTS
BUILD_ROT_MATRIX_TRIG:
  $AB93: A5 52     LDA $52               
  $AB95: AA        TAX                   
  $AB96: 29 7F     AND #$7F              
  $AB98: C9 40     CMP #$40               ; '@'
  $AB9A: D0 03     BNE L_AB9F            
  $AB9C: A9 01     LDA #$01              
  $AB9E: 2C        .byte $2C              ; BIT-skip next instruction
L_AB9F:
  $AB9F: A9 00     LDA #$00              
  $ABA1: 85 02     STA $02               
  $ABA3: BC 88 76  LDY ABS_SIN_TABLE,X   
  $ABA6: 84 2F     STY $2F               
  $ABA8: 18        CLC                   
  $ABA9: 8A        TXA                   
  $ABAA: 69 40     ADC #$40               ; '@'
  $ABAC: 85 35     STA $35               
  $ABAE: AA        TAX                   
  $ABAF: 29 7F     AND #$7F              
  $ABB1: C9 40     CMP #$40               ; '@'
  $ABB3: D0 03     BNE L_ABB8            
  $ABB5: A9 01     LDA #$01              
  $ABB7: 2C        .byte $2C              ; BIT-skip next instruction
L_ABB8:
  $ABB8: A9 00     LDA #$00              
  $ABBA: 85 03     STA $03               
  $ABBC: BC 88 76  LDY ABS_SIN_TABLE,X   
  $ABBF: 84 34     STY $34               
  $ABC1: 84 A5     STY $A5               
  $ABC3: A5 54     LDA $54               
  $ABC5: AA        TAX                   
  $ABC6: 29 7F     AND #$7F              
  $ABC8: C9 40     CMP #$40               ; '@'
  $ABCA: D0 03     BNE L_ABCF            
  $ABCC: A9 01     LDA #$01              
  $ABCE: 2C        .byte $2C              ; BIT-skip next instruction
L_ABCF:
  $ABCF: A9 00     LDA #$00              
  $ABD1: 85 06     STA $06               
  $ABD3: BC 88 76  LDY ABS_SIN_TABLE,X   
  $ABD6: 84 45     STY $45               
  $ABD8: 18        CLC                   
  $ABD9: 8A        TXA                   
  $ABDA: 69 40     ADC #$40               ; '@'
  $ABDC: 85 46     STA $46               
  $ABDE: AA        TAX                   
  $ABDF: 29 7F     AND #$7F              
  $ABE1: C9 40     CMP #$40               ; '@'
  $ABE3: D0 03     BNE L_ABE8            
  $ABE5: A9 01     LDA #$01              
  $ABE7: 2C        .byte $2C              ; BIT-skip next instruction
L_ABE8:
  $ABE8: A9 00     LDA #$00              
  $ABEA: 85 07     STA $07               
  $ABEC: BC 88 76  LDY ABS_SIN_TABLE,X   
  $ABEF: 84 47     STY $47               
  $ABF1: 8A        TXA                   
  $ABF2: 45 35     EOR $35               
  $ABF4: 85 3A     STA $3A               
  $ABF6: A2 00     LDX #$00              
  $ABF8: A5 03     LDA $03               
  $ABFA: 85 1B     STA $1B               
  $ABFC: A5 07     LDA $07               
  $ABFE: 85 1C     STA $1C               
  $AC00: 25 1B     AND $1B               
  $AC02: 85 08     STA $08               
  $AC04: 20 C0 39  JSR MATH_ROT_MUL_CHECK
  $AC07: 85 39     STA $39               
  $AC09: A5 52     LDA $52               
  $AC0B: 45 54     EOR $54               
  $AC0D: 49 FF     EOR #$FF              
  $AC0F: 85 3C     STA $3C               
  $AC11: A5 2F     LDA $2F               
  $AC13: 85 A5     STA $A5               
  $AC15: A4 45     LDY $45               
  $AC17: A5 02     LDA $02               
  $AC19: 85 1B     STA $1B               
  $AC1B: A5 06     LDA $06               
  $AC1D: 85 1C     STA $1C               
  $AC1F: 25 1B     AND $1B               
  $AC21: 85 09     STA $09               
  $AC23: 20 C0 39  JSR MATH_ROT_MUL_CHECK
  $AC26: 85 3B     STA $3B               
  $AC28: A5 53     LDA $53               
  $AC2A: AA        TAX                   
  $AC2B: 29 7F     AND #$7F              
  $AC2D: C9 40     CMP #$40               ; '@'
  $AC2F: D0 03     BNE L_AC34            
  $AC31: A9 01     LDA #$01              
  $AC33: 2C        .byte $2C              ; BIT-skip next instruction
L_AC34:
  $AC34: A9 00     LDA #$00              
  $AC36: 85 04     STA $04               
  $AC38: 8A        TXA                   
  $AC39: BC 88 76  LDY ABS_SIN_TABLE,X   
  $AC3C: 84 32     STY $32               
  $AC3E: 18        CLC                   
  $AC3F: 69 40     ADC #$40               ; '@'
  $AC41: 85 37     STA $37               
  $AC43: AA        TAX                   
  $AC44: 29 7F     AND #$7F              
  $AC46: C9 40     CMP #$40               ; '@'
  $AC48: D0 03     BNE L_AC4D            
  $AC4A: A9 01     LDA #$01              
  $AC4C: 2C        .byte $2C              ; BIT-skip next instruction
L_AC4D:
  $AC4D: A9 00     LDA #$00              
  $AC4F: 85 05     STA $05               
  $AC51: BC 88 76  LDY ABS_SIN_TABLE,X   
  $AC54: 84 36     STY $36               
  $AC56: A5 53     LDA $53               
  $AC58: 45 3C     EOR $3C               
  $AC5A: 8D 9B AC  STA D_AC9B            
  $AC5D: A4 32     LDY $32               
  $AC5F: A5 3B     LDA $3B               
  $AC61: 85 A5     STA $A5               
  $AC63: A2 00     LDX #$00              
  $AC65: A5 09     LDA $09               
  $AC67: 85 1B     STA $1B               
  $AC69: A5 04     LDA $04               
  $AC6B: 85 1C     STA $1C               
  $AC6D: 25 1B     AND $1B               
  $AC6F: 85 0C     STA $0C               
  $AC71: 20 C0 39  JSR MATH_ROT_MUL_CHECK
  $AC74: A8        TAY                   
  $AC75: A5 08     LDA $08               
  $AC77: F0 05     BEQ L_AC7E            
  $AC79: A5 3A     LDA $3A               
  $AC7B: 4C 85 AC  JMP L_AC85            
L_AC7E:
  $AC7E: A5 0C     LDA $0C               
  $AC80: F0 0C     BEQ L_AC8E            
  $AC82: AD 9B AC  LDA D_AC9B            
L_AC85:
  $AC85: 8D 86 AE  STA D_AE86            
  $AC88: A9 01     LDA #$01              
  $AC8A: 85 10     STA $10               
  $AC8C: D0 19     BNE L_ACA7            
L_AC8E:
  $AC8E: A5 3A     LDA $3A               
  $AC90: 85 50     STA $50               
  $AC92: A5 39     LDA $39               
  $AC94: 85 4E     STA $4E               
  $AC96: A9 00     LDA #$00              
  $AC98: 85 10     STA $10               
  $AC9A: A9 00     LDA #$00              
  $AC9C: 20 B8 AF  JSR MATH_ADD_SIGN_MAG 
  $AC9F: 8D 8A AE  STA D_AE8A            
  $ACA2: A5 50     LDA $50               
  $ACA4: 8D 86 AE  STA D_AE86            
L_ACA7:
  $ACA7: A5 46     LDA $46               
  $ACA9: 45 52     EOR $52               
  $ACAB: 85 4A     STA $4A               
  $ACAD: A5 47     LDA $47               
  $ACAF: 85 A5     STA $A5               
  $ACB1: A4 2F     LDY $2F               
  $ACB3: A5 07     LDA $07               
  $ACB5: 85 1B     STA $1B               
  $ACB7: A5 02     LDA $02               
  $ACB9: 85 1C     STA $1C               
  $ACBB: 25 1B     AND $1B               
  $ACBD: 85 0A     STA $0A               
  $ACBF: 20 C0 39  JSR MATH_ROT_MUL_CHECK
  $ACC2: 85 48     STA $48               
  $ACC4: A5 35     LDA $35               
  $ACC6: 45 54     EOR $54               
  $ACC8: 85 4B     STA $4B               
  $ACCA: A5 34     LDA $34               
  $ACCC: 85 A5     STA $A5               
  $ACCE: A4 45     LDY $45               
  $ACD0: A5 03     LDA $03               
  $ACD2: 85 1B     STA $1B               
  $ACD4: A5 06     LDA $06               
  $ACD6: 85 1C     STA $1C               
  $ACD8: 25 1B     AND $1B               
  $ACDA: 85 0B     STA $0B               
  $ACDC: 20 C0 39  JSR MATH_ROT_MUL_CHECK
  $ACDF: 8D 72 AD  STA D_AD72            
  $ACE2: 85 A5     STA $A5               
  $ACE4: A5 53     LDA $53               
  $ACE6: 45 4B     EOR $4B               
  $ACE8: 8D 23 AD  STA D_AD23            
  $ACEB: A4 32     LDY $32               
  $ACED: A5 0B     LDA $0B               
  $ACEF: 85 1B     STA $1B               
  $ACF1: A5 04     LDA $04               
  $ACF3: 85 1C     STA $1C               
  $ACF5: 25 1B     AND $1B               
  $ACF7: 85 0D     STA $0D               
  $ACF9: 20 C0 39  JSR MATH_ROT_MUL_CHECK
  $ACFC: A8        TAY                   
  $ACFD: A5 0A     LDA $0A               
  $ACFF: F0 05     BEQ L_AD06            
  $AD01: A5 4A     LDA $4A               
  $AD03: 4C 0D AD  JMP L_AD0D            
L_AD06:
  $AD06: A5 0C     LDA $0C               
  $AD08: F0 0C     BEQ L_AD16            
  $AD0A: AD 9B AC  LDA D_AC9B            
L_AD0D:
  $AD0D: 8D FA AE  STA D_AEFA            
  $AD10: A9 01     LDA #$01              
  $AD12: 85 13     STA $13               
  $AD14: D0 19     BNE L_AD2F            
L_AD16:
  $AD16: A5 4A     LDA $4A               
  $AD18: 85 50     STA $50               
  $AD1A: A5 48     LDA $48               
  $AD1C: 85 4E     STA $4E               
  $AD1E: A9 00     LDA #$00              
  $AD20: 85 13     STA $13               
  $AD22: A9 00     LDA #$00              
  $AD24: 20 B8 AF  JSR MATH_ADD_SIGN_MAG 
  $AD27: 8D FE AE  STA D_AEFE            
  $AD2A: A5 50     LDA $50               
  $AD2C: 8D FA AE  STA D_AEFA            
L_AD2F:
  $AD2F: A5 4A     LDA $4A               
  $AD31: 49 FF     EOR #$FF              
  $AD33: 45 53     EOR $53               
  $AD35: 8D 7A AD  STA D_AD7A            
  $AD38: A5 4B     LDA $4B               
  $AD3A: 49 FF     EOR #$FF              
  $AD3C: 85 4B     STA $4B               
  $AD3E: A5 48     LDA $48               
  $AD40: 85 A5     STA $A5               
  $AD42: A4 32     LDY $32               
  $AD44: A5 0A     LDA $0A               
  $AD46: 85 1B     STA $1B               
  $AD48: A5 04     LDA $04               
  $AD4A: 85 1C     STA $1C               
  $AD4C: 25 1B     AND $1B               
  $AD4E: 85 0E     STA $0E               
  $AD50: 20 C0 39  JSR MATH_ROT_MUL_CHECK
  $AD53: A8        TAY                   
  $AD54: A5 0B     LDA $0B               
  $AD56: F0 05     BEQ L_AD5D            
  $AD58: A5 4B     LDA $4B               
  $AD5A: 4C 64 AD  JMP L_AD64            
L_AD5D:
  $AD5D: A5 0E     LDA $0E               
  $AD5F: F0 0C     BEQ L_AD6D            
  $AD61: AD 7A AD  LDA D_AD7A            
L_AD64:
  $AD64: 8D 9D AE  STA D_AE9D            
  $AD67: A9 01     LDA #$01              
  $AD69: 85 11     STA $11               
  $AD6B: D0 19     BNE L_AD86            
L_AD6D:
  $AD6D: A5 4B     LDA $4B               
  $AD6F: 85 50     STA $50               
  $AD71: A9 00     LDA #$00              
  $AD73: 85 4E     STA $4E               
  $AD75: A9 00     LDA #$00              
  $AD77: 85 11     STA $11               
  $AD79: A9 00     LDA #$00              
  $AD7B: 20 B8 AF  JSR MATH_ADD_SIGN_MAG 
  $AD7E: 8D A1 AE  STA D_AEA1            
  $AD81: A5 50     LDA $50               
  $AD83: 8D 9D AE  STA D_AE9D            
L_AD86:
  $AD86: A5 3A     LDA $3A               
  $AD88: 45 53     EOR $53               
  $AD8A: 8D C9 AD  STA D_ADC9            
  $AD8D: A5 39     LDA $39               
  $AD8F: 85 A5     STA $A5               
  $AD91: A4 32     LDY $32               
  $AD93: A5 08     LDA $08               
  $AD95: 85 1B     STA $1B               
  $AD97: A5 04     LDA $04               
  $AD99: 85 1C     STA $1C               
  $AD9B: 25 1B     AND $1B               
  $AD9D: 85 0F     STA $0F               
  $AD9F: 20 C0 39  JSR MATH_ROT_MUL_CHECK
  $ADA2: A8        TAY                   
  $ADA3: A5 09     LDA $09               
  $ADA5: F0 05     BEQ L_ADAC            
  $ADA7: A5 3C     LDA $3C               
  $ADA9: 4C B3 AD  JMP L_ADB3            
L_ADAC:
  $ADAC: A5 0F     LDA $0F               
  $ADAE: F0 0C     BEQ L_ADBC            
  $ADB0: AD C9 AD  LDA D_ADC9            
L_ADB3:
  $ADB3: 8D 11 AF  STA D_AF11            
  $ADB6: A9 01     LDA #$01              
  $ADB8: 85 14     STA $14               
  $ADBA: D0 19     BNE L_ADD5            
L_ADBC:
  $ADBC: A5 3C     LDA $3C               
  $ADBE: 85 50     STA $50               
  $ADC0: A5 3B     LDA $3B               
  $ADC2: 85 4E     STA $4E               
  $ADC4: A9 00     LDA #$00              
  $ADC6: 85 14     STA $14               
  $ADC8: A9 00     LDA #$00              
  $ADCA: 20 B8 AF  JSR MATH_ADD_SIGN_MAG 
  $ADCD: 8D 15 AF  STA D_AF15            
  $ADD0: A5 50     LDA $50               
  $ADD2: 8D 11 AF  STA D_AF11            
L_ADD5:
  $ADD5: A5 52     LDA $52               
  $ADD7: 45 37     EOR $37               
  $ADD9: 49 FF     EOR #$FF              
  $ADDB: 8D B4 AE  STA D_AEB4            
  $ADDE: A5 2F     LDA $2F               
  $ADE0: 85 A5     STA $A5               
  $ADE2: A4 36     LDY $36               
  $ADE4: A5 02     LDA $02               
  $ADE6: 85 1B     STA $1B               
  $ADE8: A5 05     LDA $05               
  $ADEA: 85 1C     STA $1C               
  $ADEC: 25 1B     AND $1B               
  $ADEE: 85 12     STA $12               
  $ADF0: 20 C0 39  JSR MATH_ROT_MUL_CHECK
  $ADF3: 8D B8 AE  STA D_AEB8            
  $ADF6: A5 35     LDA $35               
  $ADF8: 45 37     EOR $37               
  $ADFA: 8D 28 AF  STA D_AF28            
  $ADFD: A5 34     LDA $34               
  $ADFF: 85 A5     STA $A5               
  $AE01: A4 36     LDY $36               
  $AE03: A5 03     LDA $03               
  $AE05: 85 1B     STA $1B               
  $AE07: A5 05     LDA $05               
  $AE09: 85 1C     STA $1C               
  $AE0B: 25 1B     AND $1B               
  $AE0D: 85 17     STA $17               
  $AE0F: 20 C0 39  JSR MATH_ROT_MUL_CHECK
  $AE12: 8D 2C AF  STA D_AF2C            
  $AE15: A5 54     LDA $54               
  $AE17: 45 37     EOR $37               
  $AE19: 49 FF     EOR #$FF              
  $AE1B: 8D 6D AF  STA D_AF6D            
  $AE1E: A5 45     LDA $45               
  $AE20: 85 A5     STA $A5               
  $AE22: A4 36     LDY $36               
  $AE24: A5 06     LDA $06               
  $AE26: 85 1B     STA $1B               
  $AE28: A5 05     LDA $05               
  $AE2A: 85 1C     STA $1C               
  $AE2C: 25 1B     AND $1B               
  $AE2E: 85 18     STA $18               
  $AE30: 20 C0 39  JSR MATH_ROT_MUL_CHECK
  $AE33: 8D 71 AF  STA D_AF71            
  $AE36: A5 46     LDA $46               
  $AE38: 45 37     EOR $37               
  $AE3A: 49 FF     EOR #$FF              
  $AE3C: 8D 84 AF  STA D_AF84            
  $AE3F: A5 47     LDA $47               
  $AE41: 85 A5     STA $A5               
  $AE43: A4 36     LDY $36               
  $AE45: A5 07     LDA $07               
  $AE47: 85 1B     STA $1B               
  $AE49: A5 05     LDA $05               
  $AE4B: 85 1C     STA $1C               
  $AE4D: 25 1B     AND $1B               
  $AE4F: 85 19     STA $19               
  $AE51: 20 C0 39  JSR MATH_ROT_MUL_CHECK
  $AE54: 8D 88 AF  STA D_AF88            
  $AE57: A9 85     LDA #$85              
  $AE59: 8D 0E 3A  STA $3A0E             
TRANSFORM_BASIS_AXES:
  $AE5C: A5 EE     LDA $EE               
  $AE5E: 85 40     STA $40               
  $AE60: A5 60     LDA $60               
  $AE62: 85 3D     STA $3D               
L_AE64:
  $AE64: A6 3D     LDX $3D               
  $AE66: BD F7 1A  LDA WORLD_X_BASIS_LO,X
  $AE69: E0 03     CPX #$03              
  $AE6B: 90 0A     BCC L_AE77            
  $AE6D: 85 A9     STA $A9               
  $AE6F: BD 50 1B  LDA WORLD_X_BASIS_HI,X
  $AE72: 85 AA     STA $AA               
  $AE74: 4C 85 AE  JMP L_AE85            
L_AE77:
  $AE77: 38        SEC                   
  $AE78: ED 31 81  SBC CAM_X_LO          
  $AE7B: 85 A9     STA $A9               
  $AE7D: BD 50 1B  LDA WORLD_X_BASIS_HI,X
  $AE80: ED 32 81  SBC CAM_X_HI          
  $AE83: 85 AA     STA $AA               
L_AE85:
  $AE85: A9 00     LDA #$00              
  $AE87: 85 A8     STA $A8               
  $AE89: A9 00     LDA #$00              
  $AE8B: A4 10     LDY $10               
  $AE8D: 20 B6 38  JSR MATH_TRIG_MUL16   
  $AE90: A6 3D     LDX $3D               
  $AE92: A5 A6     LDA $A6               
  $AE94: 9D 00 0C  STA $0C00,X           
  $AE97: A5 A7     LDA $A7               
  $AE99: 9D 59 0C  STA $0C59,X           
  $AE9C: A9 00     LDA #$00              
  $AE9E: 85 A8     STA $A8               
  $AEA0: A9 00     LDA #$00              
  $AEA2: A4 11     LDY $11               
  $AEA4: 20 B6 38  JSR MATH_TRIG_MUL16   
  $AEA7: A6 3D     LDX $3D               
  $AEA9: A5 A6     LDA $A6               
  $AEAB: 9D B2 0C  STA $0CB2,X           
  $AEAE: A5 A7     LDA $A7               
  $AEB0: 9D 0B 0D  STA S_MEMCPY,X        
  $AEB3: A9 00     LDA #$00              
  $AEB5: 85 A8     STA $A8               
  $AEB7: A9 00     LDA #$00              
  $AEB9: A4 12     LDY $12               
  $AEBB: 20 B6 38  JSR MATH_TRIG_MUL16   
  $AEBE: A6 3D     LDX $3D               
  $AEC0: A5 A6     LDA $A6               
  $AEC2: 9D 64 0D  STA $0D64,X           
  $AEC5: A5 A7     LDA $A7               
  $AEC7: 9D BD 0D  STA $0DBD,X           
  $AECA: C6 3D     DEC $3D               
  $AECC: C6 40     DEC $40               
  $AECE: 10 94     BPL L_AE64            
  $AED0: A5 EF     LDA $EF               
  $AED2: 85 40     STA $40               
  $AED4: A5 B6     LDA $B6               
  $AED6: 85 3D     STA $3D               
L_AED8:
  $AED8: A6 3D     LDX $3D               
  $AEDA: BD A9 1B  LDA WORLD_Y_BASIS_LO,X
  $AEDD: E0 03     CPX #$03              
  $AEDF: 90 0A     BCC L_AEEB            
  $AEE1: 85 A9     STA $A9               
  $AEE3: BD 05 1C  LDA WORLD_Y_BASIS_HI,X
  $AEE6: 85 AA     STA $AA               
  $AEE8: 4C F9 AE  JMP L_AEF9            
L_AEEB:
  $AEEB: 38        SEC                   
  $AEEC: ED 33 81  SBC CAM_Y_LO          
  $AEEF: 85 A9     STA $A9               
  $AEF1: BD 05 1C  LDA WORLD_Y_BASIS_HI,X
  $AEF4: ED 34 81  SBC CAM_Y_HI          
  $AEF7: 85 AA     STA $AA               
L_AEF9:
  $AEF9: A9 00     LDA #$00              
  $AEFB: 85 A8     STA $A8               
  $AEFD: A9 00     LDA #$00              
  $AEFF: A4 13     LDY $13               
  $AF01: 20 B6 38  JSR MATH_TRIG_MUL16   
  $AF04: A6 3D     LDX $3D               
  $AF06: A5 A6     LDA $A6               
  $AF08: 9D 16 0E  STA $0E16,X           
  $AF0B: A5 A7     LDA $A7               
  $AF0D: 9D 72 0E  STA $0E72,X           
  $AF10: A9 00     LDA #$00              
  $AF12: 85 A8     STA $A8               
  $AF14: A9 00     LDA #$00              
  $AF16: A4 14     LDY $14               
  $AF18: 20 B6 38  JSR MATH_TRIG_MUL16   
  $AF1B: A6 3D     LDX $3D               
  $AF1D: A5 A6     LDA $A6               
  $AF1F: 9D CE 0E  STA $0ECE,X           
  $AF22: A5 A7     LDA $A7               
  $AF24: 9D 2A 0F  STA $0F2A,X           
  $AF27: A9 00     LDA #$00              
  $AF29: 85 A8     STA $A8               
  $AF2B: A9 00     LDA #$00              
  $AF2D: A4 17     LDY $17               
  $AF2F: 20 B6 38  JSR MATH_TRIG_MUL16   
  $AF32: A6 3D     LDX $3D               
  $AF34: A5 A6     LDA $A6               
  $AF36: 9D 86 0F  STA $0F86,X           
  $AF39: A5 A7     LDA $A7               
  $AF3B: 9D E2 0F  STA $0FE2,X           
  $AF3E: C6 3D     DEC $3D               
  $AF40: C6 40     DEC $40               
  $AF42: 10 94     BPL L_AED8            
  $AF44: A5 F2     LDA $F2               
  $AF46: 85 40     STA $40               
  $AF48: A5 B7     LDA $B7               
  $AF4A: 85 3D     STA $3D               
L_AF4C:
  $AF4C: A6 3D     LDX $3D               
  $AF4E: F0 0D     BEQ L_AF5D            
  $AF50: BD 61 1C  LDA WORLD_Z_BASIS_LO,X
  $AF53: 85 A9     STA $A9               
  $AF55: BD A8 1C  LDA WORLD_Z_BASIS_HI,X
  $AF58: 85 AA     STA $AA               
  $AF5A: 4C 6C AF  JMP L_AF6C            
L_AF5D:
  $AF5D: 38        SEC                   
  $AF5E: A9 00     LDA #$00              
  $AF60: ED 35 81  SBC CAM_Z_LO          
  $AF63: 85 A9     STA $A9               
  $AF65: A9 00     LDA #$00              
  $AF67: ED 36 81  SBC CAM_Z_HI          
  $AF6A: 85 AA     STA $AA               
L_AF6C:
  $AF6C: A9 00     LDA #$00              
  $AF6E: 85 A8     STA $A8               
  $AF70: A9 00     LDA #$00              
  $AF72: A4 18     LDY $18               
  $AF74: 20 B6 38  JSR MATH_TRIG_MUL16   
  $AF77: A6 3D     LDX $3D               
  $AF79: A5 A6     LDA $A6               
  $AF7B: 9D 3E 10  STA $103E,X           
  $AF7E: A5 A7     LDA $A7               
  $AF80: 9D 85 10  STA $1085,X           
  $AF83: A9 00     LDA #$00              
  $AF85: 85 A8     STA $A8               
  $AF87: A9 00     LDA #$00              
  $AF89: A4 19     LDY $19               
  $AF8B: 20 B6 38  JSR MATH_TRIG_MUL16   
  $AF8E: A6 3D     LDX $3D               
  $AF90: A5 A6     LDA $A6               
  $AF92: 9D CC 10  STA $10CC,X           
  $AF95: A5 A7     LDA $A7               
  $AF97: 9D 13 11  STA $1113,X           
  $AF9A: A5 53     LDA $53               
  $AF9C: 85 A8     STA $A8               
  $AF9E: A5 32     LDA $32               
  $AFA0: A4 04     LDY $04               
  $AFA2: 20 B6 38  JSR MATH_TRIG_MUL16   
  $AFA5: A6 3D     LDX $3D               
  $AFA7: A5 A6     LDA $A6               
  $AFA9: 9D 5A 11  STA $115A,X           
  $AFAC: A5 A7     LDA $A7               
  $AFAE: 9D A1 11  STA $11A1,X           
  $AFB1: C6 3D     DEC $3D               
  $AFB3: C6 40     DEC $40               
  $AFB5: 10 95     BPL L_AF4C            
  $AFB7: 60        RTS                   
MATH_ADD_SIGN_MAG:
  $AFB8: 45 50     EOR $50               
  $AFBA: 30 07     BMI L_AFC3            
  $AFBC: 98        TYA                   
  $AFBD: 18        CLC                   
  $AFBE: 65 4E     ADC $4E               
  $AFC0: 85 4E     STA $4E               
  $AFC2: 60        RTS                   
L_AFC3:
  $AFC3: C4 4E     CPY $4E               
  $AFC5: 90 0C     BCC L_AFD3            
  $AFC7: 98        TYA                   
  $AFC8: E5 4E     SBC $4E               
  $AFCA: 48        PHA                   
  $AFCB: A9 FF     LDA #$FF              
  $AFCD: 45 50     EOR $50               
  $AFCF: 85 50     STA $50               
  $AFD1: 68        PLA                   
  $AFD2: 60        RTS                   
L_AFD3:
  $AFD3: A5 4E     LDA $4E               
  $AFD5: 84 4E     STY $4E               
  $AFD7: 38        SEC                   
  $AFD8: E5 4E     SBC $4E               
  $AFDA: 60        RTS                   
BUILD_SHARED_WORLD_VERTS:
  $AFDB: A2 00     LDX #$00              
L_AFDD:
  $AFDD: A9 00     LDA #$00              
  $AFDF: 8D 16 B0  STA D_B016            
  $AFE2: 8D 45 B0  STA D_B045            
  $AFE5: 8D 74 B0  STA D_B074            
  $AFE8: BC EF 1C  LDY WORLD_V_XIDX,X    
  $AFEB: B9 00 0C  LDA $0C00,Y           
  $AFEE: BC 52 1D  LDY WORLD_V_YIDX,X    
  $AFF1: 18        CLC                   
  $AFF2: 79 16 0E  ADC $0E16,Y           
  $AFF5: 90 04     BCC L_AFFB            
  $AFF7: EE 16 B0  INC D_B016            
  $AFFA: 18        CLC                   
L_AFFB:
  $AFFB: BC B5 1D  LDY WORLD_V_ZIDX,X    
  $AFFE: 79 3E 10  ADC $103E,Y           
  $B001: 9D 00 02  STA $0200,X           
  $B004: B9 85 10  LDA $1085,Y           
  $B007: BC 52 1D  LDY WORLD_V_YIDX,X    
  $B00A: 79 72 0E  ADC $0E72,Y           
  $B00D: BC EF 1C  LDY WORLD_V_XIDX,X    
  $B010: 18        CLC                   
  $B011: 79 59 0C  ADC $0C59,Y           
  $B014: 18        CLC                   
  $B015: 69 00     ADC #$00              
  $B017: 9D 00 03  STA $0300,X           
  $B01A: B9 B2 0C  LDA $0CB2,Y           
  $B01D: BC 52 1D  LDY WORLD_V_YIDX,X    
  $B020: 18        CLC                   
  $B021: 79 CE 0E  ADC $0ECE,Y           
  $B024: 90 04     BCC L_B02A            
  $B026: EE 45 B0  INC D_B045            
  $B029: 18        CLC                   
L_B02A:
  $B02A: BC B5 1D  LDY WORLD_V_ZIDX,X    
  $B02D: 79 CC 10  ADC $10CC,Y           
  $B030: 9D 00 04  STA $0400,X           
  $B033: B9 13 11  LDA $1113,Y           
  $B036: BC 52 1D  LDY WORLD_V_YIDX,X    
  $B039: 79 2A 0F  ADC $0F2A,Y           
  $B03C: BC EF 1C  LDY WORLD_V_XIDX,X    
  $B03F: 18        CLC                   
  $B040: 79 0B 0D  ADC S_MEMCPY,Y        
  $B043: 18        CLC                   
  $B044: 69 00     ADC #$00              
  $B046: 9D 00 05  STA $0500,X           
  $B049: B9 64 0D  LDA $0D64,Y           
  $B04C: BC 52 1D  LDY WORLD_V_YIDX,X    
  $B04F: 18        CLC                   
  $B050: 79 86 0F  ADC $0F86,Y           
  $B053: 90 04     BCC L_B059            
  $B055: EE 74 B0  INC D_B074            
  $B058: 18        CLC                   
L_B059:
  $B059: BC B5 1D  LDY WORLD_V_ZIDX,X    
  $B05C: 79 5A 11  ADC $115A,Y           
  $B05F: 9D 00 06  STA $0600,X           
  $B062: B9 A1 11  LDA $11A1,Y           
  $B065: BC 52 1D  LDY WORLD_V_YIDX,X    
  $B068: 79 E2 0F  ADC $0FE2,Y           
  $B06B: BC EF 1C  LDY WORLD_V_XIDX,X    
  $B06E: 18        CLC                   
  $B06F: 79 BD 0D  ADC $0DBD,Y           
  $B072: 18        CLC                   
  $B073: 69 00     ADC #$00              
  $B075: 9D 00 07  STA $0700,X           
  $B078: CA        DEX                   
  $B079: 30 03     BMI BUILD_NEGATED_WORLD_VERTS
  $B07B: 4C DD AF  JMP L_AFDD            
BUILD_NEGATED_WORLD_VERTS:
  $B07E: A9 07     LDA #$07              
  $B080: 85 3D     STA $3D               
  $B082: A9 6A     LDA #$6A               ; 'j'
  $B084: 85 97     STA $97               
L_B086:
  $B086: A6 3D     LDX $3D               
  $B088: BC 18 1E  LDY WORLD_V_NEG_SRC,X 
  $B08B: A6 97     LDX $97               
  $B08D: A9 00     LDA #$00              
  $B08F: 38        SEC                   
  $B090: F9 00 02  SBC $0200,Y           
  $B093: 9D 00 02  STA $0200,X           
  $B096: A9 00     LDA #$00              
  $B098: F9 00 03  SBC $0300,Y           
  $B09B: 9D 00 03  STA $0300,X           
  $B09E: A9 00     LDA #$00              
  $B0A0: 38        SEC                   
  $B0A1: F9 00 04  SBC $0400,Y           
  $B0A4: 9D 00 04  STA $0400,X           
  $B0A7: A9 00     LDA #$00              
  $B0A9: F9 00 05  SBC $0500,Y           
  $B0AC: 9D 00 05  STA $0500,X           
  $B0AF: A9 00     LDA #$00              
  $B0B1: 38        SEC                   
  $B0B2: F9 00 06  SBC $0600,Y           
  $B0B5: 9D 00 06  STA $0600,X           
  $B0B8: A9 00     LDA #$00              
  $B0BA: F9 00 07  SBC $0700,Y           
  $B0BD: 9D 00 07  STA $0700,X           
  $B0C0: C6 97     DEC $97               
  $B0C2: C6 3D     DEC $3D               
  $B0C4: 10 C0     BPL L_B086            
BUILD_SHIFTED_WORLD_VERTS:
  $B0C6: A9 28     LDA #$28               ; '('
  $B0C8: 85 3D     STA $3D               
  $B0CA: A9 93     LDA #$93              
  $B0CC: 85 A5     STA $A5               
L_B0CE:
  $B0CE: A6 3D     LDX $3D               
  $B0D0: BD 45 1E  LDA $1E45,X           
  $B0D3: 85 A6     STA $A6               
  $B0D5: BC 20 1E  LDY WORLD_V_SHIFT_SRC,X
  $B0D8: 84 A7     STY $A7               
  $B0DA: A6 A5     LDX $A5               
  $B0DC: B9 00 02  LDA $0200,Y           
  $B0DF: 9D 00 02  STA $0200,X           
  $B0E2: B9 00 03  LDA $0300,Y           
  $B0E5: A4 A6     LDY $A6               
  $B0E7: C9 00     CMP #$00              
  $B0E9: 30 0A     BMI L_B0F5            
L_B0EB:
  $B0EB: 4A        LSR A                 
  $B0EC: 7E 00 02  ROR $0200,X           
  $B0EF: 88        DEY                   
  $B0F0: D0 F9     BNE L_B0EB            
  $B0F2: 4C FD B0  JMP L_B0FD            
L_B0F5:
  $B0F5: 38        SEC                   
  $B0F6: 6A        ROR A                 
  $B0F7: 7E 00 02  ROR $0200,X           
  $B0FA: 88        DEY                   
  $B0FB: D0 F8     BNE L_B0F5            
L_B0FD:
  $B0FD: 9D 00 03  STA $0300,X           
  $B100: A4 A7     LDY $A7               
  $B102: B9 00 04  LDA $0400,Y           
  $B105: 9D 00 04  STA $0400,X           
  $B108: B9 00 05  LDA $0500,Y           
  $B10B: A4 A6     LDY $A6               
  $B10D: C9 00     CMP #$00              
  $B10F: 30 0A     BMI L_B11B            
L_B111:
  $B111: 4A        LSR A                 
  $B112: 7E 00 04  ROR $0400,X           
  $B115: 88        DEY                   
  $B116: D0 F9     BNE L_B111            
  $B118: 4C 23 B1  JMP L_B123            
L_B11B:
  $B11B: 38        SEC                   
  $B11C: 6A        ROR A                 
  $B11D: 7E 00 04  ROR $0400,X           
  $B120: 88        DEY                   
  $B121: D0 F8     BNE L_B11B            
L_B123:
  $B123: 9D 00 05  STA $0500,X           
  $B126: A4 A7     LDY $A7               
  $B128: B9 00 06  LDA $0600,Y           
  $B12B: 9D 00 06  STA $0600,X           
  $B12E: B9 00 07  LDA $0700,Y           
  $B131: A4 A6     LDY $A6               
  $B133: C9 00     CMP #$00              
  $B135: 30 0A     BMI L_B141            
L_B137:
  $B137: 4A        LSR A                 
  $B138: 7E 00 06  ROR $0600,X           
  $B13B: 88        DEY                   
  $B13C: D0 F9     BNE L_B137            
  $B13E: 4C 49 B1  JMP L_B149            
L_B141:
  $B141: 38        SEC                   
  $B142: 6A        ROR A                 
  $B143: 7E 00 06  ROR $0600,X           
  $B146: 88        DEY                   
  $B147: D0 F8     BNE L_B141            
L_B149:
  $B149: 9D 00 07  STA $0700,X           
  $B14C: C6 A5     DEC $A5               
  $B14E: C6 3D     DEC $3D               
  $B150: 30 03     BMI L_B155            
  $B152: 4C CE B0  JMP L_B0CE            
L_B155:
  $B155: A5 7D     LDA $7D               
  $B157: 10 03     BPL L_B15C            
  $B159: 4C DE B1  JMP L_B1DE            
L_B15C:
  $B15C: A6 6A     LDX $6A               
  $B15E: D0 03     BNE L_B163            
  $B160: 4C DE B1  JMP L_B1DE            
L_B163:
  $B163: CA        DEX                   
L_B164:
  $B164: A9 00     LDA #$00              
  $B166: 8D 8E B1  STA D_B18E            
  $B169: 8D B1 B1  STA D_B1B1            
  $B16C: 8D D4 B1  STA D_B1D4            
  $B16F: BD 25 0C  LDA $0C25,X           
  $B172: 18        CLC                   
  $B173: 7D 3D 0E  ADC $0E3D,X           
  $B176: 90 04     BCC L_B17C            
  $B178: EE 8E B1  INC D_B18E            
  $B17B: 18        CLC                   
L_B17C:
  $B17C: 7D 50 10  ADC $1050,X           
  $B17F: 9D 94 02  STA $0294,X           
  $B182: BD 97 10  LDA $1097,X           
  $B185: 7D 99 0E  ADC $0E99,X           
  $B188: 18        CLC                   
  $B189: 7D 7E 0C  ADC $0C7E,X           
  $B18C: 18        CLC                   
  $B18D: 69 00     ADC #$00              
  $B18F: 9D 94 03  STA $0394,X           
  $B192: BD D7 0C  LDA $0CD7,X           
  $B195: 18        CLC                   
  $B196: 7D F5 0E  ADC $0EF5,X           
  $B199: 90 04     BCC L_B19F            
  $B19B: EE B1 B1  INC D_B1B1            
  $B19E: 18        CLC                   
L_B19F:
  $B19F: 7D DE 10  ADC $10DE,X           
  $B1A2: 9D 94 04  STA $0494,X           
  $B1A5: BD 25 11  LDA $1125,X           
  $B1A8: 7D 51 0F  ADC $0F51,X           
  $B1AB: 18        CLC                   
  $B1AC: 7D 30 0D  ADC $0D30,X           
  $B1AF: 18        CLC                   
  $B1B0: 69 00     ADC #$00              
  $B1B2: 9D 94 05  STA $0594,X           
  $B1B5: BD 89 0D  LDA $0D89,X           
  $B1B8: 18        CLC                   
  $B1B9: 7D AD 0F  ADC $0FAD,X           
  $B1BC: 90 04     BCC L_B1C2            
  $B1BE: EE D4 B1  INC D_B1D4            
  $B1C1: 18        CLC                   
L_B1C2:
  $B1C2: 7D 6C 11  ADC $116C,X           
  $B1C5: 9D 94 06  STA $0694,X           
  $B1C8: BD B3 11  LDA $11B3,X           
  $B1CB: 7D 09 10  ADC $1009,X           
  $B1CE: 18        CLC                   
  $B1CF: 7D E2 0D  ADC $0DE2,X           
  $B1D2: 18        CLC                   
  $B1D3: 69 00     ADC #$00              
  $B1D5: 9D 94 07  STA $0794,X           
  $B1D8: CA        DEX                   
  $B1D9: 30 03     BMI L_B1DE            
  $B1DB: 4C 64 B1  JMP L_B164            
L_B1DE:
  $B1DE: 4C 06 98  JMP L_9806            
SELECT_AIRCRAFT_MODEL_PTR:
  $B1E1: A5 41     LDA $41               
  $B1E3: AA        TAX                   
  $B1E4: 0A        ASL A                 
  $B1E5: 0A        ASL A                 
  $B1E6: 0A        ASL A                 
  $B1E7: 18        CLC                   
  $B1E8: 65 41     ADC $41               
  $B1EA: A8        TAY                   
  $B1EB: A5 6B     LDA $6B               
  $B1ED: 10 3C     BPL L_B22B            
  $B1EF: 29 7F     AND #$7F              
  $B1F1: 85 6B     STA $6B               
  $B1F3: AA        TAX                   
  $B1F4: BD 40 70  LDA AIRCRAFT_MODEL_SLOT2,X
  $B1F7: 99 72 E9  STA $E972,Y           
  $B1FA: 85 30     STA $30               
  $B1FC: BD 44 70  LDA $7044,X           
  $B1FF: 85 31     STA $31               
  $B201: 99 73 E9  STA $E973,Y           
  $B204: A0 00     LDY #$00              
  $B206: A5 6B     LDA $6B               
  $B208: 29 03     AND #$03              
  $B20A: C9 01     CMP #$01              
  $B20C: D0 49     BNE L_B257            
  $B20E: A4 41     LDY $41               
  $B210: A9 00     LDA #$00              
  $B212: 99 00 72  STA $7200,Y           
  $B215: C0 00     CPY #$00              
  $B217: D0 05     BNE L_B21E            
  $B219: 8D 06 A9  STA D_A906            
  $B21C: F0 0C     BEQ L_B22A            
L_B21E:
  $B21E: C0 01     CPY #$01              
  $B220: D0 05     BNE L_B227            
  $B222: 8D 35 A9  STA D_A935            
  $B225: F0 03     BEQ L_B22A            
L_B227:
  $B227: 8D 64 A9  STA D_A964            
L_B22A:
  $B22A: 60        RTS                   
L_B22B:
  $B22B: BD 88 E9  LDA $E988,X           
  $B22E: 99 72 E9  STA $E972,Y           
  $B231: 85 09     STA $09               
  $B233: 85 30     STA $30               
  $B235: BD 8B E9  LDA $E98B,X           
  $B238: 99 73 E9  STA $E973,Y           
  $B23B: 85 0A     STA $0A               
  $B23D: 85 31     STA $31               
  $B23F: A6 6B     LDX $6B               
  $B241: BD 40 70  LDA AIRCRAFT_MODEL_SLOT2,X
  $B244: 85 07     STA $07               
  $B246: BD 44 70  LDA $7044,X           
  $B249: 85 08     STA $08               
  $B24B: BC 48 70  LDY $7048,X           
L_B24E:
  $B24E: 88        DEY                   
  $B24F: B1 07     LDA ($07),Y           
  $B251: 91 09     STA ($09),Y           
  $B253: C0 00     CPY #$00              
  $B255: D0 F7     BNE L_B24E            
L_B257:
  $B257: B1 30     LDA ($30),Y           
  $B259: 85 3D     STA $3D               
  $B25B: E6 30     INC $30               
  $B25D: D0 02     BNE L_B261            
  $B25F: E6 31     INC $31               
L_B261:
  $B261: A5 6A     LDA $6A               
  $B263: 18        CLC                   
  $B264: 69 93     ADC #$93              
  $B266: AA        TAX                   
L_B267:
  $B267: E8        INX                   
  $B268: 8A        TXA                   
  $B269: 91 30     STA ($30),Y           
  $B26B: C8        INY                   
  $B26C: C6 3D     DEC $3D               
  $B26E: 10 F7     BPL L_B267            
  $B270: A6 6B     LDX $6B               
  $B272: BD 4C 70  LDA $704C,X           
  $B275: 85 07     STA $07               
  $B277: BD 50 70  LDA $7050,X           
  $B27A: 85 08     STA $08               
  $B27C: A0 00     LDY #$00              
  $B27E: A6 41     LDX $41               
  $B280: BD 3D B3  LDA D_B33D,X          
  $B283: AA        TAX                   
  $B284: B1 07     LDA ($07),Y           
  $B286: 85 69     STA $69               
  $B288: 9D 06 A9  STA D_A906,X          
  $B28B: C8        INY                   
  $B28C: B1 07     LDA ($07),Y           
  $B28E: 9D 0A A9  STA D_A90A,X          
  $B291: C8        INY                   
  $B292: B1 07     LDA ($07),Y           
  $B294: 9D 10 A9  STA D_A910,X          
  $B297: C8        INY                   
  $B298: B1 07     LDA ($07),Y           
  $B29A: 9D 16 A9  STA D_A916,X          
  $B29D: C8        INY                   
  $B29E: B1 07     LDA ($07),Y           
  $B2A0: 9D 1C A9  STA D_A91C,X          
  $B2A3: C8        INY                   
  $B2A4: B1 07     LDA ($07),Y           
  $B2A6: 9D 22 A9  STA D_A922,X          
  $B2A9: C8        INY                   
  $B2AA: B1 07     LDA ($07),Y           
  $B2AC: 9D 28 A9  STA D_A928,X          
  $B2AF: A9 00     LDA #$00              
  $B2B1: 9D 0B A9  STA D_A90B,X          
  $B2B4: 9D 11 A9  STA D_A911,X          
  $B2B7: 9D 17 A9  STA D_A917,X          
  $B2BA: 9D 1D A9  STA D_A91D,X          
  $B2BD: 9D 23 A9  STA D_A923,X          
  $B2C0: 9D 29 A9  STA D_A929,X          
  $B2C3: 18        CLC                   
  $B2C4: A9 1C     LDA #$1C              
  $B2C6: 65 6A     ADC $6A               
  $B2C8: 9D 0D A9  STA D_A90D,X          
  $B2CB: A9 1B     LDA #$1B              
  $B2CD: 69 00     ADC #$00              
  $B2CF: 9D 0E A9  STA D_A90E,X          
  $B2D2: 18        CLC                   
  $B2D3: A9 75     LDA #$75               ; 'u'
  $B2D5: 65 6A     ADC $6A               
  $B2D7: 9D 13 A9  STA D_A913,X          
  $B2DA: A9 1B     LDA #$1B              
  $B2DC: 69 00     ADC #$00              
  $B2DE: 9D 14 A9  STA D_A914,X          
  $B2E1: 18        CLC                   
  $B2E2: A9 D0     LDA #$D0              
  $B2E4: 65 6A     ADC $6A               
  $B2E6: 9D 19 A9  STA D_A919,X          
  $B2E9: A9 1B     LDA #$1B              
  $B2EB: 69 00     ADC #$00              
  $B2ED: 9D 1A A9  STA D_A91A,X          
  $B2F0: 18        CLC                   
  $B2F1: A9 2C     LDA #$2C               ; ','
  $B2F3: 65 6A     ADC $6A               
  $B2F5: 9D 1F A9  STA D_A91F,X          
  $B2F8: A9 1C     LDA #$1C              
  $B2FA: 69 00     ADC #$00              
  $B2FC: 9D 20 A9  STA D_A920,X          
  $B2FF: 18        CLC                   
  $B300: A9 73     LDA #$73               ; 's'
  $B302: 65 6A     ADC $6A               
  $B304: 9D 25 A9  STA D_A925,X          
  $B307: A9 1C     LDA #$1C              
  $B309: 69 00     ADC #$00              
  $B30B: 9D 26 A9  STA D_A926,X          
  $B30E: 18        CLC                   
  $B30F: A9 BA     LDA #$BA              
  $B311: 65 6A     ADC $6A               
  $B313: 9D 2B A9  STA D_A92B,X          
  $B316: A9 1C     LDA #$1C              
  $B318: 69 00     ADC #$00              
  $B31A: 9D 2C A9  STA D_A92C,X          
  $B31D: A6 41     LDX $41               
  $B31F: A5 69     LDA $69               
  $B321: 9D 00 72  STA $7200,X           
  $B324: 38        SEC                   
  $B325: 65 6A     ADC $6A               
  $B327: 85 6A     STA $6A               
  $B329: 69 24     ADC #$24               ; '$'
  $B32B: 9D 03 72  STA $7203,X           
  $B32E: A9 26     LDA #$26               ; '&'
  $B330: 65 6A     ADC $6A               
  $B332: 9D 06 72  STA $7206,X           
  $B335: A9 11     LDA #$11              
  $B337: 65 6A     ADC $6A               
  $B339: 9D 09 72  STA $7209,X           
  $B33C: 60        RTS                   
D_B33D:
  $B33D:  .byte $00, $2F, $5E                          ; |./^|
D_B340:
  $B340:  .byte $00, $01, $02, $03, $05, $06, $07, $08 ; |........|
  $B348:  .byte $08, $08, $07, $06, $05, $03, $02, $01 ; |........|
  $B350:  .byte $00, $FF, $FE, $FD, $FB, $FA, $F9, $F8 ; |........|
  $B358:  .byte $F8, $F8, $F9, $FA, $FB, $FD, $FE, $FF ; |........|
D_B360:
  $B360:  .byte $08, $08, $07, $06, $05, $03, $02, $01 ; |........|
  $B368:  .byte $00, $FF, $FE, $FD, $FB, $FA, $F9, $F8 ; |........|
  $B370:  .byte $F8, $F8, $F9, $FA, $FB, $FD, $FE, $FF ; |........|
  $B378:  .byte $00, $01, $02, $03, $05, $06, $07, $08 ; |........|
RENDER_ENEMY_AIRCRAFT_3D:
  $B380: A5 67     LDA $67               
  $B382: 10 0F     BPL L_B393            
  $B384: A5 99     LDA $99               
  $B386: 29 FD     AND #$FD              
  $B388: 85 99     STA $99               
  $B38A: A9 FF     LDA #$FF              
  $B38C: 85 7D     STA $7D               
  $B38E: 85 87     STA $87               
  $B390: 4C 6B B5  JMP L_B56B            
L_B393:
  $B393: A2 02     LDX #$02              
L_B395:
  $B395: A9 FF     LDA #$FF              
  $B397: 9D 7F EB  STA $EB7F,X           
  $B39A: 9D 62 EB  STA $EB62,X           
  $B39D: 9D 1C C5  STA D_C51C,X          
  $B3A0: 9D 1F C5  STA D_C51F,X          
  $B3A3: A9 00     LDA #$00              
  $B3A5: 9D 22 C5  STA D_C522,X          
  $B3A8: A4 A2     LDY $A2               
  $B3AA: 10 03     BPL L_B3AF            
  $B3AC: 9D 7C EB  STA $EB7C,X           
L_B3AF:
  $B3AF: CA        DEX                   
  $B3B0: 10 E3     BPL L_B395            
  $B3B2: A9 30     LDA #$30               ; '0'
  $B3B4: 8D D5 A0  STA $A0D5             
  $B3B7: A9 09     LDA #$09              
  $B3B9: 8D D6 A0  STA D_A0D6            
  $B3BC: A9 60     LDA #$60               ; '`'
  $B3BE: 8D 8E A1  STA $A18E             
  $B3C1: 8D DF A1  STA L_A1DF            
  $B3C4: A2 02     LDX #$02              
  $B3C6: A9 FF     LDA #$FF              
  $B3C8: 85 EF     STA $EF               
  $B3CA: 85 F0     STA $F0               
  $B3CC: A9 00     LDA #$00              
  $B3CE: 85 EE     STA $EE               
  $B3D0: 85 7D     STA $7D               
  $B3D2: 85 23     STA $23               
  $B3D4: 85 AB     STA $AB               
L_B3D6:
  $B3D6: BD 6E 82  LDA ENEMY_ACTIVE_FLAGS,X
  $B3D9: 30 03     BMI L_B3DE            
  $B3DB: 4C 85 B4  JMP L_B485            
L_B3DE:
  $B3DE: BD 19 85  LDA D_8519,X          
  $B3E1: 30 03     BMI L_B3E6            
  $B3E3: 4C 85 B4  JMP L_B485            
L_B3E6:
  $B3E6: BD 5C EB  LDA $EB5C,X           
  $B3E9: 86 42     STX $42               
  $B3EB: 8D F4 B3  STA D_B3F4            
  $B3EE: A2 04     LDX #$04              
  $B3F0: 20 82 96  JSR LOAD_TILE_GRID_ORIGIN
  $B3F3: A2 00     LDX #$00              
  $B3F5: A9 02     LDA #$02              
  $B3F7: 85 55     STA $55               
  $B3F9: A9 00     LDA #$00              
  $B3FB: 85 86     STA $86               
  $B3FD: 85 AB     STA $AB               
  $B3FF: 20 C4 A0  JSR TRANSFORM_AND_DRAW_3D_OBJ
  $B402: A4 86     LDY $86               
  $B404: D0 05     BNE L_B40B            
  $B406: A6 42     LDX $42               
  $B408: 4C 85 B4  JMP L_B485            
L_B40B:
  $B40B: A4 42     LDY $42               
  $B40D: 18        CLC                   
  $B40E: 65 94     ADC $94               
  $B410: 99 1C C5  STA D_C51C,Y          
  $B413: 8A        TXA                   
  $B414: A6 42     LDX $42               
  $B416: 65 95     ADC $95               
  $B418: 99 1F C5  STA D_C51F,Y          
  $B41B: D0 1B     BNE L_B438            
  $B41D: BD 1C C5  LDA D_C51C,X          
  $B420: C9 C4     CMP #$C4              
  $B422: A4 7D     LDY $7D               
  $B424: B0 0D     BCS L_B433            
  $B426: C5 F0     CMP $F0               
  $B428: B0 04     BCS L_B42E            
  $B42A: 85 F0     STA $F0               
  $B42C: 84 EF     STY $EF               
L_B42E:
  $B42E: B9 53 EB  LDA $EB53,Y           
  $B431: D0 2E     BNE L_B461            
L_B433:
  $B433: B9 50 EB  LDA $EB50,Y           
  $B436: D0 29     BNE L_B461            
L_B438:
  $B438: C9 02     CMP #$02              
  $B43A: 90 0A     BCC L_B446            
  $B43C: F0 03     BEQ L_B441            
  $B43E: 4C 4B B4  JMP L_B44B            
L_B441:
  $B441: BD 1C C5  LDA D_C51C,X          
  $B444: D0 16     BNE L_B45C            
L_B446:
  $B446: A4 7D     LDY $7D               
  $B448: 4C 33 B4  JMP L_B433            
L_B44B:
  $B44B: C9 08     CMP #$08              
  $B44D: 90 0D     BCC L_B45C            
  $B44F: C9 12     CMP #$12              
  $B451: B0 32     BCS L_B485            
  $B453: 9D 22 C5  STA D_C522,X          
  $B456: 9D 7F EB  STA $EB7F,X           
  $B459: 4C 85 B4  JMP L_B485            
L_B45C:
  $B45C: A4 7D     LDY $7D               
  $B45E: B9 4D EB  LDA $EB4D,Y           
L_B461:
  $B461: 05 EE     ORA $EE               
  $B463: 85 EE     STA $EE               
  $B465: 8A        TXA                   
  $B466: 99 62 EB  STA $EB62,Y           
  $B469: BD 5C EB  LDA $EB5C,X           
  $B46C: 99 59 EB  STA $EB59,Y           
  $B46F: 9D 7F EB  STA $EB7F,X           
  $B472: BD 9A 82  LDA $829A,X           
  $B475: F0 07     BEQ L_B47E            
  $B477: B9 56 EB  LDA $EB56,Y           
  $B47A: 05 23     ORA $23               
  $B47C: 85 23     STA $23               
L_B47E:
  $B47E: A5 7D     LDA $7D               
  $B480: 9D 82 EB  STA $EB82,X           
  $B483: E6 7D     INC $7D               
L_B485:
  $B485: CA        DEX                   
  $B486: 30 03     BMI L_B48B            
  $B488: 4C D6 B3  JMP L_B3D6            
L_B48B:
  $B48B: C6 7D     DEC $7D               
  $B48D: 10 0B     BPL L_B49A            
  $B48F: A9 00     LDA #$00              
  $B491: 85 75     STA $75               
  $B493: 85 76     STA $76               
  $B495: 85 6A     STA $6A               
  $B497: 4C 19 B5  JMP L_B519            
L_B49A:
  $B49A: A5 EE     LDA $EE               
  $B49C: C5 75     CMP $75               
  $B49E: 85 75     STA $75               
  $B4A0: D0 0B     BNE L_B4AD            
  $B4A2: A5 23     LDA $23               
  $B4A4: C5 76     CMP $76               
  $B4A6: 85 76     STA $76               
  $B4A8: D0 07     BNE L_B4B1            
  $B4AA: 4C 19 B5  JMP L_B519            
L_B4AD:
  $B4AD: A5 23     LDA $23               
  $B4AF: 85 76     STA $76               
L_B4B1:
  $B4B1: A2 00     LDX #$00              
  $B4B3: A9 01     LDA #$01              
  $B4B5: 85 85     STA $85               
  $B4B7: 86 6A     STX $6A               
L_B4B9:
  $B4B9: 86 42     STX $42               
  $B4BB: A5 EE     LDA $EE               
  $B4BD: 3D 53 EB  AND $EB53,X           
  $B4C0: A4 42     LDY $42               
  $B4C2: F0 05     BEQ L_B4C9            
L_B4C4:
  $B4C4: 4A        LSR A                 
  $B4C5: 4A        LSR A                 
  $B4C6: 88        DEY                   
  $B4C7: D0 FB     BNE L_B4C4            
L_B4C9:
  $B4C9: C9 02     CMP #$02              
  $B4CB: F0 0D     BEQ L_B4DA            
  $B4CD: C9 01     CMP #$01              
  $B4CF: F0 07     BEQ L_B4D8            
  $B4D1: E4 EF     CPX $EF               
  $B4D3: F0 03     BEQ L_B4D8            
  $B4D5: A9 02     LDA #$02              
  $B4D7: 2C        .byte $2C              ; BIT-skip next instruction
L_B4D8:
  $B4D8: 09 80     ORA #$80              
L_B4DA:
  $B4DA: BC 62 EB  LDY $EB62,X           
  $B4DD: 85 6B     STA $6B               
  $B4DF: B9 9A 82  LDA $829A,Y           
  $B4E2: D0 03     BNE L_B4E7            
  $B4E4: A0 70     LDY #$70               ; 'p'
  $B4E6: 2C        .byte $2C              ; BIT-skip next instruction
L_B4E7:
  $B4E7: A0 72     LDY #$72               ; 'r'
  $B4E9: 8C F6 B1  STY D_B1F6            
  $B4EC: 8C FE B1  STY D_B1FE            
  $B4EF: 8C 4D B2  STY D_B24D            
  $B4F2: 8C 74 B2  STY D_B274            
  $B4F5: 8C 79 B2  STY D_B279            
  $B4F8: 8C 43 B2  STY D_B243            
  $B4FB: 8C 48 B2  STY D_B248            
  $B4FE: C8        INY                   
  $B4FF: 8C B0 B2  STY D_B2B0            
  $B502: BC 5F EB  LDY $EB5F,X           
  $B505: BD 59 EB  LDA $EB59,X           
  $B508: 99 6E E9  STA $E96E,Y           
  $B50B: 86 41     STX $41               
  $B50D: 20 E1 B1  JSR SELECT_AIRCRAFT_MODEL_PTR
  $B510: A6 42     LDX $42               
  $B512: E4 7D     CPX $7D               
  $B514: F0 03     BEQ L_B519            
  $B516: E8        INX                   
  $B517: D0 A0     BNE L_B4B9            
L_B519:
  $B519: A9 A4     LDA #$A4              
  $B51B: 8D 8E A1  STA $A18E             
  $B51E: A9 C9     LDA #$C9              
  $B520: 8D D5 A0  STA $A0D5             
  $B523: A9 E0     LDA #$E0              
  $B525: 8D D6 A0  STA D_A0D6            
  $B528: A9 A5     LDA #$A5              
  $B52A: 8D DF A1  STA L_A1DF            
  $B52D: A6 87     LDX $87               
  $B52F: 30 08     BMI L_B539            
  $B531: BD 7F EB  LDA $EB7F,X           
  $B534: 30 03     BMI L_B539            
  $B536: 4C 6B B5  JMP L_B56B            
L_B539:
  $B539: A9 FF     LDA #$FF              
  $B53B: 85 4E     STA $4E               
  $B53D: 85 50     STA $50               
  $B53F: 85 87     STA $87               
  $B541: A2 02     LDX #$02              
L_B543:
  $B543: BD 7F EB  LDA $EB7F,X           
  $B546: 30 20     BMI L_B568            
  $B548: BD 1F C5  LDA D_C51F,X          
  $B54B: C5 50     CMP $50               
  $B54D: B0 19     BCS L_B568            
  $B54F: F0 0C     BEQ L_B55D            
  $B551: 85 50     STA $50               
  $B553: BD 1C C5  LDA D_C51C,X          
  $B556: 85 4E     STA $4E               
  $B558: 86 87     STX $87               
  $B55A: 4C 68 B5  JMP L_B568            
L_B55D:
  $B55D: BD 1C C5  LDA D_C51C,X          
  $B560: C5 4E     CMP $4E               
  $B562: B0 04     BCS L_B568            
  $B564: 85 4E     STA $4E               
  $B566: 86 87     STX $87               
L_B568:
  $B568: CA        DEX                   
  $B569: 10 D8     BPL L_B543            
L_B56B:
  $B56B: 60        RTS                   
COMPUTE_VISIBLE_GROUND_RANGE:
  $B56C: AD 35 81  LDA CAM_Z_LO          
  $B56F: 85 A9     STA $A9               
  $B571: AD 36 81  LDA CAM_Z_HI          
  $B574: 85 AA     STA $AA               
  $B576: AD 38 81  LDA CAM_PITCH         
  $B579: 30 02     BMI L_B57D            
  $B57B: A9 00     LDA #$00              
L_B57D:
  $B57D: 18        CLC                   
  $B57E: 69 2E     ADC #$2E               ; '.'
  $B580: C9 40     CMP #$40               ; '@'
  $B582: B0 4C     BCS L_B5D0            
  $B584: 85 A8     STA $A8               
  $B586: 8E 8D B5  STX D_B58D            
  $B589: 20 97 38  JSR MATH_TAN_MUL16    
  $B58C: A2 00     LDX #$00              
  $B58E: A5 A7     LDA $A7               
  $B590: 18        CLC                   
  $B591: 69 04     ADC #$04              
  $B593: 4A        LSR A                 
  $B594: 4A        LSR A                 
  $B595: 4A        LSR A                 
  $B596: C9 04     CMP #$04              
  $B598: 90 02     BCC L_B59C            
  $B59A: A9 03     LDA #$03              
L_B59C:
  $B59C: 8D B7 B5  STA D_B5B7            
  $B59F: A8        TAY                   
  $B5A0: F0 12     BEQ L_B5B4            
  $B5A2: A9 00     LDA #$00              
L_B5A4:
  $B5A4: 18        CLC                   
  $B5A5: 7D 40 B3  ADC D_B340,X          
  $B5A8: 88        DEY                   
  $B5A9: D0 F9     BNE L_B5A4            
  $B5AB: C9 00     CMP #$00              
  $B5AD: 10 03     BPL L_B5B2            
  $B5AF: 18        CLC                   
  $B5B0: 69 07     ADC #$07              
L_B5B2:
  $B5B2: 29 F8     AND #$F8              
L_B5B4:
  $B5B4: 85 B2     STA $B2               
  $B5B6: A9 00     LDA #$00              
  $B5B8: F0 13     BEQ L_B5CD            
  $B5BA: A8        TAY                   
  $B5BB: A9 00     LDA #$00              
L_B5BD:
  $B5BD: 18        CLC                   
  $B5BE: 7D 60 B3  ADC D_B360,X          
  $B5C1: 88        DEY                   
  $B5C2: D0 F9     BNE L_B5BD            
  $B5C4: C9 00     CMP #$00              
  $B5C6: 10 03     BPL L_B5CB            
  $B5C8: 18        CLC                   
  $B5C9: 69 07     ADC #$07              
L_B5CB:
  $B5CB: 29 F8     AND #$F8              
L_B5CD:
  $B5CD: 85 B3     STA $B3               
  $B5CF: 60        RTS                   
L_B5D0:
  $B5D0: A9 00     LDA #$00              
  $B5D2: 85 B2     STA $B2               
  $B5D4: 85 B3     STA $B3               
  $B5D6: 60        RTS                   
CLAMP_WORLD_TILE_WINDOW:
  $B5D7: B9 19 EB  LDA $EB19,Y           
  $B5DA: 29 E0     AND #$E0              
  $B5DC: C9 00     CMP #$00              
  $B5DE: F0 0E     BEQ L_B5EE            
  $B5E0: BD 19 EB  LDA $EB19,X           
  $B5E3: 29 FC     AND #$FC              
  $B5E5: 99 19 EB  STA $EB19,Y           
  $B5E8: BD 22 EB  LDA $EB22,X           
  $B5EB: 99 22 EB  STA $EB22,Y           
L_B5EE:
  $B5EE: B9 19 EB  LDA $EB19,Y           
  $B5F1: 29 1F     AND #$1F              
  $B5F3: C9 1D     CMP #$1D              
  $B5F5: 90 08     BCC L_B5FF            
  $B5F7: B9 19 EB  LDA $EB19,Y           
  $B5FA: 29 FC     AND #$FC              
  $B5FC: 99 19 EB  STA $EB19,Y           
L_B5FF:
  $B5FF: B9 22 EB  LDA $EB22,Y           
  $B602: C9 16     CMP #$16              
  $B604: B0 0F     BCS L_B615            
  $B606: B9 19 EB  LDA $EB19,Y           
  $B609: 29 1F     AND #$1F              
  $B60B: 99 19 EB  STA $EB19,Y           
  $B60E: A9 16     LDA #$16              
  $B610: 99 22 EB  STA $EB22,Y           
  $B613: D0 1D     BNE L_B632            
L_B615:
  $B615: C9 19     CMP #$19              
  $B617: 90 19     BCC L_B632            
  $B619: F0 0B     BEQ L_B626            
  $B61B: A9 19     LDA #$19              
  $B61D: 99 22 EB  STA $EB22,Y           
  $B620: B9 19 EB  LDA $EB19,Y           
  $B623: 4C 2B B6  JMP L_B62B            
L_B626:
  $B626: B9 19 EB  LDA $EB19,Y           
  $B629: 10 07     BPL L_B632            
L_B62B:
  $B62B: 29 1F     AND #$1F              
  $B62D: 09 80     ORA #$80              
  $B62F: 99 19 EB  STA $EB19,Y           
L_B632:
  $B632: B9 1C EB  LDA $EB1C,Y           
  $B635: 29 E0     AND #$E0              
  $B637: C9 00     CMP #$00              
  $B639: F0 0E     BEQ L_B649            
  $B63B: BD 1C EB  LDA $EB1C,X           
  $B63E: 29 FC     AND #$FC              
  $B640: 99 1C EB  STA $EB1C,Y           
  $B643: BD 25 EB  LDA $EB25,X           
  $B646: 99 25 EB  STA $EB25,Y           
L_B649:
  $B649: B9 1C EB  LDA $EB1C,Y           
  $B64C: 29 1F     AND #$1F              
  $B64E: C9 1D     CMP #$1D              
  $B650: 90 08     BCC L_B65A            
  $B652: B9 1C EB  LDA $EB1C,Y           
  $B655: 29 FC     AND #$FC              
  $B657: 99 1C EB  STA $EB1C,Y           
L_B65A:
  $B65A: B9 25 EB  LDA $EB25,Y           
  $B65D: C9 16     CMP #$16              
  $B65F: B0 0F     BCS L_B670            
  $B661: B9 1C EB  LDA $EB1C,Y           
  $B664: 29 1F     AND #$1F              
  $B666: 99 1C EB  STA $EB1C,Y           
  $B669: A9 16     LDA #$16              
  $B66B: 99 25 EB  STA $EB25,Y           
  $B66E: D0 1D     BNE L_B68D            
L_B670:
  $B670: C9 19     CMP #$19              
  $B672: 90 19     BCC L_B68D            
  $B674: F0 0B     BEQ L_B681            
  $B676: A9 19     LDA #$19              
  $B678: 99 25 EB  STA $EB25,Y           
  $B67B: B9 1C EB  LDA $EB1C,Y           
  $B67E: 4C 86 B6  JMP L_B686            
L_B681:
  $B681: B9 1C EB  LDA $EB1C,Y           
  $B684: 10 07     BPL L_B68D            
L_B686:
  $B686: 29 1F     AND #$1F              
  $B688: 09 80     ORA #$80              
  $B68A: 99 1C EB  STA $EB1C,Y           
L_B68D:
  $B68D: B9 1F EB  LDA $EB1F,Y           
  $B690: 29 E0     AND #$E0              
  $B692: C9 00     CMP #$00              
  $B694: F0 0E     BEQ L_B6A4            
  $B696: BD 1F EB  LDA $EB1F,X           
  $B699: 29 FC     AND #$FC              
  $B69B: 99 1F EB  STA $EB1F,Y           
  $B69E: BD 28 EB  LDA $EB28,X           
  $B6A1: 99 28 EB  STA $EB28,Y           
L_B6A4:
  $B6A4: B9 1F EB  LDA $EB1F,Y           
  $B6A7: 29 1F     AND #$1F              
  $B6A9: C9 1D     CMP #$1D              
  $B6AB: 90 08     BCC L_B6B5            
  $B6AD: B9 1F EB  LDA $EB1F,Y           
  $B6B0: 29 FC     AND #$FC              
  $B6B2: 99 1F EB  STA $EB1F,Y           
L_B6B5:
  $B6B5: B9 28 EB  LDA $EB28,Y           
  $B6B8: C9 16     CMP #$16              
  $B6BA: B0 0F     BCS L_B6CB            
  $B6BC: B9 1F EB  LDA $EB1F,Y           
  $B6BF: 29 1F     AND #$1F              
  $B6C1: 99 1F EB  STA $EB1F,Y           
  $B6C4: A9 16     LDA #$16              
  $B6C6: 99 28 EB  STA $EB28,Y           
  $B6C9: D0 1D     BNE L_B6E8            
L_B6CB:
  $B6CB: C9 19     CMP #$19              
  $B6CD: 90 19     BCC L_B6E8            
  $B6CF: F0 0B     BEQ L_B6DC            
  $B6D1: A9 19     LDA #$19              
  $B6D3: 99 28 EB  STA $EB28,Y           
  $B6D6: B9 1F EB  LDA $EB1F,Y           
  $B6D9: 4C E1 B6  JMP L_B6E1            
L_B6DC:
  $B6DC: B9 1F EB  LDA $EB1F,Y           
  $B6DF: 10 07     BPL L_B6E8            
L_B6E1:
  $B6E1: 29 1F     AND #$1F              
  $B6E3: 09 80     ORA #$80              
  $B6E5: 99 1F EB  STA $EB1F,Y           
L_B6E8:
  $B6E8: 60        RTS                   
SCAN_KEYBOARD_MATRIX:
  $B6E9: A0 00     LDY #$00              
  $B6EB: 8C 00 DC  STY CIA1_PRA          
  $B6EE: AD 01 DC  LDA CIA1_PRB          
  $B6F1: C9 FF     CMP #$FF              
  $B6F3: D0 08     BNE L_B6FD            
  $B6F5: A9 00     LDA #$00              
  $B6F7: 85 F6     STA $F6               
  $B6F9: A9 FF     LDA #$FF              
  $B6FB: D0 3B     BNE L_B738            
L_B6FD:
  $B6FD: A9 08     LDA #$08              
  $B6FF: 85 FE     STA $FE               
  $B701: A9 FE     LDA #$FE              
L_B703:
  $B703: 48        PHA                   
  $B704: 8D 00 DC  STA CIA1_PRA          
L_B707:
  $B707: AD 01 DC  LDA CIA1_PRB          
  $B70A: CD 01 DC  CMP CIA1_PRB          
  $B70D: D0 F8     BNE L_B707            
  $B70F: A2 08     LDX #$08              
L_B711:
  $B711: 0A        ASL A                 
  $B712: 90 0C     BCC L_B720            
  $B714: C8        INY                   
  $B715: CA        DEX                   
  $B716: D0 F9     BNE L_B711            
  $B718: 68        PLA                   
  $B719: 2A        ROL A                 
  $B71A: C6 FE     DEC $FE               
  $B71C: D0 E5     BNE L_B703            
  $B71E: F0 1A     BEQ L_B73A            
L_B720:
  $B720: 68        PLA                   
  $B721: 98        TYA                   
  $B722: C9 2F     CMP #$2F               ; '/'
  $B724: F0 1F     BEQ L_B745            
  $B726: C9 2C     CMP #$2C               ; ','
  $B728: F0 4A     BEQ L_B774            
  $B72A: C5 FB     CMP $FB               
  $B72C: F0 0C     BEQ L_B73A            
  $B72E: B9 8B B7  LDA D_B78B,Y          
  $B731: 85 FC     STA $FC               
  $B733: A9 00     LDA #$00              
  $B735: 85 F6     STA $F6               
  $B737: 98        TYA                   
L_B738:
  $B738: 85 FB     STA $FB               
L_B73A:
  $B73A: A9 FF     LDA #$FF              
  $B73C: 8D 00 DC  STA CIA1_PRA          
  $B73F: 60        RTS                   
L_B740:
  $B740: 84 FB     STY $FB               
  $B742: 4C 3A B7  JMP L_B73A            
L_B745:
  $B745: AD C8 C5  LDA D_C5C8            
  $B748: 10 F0     BPL L_B73A            
  $B74A: A5 F6     LDA $F6               
  $B74C: F0 08     BEQ L_B756            
  $B74E: C9 20     CMP #$20               ; ' '
  $B750: F0 06     BEQ L_B758            
  $B752: E6 F6     INC $F6               
  $B754: D0 E4     BNE L_B73A            
L_B756:
  $B756: E6 F6     INC $F6               
L_B758:
  $B758: A5 6E     LDA $6E               
  $B75A: C9 1D     CMP #$1D              
  $B75C: F0 E2     BEQ L_B740            
  $B75E: E6 6E     INC $6E               
L_B760:
  $B760: 84 FB     STY $FB               
  $B762: A4 6E     LDY $6E               
  $B764: B9 C8 77  LDA THROTTLE_SPR_Y_TBL,Y
  $B767: 8D 83 88  STA D_8883            
  $B76A: 18        CLC                   
  $B76B: 98        TYA                   
  $B76C: 69 06     ADC #$06              
  $B76E: 8D 45 81  STA ENGINE_STATE      
  $B771: 4C 3A B7  JMP L_B73A            
L_B774:
  $B774: A5 F6     LDA $F6               
  $B776: F0 08     BEQ L_B780            
  $B778: C9 20     CMP #$20               ; ' '
  $B77A: F0 06     BEQ L_B782            
  $B77C: E6 F6     INC $F6               
  $B77E: D0 BA     BNE L_B73A            
L_B780:
  $B780: E6 F6     INC $F6               
L_B782:
  $B782: A5 6E     LDA $6E               
  $B784: F0 BA     BEQ L_B740            
  $B786: C6 6E     DEC $6E               
  $B788: 4C 60 B7  JMP L_B760            
D_B78B:
  $B78B:  .byte $FF                                    ; |.|
D_B78C:
  $B78C:  .byte $08                                    ; |.|
D_B78D:
  $B78D:  .byte $07                                    ; |.|
D_B78E:
  $B78E:  .byte $06                                    ; |.|
D_B78F:
  $B78F:  .byte $09, $1F, $1A, $0E, $11, $FF, $FF, $FF ; |........|
  $B797:  .byte $1B, $FF, $FF, $FF, $18, $FF, $FF, $19 ; |........|
  $B79F:  .byte $16, $FF, $FF, $14, $17, $FF, $FF, $03 ; |........|
  $B7A7:  .byte $15, $FF, $FF, $FF, $12, $FF, $FF, $04 ; |........|
  $B7AF:  .byte $02, $FF, $FF, $13, $05, $FF, $FF, $1C ; |........|
  $B7B7:  .byte $2D, $FF, $FF, $2B, $FF, $FF, $FF, $01 ; |-..+....|
  $B7BF:  .byte $0C, $FF, $FF, $0D, $0F, $FF, $FF, $0A ; |........|
  $B7C7:  .byte $1E, $FF, $10, $1D, $00, $00, $00, $00 ; |........|
D_B7CF:
  $B7CF:  .byte $FF                                    ; |.|
D_B7D0:
  $B7D0:  .byte $FF                                    ; |.|
D_B7D1:
  $B7D1:  .byte $7E                                    ; |~|
D_B7D2:
  $B7D2:  .byte $7E                                    ; |~|
D_B7D3:
  $B7D3:  .byte $00, $00, $00, $00                     ; |....|
D_B7D7:
  $B7D7:  .byte $00                                    ; |.|
D_B7D8:
  $B7D8:  .byte $00, $01, $02, $03                     ; |....|
D_B7DC:
  $B7DC:  .byte $1D, $1B                               ; |..|
D_B7DE:
  $B7DE:  .byte $0A, $1A                               ; |..|
D_B7E0:
  $B7E0:  .byte $1E, $1C                               ; |..|
D_B7E2:
  $B7E2:  .byte $00, $00, $A2, $4F, $AD, $12, $D0, $C9 ; |...O....|
  $B7EA:  .byte $F2, $90, $F9, $A9, $30, $85, $01, $A9 ; |....0...|
  $B7F2:  .byte $00, $9D, $60, $D5, $9D, $A0, $D6, $9D ; |..`.....|
  $B7FA:  .byte $E0, $D7, $9D, $20, $D9, $9D, $60, $DA ; |... ..`.|
  $B802:  .byte $9D, $A0, $DB, $9D, $E0, $DC, $CA, $10 ; |........|
  $B80A:  .byte $E8, $A9, $35, $85, $01, $60           ; |..5..`|
CLEAR_MFD_WINDOW:
  $B810: A2 67     LDX #$67               ; 'g'
  $B812: A9 30     LDA #$30               ; '0'
  $B814: 85 01     STA CPU_PORT          
  $B816: A9 00     LDA #$00              
L_B818:
  $B818: 9D 08 D6  STA $D608,X           
  $B81B: 9D 48 D7  STA $D748,X           
  $B81E: 9D 88 D8  STA $D888,X           
  $B821: 9D C8 D9  STA $D9C8,X           
  $B824: 9D 08 DB  STA $DB08,X           
  $B827: 9D 48 DC  STA $DC48,X           
  $B82A: CA        DEX                   
  $B82B: 10 EB     BPL L_B818            
  $B82D: A9 35     LDA #$35               ; '5'
  $B82F: 85 01     STA CPU_PORT          
  $B831: 60        RTS                   
UPDATE_COCKPIT_INSTRUMENTS:
  $B832: 20 5C C3  JSR HUD_SET_TEXT_NORMAL_MODE
  $B835: 20 57 C3  JSR HUD_DISABLE_SIGN_AND_NORMAL
  $B838: AD 51 81  LDA SPEED_BRAKE_STATE 
  $B83B: 8D F2 83  STA $83F2             
  $B83E: A5 E9     LDA FLAPS_STATE       
  $B840: 8D F3 83  STA $83F3             
  $B843: A0 03     LDY #$03              
L_B845:
  $B845: B9 F0 83  LDA BAY_DOOR_STATE,Y  
  $B848: D9 D3 B7  CMP D_B7D3,Y          
  $B84B: F0 18     BEQ L_B865            
  $B84D: 99 D3 B7  STA D_B7D3,Y          
  $B850: BE D8 B7  LDX D_B7D8,Y          
  $B853: 8C 64 B8  STY D_B864            
  $B856: C9 00     CMP #$00              
  $B858: F0 06     BEQ L_B860            
  $B85A: 20 82 C4  JSR SET_COCKPIT_LAMP_ON
  $B85D: 4C 63 B8  JMP L_B863            
L_B860:
  $B860: 20 85 C4  JSR SET_COCKPIT_LAMP_OFF
L_B863:
  $B863: A0 00     LDY #$00              
L_B865:
  $B865: 88        DEY                   
  $B866: 10 DD     BPL L_B845            
  $B868: A0 01     LDY #$01              
L_B86A:
  $B86A: B9 F8 00  LDA ECM_STATE,Y       
  $B86D: D9 E2 B7  CMP D_B7E2,Y          
  $B870: D0 05     BNE L_B877            
  $B872: 2C 97 E9  BIT $E997             
  $B875: F0 37     BEQ L_B8AE            
L_B877:
  $B877: 99 E2 B7  STA D_B7E2,Y          
  $B87A: BE DC B7  LDX D_B7DC,Y          
  $B87D: C9 00     CMP #$00              
  $B87F: D0 02     BNE L_B883            
  $B881: F0 1E     BEQ L_B8A1            
L_B883:
  $B883: 2C 97 E9  BIT $E997             
  $B886: D0 10     BNE L_B898            
  $B888: 2C 96 E9  BIT $E996             
  $B88B: F0 06     BEQ L_B893            
  $B88D: BE DE B7  LDX D_B7DE,Y          
  $B890: 4C 9E B8  JMP L_B89E            
L_B893:
  $B893: BE E0 B7  LDX D_B7E0,Y          
  $B896: D0 06     BNE L_B89E            
L_B898:
  $B898: A5 DA     LDA FRAME_COUNTER     
  $B89A: 29 01     AND #$01              
  $B89C: F0 03     BEQ L_B8A1            
L_B89E:
  $B89E: A9 01     LDA #$01              
  $B8A0: 2C        .byte $2C              ; BIT-skip next instruction
L_B8A1:
  $B8A1: A9 00     LDA #$00              
  $B8A3: 8D AA C4  STA D_C4AA            
  $B8A6: 8C AD B8  STY D_B8AD            
  $B8A9: 20 8A C4  JSR DRAW_COCKPIT_LAMP 
  $B8AC: A0 00     LDY #$00              
L_B8AE:
  $B8AE: 88        DEY                   
  $B8AF: 10 B9     BPL L_B86A            
  $B8B1: A5 FA     LDA DECOY_TRIGGER     
  $B8B3: C9 00     CMP #$00              
  $B8B5: F0 0B     BEQ L_B8C2            
  $B8B7: 8D B4 B8  STA D_B8B4            
  $B8BA: 8D AA C4  STA D_C4AA            
  $B8BD: A2 0B     LDX #$0B              
  $B8BF: 20 8A C4  JSR DRAW_COCKPIT_LAMP 
L_B8C2:
  $B8C2: A2 09     LDX #$09              
  $B8C4: AD 7E 5B  LDA $5B7E             
  $B8C7: C9 00     CMP #$00              
  $B8C9: D0 04     BNE L_B8CF            
  $B8CB: C9 01     CMP #$01              
  $B8CD: D0 08     BNE L_B8D7            
L_B8CF:
  $B8CF: 8D C8 B8  STA D_B8C8            
  $B8D2: C9 00     CMP #$00              
  $B8D4: 20 B1 C2  JSR BLINK_COCKPIT_LAMP
L_B8D7:
  $B8D7: AD 7D 5B  LDA $5B7D             
  $B8DA: C9 00     CMP #$00              
  $B8DC: D0 05     BNE L_B8E3            
  $B8DE: 2C 97 E9  BIT $E997             
  $B8E1: F0 45     BEQ L_B928            
L_B8E3:
  $B8E3: 8D DB B8  STA D_B8DB            
  $B8E6: A2 08     LDX #$08              
  $B8E8: C9 00     CMP #$00              
  $B8EA: D0 06     BNE L_B8F2            
  $B8EC: 20 66 C7  JSR SFX_SILENCE_VOICE3
  $B8EF: 4C 20 B9  JMP L_B920            
L_B8F2:
  $B8F2: 2C 97 E9  BIT $E997             
  $B8F5: D0 20     BNE L_B917            
  $B8F7: 2C 96 E9  BIT $E996             
  $B8FA: F0 08     BEQ L_B904            
  $B8FC: 20 EC 7B  JSR SFX_PLAY_VOICE3_TONE_B
  $B8FF: A2 08     LDX #$08              
  $B901: 4C 1D B9  JMP L_B91D            
L_B904:
  $B904: 2C 98 E9  BIT $E998             
  $B907: F0 07     BEQ L_B910            
  $B909: 20 FD 7B  JSR SFX_PLAY_VOICE3_HI_BEEP
  $B90C: A2 18     LDX #$18              
  $B90E: D0 0D     BNE L_B91D            
L_B910:
  $B910: 20 F9 7B  JSR SFX_PLAY_VOICE3_LO_BEEP
  $B913: A2 19     LDX #$19              
  $B915: D0 06     BNE L_B91D            
L_B917:
  $B917: A5 DA     LDA FRAME_COUNTER     
  $B919: 29 01     AND #$01              
  $B91B: F0 03     BEQ L_B920            
L_B91D:
  $B91D: A9 01     LDA #$01              
  $B91F: 2C        .byte $2C              ; BIT-skip next instruction
L_B920:
  $B920: A9 00     LDA #$00              
  $B922: 8D AA C4  STA D_C4AA            
  $B925: 20 8A C4  JSR DRAW_COCKPIT_LAMP 
L_B928:
  $B928: AD E5 83  LDA $83E5             
  $B92B: C9 02     CMP #$02              
  $B92D: D0 06     BNE L_B935            
  $B92F: 20 6D FD  JSR UPDATE_MFD_TACTICAL_MAP
  $B932: 4C 3F B9  JMP L_B93F            
L_B935:
  $B935: AD E5 83  LDA $83E5             
  $B938: C9 04     CMP #$04              
  $B93A: D0 03     BNE L_B93F            
  $B93C: 20 3C 7A  JSR SWAP_VIEWPORT_BUFFER
L_B93F:
  $B93F: A5 88     LDA TARGET_MODE_STATE 
  $B941: C9 05     CMP #$05              
  $B943: B0 03     BCS L_B948            
  $B945: A9 01     LDA #$01              
  $B947: 2C        .byte $2C              ; BIT-skip next instruction
L_B948:
  $B948: A9 00     LDA #$00              
  $B94A: 8D AA C4  STA D_C4AA            
  $B94D: A2 11     LDX #$11              
  $B94F: 20 8A C4  JSR DRAW_COCKPIT_LAMP 
  $B952: A5 88     LDA TARGET_MODE_STATE 
  $B954: C9 05     CMP #$05              
  $B956: B0 03     BCS L_B95B            
  $B958: A2 04     LDX #$04              
  $B95A: 2C        .byte $2C              ; BIT-skip next instruction
L_B95B:
  $B95B: A2 20     LDX #$20               ; ' '
  $B95D: 20 82 C4  JSR SET_COCKPIT_LAMP_ON
  $B960: 18        CLC                   
  $B961: A9 00     LDA #$00              
  $B963: AC F0 83  LDY BAY_DOOR_STATE    
  $B966: F0 02     BEQ L_B96A            
  $B968: 69 03     ADC #$03              
L_B96A:
  $B96A: AC F1 83  LDY LANDING_GEAR_STATE
  $B96D: F0 02     BEQ L_B971            
  $B96F: 69 03     ADC #$03              
L_B971:
  $B971: A4 88     LDY TARGET_MODE_STATE 
  $B973: C0 05     CPY #$05              
  $B975: B0 02     BCS L_B979            
  $B977: 69 06     ADC #$06              
L_B979:
  $B979: A8        TAY                   
  $B97A: AD FA 83  LDA $83FA             
  $B97D: F0 01     BEQ L_B980            
  $B97F: C8        INY                   
L_B980:
  $B980: A5 F8     LDA ECM_STATE         
  $B982: 29 01     AND #$01              
  $B984: 05 FA     ORA DECOY_TRIGGER     
  $B986: F0 02     BEQ L_B98A            
  $B988: C8        INY                   
  $B989: C8        INY                   
L_B98A:
  $B98A: A5 F9     LDA IR_JAMMER_STATE   
  $B98C: 29 01     AND #$01              
  $B98E: F0 01     BEQ L_B991            
  $B990: C8        INY                   
L_B991:
  $B991: A2 05     LDX #$05              
L_B993:
  $B993: AD 35 82  LDA PLAYER_Z_HI       
  $B996: DD 61 E9  CMP $E961,X           
  $B999: F0 04     BEQ L_B99F            
  $B99B: B0 0A     BCS L_B9A7            
  $B99D: 90 0B     BCC L_B9AA            
L_B99F:
  $B99F: AD 09 82  LDA PLAYER_Z_LO       
  $B9A2: DD 5B E9  CMP $E95B,X           
  $B9A5: 90 03     BCC L_B9AA            
L_B9A7:
  $B9A7: CA        DEX                   
  $B9A8: 10 E9     BPL L_B993            
L_B9AA:
  $B9AA: 18        CLC                   
  $B9AB: 98        TYA                   
  $B9AC: 7D 67 E9  ADC $E967,X           
  $B9AF: A8        TAY                   
  $B9B0: AD 45 81  LDA ENGINE_STATE      
  $B9B3: C9 1C     CMP #$1C              
  $B9B5: 90 06     BCC L_B9BD            
  $B9B7: C8        INY                   
  $B9B8: C9 20     CMP #$20               ; ' '
  $B9BA: 90 01     BCC L_B9BD            
  $B9BC: C8        INY                   
L_B9BD:
  $B9BD: C0 0A     CPY #$0A              
  $B9BF: 90 02     BCC L_B9C3            
  $B9C1: A0 09     LDY #$09              
L_B9C3:
  $B9C3: 98        TYA                   
  $B9C4: C8        INY                   
  $B9C5: 84 C6     STY $C6               
  $B9C7: 20 C6 C4  JSR DRAW_STEALTH_BAR_METER
  $B9CA: AD 7D 5B  LDA $5B7D             
  $B9CD: 29 07     AND #$07              
  $B9CF: D0 0C     BNE L_B9DD            
  $B9D1: AD F1 83  LDA LANDING_GEAR_STATE
  $B9D4: D0 07     BNE L_B9DD            
  $B9D6: AD EC 83  LDA ACTIVE_WEAPON     
  $B9D9: C9 FF     CMP #$FF              
  $B9DB: F0 05     BEQ L_B9E2            
L_B9DD:
  $B9DD: A9 00     LDA #$00              
  $B9DF: 8D FF 04  STA $04FF             
L_B9E2:
  $B9E2: A2 10     LDX #$10              
  $B9E4: AD FF 04  LDA $04FF             
  $B9E7: 20 B1 C2  JSR BLINK_COCKPIT_LAMP
  $B9EA: AD F7 83  LDA VIEW_FRONT_FLAG   
  $B9ED: D0 11     BNE L_BA00            
  $B9EF: A5 99     LDA $99               
  $B9F1: 29 FC     AND #$FC              
  $B9F3: 85 99     STA $99               
  $B9F5: A4 80     LDY $80               
  $B9F7: F0 04     BEQ L_B9FD            
  $B9F9: 29 F8     AND #$F8              
  $B9FB: 85 99     STA $99               
L_B9FD:
  $B9FD: 4C C9 BA  JMP L_BAC9            
L_BA00:
  $BA00: A5 99     LDA $99               
  $BA02: 09 01     ORA #$01              
  $BA04: 85 99     STA $99               
  $BA06: 20 4C C3  JSR HUD_SET_TEXT_INVERT_MODE
  $BA09: A9 67     LDA #$67               ; 'g'
  $BA0B: 85 D4     STA HUD_STR_PTR_LO    
  $BA0D: A9 59     LDA #$59               ; 'Y'
  $BA0F: 85 D5     STA HUD_STR_PTR_HI    
  $BA11: A9 0C     LDA #$0C              
  $BA13: 85 22     STA $22               
  $BA15: A9 18     LDA #$18              
  $BA17: 85 15     STA $15               
  $BA19: 20 DB C2  JSR VIEWPORT_PRINT_STR
  $BA1C: A9 60     LDA #$60               ; '`'
  $BA1E: 85 D4     STA HUD_STR_PTR_LO    
  $BA20: A9 59     LDA #$59               ; 'Y'
  $BA22: 85 D5     STA HUD_STR_PTR_HI    
  $BA24: A9 0C     LDA #$0C              
  $BA26: 85 22     STA $22               
  $BA28: A9 08     LDA #$08              
  $BA2A: 85 15     STA $15               
  $BA2C: 20 DB C2  JSR VIEWPORT_PRINT_STR
  $BA2F: A9 00     LDA #$00              
  $BA31: F0 16     BEQ L_BA49            
  $BA33: A9 BC     LDA #$BC              
  $BA35: 85 D4     STA HUD_STR_PTR_LO    
  $BA37: A9 59     LDA #$59               ; 'Y'
  $BA39: 85 D5     STA HUD_STR_PTR_HI    
  $BA3B: A9 02     LDA #$02              
  $BA3D: 85 22     STA $22               
  $BA3F: A9 0C     LDA #$0C              
  $BA41: 85 15     STA $15               
  $BA43: 20 DB C2  JSR VIEWPORT_PRINT_STR
  $BA46: CE 30 BA  DEC D_BA30            
L_BA49:
  $BA49: 20 47 C3  JSR HUD_ENABLE_SIGN_AND_INVERT
  $BA4C: A9 0E     LDA #$0E              
  $BA4E: 85 15     STA $15               
  $BA50: A9 0C     LDA #$0C              
  $BA52: 85 22     STA $22               
  $BA54: A0 03     LDY #$03              
  $BA56: AD 69 82  LDA PLAYER_PITCH      
  $BA59: 20 E3 C4  JSR HUD_PRINT_HEADING_DEGREES
  $BA5C: A9 1D     LDA #$1D              
  $BA5E: 85 15     STA $15               
  $BA60: A0 03     LDY #$03              
  $BA62: AD 6D 82  LDA PLAYER_ROLL       
  $BA65: 20 E3 C4  JSR HUD_PRINT_HEADING_DEGREES
  $BA68: AD EC 83  LDA ACTIVE_WEAPON     
  $BA6B: C9 FF     CMP #$FF              
  $BA6D: F0 54     BEQ L_BAC3            
  $BA6F: AC 04 98  LDY D_9804            
  $BA72: F0 4F     BEQ L_BAC3            
  $BA74: B9 56 F0  LDA $F056,Y           
  $BA77: 29 04     AND #$04              
  $BA79: F0 48     BEQ L_BAC3            
  $BA7B: A9 02     LDA #$02              
  $BA7D: 85 22     STA $22               
  $BA7F: A9 0B     LDA #$0B              
  $BA81: 85 15     STA $15               
  $BA83: A0 83     LDY #$83              
  $BA85: AD 30 7A  LDA CAMERA_FILM_LO    
  $BA88: 85 0B     STA $0B               
  $BA8A: AD 31 7A  LDA CAMERA_FILM_HI    
  $BA8D: 85 0C     STA $0C               
  $BA8F: 20 65 C3  JSR HUD_PRINT_SIGNED_DECIMAL
  $BA92: A9 1D     LDA #$1D              
  $BA94: 85 15     STA $15               
  $BA96: A0 83     LDY #$83              
  $BA98: AD 8A F1  LDA RECON_TARGET_FILM_LO
  $BA9B: 85 0B     STA $0B               
  $BA9D: AD 8B F1  LDA RECON_TARGET_FILM_HI
  $BAA0: 85 0C     STA $0C               
  $BAA2: 20 65 C3  JSR HUD_PRINT_SIGNED_DECIMAL
  $BAA5: A9 07     LDA #$07              
  $BAA7: 85 15     STA $15               
  $BAA9: A9 F2     LDA #$F2              
  $BAAB: 85 D4     STA HUD_STR_PTR_LO    
  $BAAD: A9 5A     LDA #$5A               ; 'Z'
  $BAAF: 85 D5     STA HUD_STR_PTR_HI    
  $BAB1: 20 DB C2  JSR VIEWPORT_PRINT_STR
  $BAB4: A9 19     LDA #$19              
  $BAB6: 85 15     STA $15               
  $BAB8: A9 F8     LDA #$F8              
  $BABA: 85 D4     STA HUD_STR_PTR_LO    
  $BABC: A9 5A     LDA #$5A               ; 'Z'
  $BABE: 85 D5     STA HUD_STR_PTR_HI    
  $BAC0: 20 DB C2  JSR VIEWPORT_PRINT_STR
L_BAC3:
  $BAC3: 20 5C C3  JSR HUD_SET_TEXT_NORMAL_MODE
  $BAC6: 20 57 C3  JSR HUD_DISABLE_SIGN_AND_NORMAL
L_BAC9:
  $BAC9: AD ED 83  LDA HUD_REDRAW_FLAG   
  $BACC: D0 03     BNE L_BAD1            
  $BACE: 4C 49 BB  JMP L_BB49            
L_BAD1:
  $BAD1: AD E6 83  LDA $83E6             
  $BAD4: C9 08     CMP #$08              
  $BAD6: F0 03     BEQ L_BADB            
  $BAD8: 20 10 B8  JSR CLEAR_MFD_WINDOW  
L_BADB:
  $BADB: A9 09     LDA #$09              
  $BADD: 85 22     STA $22               
  $BADF: A9 00     LDA #$00              
  $BAE1: 85 0C     STA $0C               
  $BAE3: A2 04     LDX #$04              
  $BAE5: 86 3D     STX $3D               
L_BAE7:
  $BAE7: A6 3D     LDX $3D               
  $BAE9: D0 02     BNE L_BAED            
  $BAEB: C6 22     DEC $22               
L_BAED:
  $BAED: BD D7 59  LDA $59D7,X           
  $BAF0: 85 D4     STA HUD_STR_PTR_LO    
  $BAF2: BD DC 59  LDA $59DC,X           
  $BAF5: 85 D5     STA HUD_STR_PTR_HI    
  $BAF7: A9 1C     LDA #$1C              
  $BAF9: 85 15     STA $15               
  $BAFB: 20 C4 C2  JSR HUD_PRINT_STR     
  $BAFE: AD 31 C3  LDA D_C331            
  $BB01: F0 25     BEQ L_BB28            
  $BB03: A6 3D     LDX $3D               
  $BB05: D0 0F     BNE L_BB16            
  $BB07: AD EE 83  LDA CANNON_AMMO_LO    
  $BB0A: 85 0B     STA $0B               
  $BB0C: AD EF 83  LDA CANNON_AMMO_HI    
  $BB0F: 85 0C     STA $0C               
  $BB11: A0 83     LDY #$83              
  $BB13: 4C 21 BB  JMP L_BB21            
L_BB16:
  $BB16: BD 01 F0  LDA $F001,X           
  $BB19: 29 1C     AND #$1C              
  $BB1B: 4A        LSR A                 
  $BB1C: 4A        LSR A                 
  $BB1D: 85 0B     STA $0B               
  $BB1F: A0 81     LDY #$81              
L_BB21:
  $BB21: A9 19     LDA #$19              
  $BB23: 85 15     STA $15               
  $BB25: 20 65 C3  JSR HUD_PRINT_SIGNED_DECIMAL
L_BB28:
  $BB28: C6 22     DEC $22               
  $BB2A: C6 3D     DEC $3D               
  $BB2C: 10 B9     BPL L_BAE7            
  $BB2E: A9 00     LDA #$00              
  $BB30: 8D ED 83  STA HUD_REDRAW_FLAG   
  $BB33: A9 08     LDA #$08              
  $BB35: 8D E6 83  STA $83E6             
  $BB38: AE F8 83  LDX $83F8             
  $BB3B: 20 85 C4  JSR SET_COCKPIT_LAMP_OFF
  $BB3E: A2 0D     LDX #$0D              
  $BB40: 8E F8 83  STX $83F8             
  $BB43: 20 82 C4  JSR SET_COCKPIT_LAMP_ON
  $BB46: 4C 04 BE  JMP L_BE04            
L_BB49:
  $BB49: AD F6 83  LDA $83F6             
  $BB4C: D0 03     BNE L_BB51            
  $BB4E: 4C DF BB  JMP L_BBDF            
L_BB51:
  $BB51: C9 02     CMP #$02              
  $BB53: 90 3D     BCC L_BB92            
  $BB55: A9 01     LDA #$01              
  $BB57: 8D E6 83  STA $83E6             
  $BB5A: 20 10 B8  JSR CLEAR_MFD_WINDOW  
  $BB5D: AE F8 83  LDX $83F8             
  $BB60: 20 85 C4  JSR SET_COCKPIT_LAMP_OFF
  $BB63: A2 1F     LDX #$1F              
  $BB65: 8E F8 83  STX $83F8             
  $BB68: 20 82 C4  JSR SET_COCKPIT_LAMP_ON
  $BB6B: AD F6 83  LDA $83F6             
  $BB6E: C9 03     CMP #$03              
  $BB70: D0 27     BNE L_BB99            
  $BB72: A9 19     LDA #$19              
  $BB74: 85 15     STA $15               
  $BB76: A9 05     LDA #$05              
  $BB78: 85 22     STA $22               
  $BB7A: 20 8D C2  JSR HUD_PRINT_CLEAR_AND_MODE
  $BB7D: E6 22     INC $22               
  $BB7F: A9 06     LDA #$06              
  $BB81: 85 D4     STA HUD_STR_PTR_LO    
  $BB83: A9 5A     LDA #$5A               ; 'Z'
  $BB85: 85 D5     STA HUD_STR_PTR_HI    
  $BB87: 20 C4 C2  JSR HUD_PRINT_STR     
  $BB8A: A9 00     LDA #$00              
  $BB8C: 8D F6 83  STA $83F6             
  $BB8F: 4C 04 BE  JMP L_BE04            
L_BB92:
  $BB92: AD E6 83  LDA $83E6             
  $BB95: C9 01     CMP #$01              
  $BB97: D0 46     BNE L_BBDF            
L_BB99:
  $BB99: A9 04     LDA #$04              
  $BB9B: 85 22     STA $22               
  $BB9D: A9 19     LDA #$19              
  $BB9F: 85 15     STA $15               
  $BBA1: 20 8D C2  JSR HUD_PRINT_CLEAR_AND_MODE
  $BBA4: A5 DA     LDA FRAME_COUNTER     
  $BBA6: 29 01     AND #$01              
  $BBA8: D0 08     BNE L_BBB2            
  $BBAA: E6 22     INC $22               
  $BBAC: 20 A6 C2  JSR L_C2A6            
  $BBAF: 4C BF BB  JMP L_BBBF            
L_BBB2:
  $BBB2: E6 22     INC $22               
  $BBB4: A9 FB     LDA #$FB              
  $BBB6: 85 D4     STA HUD_STR_PTR_LO    
  $BBB8: A9 59     LDA #$59               ; 'Y'
  $BBBA: 85 D5     STA HUD_STR_PTR_HI    
  $BBBC: 20 C4 C2  JSR HUD_PRINT_STR     
L_BBBF:
  $BBBF: A2 01     LDX #$01              
  $BBC1: 86 3D     STX $3D               
  $BBC3: E6 22     INC $22               
L_BBC5:
  $BBC5: E6 22     INC $22               
  $BBC7: A6 3D     LDX $3D               
  $BBC9: BD 2C 5A  LDA $5A2C,X           
  $BBCC: 85 D4     STA HUD_STR_PTR_LO    
  $BBCE: BD 2E 5A  LDA $5A2E,X           
  $BBD1: 85 D5     STA HUD_STR_PTR_HI    
  $BBD3: 20 C4 C2  JSR HUD_PRINT_STR     
  $BBD6: C6 3D     DEC $3D               
  $BBD8: 10 EB     BPL L_BBC5            
  $BBDA: A9 01     LDA #$01              
  $BBDC: 8D F6 83  STA $83F6             
L_BBDF:
  $BBDF: 4C 13 BC  JMP L_BC13            
  $BBE2:  .byte $AD, $C8, $C5, $10, $2C, $20, $10, $B8 ; |...., ..|
  $BBEA:  .byte $A9, $1A, $85, $15, $A0, $05, $84, $22 ; |......."|
  $BBF2:  .byte $A0, $03, $84, $3D, $A6, $3D, $BD, $A2 ; |...=.=..|
  $BBFA:  .byte $5A, $85, $D4, $BD, $A6, $5A, $85, $D5 ; |Z....Z..|
  $BC02:  .byte $20, $C4, $C2, $E6, $22, $C6, $3D, $10 ; | ...".=.|
  $BC0A:  .byte $EB, $A9, $4C, $8D, $DF, $BB, $4C, $C9 ; |..L...L.|
  $BC12:  .byte $BC                                    ; |.|
L_BC13:
  $BC13: AD F7 77  LDA $77F7             
  $BC16: F0 1E     BEQ L_BC36            
  $BC18: 20 10 B8  JSR CLEAR_MFD_WINDOW  
  $BC1B: A9 30     LDA #$30               ; '0'
  $BC1D: 85 D4     STA HUD_STR_PTR_LO    
  $BC1F: A9 5A     LDA #$5A               ; 'Z'
  $BC21: 85 D5     STA HUD_STR_PTR_HI    
  $BC23: A9 19     LDA #$19              
  $BC25: 85 15     STA $15               
  $BC27: A9 06     LDA #$06              
  $BC29: 85 22     STA $22               
  $BC2B: 20 C4 C2  JSR HUD_PRINT_STR     
  $BC2E: A9 00     LDA #$00              
  $BC30: 8D F7 77  STA $77F7             
  $BC33: 4C C9 BC  JMP L_BCC9            
L_BC36:
  $BC36: AD F9 83  LDA $83F9             
  $BC39: F0 50     BEQ L_BC8B            
  $BC3B: 20 10 B8  JSR CLEAR_MFD_WINDOW  
  $BC3E: A9 19     LDA #$19              
  $BC40: 85 15     STA $15               
  $BC42: A0 04     LDY #$04              
  $BC44: 84 22     STY $22               
  $BC46: A0 02     LDY #$02              
  $BC48: 84 3D     STY $3D               
L_BC4A:
  $BC4A: A6 3D     LDX $3D               
  $BC4C: BD 7A 5A  LDA $5A7A,X           
  $BC4F: 85 D4     STA HUD_STR_PTR_LO    
  $BC51: BD 7D 5A  LDA $5A7D,X           
  $BC54: 85 D5     STA HUD_STR_PTR_HI    
  $BC56: 20 C4 C2  JSR HUD_PRINT_STR     
  $BC59: E6 22     INC $22               
  $BC5B: C6 3D     DEC $3D               
  $BC5D: 10 EB     BPL L_BC4A            
  $BC5F: CE F9 83  DEC $83F9             
  $BC62: AD F9 83  LDA $83F9             
  $BC65: 0A        ASL A                 
  $BC66: 85 40     STA $40               
  $BC68: A9 01     LDA #$01              
  $BC6A: 85 3D     STA $3D               
L_BC6C:
  $BC6C: A4 40     LDY $40               
  $BC6E: B9 FB F1  LDA $F1FB,Y           
  $BC71: 85 D4     STA HUD_STR_PTR_LO    
  $BC73: B9 03 F2  LDA $F203,Y           
  $BC76: 85 D5     STA HUD_STR_PTR_HI    
  $BC78: 20 C4 C2  JSR HUD_PRINT_STR     
  $BC7B: E6 22     INC $22               
  $BC7D: E6 40     INC $40               
  $BC7F: C6 3D     DEC $3D               
  $BC81: 10 E9     BPL L_BC6C            
  $BC83: A9 00     LDA #$00              
  $BC85: 8D F9 83  STA $83F9             
  $BC88: 4C C9 BC  JMP L_BCC9            
L_BC8B:
  $BC8B: AD 85 F1  LDA $F185             
  $BC8E: 10 4F     BPL L_BCDF            
  $BC90: AD FF 05  LDA IN_RECON_AREA     
  $BC93: CD D7 B7  CMP D_B7D7            
  $BC96: F0 47     BEQ L_BCDF            
  $BC98: 8D D7 B7  STA D_B7D7            
  $BC9B: 20 10 B8  JSR CLEAR_MFD_WINDOW  
  $BC9E: A9 06     LDA #$06              
  $BCA0: 85 22     STA $22               
  $BCA2: A9 1A     LDA #$1A              
  $BCA4: 85 15     STA $15               
  $BCA6: AD FF 05  LDA IN_RECON_AREA     
  $BCA9: F0 06     BEQ L_BCB1            
  $BCAB: A9 D4     LDA #$D4              
  $BCAD: A2 5A     LDX #$5A               ; 'Z'
  $BCAF: D0 04     BNE L_BCB5            
L_BCB1:
  $BCB1: A9 DE     LDA #$DE              
  $BCB3: A2 5A     LDX #$5A               ; 'Z'
L_BCB5:
  $BCB5: 85 D4     STA HUD_STR_PTR_LO    
  $BCB7: 86 D5     STX HUD_STR_PTR_HI    
  $BCB9: 20 C4 C2  JSR HUD_PRINT_STR     
  $BCBC: E6 22     INC $22               
  $BCBE: A9 E7     LDA #$E7              
  $BCC0: 85 D4     STA HUD_STR_PTR_LO    
  $BCC2: A9 5A     LDA #$5A               ; 'Z'
  $BCC4: 85 D5     STA HUD_STR_PTR_HI    
  $BCC6: 20 C4 C2  JSR HUD_PRINT_STR     
L_BCC9:
  $BCC9: A9 02     LDA #$02              
  $BCCB: 8D E6 83  STA $83E6             
  $BCCE: AE F8 83  LDX $83F8             
  $BCD1: 20 85 C4  JSR SET_COCKPIT_LAMP_OFF
  $BCD4: A2 0F     LDX #$0F              
  $BCD6: 8E F8 83  STX $83F8             
  $BCD9: 20 82 C4  JSR SET_COCKPIT_LAMP_ON
  $BCDC: 4C 04 BE  JMP L_BE04            
L_BCDF:
  $BCDF: AD FB 83  LDA PAUSE_FLAG        
  $BCE2: D0 0A     BNE L_BCEE            
  $BCE4: AD E6 83  LDA $83E6             
  $BCE7: C9 04     CMP #$04              
  $BCE9: F0 1C     BEQ L_BD07            
  $BCEB: 4C 7F BD  JMP L_BD7F            
L_BCEE:
  $BCEE: CE FB 83  DEC PAUSE_FLAG        
  $BCF1: AE F8 83  LDX $83F8             
  $BCF4: 20 85 C4  JSR SET_COCKPIT_LAMP_OFF
  $BCF7: A2 0E     LDX #$0E              
  $BCF9: 8E F8 83  STX $83F8             
  $BCFC: 20 82 C4  JSR SET_COCKPIT_LAMP_ON
  $BCFF: 20 10 B8  JSR CLEAR_MFD_WINDOW  
  $BD02: A9 04     LDA #$04              
  $BD04: 8D E6 83  STA $83E6             
L_BD07:
  $BD07: A0 05     LDY #$05              
  $BD09: 84 40     STY $40               
  $BD0B: A9 09     LDA #$09              
  $BD0D: 85 22     STA $22               
L_BD0F:
  $BD0F: A4 40     LDY $40               
  $BD11: A9 19     LDA #$19              
  $BD13: 85 15     STA $15               
  $BD15: B9 CF 05  LDA $05CF,Y           
  $BD18: 85 D4     STA HUD_STR_PTR_LO    
  $BD1A: B9 D5 05  LDA $05D5,Y           
  $BD1D: 85 D5     STA HUD_STR_PTR_HI    
  $BD1F: 20 C4 C2  JSR HUD_PRINT_STR     
  $BD22: A4 40     LDY $40               
  $BD24: AD FA 83  LDA $83FA             
  $BD27: 39 70 C2  AND D_C270,Y          
  $BD2A: F0 38     BEQ L_BD64            
  $BD2C: D9 70 C2  CMP D_C270,Y          
  $BD2F: D0 22     BNE L_BD53            
  $BD31: B9 EF 05  LDA $05EF,Y           
  $BD34: 85 D4     STA HUD_STR_PTR_LO    
  $BD36: B9 F5 05  LDA $05F5,Y           
  $BD39: 85 D5     STA HUD_STR_PTR_HI    
  $BD3B: 4C 72 BD  JMP L_BD72            
L_BD3E:
  $BD3E: AD 4C 5B  LDA DECOY_COUNT       
  $BD41: 85 0B     STA $0B               
  $BD43: A9 00     LDA #$00              
  $BD45: 85 0C     STA $0C               
  $BD47: A0 02     LDY #$02              
  $BD49: A9 22     LDA #$22               ; '"'
  $BD4B: 85 15     STA $15               
  $BD4D: 20 65 C3  JSR HUD_PRINT_SIGNED_DECIMAL
  $BD50: 4C 79 BD  JMP L_BD79            
L_BD53:
  $BD53: C0 00     CPY #$00              
  $BD55: F0 E7     BEQ L_BD3E            
  $BD57: B9 E4 05  LDA $05E4,Y           
  $BD5A: 85 D4     STA HUD_STR_PTR_LO    
  $BD5C: B9 E9 05  LDA $05E9,Y           
  $BD5F: 85 D5     STA HUD_STR_PTR_HI    
  $BD61: 4C 72 BD  JMP L_BD72            
L_BD64:
  $BD64: C0 00     CPY #$00              
  $BD66: F0 D6     BEQ L_BD3E            
  $BD68: B9 DA 05  LDA $05DA,Y           
  $BD6B: 85 D4     STA HUD_STR_PTR_LO    
  $BD6D: B9 DF 05  LDA $05DF,Y           
  $BD70: 85 D5     STA HUD_STR_PTR_HI    
L_BD72:
  $BD72: A9 23     LDA #$23               ; '#'
  $BD74: 85 15     STA $15               
  $BD76: 20 C4 C2  JSR HUD_PRINT_STR     
L_BD79:
  $BD79: C6 22     DEC $22               
  $BD7B: C6 40     DEC $40               
  $BD7D: 10 90     BPL L_BD0F            
L_BD7F:
  $BD7F: AD 32 7A  LDA SOUND_MUTED_FLAG  
  $BD82: D0 0A     BNE L_BD8E            
  $BD84: AD E6 83  LDA $83E6             
  $BD87: C9 10     CMP #$10              
  $BD89: F0 1C     BEQ L_BDA7            
  $BD8B: 4C 04 BE  JMP L_BE04            
L_BD8E:
  $BD8E: CE 32 7A  DEC SOUND_MUTED_FLAG  
  $BD91: AE F8 83  LDX $83F8             
  $BD94: 20 85 C4  JSR SET_COCKPIT_LAMP_OFF
  $BD97: A2 0C     LDX #$0C              
  $BD99: 8E F8 83  STX $83F8             
  $BD9C: 20 82 C4  JSR SET_COCKPIT_LAMP_ON
  $BD9F: 20 10 B8  JSR CLEAR_MFD_WINDOW  
  $BDA2: A9 10     LDA #$10              
  $BDA4: 8D E6 83  STA $83E6             
L_BDA7:
  $BDA7: A9 06     LDA #$06              
  $BDA9: 85 22     STA $22               
  $BDAB: A9 19     LDA #$19              
  $BDAD: 85 15     STA $15               
  $BDAF: A6 88     LDX TARGET_MODE_STATE 
  $BDB1: BD 43 F2  LDA $F243,X           
  $BDB4: 85 D4     STA HUD_STR_PTR_LO    
  $BDB6: BD 4A F2  LDA $F24A,X           
  $BDB9: 85 D5     STA HUD_STR_PTR_HI    
  $BDBB: 20 C4 C2  JSR HUD_PRINT_STR     
  $BDBE: E6 22     INC $22               
  $BDC0: A5 88     LDA TARGET_MODE_STATE 
  $BDC2: C9 05     CMP #$05              
  $BDC4: 90 19     BCC L_BDDF            
  $BDC6: A4 A4     LDY $A4               
  $BDC8: 10 05     BPL L_BDCF            
  $BDCA: A2 00     LDX #$00              
  $BDCC: 4C D2 BD  JMP L_BDD2            
L_BDCF:
  $BDCF: BE F4 0D  LDX $0DF4,Y           
L_BDD2:
  $BDD2: BD C1 84  LDA TARGET_NAME_PTR_LO,X
  $BDD5: 85 D4     STA HUD_STR_PTR_LO    
  $BDD7: BD D0 84  LDA TARGET_NAME_PTR_HI,X
  $BDDA: 85 D5     STA HUD_STR_PTR_HI    
  $BDDC: 4C FE BD  JMP L_BDFE            
L_BDDF:
  $BDDF: A6 87     LDX $87               
  $BDE1: 10 0E     BPL L_BDF1            
  $BDE3: A9 7F     LDA #$7F              
  $BDE5: 85 D4     STA HUD_STR_PTR_LO    
  $BDE7: A9 C2     LDA #$C2              
  $BDE9: 85 D5     STA HUD_STR_PTR_HI    
  $BDEB: 20 C4 C2  JSR HUD_PRINT_STR     
  $BDEE: 4C 04 BE  JMP L_BE04            
L_BDF1:
  $BDF1: BC 9A 82  LDY $829A,X           
  $BDF4: B9 FB 05  LDA $05FB,Y           
  $BDF7: 85 D4     STA HUD_STR_PTR_LO    
  $BDF9: B9 FD 05  LDA $05FD,Y           
  $BDFC: 85 D5     STA HUD_STR_PTR_HI    
L_BDFE:
  $BDFE: 20 C4 C2  JSR HUD_PRINT_STR     
  $BE01: 4C 04 BE  JMP L_BE04            
L_BE04:
  $BE04: AD F7 83  LDA VIEW_FRONT_FLAG   
  $BE07: D0 03     BNE L_BE0C            
  $BE09: 4C C3 BF  JMP L_BFC3            
L_BE0C:
  $BE0C: A9 00     LDA #$00              
  $BE0E: 20 D4 7F  JSR SET_DRAW_COLOR    
  $BE11: 38        SEC                   
  $BE12: AD 55 81  LDA AIRSPEED          
  $BE15: E9 00     SBC #$00              
  $BE17: 0A        ASL A                 
  $BE18: 18        CLC                   
  $BE19: 69 24     ADC #$24               ; '$'
  $BE1B: C9 09     CMP #$09              
  $BE1D: B0 04     BCS L_BE23            
  $BE1F: A9 09     LDA #$09              
  $BE21: D0 06     BNE L_BE29            
L_BE23:
  $BE23: C9 41     CMP #$41               ; 'A'
  $BE25: 90 02     BCC L_BE29            
  $BE27: A9 FF     LDA #$FF              
L_BE29:
  $BE29: 8D C1 7B  STA $7BC1             
  $BE2C: 20 87 7B  JSR DRAW_MFD_RADAR_BLIPS
  $BE2F: A9 86     LDA #$86              
  $BE31: 8D 45 C2  STA D_C245            
  $BE34: A9 56     LDA #$56               ; 'V'
  $BE36: 8D 46 C2  STA D_C246            
  $BE39: A9 CE     LDA #$CE              
  $BE3B: 8D 56 C2  STA D_C256            
  $BE3E: A9 56     LDA #$56               ; 'V'
  $BE40: 8D 57 C2  STA D_C257            
  $BE43: A9 03     LDA #$03              
  $BE45: 85 3D     STA $3D               
  $BE47: AD 35 82  LDA PLAYER_Z_HI       
  $BE4A: 85 4E     STA $4E               
  $BE4C: 38        SEC                   
  $BE4D: AD 09 82  LDA PLAYER_Z_LO       
  $BE50: E9 06     SBC #$06              
  $BE52: B0 02     BCS L_BE56            
  $BE54: C6 4E     DEC $4E               
L_BE56:
  $BE56: 46 4E     LSR $4E               
  $BE58: 6A        ROR A                 
  $BE59: 46 4E     LSR $4E               
  $BE5B: 6A        ROR A                 
  $BE5C: 8D 64 BE  STA D_BE64            
  $BE5F: 29 0F     AND #$0F              
  $BE61: 85 02     STA $02               
  $BE63: A9 00     LDA #$00              
  $BE65: 46 4E     LSR $4E               
  $BE67: 6A        ROR A                 
  $BE68: 46 4E     LSR $4E               
  $BE6A: 6A        ROR A                 
  $BE6B: 4A        LSR A                 
  $BE6C: 4A        LSR A                 
  $BE6D: 85 03     STA $03               
  $BE6F: C6 03     DEC $03               
  $BE71: 30 48     BMI L_BEBB            
  $BE73: F0 39     BEQ L_BEAE            
  $BE75: 18        CLC                   
  $BE76: A9 37     LDA #$37               ; '7'
  $BE78: 65 02     ADC $02               
  $BE7A: 85 D2     STA $D2               
L_BE7C:
  $BE7C: A9 00     LDA #$00              
  $BE7E: 85 D3     STA $D3               
  $BE80: A4 03     LDY $03               
  $BE82: BE 04 53  LDX $5304,Y           
  $BE85: 20 1A C2  JSR DRAW_HUD_GLYPH    
  $BE88: A4 03     LDY $03               
  $BE8A: BE B8 52  LDX $52B8,Y           
  $BE8D: E6 D3     INC $D3               
  $BE8F: 20 1A C2  JSR DRAW_HUD_GLYPH    
  $BE92: A2 1B     LDX #$1B              
  $BE94: E6 D3     INC $D3               
  $BE96: 20 1A C2  JSR DRAW_HUD_GLYPH    
  $BE99: 38        SEC                   
  $BE9A: A5 D2     LDA $D2               
  $BE9C: E9 10     SBC #$10              
  $BE9E: 85 D2     STA $D2               
  $BEA0: E6 03     INC $03               
L_BEA2:
  $BEA2: C6 3D     DEC $3D               
  $BEA4: 10 D6     BPL L_BE7C            
  $BEA6: 30 5A     BMI L_BF02            
L_BEA8:
  $BEA8: A9 01     LDA #$01              
  $BEAA: 85 03     STA $03               
  $BEAC: D0 F4     BNE L_BEA2            
L_BEAE:
  $BEAE: 18        CLC                   
  $BEAF: A9 34     LDA #$34               ; '4'
  $BEB1: 65 02     ADC $02               
  $BEB3: 85 D2     STA $D2               
  $BEB5: A9 09     LDA #$09              
  $BEB7: 85 03     STA $03               
  $BEB9: D0 1B     BNE L_BED6            
L_BEBB:
  $BEBB: AD 09 82  LDA PLAYER_Z_LO       
  $BEBE: 38        SEC                   
  $BEBF: E9 06     SBC #$06              
  $BEC1: AA        TAX                   
  $BEC2: BD 90 53  LDA $5390,X           
  $BEC5: 85 D2     STA $D2               
  $BEC7: BD 50 53  LDA $5350,X           
  $BECA: 85 03     STA $03               
  $BECC: A9 0D     LDA #$0D              
  $BECE: 8D 34 C2  STA D_C234            
  $BED1: A9 3B     LDA #$3B               ; ';'
  $BED3: 8D 29 C2  STA D_C229            
L_BED6:
  $BED6: A9 00     LDA #$00              
  $BED8: 85 D3     STA $D3               
  $BEDA: A6 03     LDX $03               
  $BEDC: 20 1A C2  JSR DRAW_HUD_GLYPH    
  $BEDF: A2 00     LDX #$00              
  $BEE1: E6 D3     INC $D3               
  $BEE3: 20 1A C2  JSR DRAW_HUD_GLYPH    
  $BEE6: A2 00     LDX #$00              
  $BEE8: E6 D3     INC $D3               
  $BEEA: 20 1A C2  JSR DRAW_HUD_GLYPH    
  $BEED: 38        SEC                   
  $BEEE: A5 D2     LDA $D2               
  $BEF0: E9 0D     SBC #$0D              
  $BEF2: 30 0E     BMI L_BF02            
  $BEF4: 85 D2     STA $D2               
  $BEF6: E6 03     INC $03               
  $BEF8: A5 03     LDA $03               
  $BEFA: C9 0A     CMP #$0A              
  $BEFC: F0 AA     BEQ L_BEA8            
  $BEFE: C6 3D     DEC $3D               
  $BF00: 10 D4     BPL L_BED6            
L_BF02:
  $BF02: A9 40     LDA #$40               ; '@'
  $BF04: 8D 29 C2  STA D_C229            
  $BF07: A9 08     LDA #$08              
  $BF09: 8D 34 C2  STA D_C234            
  $BF0C: A9 47     LDA #$47               ; 'G'
  $BF0E: 8D 45 C2  STA D_C245            
  $BF11: A9 57     LDA #$57               ; 'W'
  $BF13: 8D 46 C2  STA D_C246            
  $BF16: A9 8F     LDA #$8F              
  $BF18: 8D 56 C2  STA D_C256            
  $BF1B: A9 57     LDA #$57               ; 'W'
  $BF1D: 8D 57 C2  STA D_C257            
  $BF20: A9 03     LDA #$03              
  $BF22: 85 3D     STA $3D               
  $BF24: AD 55 81  LDA AIRSPEED          
  $BF27: 4A        LSR A                 
  $BF28: 4A        LSR A                 
  $BF29: 4A        LSR A                 
  $BF2A: 85 03     STA $03               
  $BF2C: C6 03     DEC $03               
  $BF2E: AD 55 81  LDA AIRSPEED          
  $BF31: 29 07     AND #$07              
  $BF33: 0A        ASL A                 
  $BF34: 85 02     STA $02               
  $BF36: 18        CLC                   
  $BF37: A9 37     LDA #$37               ; '7'
  $BF39: 65 02     ADC $02               
  $BF3B: 85 D2     STA $D2               
L_BF3D:
  $BF3D: A4 03     LDY $03               
  $BF3F: 30 22     BMI L_BF63            
  $BF41: A9 00     LDA #$00              
  $BF43: 85 D3     STA $D3               
  $BF45: BE 04 53  LDX $5304,Y           
  $BF48: 20 1A C2  JSR DRAW_HUD_GLYPH    
  $BF4B: A4 03     LDY $03               
  $BF4D: BE B8 52  LDX $52B8,Y           
  $BF50: E6 D3     INC $D3               
  $BF52: 20 1A C2  JSR DRAW_HUD_GLYPH    
  $BF55: A2 00     LDX #$00              
  $BF57: E6 D3     INC $D3               
  $BF59: 20 1A C2  JSR DRAW_HUD_GLYPH    
  $BF5C: A2 00     LDX #$00              
  $BF5E: E6 D3     INC $D3               
  $BF60: 20 1A C2  JSR DRAW_HUD_GLYPH    
L_BF63:
  $BF63: 38        SEC                   
  $BF64: A5 D2     LDA $D2               
  $BF66: E9 10     SBC #$10              
  $BF68: 85 D2     STA $D2               
  $BF6A: E6 03     INC $03               
  $BF6C: C6 3D     DEC $3D               
  $BF6E: 10 CD     BPL L_BF3D            
  $BF70: A5 A0     LDA $A0               
  $BF72: 38        SEC                   
  $BF73: E9 20     SBC #$20               ; ' '
  $BF75: 85 4E     STA $4E               
  $BF77: 29 1F     AND #$1F              
  $BF79: 4A        LSR A                 
  $BF7A: 4A        LSR A                 
  $BF7B: 85 02     STA $02               
  $BF7D: A5 4E     LDA $4E               
  $BF7F: 29 03     AND #$03              
  $BF81: 0A        ASL A                 
  $BF82: 85 05     STA $05               
  $BF84: A5 4E     LDA $4E               
  $BF86: 4A        LSR A                 
  $BF87: 4A        LSR A                 
  $BF88: 4A        LSR A                 
  $BF89: 4A        LSR A                 
  $BF8A: 4A        LSR A                 
  $BF8B: 85 03     STA $03               
  $BF8D: 38        SEC                   
  $BF8E: A9 09     LDA #$09              
  $BF90: E5 02     SBC $02               
  $BF92: 85 D2     STA $D2               
  $BF94: C9 05     CMP #$05              
  $BF96: 90 03     BCC L_BF9B            
  $BF98: 20 41 C1  JSR LOAD_COMPASS_GLYPH
L_BF9B:
  $BF9B: E6 03     INC $03               
  $BF9D: 18        CLC                   
  $BF9E: A5 D2     LDA $D2               
  $BFA0: 69 08     ADC #$08              
  $BFA2: 85 D2     STA $D2               
  $BFA4: 20 41 C1  JSR LOAD_COMPASS_GLYPH
  $BFA7: E6 03     INC $03               
  $BFA9: 18        CLC                   
  $BFAA: A5 D2     LDA $D2               
  $BFAC: 69 08     ADC #$08              
  $BFAE: 85 D2     STA $D2               
  $BFB0: 20 41 C1  JSR LOAD_COMPASS_GLYPH
  $BFB3: E6 03     INC $03               
  $BFB5: 18        CLC                   
  $BFB6: A5 D2     LDA $D2               
  $BFB8: 69 08     ADC #$08              
  $BFBA: C9 20     CMP #$20               ; ' '
  $BFBC: B0 05     BCS L_BFC3            
  $BFBE: 85 D2     STA $D2               
  $BFC0: 20 41 C1  JSR LOAD_COMPASS_GLYPH
L_BFC3:
  $BFC3: A9 30     LDA #$30               ; '0'
  $BFC5: 85 01     STA CPU_PORT          
  $BFC7: A9 00     LDA #$00              
  $BFC9: CD CF B7  CMP D_B7CF            
  $BFCC: D0 02     BNE L_BFD0            
  $BFCE: F0 3C     BEQ L_C00C            
L_BFD0:
  $BFD0: 8D CF B7  STA D_B7CF            
  $BFD3: 0A        ASL A                 
  $BFD4: AA        TAX                   
  $BFD5: E0 20     CPX #$20               ; ' '
  $BFD7: 90 02     BCC L_BFDB            
  $BFD9: A2 1F     LDX #$1F              
L_BFDB:
  $BFDB: 8E F8 BF  STX D_BFF8            
  $BFDE: A0 00     LDY #$00              
  $BFE0: E0 00     CPX #$00              
  $BFE2: F0 11     BEQ L_BFF5            
L_BFE4:
  $BFE4: BD D7 56  LDA $56D7,X           
  $BFE7: 85 6F     STA $6F               
  $BFE9: BD F7 56  LDA $56F7,X           
  $BFEC: 85 70     STA $70               
  $BFEE: A9 4F     LDA #$4F               ; 'O'
  $BFF0: 91 6F     STA ($6F),Y           
  $BFF2: CA        DEX                   
  $BFF3: D0 EF     BNE L_BFE4            
L_BFF5:
  $BFF5: A2 1F     LDX #$1F              
L_BFF7:
  $BFF7: E0 00     CPX #$00              
  $BFF9: F0 11     BEQ L_C00C            
  $BFFB: BD D7 56  LDA $56D7,X           
  $BFFE: 85 6F     STA $6F               
  $C000: BD F7 56  LDA $56F7,X           
  $C003: 85 70     STA $70               
  $C005: A9 40     LDA #$40               ; '@'
  $C007: 91 6F     STA ($6F),Y           
  $C009: CA        DEX                   
  $C00A: D0 EB     BNE L_BFF7            
L_C00C:
  $C00C: A5 64     LDA FUEL_HI           
  $C00E: 4A        LSR A                 
  $C00F: 4A        LSR A                 
  $C010: CD D0 B7  CMP D_B7D0            
  $C013: D0 02     BNE L_C017            
  $C015: F0 4F     BEQ L_C066            
L_C017:
  $C017: 8D D0 B7  STA D_B7D0            
  $C01A: AA        TAX                   
  $C01B: E0 20     CPX #$20               ; ' '
  $C01D: 90 02     BCC L_C021            
  $C01F: A2 1F     LDX #$1F              
L_C021:
  $C021: 8E 52 C0  STX D_C052            
  $C024: E0 07     CPX #$07              
  $C026: 90 03     BCC L_C02B            
  $C028: A9 03     LDA #$03              
  $C02A: 2C        .byte $2C              ; BIT-skip next instruction
L_C02B:
  $C02B: A9 08     LDA #$08              
  $C02D: A0 35     LDY #$35               ; '5'
  $C02F: 84 01     STY CPU_PORT          
  $C031: 8D D4 DB  STA $DBD4             
  $C034: A0 30     LDY #$30               ; '0'
  $C036: 84 01     STY CPU_PORT          
  $C038: A0 00     LDY #$00              
  $C03A: E0 00     CPX #$00              
  $C03C: F0 11     BEQ L_C04F            
L_C03E:
  $C03E: BD 17 57  LDA $5717,X           
  $C041: 85 6F     STA $6F               
  $C043: BD F7 56  LDA $56F7,X           
  $C046: 85 70     STA $70               
  $C048: A9 F1     LDA #$F1              
  $C04A: 91 6F     STA ($6F),Y           
  $C04C: CA        DEX                   
  $C04D: D0 EF     BNE L_C03E            
L_C04F:
  $C04F: A2 1F     LDX #$1F              
L_C051:
  $C051: E0 00     CPX #$00              
  $C053: F0 11     BEQ L_C066            
  $C055: BD 17 57  LDA $5717,X           
  $C058: 85 6F     STA $6F               
  $C05A: BD F7 56  LDA $56F7,X           
  $C05D: 85 70     STA $70               
  $C05F: A9 01     LDA #$01              
  $C061: 91 6F     STA ($6F),Y           
  $C063: CA        DEX                   
  $C064: D0 EB     BNE L_C051            
L_C066:
  $C066: A5 E2     LDA $E2               
  $C068: CD D2 B7  CMP D_B7D2            
  $C06B: D0 0A     BNE L_C077            
  $C06D: A6 E1     LDX $E1               
  $C06F: EC D1 B7  CPX D_B7D1            
  $C072: D0 03     BNE L_C077            
  $C074: 4C 31 C1  JMP L_C131            
L_C077:
  $C077: 8E D1 B7  STX D_B7D1            
  $C07A: 8D D2 B7  STA D_B7D2            
  $C07D: 8D A9 C0  STA D_C0A9            
  $C080: C9 00     CMP #$00              
  $C082: 10 0D     BPL L_C091            
  $C084: 38        SEC                   
  $C085: A9 00     LDA #$00              
  $C087: E5 E1     SBC $E1               
  $C089: 85 E1     STA $E1               
  $C08B: A9 00     LDA #$00              
  $C08D: E5 E2     SBC $E2               
  $C08F: 85 E2     STA $E2               
L_C091:
  $C091: A5 E1     LDA $E1               
  $C093: 4A        LSR A                 
  $C094: 4A        LSR A                 
  $C095: 4A        LSR A                 
  $C096: AA        TAX                   
  $C097: A5 E1     LDA $E1               
  $C099: F0 01     BEQ L_C09C            
  $C09B: E8        INX                   
L_C09C:
  $C09C: E0 10     CPX #$10              
  $C09E: 90 02     BCC L_C0A2            
  $C0A0: A2 0F     LDX #$0F              
L_C0A2:
  $C0A2: 8E F3 C0  STX D_C0F3            
  $C0A5: 8E 1D C1  STX D_C11D            
  $C0A8: A9 00     LDA #$00              
  $C0AA: 30 14     BMI L_C0C0            
  $C0AC: A9 01     LDA #$01              
  $C0AE: A0 06     LDY #$06              
L_C0B0:
  $C0B0: 99 48 DD  STA $DD48,Y           
  $C0B3: 99 88 DE  STA $DE88,Y           
  $C0B6: 8D 4F DD  STA $DD4F             
  $C0B9: 88        DEY                   
  $C0BA: 10 F4     BPL L_C0B0            
  $C0BC: A5 E1     LDA $E1               
  $C0BE: D0 10     BNE L_C0D0            
L_C0C0:
  $C0C0: A9 01     LDA #$01              
  $C0C2: A0 06     LDY #$06              
L_C0C4:
  $C0C4: 99 C8 DA  STA $DAC8,Y           
  $C0C7: 99 08 DC  STA CIA1_TOD10,Y      
  $C0CA: 8D CF DA  STA $DACF             
  $C0CD: 88        DEY                   
  $C0CE: 10 F4     BPL L_C0C4            
L_C0D0:
  $C0D0: A5 E1     LDA $E1               
  $C0D2: D0 02     BNE L_C0D6            
  $C0D4: F0 5B     BEQ L_C131            
L_C0D6:
  $C0D6: A0 00     LDY #$00              
  $C0D8: AD A9 C0  LDA D_C0A9            
  $C0DB: 10 02     BPL L_C0DF            
  $C0DD: 30 2A     BMI L_C109            
L_C0DF:
  $C0DF: BD 00 D0  LDA VIC_SP0X,X        
  $C0E2: 85 6F     STA $6F               
  $C0E4: BD 10 D0  LDA VIC_MSIGX,X       
  $C0E7: 85 70     STA $70               
  $C0E9: A9 F1     LDA #$F1              
  $C0EB: 91 6F     STA ($6F),Y           
  $C0ED: CA        DEX                   
  $C0EE: D0 EF     BNE L_C0DF            
  $C0F0: A2 0F     LDX #$0F              
L_C0F2:
  $C0F2: E0 00     CPX #$00              
  $C0F4: F0 3B     BEQ L_C131            
  $C0F6: BD 00 D0  LDA VIC_SP0X,X        
  $C0F9: 85 6F     STA $6F               
  $C0FB: BD 10 D0  LDA VIC_MSIGX,X       
  $C0FE: 85 70     STA $70               
  $C100: A9 01     LDA #$01              
  $C102: 91 6F     STA ($6F),Y           
  $C104: CA        DEX                   
  $C105: D0 EB     BNE L_C0F2            
  $C107: F0 28     BEQ L_C131            
L_C109:
  $C109: BD 20 D0  LDA VIC_BORDER,X      
  $C10C: 85 6F     STA $6F               
  $C10E: BD 30 D0  LDA $D030,X           
  $C111: 85 70     STA $70               
  $C113: A9 F1     LDA #$F1              
  $C115: 91 6F     STA ($6F),Y           
  $C117: CA        DEX                   
  $C118: D0 EF     BNE L_C109            
  $C11A: A2 0F     LDX #$0F              
L_C11C:
  $C11C: E0 00     CPX #$00              
  $C11E: F0 11     BEQ L_C131            
  $C120: BD 20 D0  LDA VIC_BORDER,X      
  $C123: 85 6F     STA $6F               
  $C125: BD 30 D0  LDA $D030,X           
  $C128: 85 70     STA $70               
  $C12A: A9 01     LDA #$01              
  $C12C: 91 6F     STA ($6F),Y           
  $C12E: CA        DEX                   
  $C12F: D0 EB     BNE L_C11C            
L_C131:
  $C131: AD F7 83  LDA VIEW_FRONT_FLAG   
  $C134: F0 03     BEQ L_C139            
  $C136: 20 C0 7A  JSR COMPUTE_AUTOPILOT_BEARING
L_C139:
  $C139: A9 35     LDA #$35               ; '5'
  $C13B: 85 01     STA CPU_PORT          
  $C13D: 20 94 8D  JSR TICK_WEAPON_IMPACT_TIMER
  $C140: 60        RTS                   
LOAD_COMPASS_GLYPH:
  $C141: A6 03     LDX $03               
  $C143: E0 08     CPX #$08              
  $C145: D0 04     BNE L_C14B            
  $C147: A2 00     LDX #$00              
  $C149: 86 03     STX $03               
L_C14B:
  $C14B: BC D0 53  LDY $53D0,X           
  $C14E: B9 50 52  LDA $5250,Y           
  $C151: 85 CC     STA $CC               
  $C153: B9 8C 52  LDA $528C,Y           
  $C156: 85 CD     STA $CD               
  $C158: A0 06     LDY #$06              
L_C15A:
  $C15A: B1 CC     LDA ($CC),Y           
  $C15C: 99 00 0C  STA $0C00,Y           
  $C15F: 88        DEY                   
  $C160: D0 F8     BNE L_C15A            
  $C162: BC D8 53  LDY $53D8,X           
  $C165: B9 50 52  LDA $5250,Y           
  $C168: 85 CC     STA $CC               
  $C16A: B9 8C 52  LDA $528C,Y           
  $C16D: 85 CD     STA $CD               
  $C16F: A0 06     LDY #$06              
L_C171:
  $C171: B1 CC     LDA ($CC),Y           
  $C173: 99 08 0C  STA S_LOAD_TABLE,Y    
  $C176: 88        DEY                   
  $C177: D0 F8     BNE L_C171            
  $C179: BC E0 53  LDY $53E0,X           
  $C17C: B9 50 52  LDA $5250,Y           
  $C17F: 85 CC     STA $CC               
  $C181: B9 8C 52  LDA $528C,Y           
  $C184: 85 CD     STA $CD               
  $C186: A0 06     LDY #$06              
L_C188:
  $C188: B1 CC     LDA ($CC),Y           
  $C18A: 99 10 0C  STA $0C10,Y           
  $C18D: 88        DEY                   
  $C18E: D0 F8     BNE L_C188            
  $C190: A0 05     LDY #$05              
L_C192:
  $C192: B9 01 0C  LDA $0C01,Y           
  $C195: 85 50     STA $50               
  $C197: B9 09 0C  LDA $0C09,Y           
  $C19A: 85 AC     STA $AC               
  $C19C: A9 00     LDA #$00              
  $C19E: 85 4E     STA $4E               
  $C1A0: B9 11 0C  LDA $0C11,Y           
  $C1A3: A6 05     LDX $05               
  $C1A5: F0 0A     BEQ L_C1B1            
L_C1A7:
  $C1A7: 0A        ASL A                 
  $C1A8: 26 AC     ROL $AC               
  $C1AA: 26 50     ROL $50               
  $C1AC: 26 4E     ROL $4E               
  $C1AE: CA        DEX                   
  $C1AF: D0 F6     BNE L_C1A7            
L_C1B1:
  $C1B1: 99 4B 0C  STA $0C4B,Y           
  $C1B4: A5 AC     LDA $AC               
  $C1B6: 99 43 0C  STA $0C43,Y           
  $C1B9: A5 50     LDA $50               
  $C1BB: 99 3B 0C  STA $0C3B,Y           
  $C1BE: A5 4E     LDA $4E               
  $C1C0: 99 33 0C  STA $0C33,Y           
  $C1C3: 88        DEY                   
  $C1C4: 10 CC     BPL L_C192            
  $C1C6: A9 00     LDA #$00              
  $C1C8: 8D 32 0C  STA $0C32             
  $C1CB: 8D 39 0C  STA $0C39             
  $C1CE: 8D 3A 0C  STA $0C3A             
  $C1D1: 8D 41 0C  STA $0C41             
  $C1D4: 8D 42 0C  STA $0C42             
  $C1D7: 8D 49 0C  STA $0C49             
  $C1DA: 8D 4A 0C  STA $0C4A             
  $C1DD: 8D 51 0C  STA $0C51             
  $C1E0: A9 1F     LDA #$1F              
  $C1E2: 85 3D     STA $3D               
  $C1E4: 85 40     STA $40               
  $C1E6: A4 D2     LDY $D2               
  $C1E8: C0 08     CPY #$08              
  $C1EA: B0 05     BCS L_C1F1            
  $C1EC: B9 EC 57  LDA $57EC,Y           
  $C1EF: D0 09     BNE L_C1FA            
L_C1F1:
  $C1F1: C0 1D     CPY #$1D              
  $C1F3: 90 05     BCC L_C1FA            
  $C1F5: B9 D7 57  LDA $57D7,Y           
  $C1F8: 85 40     STA $40               
L_C1FA:
  $C1FA: AA        TAX                   
  $C1FB: 18        CLC                   
  $C1FC: A9 00     LDA #$00              
  $C1FE: 79 12 90  ADC D_9012,Y          
  $C201: 85 6F     STA $6F               
  $C203: A5 44     LDA $44               
  $C205: 79 3A 90  ADC D_903A,Y          
  $C208: 85 70     STA $70               
  $C20A: A4 40     LDY $40               
L_C20C:
  $C20C: B9 32 0C  LDA $0C32,Y           
  $C20F: 49 FF     EOR #$FF              
  $C211: 31 6F     AND ($6F),Y           
  $C213: 91 6F     STA ($6F),Y           
  $C215: 88        DEY                   
  $C216: CA        DEX                   
  $C217: 10 F3     BPL L_C20C            
  $C219: 60        RTS                   
DRAW_HUD_GLYPH:
  $C21A: BD 50 52  LDA $5250,X           
  $C21D: 85 CC     STA $CC               
  $C21F: BD 8C 52  LDA $528C,X           
  $C222: 85 CD     STA $CD               
  $C224: A0 06     LDY #$06              
  $C226: A6 D2     LDX $D2               
L_C228:
  $C228: E0 40     CPX #$40               ; '@'
  $C22A: F0 07     BEQ L_C233            
  $C22C: 90 05     BCC L_C233            
  $C22E: CA        DEX                   
  $C22F: 88        DEY                   
  $C230: 4C 28 C2  JMP L_C228            
L_C233:
  $C233: E0 08     CPX #$08              
  $C235: B0 01     BCS L_C238            
  $C237: 60        RTS                   
L_C238:
  $C238: B1 CC     LDA ($CC),Y           
  $C23A: 49 FF     EOR #$FF              
  $C23C: 8D 64 C2  STA D_C264            
  $C23F: 84 D1     STY $D1               
  $C241: A4 D3     LDY $D3               
  $C243: 18        CLC                   
  $C244: BD 47 57  LDA $5747,X           
  $C247: 79 37 57  ADC $5737,Y           
  $C24A: 85 CA     STA $CA               
  $C24C: 08        PHP                   
  $C24D: 8E 60 C2  STX D_C260            
  $C250: 8A        TXA                   
  $C251: 4A        LSR A                 
  $C252: 4A        LSR A                 
  $C253: 4A        LSR A                 
  $C254: AA        TAX                   
  $C255: BD 8F 57  LDA $578F,X           
  $C258: 28        PLP                   
  $C259: 69 00     ADC #$00              
  $C25B: 05 44     ORA $44               
  $C25D: 85 CB     STA $CB               
  $C25F: A2 00     LDX #$00              
  $C261: B1 CA     LDA ($CA),Y           
  $C263: 29 00     AND #$00              
  $C265: 91 CA     STA ($CA),Y           
  $C267: A4 D1     LDY $D1               
  $C269: 88        DEY                   
  $C26A: 30 03     BMI L_C26F            
  $C26C: CA        DEX                   
  $C26D: 10 C4     BPL L_C233            
L_C26F:
  $C26F: 60        RTS                   
D_C270:
  $C270:  .byte $C0, $C0, $0C, $03, $30, $0C, $08, $20 ; |....0.. |
  $C278:  .text "    INS"
  $C27F:  .byte $0D                                    ; |.|
  $C280:  .text "NONE ACQUIRED"
HUD_PRINT_CLEAR_AND_MODE:
  $C28D: A9 76     LDA #$76               ; 'v'
  $C28F: 85 D4     STA HUD_STR_PTR_LO    
  $C291: A9 C2     LDA #$C2              
  $C293: 85 D5     STA HUD_STR_PTR_HI    
  $C295: 20 C4 C2  JSR HUD_PRINT_STR     
  $C298: E6 22     INC $22               
  $C29A: A9 EF     LDA #$EF              
  $C29C: 85 D4     STA HUD_STR_PTR_LO    
  $C29E: A9 59     LDA #$59               ; 'Y'
  $C2A0: 85 D5     STA HUD_STR_PTR_HI    
  $C2A2: 20 C4 C2  JSR HUD_PRINT_STR     
  $C2A5: 60        RTS                   
L_C2A6:
  $C2A6: A9 E1     LDA #$E1              
  $C2A8: 85 D4     STA HUD_STR_PTR_LO    
  $C2AA: A9 59     LDA #$59               ; 'Y'
  $C2AC: 85 D5     STA HUD_STR_PTR_HI    
  $C2AE: 4C C4 C2  JMP HUD_PRINT_STR     
BLINK_COCKPIT_LAMP:
  $C2B1: F0 09     BEQ L_C2BC            
  $C2B3: A5 DA     LDA FRAME_COUNTER     
  $C2B5: 29 01     AND #$01              
  $C2B7: F0 03     BEQ L_C2BC            
  $C2B9: A9 01     LDA #$01              
  $C2BB: 2C        .byte $2C              ; BIT-skip next instruction
L_C2BC:
  $C2BC: A9 00     LDA #$00              
  $C2BE: 8D AA C4  STA D_C4AA            
  $C2C1: 4C 8A C4  JMP DRAW_COCKPIT_LAMP 
HUD_PRINT_STR:
  $C2C4: A4 22     LDY $22               
  $C2C6: A6 15     LDX $15               
  $C2C8: 18        CLC                   
  $C2C9: B9 E8 53  LDA $53E8,Y           
  $C2CC: 7D 12 90  ADC D_9012,X          
  $C2CF: 85 6F     STA $6F               
  $C2D1: B9 F4 53  LDA $53F4,Y           
  $C2D4: 7D 3A 90  ADC D_903A,X          
  $C2D7: 85 70     STA $70               
  $C2D9: D0 17     BNE L_C2F2            
VIEWPORT_PRINT_STR:
  $C2DB: A4 22     LDY $22               
  $C2DD: A6 15     LDX $15               
  $C2DF: 18        CLC                   
  $C2E0: B9 F8 8F  LDA D_8FF8,Y          
  $C2E3: 7D 12 90  ADC D_9012,X          
  $C2E6: 85 6F     STA $6F               
  $C2E8: B9 05 90  LDA D_9005,Y          
  $C2EB: 7D 3A 90  ADC D_903A,X          
  $C2EE: 05 44     ORA $44               
  $C2F0: 85 70     STA $70               
L_C2F2:
  $C2F2: A9 30     LDA #$30               ; '0'
  $C2F4: 85 01     STA CPU_PORT          
  $C2F6: A0 00     LDY #$00              
  $C2F8: B1 D4     LDA (HUD_STR_PTR_LO),Y
  $C2FA: 8D 31 C3  STA D_C331            
  $C2FD: D0 05     BNE L_C304            
  $C2FF: A9 35     LDA #$35               ; '5'
  $C301: 85 01     STA CPU_PORT          
  $C303: 60        RTS                   
L_C304:
  $C304: C8        INY                   
L_C305:
  $C305: 8C 2F C3  STY D_C32F            
  $C308: B1 D4     LDA (HUD_STR_PTR_LO),Y
  $C30A: AA        TAX                   
  $C30B: E0 2C     CPX #$2C               ; ','
  $C30D: D0 03     BNE L_C312            
  $C30F: A9 07     LDA #$07              
  $C311: 2C        .byte $2C              ; BIT-skip next instruction
L_C312:
  $C312: A9 06     LDA #$06              
  $C314: 8D 22 C3  STA D_C322            
  $C317: BD 20 52  LDA $5220,X           
  $C31A: 85 CC     STA $CC               
  $C31C: BD 5C 52  LDA $525C,X           
  $C31F: 85 CD     STA $CD               
  $C321: A0 00     LDY #$00              
L_C323:
  $C323: B1 CC     LDA ($CC),Y           
  $C325: 49 FF     EOR #$FF              
  $C327: 31 6F     AND ($6F),Y           
  $C329: 91 6F     STA ($6F),Y           
  $C32B: 88        DEY                   
  $C32C: 10 F5     BPL L_C323            
  $C32E: A0 00     LDY #$00              
  $C330: C0 00     CPY #$00              
  $C332: F0 0E     BEQ L_C342            
  $C334: C8        INY                   
  $C335: 18        CLC                   
  $C336: A5 6F     LDA $6F               
  $C338: 69 08     ADC #$08              
  $C33A: 85 6F     STA $6F               
  $C33C: 90 C7     BCC L_C305            
  $C33E: E6 70     INC $70               
  $C340: B0 C3     BCS L_C305            
L_C342:
  $C342: A9 35     LDA #$35               ; '5'
  $C344: 85 01     STA CPU_PORT          
  $C346: 60        RTS                   
HUD_ENABLE_SIGN_AND_INVERT:
  $C347: A9 01     LDA #$01              
  $C349: 8D 08 C4  STA D_C408            
HUD_SET_TEXT_INVERT_MODE:
  $C34C: A9 49     LDA #$49               ; 'I'
  $C34E: 8D 25 C3  STA $C325             
  $C351: A9 31     LDA #$31               ; '1'
  $C353: 8D 27 C3  STA $C327             
  $C356: 60        RTS                   
HUD_DISABLE_SIGN_AND_NORMAL:
  $C357: A9 00     LDA #$00              
  $C359: 8D 08 C4  STA D_C408            
HUD_SET_TEXT_NORMAL_MODE:
  $C35C: A9 24     LDA #$24               ; '$'
  $C35E: 8D 25 C3  STA $C325             
  $C361: 8D 27 C3  STA $C327             
  $C364: 60        RTS                   
HUD_PRINT_SIGNED_DECIMAL:
  $C365: 84 42     STY $42               
  $C367: A5 0C     LDA $0C               
  $C369: 10 10     BPL L_C37B            
  $C36B: 38        SEC                   
  $C36C: A9 00     LDA #$00              
  $C36E: E5 0B     SBC $0B               
  $C370: 85 0B     STA $0B               
  $C372: A9 00     LDA #$00              
  $C374: E5 0C     SBC $0C               
  $C376: 85 0C     STA $0C               
  $C378: A9 FF     LDA #$FF              
  $C37A: 2C        .byte $2C              ; BIT-skip next instruction
L_C37B:
  $C37B: A9 00     LDA #$00              
  $C37D: 8D F6 C3  STA D_C3F6            
  $C380: A9 F0     LDA #$F0              
  $C382: 85 D4     STA HUD_STR_PTR_LO    
  $C384: A9 04     LDA #$04              
  $C386: 85 D5     STA HUD_STR_PTR_HI    
  $C388: A2 04     LDX #$04              
  $C38A: A9 30     LDA #$30               ; '0'
L_C38C:
  $C38C: 9D F2 04  STA $04F2,X           
  $C38F: CA        DEX                   
  $C390: 10 FA     BPL L_C38C            
  $C392: A2 00     LDX #$00              
L_C394:
  $C394: 38        SEC                   
  $C395: A5 0C     LDA $0C               
  $C397: DD 16 C4  CMP D_C416,X          
  $C39A: 90 1F     BCC L_C3BB            
  $C39C: D0 08     BNE L_C3A6            
  $C39E: 38        SEC                   
  $C39F: A5 0B     LDA $0B               
  $C3A1: DD 11 C4  CMP D_C411,X          
  $C3A4: 90 15     BCC L_C3BB            
L_C3A6:
  $C3A6: 38        SEC                   
  $C3A7: A5 0B     LDA $0B               
  $C3A9: FD 11 C4  SBC D_C411,X          
  $C3AC: 85 0B     STA $0B               
  $C3AE: A5 0C     LDA $0C               
  $C3B0: FD 16 C4  SBC D_C416,X          
  $C3B3: 85 0C     STA $0C               
  $C3B5: FE F2 04  INC $04F2,X           
  $C3B8: 4C 94 C3  JMP L_C394            
L_C3BB:
  $C3BB: E8        INX                   
  $C3BC: E0 05     CPX #$05              
  $C3BE: D0 D4     BNE L_C394            
  $C3C0: A9 06     LDA #$06              
  $C3C2: 85 49     STA $49               
  $C3C4: A5 42     LDA $42               
  $C3C6: 29 7F     AND #$7F              
  $C3C8: AA        TAX                   
  $C3C9: BD F4 03  LDA $03F4,X           
  $C3CC: A8        TAY                   
  $C3CD: F0 07     BEQ L_C3D6            
L_C3CF:
  $C3CF: C6 49     DEC $49               
  $C3D1: E6 D4     INC HUD_STR_PTR_LO    
  $C3D3: 88        DEY                   
  $C3D4: D0 F9     BNE L_C3CF            
L_C3D6:
  $C3D6: A5 42     LDA $42               
  $C3D8: D0 08     BNE L_C3E2            
  $C3DA: E6 D4     INC HUD_STR_PTR_LO    
  $C3DC: C6 49     DEC $49               
  $C3DE: A8        TAY                   
  $C3DF: 4C 03 C4  JMP L_C403            
L_C3E2:
  $C3E2: 30 11     BMI L_C3F5            
  $C3E4: A0 02     LDY #$02              
L_C3E6:
  $C3E6: B1 D4     LDA (HUD_STR_PTR_LO),Y
  $C3E8: C9 30     CMP #$30               ; '0'
  $C3EA: D0 09     BNE L_C3F5            
  $C3EC: A9 20     LDA #$20               ; ' '
  $C3EE: 91 D4     STA (HUD_STR_PTR_LO),Y
  $C3F0: C8        INY                   
  $C3F1: C4 49     CPY $49               
  $C3F3: D0 F1     BNE L_C3E6            
L_C3F5:
  $C3F5: A9 00     LDA #$00              
  $C3F7: 30 03     BMI L_C3FC            
  $C3F9: A9 20     LDA #$20               ; ' '
  $C3FB: 2C        .byte $2C              ; BIT-skip next instruction
L_C3FC:
  $C3FC: A9 2D     LDA #$2D               ; '-'
  $C3FE: A0 01     LDY #$01              
  $C400: 91 D4     STA (HUD_STR_PTR_LO),Y
  $C402: 88        DEY                   
L_C403:
  $C403: A5 49     LDA $49               
  $C405: 91 D4     STA (HUD_STR_PTR_LO),Y
  $C407: A9 00     LDA #$00              
  $C409: F0 03     BEQ L_C40E            
  $C40B: 4C DB C2  JMP VIEWPORT_PRINT_STR
L_C40E:
  $C40E: 4C C4 C2  JMP HUD_PRINT_STR     
D_C411:
  $C411:  .byte $10, $E8, $64, $0A, $01                ; |..d..|
D_C416:
  $C416:  .byte $27, $03, $00, $00, $00, $04, $52, $4E ; |'.....RN|
  $C41E:  .byte $47, $3A                               ; |G:|
HUD_PRINT_TARGET_RANGE:
  $C420: AD F7 83  LDA VIEW_FRONT_FLAG   
  $C423: D0 01     BNE L_C426            
  $C425: 60        RTS                   
L_C426:
  $C426: 20 4C C3  JSR HUD_SET_TEXT_INVERT_MODE
  $C429: A9 1B     LDA #$1B              
  $C42B: 85 D4     STA HUD_STR_PTR_LO    
  $C42D: A9 C4     LDA #$C4              
  $C42F: 85 D5     STA HUD_STR_PTR_HI    
  $C431: A9 0B     LDA #$0B              
  $C433: 85 22     STA $22               
  $C435: A9 01     LDA #$01              
  $C437: 85 15     STA $15               
  $C439: 20 DB C2  JSR VIEWPORT_PRINT_STR
  $C43C: A5 50     LDA $50               
  $C43E: 06 4E     ASL $4E               
  $C440: 2A        ROL A                 
  $C441: 06 4E     ASL $4E               
  $C443: 2A        ROL A                 
  $C444: 85 50     STA $50               
  $C446: AA        TAX                   
  $C447: 18        CLC                   
  $C448: BD B8 52  LDA $52B8,X           
  $C44B: 69 30     ADC #$30               ; '0'
  $C44D: 8D 02 0C  STA $0C02             
  $C450: BD 04 53  LDA $5304,X           
  $C453: 69 30     ADC #$30               ; '0'
  $C455: 8D 01 0C  STA $0C01             
  $C458: A9 2E     LDA #$2E               ; '.'
  $C45A: 8D 03 0C  STA $0C03             
  $C45D: A5 4E     LDA $4E               
  $C45F: 10 03     BPL L_C464            
  $C461: A9 35     LDA #$35               ; '5'
  $C463: 2C        .byte $2C              ; BIT-skip next instruction
L_C464:
  $C464: A9 30     LDA #$30               ; '0'
  $C466: 8D 04 0C  STA $0C04             
  $C469: A9 04     LDA #$04              
  $C46B: 8D 00 0C  STA $0C00             
  $C46E: A9 00     LDA #$00              
  $C470: 85 D4     STA HUD_STR_PTR_LO    
  $C472: A9 0C     LDA #$0C              
  $C474: 85 D5     STA HUD_STR_PTR_HI    
  $C476: A9 0B     LDA #$0B              
  $C478: 85 22     STA $22               
  $C47A: A9 05     LDA #$05              
  $C47C: 85 15     STA $15               
  $C47E: 20 DB C2  JSR VIEWPORT_PRINT_STR
  $C481: 60        RTS                   
SET_COCKPIT_LAMP_ON:
  $C482: A9 01     LDA #$01              
  $C484: 2C        .byte $2C              ; BIT-skip next instruction
SET_COCKPIT_LAMP_OFF:
  $C485: A9 00     LDA #$00              
  $C487: 8D AA C4  STA D_C4AA            
DRAW_COCKPIT_LAMP:
  $C48A: BD CF 02  LDA $02CF,X           
  $C48D: 85 69     STA $69               
  $C48F: 18        CLC                   
  $C490: A9 46     LDA #$46               ; 'F'
  $C492: 7D 25 C5  ADC D_C525,X          
  $C495: 85 30     STA $30               
  $C497: A9 C5     LDA #$C5              
  $C499: 69 00     ADC #$00              
  $C49B: 85 31     STA $31               
  $C49D: A0 00     LDY #$00              
L_C49F:
  $C49F: B1 30     LDA ($30),Y           
  $C4A1: 85 6F     STA $6F               
  $C4A3: C8        INY                   
  $C4A4: B1 30     LDA ($30),Y           
  $C4A6: 85 70     STA $70               
  $C4A8: 88        DEY                   
  $C4A9: A9 00     LDA #$00              
  $C4AB: F0 04     BEQ L_C4B1            
  $C4AD: BD CF 03  LDA $03CF,X           
  $C4B0: 2C        .byte $2C              ; BIT-skip next instruction
L_C4B1:
  $C4B1: A9 0B     LDA #$0B              
  $C4B3: 91 6F     STA ($6F),Y           
  $C4B5: E6 30     INC $30               
  $C4B7: D0 02     BNE L_C4BB            
  $C4B9: E6 31     INC $31               
L_C4BB:
  $C4BB: E6 30     INC $30               
  $C4BD: D0 02     BNE L_C4C1            
  $C4BF: E6 31     INC $31               
L_C4C1:
  $C4C1: C6 69     DEC $69               
  $C4C3: 10 DA     BPL L_C49F            
  $C4C5: 60        RTS                   
DRAW_STEALTH_BAR_METER:
  $C4C6: AA        TAX                   
  $C4C7: 8D D2 C4  STA D_C4D2            
  $C4CA: 0A        ASL A                 
  $C4CB: 0A        ASL A                 
  $C4CC: 0A        ASL A                 
  $C4CD: 85 4E     STA $4E               
  $C4CF: 8A        TXA                   
  $C4D0: 18        CLC                   
  $C4D1: 69 00     ADC #$00              
  $C4D3: 65 4E     ADC $4E               
  $C4D5: A8        TAY                   
  $C4D6: A2 09     LDX #$09              
L_C4D8:
  $C4D8: B9 00 01  LDA $0100,Y           
  $C4DB: 9D 72 DA  STA $DA72,X           
  $C4DE: C8        INY                   
  $C4DF: CA        DEX                   
  $C4E0: 10 F6     BPL L_C4D8            
  $C4E2: 60        RTS                   
HUD_PRINT_HEADING_DEGREES:
  $C4E3: 85 A8     STA $A8               
  $C4E5: 10 07     BPL L_C4EE            
  $C4E7: 85 4E     STA $4E               
  $C4E9: 38        SEC                   
  $C4EA: A9 00     LDA #$00              
  $C4EC: E5 4E     SBC $4E               
L_C4EE:
  $C4EE: 8C 05 C5  STY D_C505            
  $C4F1: A2 68     LDX #$68               ; 'h'
  $C4F3: 86 A9     STX $A9               
  $C4F5: A2 01     LDX #$01              
  $C4F7: 86 AA     STX $AA               
  $C4F9: 20 DE 38  JSR MATH_MUL16X8_SIGNED
  $C4FC: A5 A6     LDA $A6               
  $C4FE: 85 0B     STA $0B               
  $C500: A5 A7     LDA $A7               
  $C502: 85 0C     STA $0C               
  $C504: A0 00     LDY #$00              
  $C506: 4C 65 C3  JMP HUD_PRINT_SIGNED_DECIMAL
  $C509:  .byte $11                                    ; |.|
  $C50A:  .text "SIMULATION PAUSED"
D_C51B:
  $C51B:  .byte $00                                    ; |.|
D_C51C:
  $C51C:  .byte $00, $00, $00                          ; |...|
D_C51F:
  $C51F:  .byte $00, $00, $00                          ; |...|
D_C522:
  $C522:  .byte $00, $00, $00                          ; |...|
D_C525:
  $C525:  .byte $00, $04, $08, $0C, $10, $18, $1C      ; |.......|
  $C52C:  .text " $4@HPRTVX``dhlpt$$xxx@@"
  $C544:  .byte $80, $10, $31, $DA, $32, $DA, $A9, $DA ; |..1.2...|
  $C54C:  .byte $AA, $DA, $21, $DB, $22, $DB, $99, $DB ; |..!."...|
  $C554:  .byte $9A, $DB, $36, $DA, $37, $DA, $5E, $DA ; |..6.7.^.|
  $C55C:  .byte $5F, $DA, $39, $DA, $61, $DA, $3B, $DA ; |_.9.a.;.|
  $C564:  .byte $63, $DA, $3D, $DA, $65, $DA, $E0, $DA ; |c.=.e...|
  $C56C:  .byte $E1, $DA, $E2, $DA, $E3, $DA, $08, $DB ; |........|
  $C574:  .byte $09, $DB, $0A, $DB, $0B, $DB, $E4, $DA ; |........|
  $C57C:  .byte $E5, $DA, $E6, $DA, $0C, $DB, $0D, $DB ; |........|
  $C584:  .byte $0E, $DB, $99, $DA, $9A, $DA, $9B, $DA ; |........|
  $C58C:  .byte $9C, $DA, $A1, $DA, $A2, $DA, $A3, $DA ; |........|
  $C594:  .byte $A4, $DA, $B3, $DB, $B5, $DB, $B7, $DB ; |........|
  $C59C:  .byte $B9, $DB, $34, $DA, $5C, $DA, $35, $DA ; |..4.\.5.|
  $C5A4:  .byte $5D, $DA, $1C, $DA, $1D, $DA, $CE, $DA ; |].......|
  $C5AC:  .byte $CF, $DA, $1E, $DB, $1F, $DB, $46, $DB ; |......F.|
  $C5B4:  .byte $47, $DB, $6E, $DB, $6F, $DB, $96, $DB ; |G.n.o...|
  $C5BC:  .byte $97, $DB, $9D, $DA, $9E, $DA, $9F, $DA ; |........|
  $C5C4:  .byte $A0, $DA, $BB, $DB                     ; |....|
D_C5C8:
  $C5C8:  .byte $00                                    ; |.|
D_C5C9:
  $C5C9:  .byte $00                                    ; |.|
D_C5CA:
  $C5CA:  .byte $00                                    ; |.|
D_C5CB:
  $C5CB:  .byte $00                                    ; |.|
D_C5CC:
  $C5CC:  .byte $00                                    ; |.|
D_C5CD:
  $C5CD:  .byte $00                                    ; |.|
D_C5CE:
  $C5CE:  .byte $00                                    ; |.|
D_C5CF:
  $C5CF:  .byte $00                                    ; |.|
D_C5D0:
  $C5D0:  .byte $00                                    ; |.|
D_C5D1:
  $C5D1:  .byte $00                                    ; |.|
D_C5D2:
  $C5D2:  .byte $FF                                    ; |.|
SFX_ENGINE_START:
  $C5D3: AD 55 81  LDA AIRSPEED          
  $C5D6: 8D CA C5  STA D_C5CA            
  $C5D9: A9 80     LDA #$80              
  $C5DB: 85 5B     STA $5B               
  $C5DD: 8D 01 D4  STA SID_V1_FREQHI     
  $C5E0: A9 21     LDA #$21               ; '!'
  $C5E2: 8D 04 D4  STA SID_V1_CTRL       
  $C5E5: A9 3D     LDA #$3D               ; '='
  $C5E7: 8D 06 D4  STA SID_V1_SR         
  $C5EA: A9 FF     LDA #$FF              
  $C5EC: 8D 05 D4  STA SID_V1_AD         
  $C5EF: 60        RTS                   
SFX_IRQ_TICK:
  $C5F0: AD CC C5  LDA D_C5CC            
  $C5F3: F0 14     BEQ L_C609            
  $C5F5: CE CC C5  DEC D_C5CC            
  $C5F8: C9 01     CMP #$01              
  $C5FA: 08        PHP                   
  $C5FB: ED 05 C6  SBC D_C605            
  $C5FE: 8D 05 C6  STA D_C605            
  $C601: 28        PLP                   
  $C602: F0 11     BEQ L_C615            
  $C604: A9 00     LDA #$00              
  $C606: 8D 08 D4  STA SID_V2_FREQHI     
L_C609:
  $C609: AD CF C5  LDA D_C5CF            
  $C60C: F0 0E     BEQ L_C61C            
  $C60E: CE CF C5  DEC D_C5CF            
  $C611: C9 01     CMP #$01              
  $C613: D0 07     BNE L_C61C            
L_C615:
  $C615: AC CD C5  LDY D_C5CD            
  $C618: 88        DEY                   
  $C619: 8C 0B D4  STY SID_V2_CTRL       
L_C61C:
  $C61C: AD CE C5  LDA D_C5CE            
  $C61F: F0 08     BEQ L_C629            
  $C621: 8D 12 D4  STA SID_V3_CTRL       
  $C624: A9 00     LDA #$00              
  $C626: 8D CE C5  STA D_C5CE            
L_C629:
  $C629: AC D1 C5  LDY D_C5D1            
  $C62C: F0 17     BEQ L_C645            
  $C62E: CE D0 C5  DEC D_C5D0            
  $C631: AD D0 C5  LDA D_C5D0            
  $C634: D0 2A     BNE L_C660            
  $C636: 8C D0 C5  STY D_C5D0            
  $C639: CE CB C5  DEC D_C5CB            
  $C63C: D0 13     BNE L_C651            
  $C63E: A9 00     LDA #$00              
  $C640: 8D D1 C5  STA D_C5D1            
  $C643: F0 12     BEQ L_C657            
L_C645:
  $C645: AD D0 C5  LDA D_C5D0            
  $C648: F0 16     BEQ L_C660            
  $C64A: CE D0 C5  DEC D_C5D0            
  $C64D: F0 08     BEQ L_C657            
  $C64F: D0 0F     BNE L_C660            
L_C651:
  $C651: AD CB C5  LDA D_C5CB            
  $C654: 4A        LSR A                 
  $C655: B0 06     BCS L_C65D            
L_C657:
  $C657: 20 66 C7  JSR SFX_SILENCE_VOICE3
  $C65A: 4C 60 C6  JMP L_C660            
L_C65D:
  $C65D: 20 DF 7B  JSR SFX_PLAY_VOICE3_TONE_A
L_C660:
  $C660: AD C8 C5  LDA D_C5C8            
  $C663: 30 2C     BMI L_C691            
  $C665: D0 1A     BNE L_C681            
  $C667: AD D2 C5  LDA D_C5D2            
  $C66A: 30 14     BMI L_C680            
  $C66C: F0 62     BEQ SFX_ENGINE_UPDATE_PITCH
  $C66E: A5 5B     LDA $5B               
  $C670: C9 FF     CMP #$FF              
  $C672: F0 02     BEQ L_C676            
  $C674: D0 47     BNE L_C6BD            
L_C676:
  $C676: A9 7F     LDA #$7F              
  $C678: 8D C8 C5  STA D_C5C8            
  $C67B: A9 81     LDA #$81              
  $C67D: 8D 04 D4  STA SID_V1_CTRL       
L_C680:
  $C680: 60        RTS                   
L_C681:
  $C681: A5 5B     LDA $5B               
  $C683: C9 05     CMP #$05              
  $C685: F0 02     BEQ L_C689            
  $C687: D0 34     BNE L_C6BD            
L_C689:
  $C689: A9 FF     LDA #$FF              
  $C68B: 8D C8 C5  STA D_C5C8            
  $C68E: 8D D2 C5  STA D_C5D2            
L_C691:
  $C691: AD 45 81  LDA ENGINE_STATE      
  $C694: 4A        LSR A                 
  $C695: 4A        LSR A                 
  $C696: 18        CLC                   
  $C697: 69 74     ADC #$74               ; 't'
  $C699: 8D 18 D4  STA SID_MODVOL        
  $C69C: AD 55 81  LDA AIRSPEED          
  $C69F: CD CA C5  CMP D_C5CA            
  $C6A2: F0 0F     BEQ L_C6B3            
  $C6A4: 8D CA C5  STA D_C5CA            
  $C6A7: B0 05     BCS L_C6AE            
  $C6A9: A9 06     LDA #$06              
  $C6AB: 4C B0 C6  JMP L_C6B0            
L_C6AE:
  $C6AE: A9 FA     LDA #$FA              
L_C6B0:
  $C6B0: 8D C9 C5  STA D_C5C9            
L_C6B3:
  $C6B3: AD C9 C5  LDA D_C5C9            
  $C6B6: F0 C8     BEQ L_C680            
  $C6B8: 10 2F     BPL L_C6E9            
  $C6BA: EE C9 C5  INC D_C5C9            
L_C6BD:
  $C6BD: A5 5A     LDA $5A               
  $C6BF: 38        SEC                   
  $C6C0: 65 5B     ADC $5B               
  $C6C2: 85 5A     STA $5A               
  $C6C4: 20 02 C7  JSR SFX_SET_ENGINE_FREQLO
  $C6C7: A5 5B     LDA $5B               
  $C6C9: 69 00     ADC #$00              
  $C6CB: 85 5B     STA $5B               
  $C6CD: 4C FC C6  JMP L_C6FC            
SFX_ENGINE_UPDATE_PITCH:
  $C6D0: A5 5B     LDA $5B               
  $C6D2: 30 0C     BMI L_C6E0            
  $C6D4: C9 00     CMP #$00              
  $C6D6: B0 14     BCS L_C6EC            
  $C6D8: A0 80     LDY #$80              
  $C6DA: 8C 04 D4  STY SID_V1_CTRL       
  $C6DD: 4C EC C6  JMP L_C6EC            
L_C6E0:
  $C6E0: A0 20     LDY #$20               ; ' '
  $C6E2: 8C 04 D4  STY SID_V1_CTRL       
  $C6E5: C9 80     CMP #$80              
  $C6E7: B0 00     BCS L_C6E9            
L_C6E9:
  $C6E9: CE C9 C5  DEC D_C5C9            
L_C6EC:
  $C6EC: A5 5A     LDA $5A               
  $C6EE: 18        CLC                   
  $C6EF: E5 5B     SBC $5B               
  $C6F1: 85 5A     STA $5A               
  $C6F3: 20 02 C7  JSR SFX_SET_ENGINE_FREQLO
  $C6F6: A5 5B     LDA $5B               
  $C6F8: E9 00     SBC #$00              
  $C6FA: 85 5B     STA $5B               
L_C6FC:
  $C6FC: A5 5B     LDA $5B               
  $C6FE: 8D 01 D4  STA SID_V1_FREQHI     
  $C701: 60        RTS                   
SFX_SET_ENGINE_FREQLO:
  $C702: A5 5A     LDA $5A               
  $C704: 8D 00 D4  STA SID_V1_FREQLO     
  $C707: 60        RTS                   
SFX_PLAY_VULCAN_CANNON:
  $C708: A9 1E     LDA #$1E              
  $C70A: 8D CF C5  STA D_C5CF            
  $C70D: A2 00     LDX #$00              
  $C70F: 8E 08 D4  STX SID_V2_FREQHI     
  $C712: E8        INX                   
  $C713: 8E 0A D4  STX SID_V2_PWHI       
  $C716: A2 41     LDX #$41               ; 'A'
  $C718: 8E CD C5  STX D_C5CD            
  $C71B: 8E 0B D4  STX SID_V2_CTRL       
  $C71E: 8E 0C D4  STX SID_V2_AD         
  $C721: A9 F2     LDA #$F2              
  $C723: 8D 07 D4  STA SID_V2_FREQLO     
L_C726:
  $C726: 8D 0D D4  STA SID_V2_SR         
  $C729: 60        RTS                   
SFX_PLAY_BOMB_DROP:
  $C72A: A9 28     LDA #$28               ; '('
  $C72C: A0 13     LDY #$13              
  $C72E: A2 11     LDX #$11              
  $C730: D0 06     BNE L_C738            
SFX_PLAY_TOUCHDOWN_SCREECH:
  $C732: A9 11     LDA #$11              
  $C734: A0 AF     LDY #$AF              
  $C736: A2 15     LDX #$15              
L_C738:
  $C738: 8D CC C5  STA D_C5CC            
  $C73B: 8C 05 C6  STY D_C605            
  $C73E: 20 30 7C  JSR SFX_START_VOICE2  
  $C741: 4C 26 C7  JMP L_C726            
SID_SILENCE_ALL:
  $C744: A9 FF     LDA #$FF              
  $C746: 8D D2 C5  STA D_C5D2            
  $C749: A9 00     LDA #$00              
  $C74B: A0 18     LDY #$18              
L_C74D:
  $C74D: 99 00 D4  STA SID_V1_FREQLO,Y   
  $C750: 88        DEY                   
  $C751: 10 FA     BPL L_C74D            
  $C753: A0 09     LDY #$09              
L_C755:
  $C755: 99 C8 C5  STA D_C5C8,Y          
  $C758: 88        DEY                   
  $C759: 10 FA     BPL L_C755            
  $C75B: A9 76     LDA #$76               ; 'v'
  $C75D: 8D 18 D4  STA SID_MODVOL        
  $C760: A9 F0     LDA #$F0              
  $C762: 8D 17 D4  STA SID_RESFILT       
  $C765: 60        RTS                   
SFX_SILENCE_VOICE3:
  $C766: A9 00     LDA #$00              
  $C768: 8D 12 D4  STA SID_V3_CTRL       
  $C76B: 8D 14 D4  STA SID_V3_SR         
  $C76E: 60        RTS                   
SPAWN_ENEMY_AIRCRAFT:
  $C76F: AD 7C F1  LDA $F17C             
  $C772: 99 6E 82  STA ENEMY_ACTIVE_FLAGS,Y
  $C775: A9 00     LDA #$00              
  $C777: 99 9A 82  STA $829A,Y           
  $C77A: BD AE 81  LDA $81AE,X           
  $C77D: 79 2D 56  ADC $562D,Y           
  $C780: 99 AE 81  STA $81AE,Y           
  $C783: BD DA 81  LDA $81DA,X           
  $C786: 79 30 56  ADC $5630,Y           
  $C789: 99 DA 81  STA $81DA,Y           
  $C78C: BD 56 81  LDA $8156,X           
  $C78F: 99 56 81  STA $8156,Y           
  $C792: BD 82 81  LDA $8182,X           
  $C795: 99 82 81  STA $8182,Y           
  $C798: BD 32 82  LDA $8232,X           
  $C79B: 0A        ASL A                 
  $C79C: 0A        ASL A                 
  $C79D: 99 3E 81  STA $813E,Y           
  $C7A0: A9 23     LDA #$23               ; '#'
  $C7A2: 99 52 81  STA $8152,Y           
  $C7A5: AD 7B F1  LDA $F17B             
  $C7A8: 99 E8 82  STA TARGET_SCORE_LINK,Y
  $C7AB: AD 8B F0  LDA $F08B             
  $C7AE: 99 8A F0  STA $F08A,Y           
  $C7B1: 60        RTS                   
FIND_NEAREST_AIRBASE:
  $C7B2: A9 FF     LDA #$FF              
  $C7B4: 85 07     STA $07               
  $C7B6: 85 09     STA $09               
  $C7B8: 85 0A     STA $0A               
  $C7BA: AE 6B F0  LDX $F06B             
L_C7BD:
  $C7BD: BC 6C F0  LDY $F06C,X           
  $C7C0: B9 6E 82  LDA ENEMY_ACTIVE_FLAGS,Y
  $C7C3: 10 1B     BPL L_C7E0            
  $C7C5: BC D0 0E  LDY $0ED0,X           
  $C7C8: E0 03     CPX #$03              
  $C7CA: 90 0C     BCC L_C7D8            
  $C7CC: 29 01     AND #$01              
  $C7CE: F0 10     BEQ L_C7E0            
  $C7D0: C4 09     CPY $09               
  $C7D2: B0 04     BCS L_C7D8            
  $C7D4: 84 09     STY $09               
  $C7D6: 86 0A     STX $0A               
L_C7D8:
  $C7D8: C4 07     CPY $07               
  $C7DA: B0 04     BCS L_C7E0            
  $C7DC: 84 07     STY $07               
  $C7DE: 86 08     STX $08               
L_C7E0:
  $C7E0: CA        DEX                   
  $C7E1: 10 DA     BPL L_C7BD            
  $C7E3: 60        RTS                   
SIM_BLINK_INDICATORS:
  $C7E4: A0 48     LDY #$48               ; 'H'
L_C7E6:
  $C7E6: B9 1B C8  LDA D_C81B,Y          
  $C7E9: 49 20     EOR #$20               ; ' '
  $C7EB: 99 1B C8  STA D_C81B,Y          
  $C7EE: 88        DEY                   
  $C7EF: 88        DEY                   
  $C7F0: 88        DEY                   
  $C7F1: 10 F3     BPL L_C7E6            
  $C7F3: A0 0F     LDY #$0F              
L_C7F5:
  $C7F5: B9 78 C8  LDA D_C878,Y          
  $C7F8: 49 20     EOR #$20               ; ' '
  $C7FA: 99 78 C8  STA D_C878,Y          
  $C7FD: 88        DEY                   
  $C7FE: 88        DEY                   
  $C7FF: 88        DEY                   
  $C800: 10 F3     BPL L_C7F5            
  $C802: AD 8F C8  LDA D_C88F            
  $C805: 49 20     EOR #$20               ; ' '
  $C807: 8D 8F C8  STA D_C88F            
  $C80A: AD 18 C8  LDA D_C818            
  $C80D: 49 60     EOR #$60               ; '`'
  $C80F: 8D 18 C8  STA D_C818            
  $C812: A0 A0     LDY #$A0              
  $C814: A9 55     LDA #$55               ; 'U'
L_C816:
  $C816: 99 FF 3F  STA $3FFF,Y           
  $C819: 99 9F 40  STA $409F,Y           
  $C81C: 99 3F 41  STA $413F,Y           
  $C81F: 99 DF 41  STA $41DF,Y           
  $C822: 99 7F 42  STA $427F,Y           
  $C825: 99 1F 43  STA $431F,Y           
  $C828: 99 BF 43  STA $43BF,Y           
  $C82B: 99 5F 44  STA $445F,Y           
  $C82E: 99 FF 44  STA $44FF,Y           
  $C831: 99 9F 45  STA $459F,Y           
  $C834: 99 3F 46  STA $463F,Y           
  $C837: 99 DF 46  STA $46DF,Y           
  $C83A: 99 7F 47  STA $477F,Y           
  $C83D: 99 1F 48  STA $481F,Y           
  $C840: 99 BF 48  STA $48BF,Y           
  $C843: 99 5F 49  STA $495F,Y           
  $C846: 99 FF 49  STA $49FF,Y           
  $C849: 99 9F 4A  STA $4A9F,Y           
  $C84C: 99 3F 4B  STA $4B3F,Y           
  $C84F: 99 DF 4B  STA $4BDF,Y           
  $C852: 99 7F 4C  STA $4C7F,Y           
  $C855: 99 1F 4D  STA $4D1F,Y           
  $C858: 99 BF 4D  STA $4DBF,Y           
  $C85B: 99 5F 4E  STA $4E5F,Y           
  $C85E: 99 FF 4E  STA $4EFF,Y           
  $C861: 99 9F 4F  STA $4F9F,Y           
  $C864: 88        DEY                   
  $C865: D0 AF     BNE L_C816            
  $C867: A0 4F     LDY #$4F               ; 'O'
  $C869: AE FC 83  LDX CURRENT_TILE_ID   
  $C86C: BD DF 84  LDA TILE_WATER_CRASH_TBL,X
  $C86F: AA        TAX                   
  $C870: BD 2D F1  LDA $F12D,X           
  $C873: 8D F7 57  STA $57F7             
L_C876:
  $C876: 99 00 54  STA $5400,Y           
  $C879: 99 50 54  STA $5450,Y           
  $C87C: 99 A0 54  STA $54A0,Y           
  $C87F: 99 F0 54  STA $54F0,Y           
  $C882: 99 40 55  STA $5540,Y           
  $C885: 99 90 55  STA $5590,Y           
  $C888: 88        DEY                   
  $C889: 10 EB     BPL L_C876            
  $C88B: A0 27     LDY #$27               ; '''
L_C88D:
  $C88D: 99 E0 55  STA $55E0,Y           
  $C890: 88        DEY                   
  $C891: 10 FA     BPL L_C88D            
  $C893: 60        RTS                   
D_C894:
  $C894:  .byte $00                                    ; |.|
L_C895:
  $C895: A9 30     LDA #$30               ; '0'
  $C897: 85 01     STA CPU_PORT          
  $C899: A9 00     LDA #$00              
  $C89B: 8D E8 DF  STA $DFE8             
  $C89E: 8D E9 DF  STA $DFE9             
  $C8A1: 8D EA DF  STA $DFEA             
  $C8A4: A5 A0     LDA $A0               
  $C8A6: 85 52     STA $52               
  $C8A8: AA        TAX                   
  $C8A9: BC 88 76  LDY ABS_SIN_TABLE,X   
  $C8AC: 84 2F     STY $2F               
  $C8AE: 18        CLC                   
  $C8AF: 8A        TXA                   
  $C8B0: 69 40     ADC #$40               ; '@'
  $C8B2: 85 35     STA $35               
  $C8B4: AA        TAX                   
  $C8B5: BC 88 76  LDY ABS_SIN_TABLE,X   
  $C8B8: 84 34     STY $34               
  $C8BA: A5 67     LDA $67               
  $C8BC: 30 39     BMI L_C8F7            
  $C8BE: A0 02     LDY #$02              
L_C8C0:
  $C8C0: B9 6E 82  LDA ENEMY_ACTIVE_FLAGS,Y
  $C8C3: 10 2F     BPL L_C8F4            
  $C8C5: 38        SEC                   
  $C8C6: B9 56 81  LDA $8156,Y           
  $C8C9: ED 59 81  SBC PLAYER_X_LO       
  $C8CC: 99 40 DF  STA $DF40,Y           
  $C8CF: B9 82 81  LDA $8182,Y           
  $C8D2: ED 85 81  SBC PLAYER_X_HI       
  $C8D5: 99 58 DF  STA $DF58,Y           
  $C8D8: 38        SEC                   
  $C8D9: B9 AE 81  LDA $81AE,Y           
  $C8DC: ED B1 81  SBC PLAYER_Y_LO       
  $C8DF: 99 70 DF  STA $DF70,Y           
  $C8E2: B9 DA 81  LDA $81DA,Y           
  $C8E5: ED DD 81  SBC PLAYER_Y_HI       
  $C8E8: 99 88 DF  STA $DF88,Y           
  $C8EB: AD E8 DF  LDA $DFE8             
  $C8EE: 19 96 E9  ORA $E996,Y           
  $C8F1: 8D E8 DF  STA $DFE8             
L_C8F4:
  $C8F4: 88        DEY                   
  $C8F5: 10 C9     BPL L_C8C0            
L_C8F7:
  $C8F7: A5 9F     LDA $9F               
  $C8F9: F0 53     BEQ L_C94E            
  $C8FB: 0A        ASL A                 
  $C8FC: 0A        ASL A                 
  $C8FD: 0A        ASL A                 
  $C8FE: 0A        ASL A                 
  $C8FF: 85 1B     STA $1B               
  $C901: A2 07     LDX #$07              
  $C903: A9 03     LDA #$03              
  $C905: 85 1C     STA $1C               
L_C907:
  $C907: 06 1B     ASL $1B               
  $C909: 90 3E     BCC L_C949            
  $C90B: A4 1C     LDY $1C               
  $C90D: B9 F0 03  LDA $03F0,Y           
  $C910: C9 02     CMP #$02              
  $C912: 90 35     BCC L_C949            
  $C914: B9 8C 01  LDA $018C,Y           
  $C917: 4A        LSR A                 
  $C918: 90 2F     BCC L_C949            
  $C91A: 38        SEC                   
  $C91B: B9 94 01  LDA $0194,Y           
  $C91E: ED 59 81  SBC PLAYER_X_LO       
  $C921: 9D 40 DF  STA $DF40,X           
  $C924: B9 98 01  LDA $0198,Y           
  $C927: ED 85 81  SBC PLAYER_X_HI       
  $C92A: 9D 58 DF  STA $DF58,X           
  $C92D: 38        SEC                   
  $C92E: B9 9C 01  LDA $019C,Y           
  $C931: ED B1 81  SBC PLAYER_Y_LO       
  $C934: 9D 70 DF  STA $DF70,X           
  $C937: B9 A0 01  LDA $01A0,Y           
  $C93A: ED DD 81  SBC PLAYER_Y_HI       
  $C93D: 9D 88 DF  STA $DF88,X           
  $C940: AD E8 DF  LDA $DFE8             
  $C943: 1D 96 E9  ORA $E996,X           
  $C946: 8D E8 DF  STA $DFE8             
L_C949:
  $C949: CA        DEX                   
  $C94A: C6 1C     DEC $1C               
  $C94C: 10 B9     BPL L_C907            
L_C94E:
  $C94E: AE 6B F0  LDX $F06B             
  $C951: CA        DEX                   
  $C952: CA        DEX                   
  $C953: CA        DEX                   
  $C954: CA        DEX                   
  $C955: 86 3D     STX $3D               
  $C957: A0 00     LDY #$00              
L_C959:
  $C959: A6 3D     LDX $3D               
  $C95B: BD 6F F0  LDA $F06F,X           
  $C95E: AA        TAX                   
  $C95F: BD 6E 82  LDA ENEMY_ACTIVE_FLAGS,X
  $C962: 85 4E     STA $4E               
  $C964: 10 74     BPL L_C9DA            
  $C966: 29 03     AND #$03              
  $C968: D0 70     BNE L_C9DA            
  $C96A: A5 4E     LDA $4E               
  $C96C: 29 1C     AND #$1C              
  $C96E: F0 07     BEQ L_C977            
  $C970: A9 40     LDA #$40               ; '@'
  $C972: 19 33 E9  ORA $E933,Y           
  $C975: D0 05     BNE L_C97C            
L_C977:
  $C977: B9 33 E9  LDA $E933,Y           
  $C97A: 29 BF     AND #$BF              
L_C97C:
  $C97C: 99 33 E9  STA $E933,Y           
  $C97F: 38        SEC                   
  $C980: BD 56 81  LDA $8156,X           
  $C983: ED 59 81  SBC PLAYER_X_LO       
  $C986: 99 48 DF  STA $DF48,Y           
  $C989: BD 82 81  LDA $8182,X           
  $C98C: ED 85 81  SBC PLAYER_X_HI       
  $C98F: 30 06     BMI L_C997            
  $C991: C9 18     CMP #$18              
  $C993: B0 45     BCS L_C9DA            
  $C995: 90 04     BCC L_C99B            
L_C997:
  $C997: C9 E8     CMP #$E8              
  $C999: 90 3F     BCC L_C9DA            
L_C99B:
  $C99B: 99 60 DF  STA $DF60,Y           
  $C99E: 38        SEC                   
  $C99F: BD AE 81  LDA $81AE,X           
  $C9A2: ED B1 81  SBC PLAYER_Y_LO       
  $C9A5: 99 78 DF  STA $DF78,Y           
  $C9A8: BD DA 81  LDA $81DA,X           
  $C9AB: ED DD 81  SBC PLAYER_Y_HI       
  $C9AE: 30 06     BMI L_C9B6            
  $C9B0: C9 18     CMP #$18              
  $C9B2: B0 26     BCS L_C9DA            
  $C9B4: 90 04     BCC L_C9BA            
L_C9B6:
  $C9B6: C9 E8     CMP #$E8              
  $C9B8: 90 20     BCC L_C9DA            
L_C9BA:
  $C9BA: 99 90 DF  STA $DF90,Y           
  $C9BD: C0 08     CPY #$08              
  $C9BF: B0 0B     BCS L_C9CC            
  $C9C1: AD E9 DF  LDA $DFE9             
  $C9C4: 19 96 E9  ORA $E996,Y           
  $C9C7: 8D E9 DF  STA $DFE9             
  $C9CA: D0 09     BNE L_C9D5            
L_C9CC:
  $C9CC: AD EA DF  LDA $DFEA             
  $C9CF: 19 8E E9  ORA $E98E,Y           
  $C9D2: 8D EA DF  STA $DFEA             
L_C9D5:
  $C9D5: C8        INY                   
  $C9D6: C0 10     CPY #$10              
  $C9D8: F0 07     BEQ L_C9E1            
L_C9DA:
  $C9DA: C6 3D     DEC $3D               
  $C9DC: 30 03     BMI L_C9E1            
  $C9DE: 4C 59 C9  JMP L_C959            
L_C9E1:
  $C9E1: A9 60     LDA #$60               ; '`'
  $C9E3: 8D F9 39  STA $39F9             
  $C9E6: 8D 0E 3A  STA $3A0E             
  $C9E9: A2 00     LDX #$00              
  $C9EB: AD E8 DF  LDA $DFE8             
  $C9EE: 85 30     STA $30               
L_C9F0:
  $C9F0: 8E 94 C8  STX D_C894            
  $C9F3: 46 30     LSR $30               
  $C9F5: B0 03     BCS L_C9FA            
  $C9F7: 4C A8 CB  JMP L_CBA8            
L_C9FA:
  $C9FA: A5 83     LDA MFD_MODE          
  $C9FC: 30 3B     BMI L_CA39            
  $C9FE: F0 1C     BEQ L_CA1C            
  $CA00: BD 40 DF  LDA $DF40,X           
  $CA03: 0A        ASL A                 
  $CA04: BD 58 DF  LDA $DF58,X           
  $CA07: 9D 40 DF  STA $DF40,X           
  $CA0A: 10 03     BPL L_CA0F            
  $CA0C: A9 FF     LDA #$FF              
  $CA0E: 2C        .byte $2C              ; BIT-skip next instruction
L_CA0F:
  $CA0F: A9 00     LDA #$00              
  $CA11: 9D 58 DF  STA $DF58,X           
  $CA14: 90 03     BCC L_CA19            
  $CA16: FE 40 DF  INC $DF40,X           
L_CA19:
  $CA19: 4C 4D CA  JMP L_CA4D            
L_CA1C:
  $CA1C: BD 40 DF  LDA $DF40,X           
  $CA1F: 85 4E     STA $4E               
  $CA21: BD 58 DF  LDA $DF58,X           
  $CA24: 20 F4 CA  JSR MATH_ASR16_BY_6   
  $CA27: BC 58 DF  LDY $DF58,X           
  $CA2A: 10 02     BPL L_CA2E            
  $CA2C: 09 FC     ORA #$FC              
L_CA2E:
  $CA2E: 9D 58 DF  STA $DF58,X           
  $CA31: A5 4E     LDA $4E               
  $CA33: 9D 40 DF  STA $DF40,X           
  $CA36: 4C 4D CA  JMP L_CA4D            
L_CA39:
  $CA39: BD 40 DF  LDA $DF40,X           
  $CA3C: 85 4E     STA $4E               
  $CA3E: BD 58 DF  LDA $DF58,X           
  $CA41: 20 F7 CA  JSR MATH_ASR16_BY_5   
  $CA44: BC 58 DF  LDY $DF58,X           
  $CA47: 10 E5     BPL L_CA2E            
  $CA49: 09 F8     ORA #$F8              
  $CA4B: D0 E1     BNE L_CA2E            
L_CA4D:
  $CA4D: A5 83     LDA MFD_MODE          
  $CA4F: 30 3B     BMI L_CA8C            
  $CA51: F0 1C     BEQ L_CA6F            
  $CA53: BD 70 DF  LDA $DF70,X           
  $CA56: 0A        ASL A                 
  $CA57: BD 88 DF  LDA $DF88,X           
  $CA5A: 9D 70 DF  STA $DF70,X           
  $CA5D: 10 03     BPL L_CA62            
  $CA5F: A9 FF     LDA #$FF              
  $CA61: 2C        .byte $2C              ; BIT-skip next instruction
L_CA62:
  $CA62: A9 00     LDA #$00              
  $CA64: 9D 88 DF  STA $DF88,X           
  $CA67: 90 03     BCC L_CA6C            
  $CA69: FE 70 DF  INC $DF70,X           
L_CA6C:
  $CA6C: 4C A0 CA  JMP L_CAA0            
L_CA6F:
  $CA6F: BD 70 DF  LDA $DF70,X           
  $CA72: 85 4E     STA $4E               
  $CA74: BD 88 DF  LDA $DF88,X           
  $CA77: 20 F4 CA  JSR MATH_ASR16_BY_6   
  $CA7A: BC 88 DF  LDY $DF88,X           
  $CA7D: 10 02     BPL L_CA81            
  $CA7F: 09 FC     ORA #$FC              
L_CA81:
  $CA81: 9D 88 DF  STA $DF88,X           
  $CA84: A5 4E     LDA $4E               
  $CA86: 9D 70 DF  STA $DF70,X           
  $CA89: 4C A0 CA  JMP L_CAA0            
L_CA8C:
  $CA8C: BD 70 DF  LDA $DF70,X           
  $CA8F: 85 4E     STA $4E               
  $CA91: BD 88 DF  LDA $DF88,X           
  $CA94: 20 F7 CA  JSR MATH_ASR16_BY_5   
  $CA97: BC 88 DF  LDY $DF88,X           
  $CA9A: 10 E5     BPL L_CA81            
  $CA9C: 09 F8     ORA #$F8              
  $CA9E: D0 E1     BNE L_CA81            
L_CAA0:
  $CAA0: BD 58 DF  LDA $DF58,X           
  $CAA3: 10 15     BPL L_CABA            
  $CAA5: C9 FF     CMP #$FF              
  $CAA7: F0 03     BEQ L_CAAC            
  $CAA9: 4C A8 CB  JMP L_CBA8            
L_CAAC:
  $CAAC: BD 40 DF  LDA $DF40,X           
  $CAAF: 49 FF     EOR #$FF              
  $CAB1: A8        TAY                   
  $CAB2: C8        INY                   
  $CAB3: 98        TYA                   
  $CAB4: A0 FF     LDY #$FF              
  $CAB6: 84 02     STY $02               
  $CAB8: D0 07     BNE L_CAC1            
L_CABA:
  $CABA: A9 00     LDA #$00              
  $CABC: 85 02     STA $02               
  $CABE: BD 40 DF  LDA $DF40,X           
L_CAC1:
  $CAC1: 85 03     STA $03               
  $CAC3: C9 19     CMP #$19              
  $CAC5: 90 03     BCC L_CACA            
  $CAC7: 4C A8 CB  JMP L_CBA8            
L_CACA:
  $CACA: BD 88 DF  LDA $DF88,X           
  $CACD: 10 15     BPL L_CAE4            
  $CACF: C9 FF     CMP #$FF              
  $CAD1: F0 03     BEQ L_CAD6            
  $CAD3: 4C A8 CB  JMP L_CBA8            
L_CAD6:
  $CAD6: BD 70 DF  LDA $DF70,X           
  $CAD9: 49 FF     EOR #$FF              
  $CADB: A8        TAY                   
  $CADC: C8        INY                   
  $CADD: 98        TYA                   
  $CADE: A0 FF     LDY #$FF              
  $CAE0: 84 04     STY $04               
  $CAE2: D0 07     BNE L_CAEB            
L_CAE4:
  $CAE4: A9 00     LDA #$00              
  $CAE6: 85 04     STA $04               
  $CAE8: BD 70 DF  LDA $DF70,X           
L_CAEB:
  $CAEB: 85 05     STA $05               
  $CAED: C9 19     CMP #$19              
  $CAEF: 90 1A     BCC L_CB0B            
  $CAF1: 4C A8 CB  JMP L_CBA8            
MATH_ASR16_BY_6:
  $CAF4: 4A        LSR A                 
  $CAF5: 66 4E     ROR $4E               
MATH_ASR16_BY_5:
  $CAF7: 4A        LSR A                 
  $CAF8: 66 4E     ROR $4E               
  $CAFA: 4A        LSR A                 
  $CAFB: 66 4E     ROR $4E               
  $CAFD: 4A        LSR A                 
  $CAFE: 66 4E     ROR $4E               
  $CB00: 4A        LSR A                 
  $CB01: 66 4E     ROR $4E               
  $CB03: 4A        LSR A                 
  $CB04: 66 4E     ROR $4E               
  $CB06: 90 02     BCC L_CB0A            
  $CB08: E6 4E     INC $4E               
L_CB0A:
  $CB0A: 60        RTS                   
L_CB0B:
  $CB0B: 85 A5     STA $A5               
  $CB0D: A4 2F     LDY $2F               
  $CB0F: A2 00     LDX #$00              
  $CB11: 20 CA 39  JSR MATH_MUL8X8_CORE  
  $CB14: 4A        LSR A                 
  $CB15: 4A        LSR A                 
  $CB16: 4A        LSR A                 
  $CB17: 85 4E     STA $4E               
  $CB19: A5 52     LDA $52               
  $CB1B: 45 04     EOR $04               
  $CB1D: 49 FF     EOR #$FF              
  $CB1F: 85 50     STA $50               
  $CB21: A5 03     LDA $03               
  $CB23: 85 A5     STA $A5               
  $CB25: A4 34     LDY $34               
  $CB27: 20 CA 39  JSR MATH_MUL8X8_CORE  
  $CB2A: 4A        LSR A                 
  $CB2B: 4A        LSR A                 
  $CB2C: 4A        LSR A                 
  $CB2D: A8        TAY                   
  $CB2E: A5 02     LDA $02               
  $CB30: 45 35     EOR $35               
  $CB32: 20 B8 AF  JSR MATH_ADD_SIGN_MAG 
  $CB35: C9 0D     CMP #$0D              
  $CB37: B0 6F     BCS L_CBA8            
  $CB39: 8D 47 CB  STA D_CB47            
  $CB3C: A8        TAY                   
  $CB3D: A5 50     LDA $50               
  $CB3F: 10 05     BPL L_CB46            
  $CB41: 88        DEY                   
  $CB42: 98        TYA                   
  $CB43: 49 FF     EOR #$FF              
  $CB45: 2C        .byte $2C              ; BIT-skip next instruction
L_CB46:
  $CB46: A9 00     LDA #$00              
  $CB48: AE 94 C8  LDX D_C894            
  $CB4B: 18        CLC                   
  $CB4C: 69 0C     ADC #$0C              
  $CB4E: 9D 40 DF  STA $DF40,X           
  $CB51: A5 03     LDA $03               
  $CB53: 85 A5     STA $A5               
  $CB55: A4 2F     LDY $2F               
  $CB57: A2 00     LDX #$00              
  $CB59: 20 CA 39  JSR MATH_MUL8X8_CORE  
  $CB5C: 4A        LSR A                 
  $CB5D: 4A        LSR A                 
  $CB5E: 4A        LSR A                 
  $CB5F: 85 4E     STA $4E               
  $CB61: A5 52     LDA $52               
  $CB63: 45 02     EOR $02               
  $CB65: 85 50     STA $50               
  $CB67: A5 05     LDA $05               
  $CB69: 85 A5     STA $A5               
  $CB6B: A4 34     LDY $34               
  $CB6D: 20 CA 39  JSR MATH_MUL8X8_CORE  
  $CB70: 4A        LSR A                 
  $CB71: 4A        LSR A                 
  $CB72: 4A        LSR A                 
  $CB73: A8        TAY                   
  $CB74: A5 04     LDA $04               
  $CB76: 45 35     EOR $35               
  $CB78: 20 B8 AF  JSR MATH_ADD_SIGN_MAG 
  $CB7B: 85 4E     STA $4E               
  $CB7D: A5 50     LDA $50               
  $CB7F: 30 09     BMI L_CB8A            
  $CB81: A5 4E     LDA $4E               
  $CB83: C9 17     CMP #$17              
  $CB85: B0 21     BCS L_CBA8            
  $CB87: 4C 95 CB  JMP L_CB95            
L_CB8A:
  $CB8A: A5 4E     LDA $4E               
  $CB8C: C9 08     CMP #$08              
  $CB8E: B0 18     BCS L_CBA8            
  $CB90: 49 FF     EOR #$FF              
  $CB92: A8        TAY                   
  $CB93: C8        INY                   
  $CB94: 98        TYA                   
L_CB95:
  $CB95: AE 94 C8  LDX D_C894            
  $CB98: 18        CLC                   
  $CB99: 69 08     ADC #$08              
  $CB9B: 9D 70 DF  STA $DF70,X           
  $CB9E: BD 2B E9  LDA $E92B,X           
  $CBA1: 09 80     ORA #$80              
  $CBA3: 9D 2B E9  STA $E92B,X           
  $CBA6: D0 0B     BNE L_CBB3            
L_CBA8:
  $CBA8: AE 94 C8  LDX D_C894            
  $CBAB: BD 2B E9  LDA $E92B,X           
  $CBAE: 29 7F     AND #$7F              
  $CBB0: 9D 2B E9  STA $E92B,X           
L_CBB3:
  $CBB3: E8        INX                   
  $CBB4: E0 08     CPX #$08              
  $CBB6: F0 0B     BEQ L_CBC3            
  $CBB8: E0 10     CPX #$10              
  $CBBA: F0 0F     BEQ L_CBCB            
  $CBBC: E0 18     CPX #$18              
  $CBBE: F0 11     BEQ L_CBD1            
  $CBC0: 4C F0 C9  JMP L_C9F0            
L_CBC3:
  $CBC3: AD E9 DF  LDA $DFE9             
L_CBC6:
  $CBC6: 85 30     STA $30               
  $CBC8: 4C F0 C9  JMP L_C9F0            
L_CBCB:
  $CBCB: AD EA DF  LDA $DFEA             
  $CBCE: 4C C6 CB  JMP L_CBC6            
L_CBD1:
  $CBD1: A0 00     LDY #$00              
  $CBD3: A6 84     LDX $84               
  $CBD5: CA        DEX                   
  $CBD6: 30 12     BMI L_CBEA            
L_CBD8:
  $CBD8: BD A0 DF  LDA $DFA0,X           
  $CBDB: 85 6F     STA $6F               
  $CBDD: BD B8 DF  LDA $DFB8,X           
  $CBE0: 85 70     STA $70               
  $CBE2: BD D0 DF  LDA $DFD0,X           
  $CBE5: 91 6F     STA ($6F),Y           
  $CBE7: CA        DEX                   
  $CBE8: 10 EE     BPL L_CBD8            
L_CBEA:
  $CBEA: AD 33 88  LDA D_8833            
  $CBED: 29 F8     AND #$F8              
  $CBEF: 8D 33 88  STA D_8833            
  $CBF2: 84 84     STY $84               
  $CBF4: A2 17     LDX #$17              
L_CBF6:
  $CBF6: BD 2B E9  LDA $E92B,X           
  $CBF9: 10 5D     BPL L_CC58            
  $CBFB: 29 40     AND #$40               ; '@'
  $CBFD: F0 05     BEQ L_CC04            
  $CBFF: A5 DA     LDA FRAME_COUNTER     
  $CC01: 4A        LSR A                 
  $CC02: B0 54     BCS L_CC58            
L_CC04:
  $CC04: BC 40 DF  LDY $DF40,X           
  $CC07: 18        CLC                   
  $CC08: B9 98 57  LDA $5798,Y           
  $CC0B: BC 70 DF  LDY $DF70,X           
  $CC0E: 79 B1 57  ADC $57B1,Y           
  $CC11: 85 6F     STA $6F               
  $CC13: B9 D1 57  LDA $57D1,Y           
  $CC16: 69 00     ADC #$00              
  $CC18: 85 70     STA $70               
  $CC1A: BD 40 DF  LDA $DF40,X           
  $CC1D: 29 03     AND #$03              
  $CC1F: 85 4E     STA $4E               
  $CC21: BD 2B E9  LDA $E92B,X           
  $CC24: 29 0C     AND #$0C              
  $CC26: F0 44     BEQ L_CC6C            
  $CC28: 18        CLC                   
  $CC29: 65 4E     ADC $4E               
  $CC2B: 85 50     STA $50               
  $CC2D: 8E 94 C8  STX D_C894            
  $CC30: A0 00     LDY #$00              
  $CC32: B1 6F     LDA ($6F),Y           
  $CC34: A4 84     LDY $84               
  $CC36: 99 D0 DF  STA $DFD0,Y           
  $CC39: A5 6F     LDA $6F               
  $CC3B: 99 A0 DF  STA $DFA0,Y           
  $CC3E: A5 70     LDA $70               
  $CC40: 99 B8 DF  STA $DFB8,Y           
  $CC43: E6 84     INC $84               
  $CC45: A6 4E     LDX $4E               
  $CC47: A0 00     LDY #$00              
  $CC49: B1 6F     LDA ($6F),Y           
  $CC4B: 3D 57 E9  AND $E957,X           
  $CC4E: A6 50     LDX $50               
  $CC50: 1D 47 E9  ORA $E947,X           
  $CC53: 91 6F     STA ($6F),Y           
  $CC55: AE 94 C8  LDX D_C894            
L_CC58:
  $CC58: CA        DEX                   
  $CC59: 10 9B     BPL L_CBF6            
  $CC5B: A9 46     LDA #$46               ; 'F'
  $CC5D: 8D F9 39  STA $39F9             
  $CC60: A9 85     LDA #$85              
  $CC62: 8D 0E 3A  STA $3A0E             
  $CC65: A9 35     LDA #$35               ; '5'
  $CC67: 85 01     STA CPU_PORT          
  $CC69: 4C 11 A6  JMP L_A611            
L_CC6C:
  $CC6C: 86 50     STX $50               
  $CC6E: 38        SEC                   
  $CC6F: BD 5E 82  LDA $825E,X           
  $CC72: ED 61 82  SBC PLAYER_HDG_LO     
  $CC75: 85 4E     STA $4E               
  $CC77: BD 62 82  LDA $8262,X           
  $CC7A: ED 65 82  SBC PLAYER_HDG_HI     
  $CC7D: 4A        LSR A                 
  $CC7E: 66 4E     ROR $4E               
  $CC80: 4A        LSR A                 
  $CC81: 66 4E     ROR $4E               
  $CC83: A5 4E     LDA $4E               
  $CC85: 18        CLC                   
  $CC86: 69 10     ADC #$10              
  $CC88: 29 E0     AND #$E0              
  $CC8A: 0A        ASL A                 
  $CC8B: 2A        ROL A                 
  $CC8C: 2A        ROL A                 
  $CC8D: 2A        ROL A                 
  $CC8E: AA        TAX                   
  $CC8F: A4 50     LDY $50               
  $CC91: B9 3D F2  LDA $F23D,Y           
  $CC94: 85 6F     STA $6F               
  $CC96: B9 40 F2  LDA $F240,Y           
  $CC99: 85 70     STA $70               
  $CC9B: A0 00     LDY #$00              
  $CC9D: BD F8 06  LDA $06F8,X           
  $CCA0: 91 6F     STA ($6F),Y           
  $CCA2: C8        INY                   
  $CCA3: C8        INY                   
  $CCA4: C8        INY                   
  $CCA5: BD EF 07  LDA $07EF,X           
  $CCA8: 91 6F     STA ($6F),Y           
  $CCAA: C8        INY                   
  $CCAB: C8        INY                   
  $CCAC: C8        INY                   
  $CCAD: BD F7 07  LDA $07F7,X           
  $CCB0: 91 6F     STA ($6F),Y           
  $CCB2: A6 50     LDX $50               
  $CCB4: BC 1A 8D  LDY D_8D1A,X          
  $CCB7: BD 06 82  LDA $8206,X           
  $CCBA: CD 09 82  CMP PLAYER_Z_LO       
  $CCBD: BD 32 82  LDA $8232,X           
  $CCC0: ED 35 82  SBC PLAYER_Z_HI       
  $CCC3: 90 03     BCC L_CCC8            
  $CCC5: A9 03     LDA #$03              
  $CCC7: 2C        .byte $2C              ; BIT-skip next instruction
L_CCC8:
  $CCC8: A9 05     LDA #$05              
  $CCCA: 99 87 88  STA $8887,Y           
  $CCCD: BD 40 DF  LDA $DF40,X           
  $CCD0: 0A        ASL A                 
  $CCD1: 18        CLC                   
  $CCD2: 69 9E     ADC #$9E              
  $CCD4: 99 37 88  STA $8837,Y           
  $CCD7: 38        SEC                   
  $CCD8: A9 C1     LDA #$C1              
  $CCDA: FD 70 DF  SBC $DF70,X           
  $CCDD: 99 5F 88  STA $885F,Y           
  $CCE0: BD 96 E9  LDA $E996,X           
  $CCE3: 0D 33 88  ORA D_8833            
  $CCE6: 8D 33 88  STA D_8833            
  $CCE9: 4C 58 CC  JMP L_CC58            
D_CCEC:
  $CCEC:  .byte $0C, $0C, $0C, $0C, $0C                ; |.....|
D_CCF1:
  $CCF1:  .byte $30, $CC, $CC, $CC, $30                ; |0...0|
D_CCF6:
  $CCF6:  .byte $03, $03, $00, $03, $03                ; |.....|
D_CCFB:
  $CCFB:  .byte $F3, $33, $33, $C0, $F3                ; |.33..|
D_CD00:
  $CD00:  .byte $F0, $00, $F0, $30, $F0                ; |...0.|
D_CD05:
  $CD05:  .byte $CF, $CC, $C0, $CF, $CF                ; |.....|
D_CD0A:
  $CD0A:  .byte $C0, $C0, $C0, $00, $C0                ; |.....|
UPDATE_MFD_DISPLAY:
  $CD0F: A9 30     LDA #$30               ; '0'
  $CD11: 85 01     STA CPU_PORT          
  $CD13: A0 04     LDY #$04              
  $CD15: A5 83     LDA MFD_MODE          
  $CD17: 30 32     BMI L_CD4B            
  $CD19: F0 18     BEQ L_CD33            
L_CD1B:
  $CD1B: B9 EC CC  LDA D_CCEC,Y          
  $CD1E: 99 C9 D0  STA $D0C9,Y           
  $CD21: B9 F1 CC  LDA D_CCF1,Y          
  $CD24: 99 D1 D0  STA $D0D1,Y           
  $CD27: B9 F1 CC  LDA D_CCF1,Y          
  $CD2A: 99 D9 D0  STA $D0D9,Y           
  $CD2D: 88        DEY                   
  $CD2E: 10 EB     BPL L_CD1B            
  $CD30: 4C 5F CD  JMP L_CD5F            
L_CD33:
  $CD33: B9 F6 CC  LDA D_CCF6,Y          
  $CD36: 99 C9 D0  STA $D0C9,Y           
  $CD39: B9 FB CC  LDA D_CCFB,Y          
  $CD3C: 99 D1 D0  STA $D0D1,Y           
  $CD3F: B9 00 CD  LDA D_CD00,Y          
  $CD42: 99 D9 D0  STA $D0D9,Y           
  $CD45: 88        DEY                   
  $CD46: 10 EB     BPL L_CD33            
  $CD48: 4C 5F CD  JMP L_CD5F            
L_CD4B:
  $CD4B: A9 00     LDA #$00              
  $CD4D: 99 C9 D0  STA $D0C9,Y           
  $CD50: B9 05 CD  LDA D_CD05,Y          
  $CD53: 99 D1 D0  STA $D0D1,Y           
  $CD56: B9 0A CD  LDA D_CD0A,Y          
  $CD59: 99 D9 D0  STA $D0D9,Y           
  $CD5C: 88        DEY                   
  $CD5D: 10 EC     BPL L_CD4B            
L_CD5F:
  $CD5F: A9 35     LDA #$35               ; '5'
  $CD61: 85 01     STA CPU_PORT          
  $CD63: 60        RTS                   
COMPUTE_MISSILE_LEAD_ANGLES:
  $CD64: A2 02     LDX #$02              
  $CD66: 38        SEC                   
  $CD67: BD 81 7B  LDA $7B81,X           
  $CD6A: ED 61 82  SBC PLAYER_HDG_LO     
  $CD6D: 85 4E     STA $4E               
  $CD6F: 38        SEC                   
  $CD70: AD 69 82  LDA PLAYER_PITCH      
  $CD73: FD 84 7B  SBC $7B84,X           
  $CD76: 0A        ASL A                 
  $CD77: 0A        ASL A                 
  $CD78: 85 50     STA $50               
  $CD7A: 38        SEC                   
  $CD7B: A9 00     LDA #$00              
  $CD7D: ED 6D 82  SBC PLAYER_ROLL       
  $CD80: 85 A8     STA $A8               
  $CD82: 8D 9A CD  STA D_CD9A            
  $CD85: A5 4E     LDA $4E               
  $CD87: 85 A9     STA $A9               
  $CD89: 30 03     BMI L_CD8E            
  $CD8B: A9 00     LDA #$00              
  $CD8D: 2C        .byte $2C              ; BIT-skip next instruction
L_CD8E:
  $CD8E: A9 FF     LDA #$FF              
  $CD90: 85 AA     STA $AA               
  $CD92: 20 C2 38  JSR MATH_COS_MUL16    
  $CD95: A5 A6     LDA $A6               
  $CD97: 85 AC     STA $AC               
  $CD99: A9 00     LDA #$00              
  $CD9B: 85 A8     STA $A8               
  $CD9D: A5 50     LDA $50               
  $CD9F: 85 A9     STA $A9               
  $CDA1: 30 03     BMI L_CDA6            
  $CDA3: A9 00     LDA #$00              
  $CDA5: 2C        .byte $2C              ; BIT-skip next instruction
L_CDA6:
  $CDA6: A9 FF     LDA #$FF              
  $CDA8: 85 AA     STA $AA               
  $CDAA: 20 CB 38  JSR MATH_SIN_MUL16    
  $CDAD: 38        SEC                   
  $CDAE: A5 AC     LDA $AC               
  $CDB0: E5 A6     SBC $A6               
  $CDB2: 18        CLC                   
  $CDB3: 69 50     ADC #$50               ; 'P'
  $CDB5: 85 07     STA $07               
  $CDB7: 8D 37 7A  STA $7A37             
  $CDBA: A5 4E     LDA $4E               
  $CDBC: 85 A9     STA $A9               
  $CDBE: 30 03     BMI L_CDC3            
  $CDC0: A9 00     LDA #$00              
  $CDC2: 2C        .byte $2C              ; BIT-skip next instruction
L_CDC3:
  $CDC3: A9 FF     LDA #$FF              
  $CDC5: 85 AA     STA $AA               
  $CDC7: 20 CB 38  JSR MATH_SIN_MUL16    
  $CDCA: A5 A6     LDA $A6               
  $CDCC: 85 AC     STA $AC               
  $CDCE: A5 50     LDA $50               
  $CDD0: 85 A9     STA $A9               
  $CDD2: 30 03     BMI L_CDD7            
  $CDD4: A9 00     LDA #$00              
  $CDD6: 2C        .byte $2C              ; BIT-skip next instruction
L_CDD7:
  $CDD7: A9 FF     LDA #$FF              
  $CDD9: 85 AA     STA $AA               
  $CDDB: 20 C2 38  JSR MATH_COS_MUL16    
  $CDDE: 18        CLC                   
  $CDDF: A5 AC     LDA $AC               
  $CDE1: 65 A6     ADC $A6               
  $CDE3: 18        CLC                   
  $CDE4: 69 34     ADC #$34               ; '4'
  $CDE6: 85 09     STA $09               
  $CDE8: 8D 38 7A  STA $7A38             
  $CDEB: C9 60     CMP #$60               ; '`'
  $CDED: B0 45     BCS L_CE34            
  $CDEF: A5 07     LDA $07               
  $CDF1: A0 00     LDY #$00              
  $CDF3: 0A        ASL A                 
  $CDF4: 90 01     BCC L_CDF7            
  $CDF6: C8        INY                   
L_CDF7:
  $CDF7: 18        CLC                   
  $CDF8: 69 0C     ADC #$0C              
  $CDFA: 8D EC 8C  STA D_8CEC            
  $CDFD: 8D 39 7A  STA $7A39             
  $CE00: 90 01     BCC L_CE03            
  $CE02: C8        INY                   
L_CE03:
  $CE03: C0 00     CPY #$00              
  $CE05: 8C 3A 7A  STY $7A3A             
  $CE08: F0 07     BEQ L_CE11            
  $CE0A: AD E4 8C  LDA D_8CE4            
  $CE0D: 09 04     ORA #$04              
  $CE0F: D0 05     BNE L_CE16            
L_CE11:
  $CE11: AD E4 8C  LDA D_8CE4            
  $CE14: 29 FB     AND #$FB              
L_CE16:
  $CE16: 8D E4 8C  STA D_8CE4            
  $CE19: 18        CLC                   
  $CE1A: A5 09     LDA $09               
  $CE1C: 69 25     ADC #$25               ; '%'
  $CE1E: 8D F4 8C  STA D_8CF4            
  $CE21: 8D 3B 7A  STA $7A3B             
  $CE24: A9 01     LDA #$01              
  $CE26: 8D FC 8C  STA D_8CFC            
  $CE29: A5 99     LDA $99               
  $CE2B: 09 04     ORA #$04              
  $CE2D: 85 99     STA $99               
  $CE2F: A9 03     LDA #$03              
L_CE31:
  $CE31: 85 80     STA $80               
  $CE33: 60        RTS                   
L_CE34:
  $CE34: A5 99     LDA $99               
  $CE36: 29 FB     AND #$FB              
  $CE38: 85 99     STA $99               
  $CE3A: A9 FF     LDA #$FF              
  $CE3C: D0 F3     BNE L_CE31            
UPDATE_INFLIGHT_WEAPONS:
  $CE3E: A0 00     LDY #$00              
  $CE40: A2 02     LDX #$02              
L_CE42:
  $CE42: BD 34 7A  LDA $7A34,X           
  $CE45: 30 06     BMI L_CE4D            
  $CE47: D0 01     BNE L_CE4A            
  $CE49: 88        DEY                   
L_CE4A:
  $CE4A: DE 34 7A  DEC $7A34,X           
L_CE4D:
  $CE4D: CA        DEX                   
  $CE4E: 10 F2     BPL L_CE42            
  $CE50: C0 00     CPY #$00              
  $CE52: 30 01     BMI L_CE55            
  $CE54: 60        RTS                   
L_CE55:
  $CE55: A9 6C     LDA #$6C               ; 'l'
  $CE57: 20 61 CF  JSR SET_RETICLE_X_LO  
  $CE5A: A9 EB     LDA #$EB              
  $CE5C: 20 68 CF  JSR SET_RETICLE_X_HI  
  $CE5F: A9 74     LDA #$74               ; 't'
  $CE61: 20 6F CF  JSR SET_RETICLE_Y_LO  
  $CE64: A9 EB     LDA #$EB              
  $CE66: 20 76 CF  JSR SET_RETICLE_Y_HI  
  $CE69: A2 02     LDX #$02              
L_CE6B:
  $CE6B: BC 62 EB  LDY $EB62,X           
  $CE6E: 30 0A     BMI L_CE7A            
  $CE70: B9 6E 82  LDA ENEMY_ACTIVE_FLAGS,Y
  $CE73: 10 05     BPL L_CE7A            
  $CE75: 20 E1 CE  JSR CHECK_WEAPON_IN_RETICLE
  $CE78: B0 2B     BCS L_CEA5            
L_CE7A:
  $CE7A: CA        DEX                   
  $CE7B: 10 EE     BPL L_CE6B            
  $CE7D: 18        CLC                   
  $CE7E: A5 C8     LDA $C8               
  $CE80: 30 3A     BMI L_CEBC            
  $CE82: 69 04     ADC #$04              
  $CE84: AA        TAX                   
  $CE85: A9 40     LDA #$40               ; '@'
  $CE87: 20 61 CF  JSR SET_RETICLE_X_LO  
  $CE8A: A9 0E     LDA #$0E              
  $CE8C: 20 68 CF  JSR SET_RETICLE_X_HI  
  $CE8F: A9 68     LDA #$68               ; 'h'
  $CE91: 20 6F CF  JSR SET_RETICLE_Y_LO  
  $CE94: A9 0E     LDA #$0E              
  $CE96: 20 76 CF  JSR SET_RETICLE_Y_HI  
L_CE99:
  $CE99: 20 E1 CE  JSR CHECK_WEAPON_IN_RETICLE
  $CE9C: B0 07     BCS L_CEA5            
  $CE9E: CA        DEX                   
  $CE9F: E0 03     CPX #$03              
  $CEA1: B0 F6     BCS L_CE99            
  $CEA3: 90 17     BCC L_CEBC            
L_CEA5:
  $CEA5: E0 03     CPX #$03              
  $CEA7: 90 09     BCC L_CEB2            
  $CEA9: BD B8 0E  LDA $0EB8,X           
  $CEAC: 18        CLC                   
  $CEAD: 69 04     ADC #$04              
  $CEAF: 4C B3 CE  JMP L_CEB3            
L_CEB2:
  $CEB2: 98        TYA                   
L_CEB3:
  $CEB3: AA        TAX                   
  $CEB4: DE E8 82  DEC TARGET_SCORE_LINK,X
  $CEB7: F0 16     BEQ L_CECF            
L_CEB9:
  $CEB9: A9 07     LDA #$07              
  $CEBB: 2C        .byte $2C              ; BIT-skip next instruction
L_CEBC:
  $CEBC: A9 00     LDA #$00              
  $CEBE: 8D 03 8B  STA D_8B03            
  $CEC1: A5 82     LDA $82               
  $CEC3: C9 FF     CMP #$FF              
  $CEC5: D0 03     BNE L_CECA            
  $CEC7: A9 F0     LDA #$F0              
  $CEC9: 2C        .byte $2C              ; BIT-skip next instruction
L_CECA:
  $CECA: A9 28     LDA #$28               ; '('
  $CECC: 85 82     STA $82               
  $CECE: 60        RTS                   
L_CECF:
  $CECF: 86 A3     STX $A3               
  $CED1: A9 1B     LDA #$1B              
  $CED3: 85 7B     STA $7B               
  $CED5: A9 F0     LDA #$F0              
  $CED7: 85 A2     STA $A2               
  $CED9: A9 00     LDA #$00              
  $CEDB: 8D 12 F2  STA $F212             
  $CEDE: 4C B9 CE  JMP L_CEB9            
CHECK_WEAPON_IN_RETICLE:
  $CEE1: E0 03     CPX #$03              
  $CEE3: B0 13     BCS L_CEF8            
  $CEE5: BD 7C EB  LDA $EB7C,X           
  $CEE8: F0 75     BEQ L_CF5F            
  $CEEA: B9 1F C5  LDA D_C51F,Y          
  $CEED: D0 70     BNE L_CF5F            
  $CEEF: B9 1C C5  LDA D_C51C,Y          
L_CEF2:
  $CEF2: C9 C1     CMP #$C1              
  $CEF4: B0 69     BCS L_CF5F            
  $CEF6: 90 0B     BCC L_CF03            
L_CEF8:
  $CEF8: BD A4 0E  LDA $0EA4,X           
  $CEFB: D0 62     BNE L_CF5F            
  $CEFD: BD 90 0E  LDA $0E90,X           
  $CF00: 4C F2 CE  JMP L_CEF2            
L_CF03:
  $CF03: 4A        LSR A                 
  $CF04: 4A        LSR A                 
  $CF05: 4A        LSR A                 
  $CF06: 4A        LSR A                 
  $CF07: 85 4E     STA $4E               
  $CF09: 38        SEC                   
  $CF0A: A9 0C     LDA #$0C              
  $CF0C: E5 4E     SBC $4E               
  $CF0E: 85 4E     STA $4E               
  $CF10: 4A        LSR A                 
  $CF11: 85 50     STA $50               
  $CF13: 18        CLC                   
  $CF14: AD 7A F1  LDA $F17A             
  $CF17: 65 4E     ADC $4E               
  $CF19: 8D 2E CF  STA D_CF2E            
  $CF1C: 8D 39 CF  STA D_CF39            
  $CF1F: 69 04     ADC #$04              
  $CF21: 65 50     ADC $50               
  $CF23: 8D 48 CF  STA D_CF48            
  $CF26: 8D 53 CF  STA D_CF53            
  $CF29: 18        CLC                   
  $CF2A: AD 37 7A  LDA $7A37             
  $CF2D: 69 00     ADC #$00              
  $CF2F: DD 6C EB  CMP $EB6C,X           
  $CF32: 90 2B     BCC L_CF5F            
  $CF34: 38        SEC                   
  $CF35: AD 37 7A  LDA $7A37             
  $CF38: E9 00     SBC #$00              
  $CF3A: 10 02     BPL L_CF3E            
  $CF3C: A9 00     LDA #$00              
L_CF3E:
  $CF3E: DD 6C EB  CMP $EB6C,X           
  $CF41: B0 1C     BCS L_CF5F            
  $CF43: 18        CLC                   
  $CF44: AD 38 7A  LDA $7A38             
  $CF47: 69 00     ADC #$00              
  $CF49: DD 74 EB  CMP $EB74,X           
  $CF4C: 90 11     BCC L_CF5F            
  $CF4E: 38        SEC                   
  $CF4F: AD 38 7A  LDA $7A38             
  $CF52: E9 00     SBC #$00              
  $CF54: 10 02     BPL L_CF58            
  $CF56: A9 00     LDA #$00              
L_CF58:
  $CF58: DD 74 EB  CMP $EB74,X           
  $CF5B: B0 02     BCS L_CF5F            
  $CF5D: 38        SEC                   
  $CF5E: 60        RTS                   
L_CF5F:
  $CF5F: 18        CLC                   
  $CF60: 60        RTS                   
SET_RETICLE_X_LO:
  $CF61: 8D 30 CF  STA D_CF30            
  $CF64: 8D 3F CF  STA D_CF3F            
  $CF67: 60        RTS                   
SET_RETICLE_X_HI:
  $CF68: 8D 31 CF  STA D_CF31            
  $CF6B: 8D 40 CF  STA D_CF40            
  $CF6E: 60        RTS                   
SET_RETICLE_Y_LO:
  $CF6F: 8D 59 CF  STA D_CF59            
  $CF72: 8D 4A CF  STA D_CF4A            
  $CF75: 60        RTS                   
SET_RETICLE_Y_HI:
  $CF76: 8D 5A CF  STA D_CF5A            
  $CF79: 8D 4B CF  STA D_CF4B            
  $CF7C: 60        RTS                   
