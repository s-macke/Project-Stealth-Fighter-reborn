; Module: end (Post-flight transition loader -> ng)
; File:   data/extract/end (610 bytes, PRG header=$8000)
; Base:   $7000-$7260 (608 bytes)
; Symbols: disasm/symbols/side2.json
; Mode:   flow-based recursive descent (group: end)
; Stats:  226 instructions, 503 B code (82.7%), 105 B data/unreached

END_LOADER_MAIN:
  $7000: 78        SEI                   
  $7001: A9 7F     LDA #$7F              
  $7003: 8D 0D DD  STA CIA2_ICR          
  $7006: AD 0D DD  LDA CIA2_ICR          
  $7009: A9 00     LDA #$00              
  $700B: 8D 1A D0  STA VIC_IMR           
  $700E: 58        CLI                   
  $700F: A9 80     LDA #$80              
  $7011: 8D 18 D4  STA SID_MODVOL        
  $7014: A9 FF     LDA #$FF              
  $7016: 8D 0E D4  STA SID_V3_FREQLO     
  $7019: A9 FF     LDA #$FF              
  $701B: 8D 0F D4  STA SID_V3_FREQHI     
  $701E: A9 80     LDA #$80              
  $7020: 8D 12 D4  STA SID_V3_CTRL       
  $7023: A9 0B     LDA #$0B              
  $7025: 8D 11 D0  STA VIC_CTRL1         
  $7028: A9 08     LDA #$08              
  $702A: 20 D2 FF  JSR KERNAL_CHROUT     
  $702D: A9 36     LDA #$36               ; '6'
  $702F: 85 01     STA CPU_PORT          
  $7031: A9 00     LDA #$00              
  $7033: 20 90 FF  JSR KERNAL_SETMSG     
  $7036: 20 84 FF  JSR KERNAL_IOINIT     
  $7039: AD 30 03  LDA LOAD_VEC_LO       
  $703C: 85 52     STA $52               
  $703E: AD 31 03  LDA LOAD_VEC_HI       
  $7041: 85 53     STA $53               
  $7043: A9 FF     LDA #$FF              
  $7045: 8D 04 DD  STA CIA2_TALO         
  $7048: 8D 05 DD  STA CIA2_TAHI         
  $704B: A9 01     LDA #$01              
  $704D: 8D 0E DD  STA CIA2_CRA          
  $7050: A9 00     LDA #$00              
  $7052: A2 08     LDX #$08              
  $7054: A8        TAY                   
  $7055: 20 BA FF  JSR KERNAL_SETLFS     
  $7058: A9 02     LDA #$02              
  $705A: A2 F3     LDX #$F3              
  $705C: A0 71     LDY #$71               ; 'q'
  $705E: 20 BD FF  JSR KERNAL_SETNAM     
  $7061: A9 00     LDA #$00              
  $7063: A2 00     LDX #$00              
  $7065: A0 04     LDY #$04              
  $7067: 20 D5 FF  JSR KERNAL_LOAD       
  $706A: 20 03 04  JSR $0403             
  $706D: A9 00     LDA #$00              
  $706F: A2 08     LDX #$08              
  $7071: A8        TAY                   
  $7072: 20 BA FF  JSR KERNAL_SETLFS     
  $7075: A9 02     LDA #$02              
  $7077: A2 F5     LDX #$F5              
  $7079: A0 71     LDY #$71               ; 'q'
  $707B: 20 BD FF  JSR KERNAL_SETNAM     
  $707E: A9 00     LDA #$00              
  $7080: A2 00     LDX #$00              
  $7082: A0 0C     LDY #$0C              
  $7084: 20 D5 FF  JSR KERNAL_LOAD       
  $7087: 20 00 04  JSR $0400             
  $708A: A5 52     LDA $52               
  $708C: 8D 30 03  STA LOAD_VEC_LO       
  $708F: A5 53     LDA $53               
  $7091: 8D 31 03  STA LOAD_VEC_HI       
  $7094: A0 0C     LDY #$0C              
L_7096:
  $7096: 20 CB 71  JSR L_71CB            
  $7099: 88        DEY                   
  $709A: D0 FA     BNE L_7096            
  $709C: A9 0F     LDA #$0F              
  $709E: 8D 19 D0  STA VIC_IRR           
  $70A1: A9 03     LDA #$03              
  $70A3: 8D 00 DD  STA CIA2_PRA          
  $70A6: A9 27     LDA #$27               ; '''
  $70A8: 8D 18 D0  STA VIC_MEMPTR        
  $70AB: A9 00     LDA #$00              
  $70AD: 8D 15 D0  STA VIC_SPENA         
  $70B0: 8D 20 D0  STA VIC_BORDER        
  $70B3: 8D 21 D0  STA VIC_BG0           
  $70B6: A2 00     LDX #$00              
  $70B8: A9 20     LDA #$20               ; ' '
L_70BA:
  $70BA: 9D 00 08  STA $0800,X           
  $70BD: 9D 00 09  STA S_LOADER_MAIN,X   
  $70C0: 9D 00 0A  STA $0A00,X           
  $70C3: 9D 00 0B  STA $0B00,X           
  $70C6: CA        DEX                   
  $70C7: D0 F1     BNE L_70BA            
  $70C9: A0 82     LDY #$82              
  $70CB: A9 01     LDA #$01              
L_70CD:
  $70CD: C0 00     CPY #$00              
  $70CF: F0 10     BEQ L_70E1            
  $70D1: 88        DEY                   
  $70D2: 99 00 D8  STA $D800,Y           
  $70D5: 99 82 D8  STA $D882,Y           
  $70D8: 99 04 D9  STA $D904,Y           
  $70DB: 99 86 D9  STA $D986,Y           
  $70DE: 4C CD 70  JMP L_70CD            
L_70E1:
  $70E1: 78        SEI                   
  $70E2: A9 34     LDA #$34               ; '4'
  $70E4: 85 01     STA CPU_PORT          
  $70E6: AE AA F0  LDX $F0AA             
  $70E9: A9 36     LDA #$36               ; '6'
  $70EB: 85 01     STA CPU_PORT          
  $70ED: 58        CLI                   
  $70EE: A9 4E     LDA #$4E               ; 'N'
  $70F0: 85 B2     STA $B2               
  $70F2: A9 09     LDA #$09              
  $70F4: 85 B3     STA $B3               
  $70F6: A9 FB     LDA #$FB              
  $70F8: 85 AA     STA $AA               
  $70FA: A9 71     LDA #$71               ; 'q'
  $70FC: 85 AB     STA $AB               
  $70FE: A0 0C     LDY #$0C              
L_7100:
  $7100: B1 AA     LDA ($AA),Y           
  $7102: 30 03     BMI L_7107            
  $7104: 29 3F     AND #$3F               ; '?'
  $7106: 2C        .byte $2C              ; BIT-skip next instruction
L_7107:
  $7107: 29 7F     AND #$7F              
  $7109: 91 B2     STA ($B2),Y           
  $710B: 88        DEY                   
  $710C: 10 F2     BPL L_7100            
  $710E: A9 91     LDA #$91              
  $7110: 85 B2     STA $B2               
  $7112: A9 09     LDA #$09              
  $7114: 85 B3     STA $B3               
  $7116: E0 00     CPX #$00              
  $7118: D0 0D     BNE L_7127            
  $711A: A9 08     LDA #$08              
  $711C: 85 AA     STA $AA               
  $711E: A9 72     LDA #$72               ; 'r'
  $7120: 85 AB     STA $AB               
  $7122: A0 26     LDY #$26               ; '&'
  $7124: 4C 37 71  JMP L_7137            
L_7127:
  $7127: 8E 5E 72  STX D_725E            
  $712A: 8E F8 71  STX D_71F8            
  $712D: A9 42     LDA #$42               ; 'B'
  $712F: 85 AA     STA $AA               
  $7131: A9 72     LDA #$72               ; 'r'
  $7133: 85 AB     STA $AB               
  $7135: A0 1D     LDY #$1D              
L_7137:
  $7137: B1 AA     LDA ($AA),Y           
  $7139: 30 03     BMI L_713E            
  $713B: 29 3F     AND #$3F               ; '?'
  $713D: 2C        .byte $2C              ; BIT-skip next instruction
L_713E:
  $713E: 29 7F     AND #$7F              
  $7140: 91 B2     STA ($B2),Y           
  $7142: 88        DEY                   
  $7143: 10 F2     BPL L_7137            
  $7145: A9 EB     LDA #$EB              
  $7147: 85 B2     STA $B2               
  $7149: A9 09     LDA #$09              
  $714B: 85 B3     STA $B3               
  $714D: A9 2F     LDA #$2F               ; '/'
  $714F: 85 AA     STA $AA               
  $7151: A9 72     LDA #$72               ; 'r'
  $7153: 85 AB     STA $AB               
  $7155: A0 12     LDY #$12              
L_7157:
  $7157: B1 AA     LDA ($AA),Y           
  $7159: 30 03     BMI L_715E            
  $715B: 29 3F     AND #$3F               ; '?'
  $715D: 2C        .byte $2C              ; BIT-skip next instruction
L_715E:
  $715E: 29 7F     AND #$7F              
  $7160: 91 B2     STA ($B2),Y           
  $7162: 88        DEY                   
  $7163: 10 F2     BPL L_7157            
L_7165:
  $7165: A9 1B     LDA #$1B              
  $7167: 8D 11 D0  STA VIC_CTRL1         
  $716A: AD 00 DC  LDA CIA1_PRA          
  $716D: 29 10     AND #$10              
  $716F: D0 F4     BNE L_7165            
  $7171: A9 0B     LDA #$0B              
  $7173: 8D 11 D0  STA VIC_CTRL1         
  $7176: A9 0F     LDA #$0F              
  $7178: A2 08     LDX #$08              
  $717A: A8        TAY                   
  $717B: 20 BA FF  JSR KERNAL_SETLFS     
  $717E: A9 02     LDA #$02              
  $7180: A0 71     LDY #$71               ; 'q'
  $7182: A2 F1     LDX #$F1              
  $7184: 20 BD FF  JSR KERNAL_SETNAM     
  $7187: 20 C0 FF  JSR KERNAL_OPEN       
  $718A: A9 0F     LDA #$0F              
  $718C: 20 C3 FF  JSR KERNAL_CLOSE      
  $718F: A9 00     LDA #$00              
  $7191: A2 08     LDX #$08              
  $7193: A8        TAY                   
  $7194: 20 BA FF  JSR KERNAL_SETLFS     
  $7197: A9 02     LDA #$02              
  $7199: A2 F7     LDX #$F7              
  $719B: A0 71     LDY #$71               ; 'q'
  $719D: 20 BD FF  JSR KERNAL_SETNAM     
  $71A0: A9 00     LDA #$00              
  $71A2: A2 00     LDX #$00              
  $71A4: A0 C0     LDY #$C0              
  $71A6: 20 D5 FF  JSR KERNAL_LOAD       
  $71A9: B0 BA     BCS L_7165            
  $71AB: 20 03 04  JSR $0403             
  $71AE: A9 00     LDA #$00              
  $71B0: A2 08     LDX #$08              
  $71B2: A8        TAY                   
  $71B3: 20 BA FF  JSR KERNAL_SETLFS     
  $71B6: A9 02     LDA #$02              
  $71B8: A2 F9     LDX #$F9              
  $71BA: A0 71     LDY #$71               ; 'q'
  $71BC: 20 BD FF  JSR KERNAL_SETNAM     
  $71BF: A9 00     LDA #$00              
  $71C1: A2 00     LDX #$00              
  $71C3: A0 A0     LDY #$A0              
  $71C5: 20 D5 FF  JSR KERNAL_LOAD       
  $71C8: 4C 00 A0  JMP $A000             
L_71CB:
  $71CB: A2 0A     LDX #$0A              
L_71CD:
  $71CD: 20 D4 71  JSR L_71D4            
  $71D0: CA        DEX                   
  $71D1: D0 FA     BNE L_71CD            
  $71D3: 60        RTS                   
L_71D4:
  $71D4: AD 12 D0  LDA VIC_RASTER        
  $71D7: C9 14     CMP #$14              
  $71D9: B0 F9     BCS L_71D4            
  $71DB: AD 11 D0  LDA VIC_CTRL1         
  $71DE: 29 80     AND #$80              
  $71E0: D0 F2     BNE L_71D4            
L_71E2:
  $71E2: AD 12 D0  LDA VIC_RASTER        
  $71E5: C9 14     CMP #$14              
  $71E7: 90 F9     BCC L_71E2            
  $71E9: AD 11 D0  LDA VIC_CTRL1         
  $71EC: 29 80     AND #$80              
  $71EE: D0 F2     BNE L_71E2            
  $71F0: 60        RTS                   
  $71F1:  .text "I0F9BQQ"
D_71F8:
  $71F8:  .byte $30, $4E, $47, $D0                     ; |0NG.|
  $71FC:  .text "LEASE INSERT"
  $7208:  .byte $D0                                    ; |.|
  $7209:  .text "ROJECT: "
  $7211:  .byte $D3                                    ; |.|
  $7212:  .text "TEALTH "
  $7219:  .byte $C6                                    ; |.|
  $721A:  .text "IGHTER "
  $7221:  .byte $A8, $D4, $CD, $A9, $A0                ; |.....|
  $7226:  .text "SIDE ONE,THEN PRESS TRIGGE"
AIRCRAFT_MODEL_SLOT1:
  $7240:  .byte $52, $2E, $20, $20, $20, $20, $D2      ; |R.    .|
  $7247:  .text "EGIONAL "
  $724F:  .byte $D3                                    ; |.|
  $7250:  .text "CENARIOS DISK "
D_725E:
  $725E:  .byte $31, $2C                               ; |1,|
