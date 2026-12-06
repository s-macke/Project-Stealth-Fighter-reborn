; Module: n (Navigation, sound & IRQ support routines)
; File:   data/extract/n (1488 bytes, PRG header=$2000)
; Base:   $7A30-$7FFE (1486 bytes)
; Symbols: disasm/symbols/side2.json
; Mode:   flow-based recursive descent (group: n, s, m, i, sb, mr)
; Stats:  713 instructions, 1440 B code (96.9%), 46 B data/unreached

CAMERA_FILM_LO:
  $7A30:  .byte $F4                                    ; |.|
CAMERA_FILM_HI:
  $7A31:  .byte $01                                    ; |.|
SOUND_MUTED_FLAG:
  $7A32:  .byte $00, $00                               ; |..|
D_7A34:
  $7A34:  .byte $FF, $FF, $FF                          ; |...|
D_7A37:
  $7A37:  .byte $00                                    ; |.|
D_7A38:
  $7A38:  .byte $00                                    ; |.|
D_7A39:
  $7A39:  .byte $00                                    ; |.|
D_7A3A:
  $7A3A:  .byte $00                                    ; |.|
D_7A3B:
  $7A3B:  .byte $00                                    ; |.|
SWAP_VIEWPORT_BUFFER:
  $7A3C: AD F5 83  LDA $83F5             
  $7A3F: F0 4D     BEQ L_7A8E            
L_7A41:
  $7A41: AD 12 D0  LDA VIC_RASTER        
  $7A44: C9 F2     CMP #$F2              
  $7A46: 90 F9     BCC L_7A41            
  $7A48: A9 30     LDA #$30               ; '0'
  $7A4A: 85 01     STA CPU_PORT          
  $7A4C: A2 4F     LDX #$4F               ; 'O'
L_7A4E:
  $7A4E: BD 00 78  LDA $7800,X           
  $7A51: 9D 60 D5  STA $D560,X           
  $7A54: BD 50 78  LDA $7850,X           
  $7A57: 9D A0 D6  STA $D6A0,X           
  $7A5A: BD A0 78  LDA $78A0,X           
  $7A5D: 9D E0 D7  STA $D7E0,X           
  $7A60: BD F0 78  LDA $78F0,X           
  $7A63: 9D 20 D9  STA $D920,X           
  $7A66: BD 40 79  LDA $7940,X           
  $7A69: 9D 60 DA  STA $DA60,X           
  $7A6C: BD 90 79  LDA $7990,X           
  $7A6F: 9D A0 DB  STA $DBA0,X           
  $7A72: BD E0 79  LDA $79E0,X           
  $7A75: 9D E0 DC  STA $DCE0,X           
  $7A78: CA        DEX                   
  $7A79: 10 D3     BPL L_7A4E            
  $7A7B: A9 35     LDA #$35               ; '5'
  $7A7D: 85 01     STA CPU_PORT          
  $7A7F: AD 33 88  LDA $8833             
  $7A82: 09 70     ORA #$70               ; 'p'
  $7A84: 29 F7     AND #$F7              
  $7A86: 8D 33 88  STA $8833             
  $7A89: A9 00     LDA #$00              
  $7A8B: 8D F5 83  STA $83F5             
L_7A8E:
  $7A8E: 18        CLC                   
  $7A8F: AD 85 81  LDA PLAYER_X_HI       
  $7A92: 69 04     ADC #$04              
  $7A94: 4A        LSR A                 
  $7A95: 4A        LSR A                 
  $7A96: 4A        LSR A                 
  $7A97: 38        SEC                   
  $7A98: E9 06     SBC #$06              
  $7A9A: 0A        ASL A                 
  $7A9B: 0A        ASL A                 
  $7A9C: 18        CLC                   
  $7A9D: 69 38     ADC #$38               ; '8'
  $7A9F: A2 04     LDX #$04              
  $7AA1: BC 1A 8D  LDY $8D1A,X           
  $7AA4: 99 37 88  STA $8837,Y           
  $7AA7: 18        CLC                   
  $7AA8: AD DD 81  LDA PLAYER_Y_HI       
  $7AAB: 69 04     ADC #$04              
  $7AAD: 4A        LSR A                 
  $7AAE: 4A        LSR A                 
  $7AAF: 4A        LSR A                 
  $7AB0: 8D B7 7A  STA D_7AB7            
  $7AB3: 38        SEC                   
  $7AB4: A9 1D     LDA #$1D              
  $7AB6: E9 00     SBC #$00              
  $7AB8: 0A        ASL A                 
  $7AB9: 18        CLC                   
  $7ABA: 69 BA     ADC #$BA              
  $7ABC: 99 5F 88  STA $885F,Y           
  $7ABF: 60        RTS                   
COMPUTE_AUTOPILOT_BEARING:
  $7AC0: A6 FF     LDX AUTOPILOT_FLAG    
  $7AC2: BD 27 E9  LDA $E927,X           
  $7AC5: 0A        ASL A                 
  $7AC6: 85 AC     STA $AC               
  $7AC8: AD 59 81  LDA PLAYER_X_LO       
  $7ACB: 85 4E     STA $4E               
  $7ACD: AD 85 81  LDA PLAYER_X_HI       
  $7AD0: 4A        LSR A                 
  $7AD1: 66 4E     ROR $4E               
  $7AD3: 4A        LSR A                 
  $7AD4: 66 4E     ROR $4E               
  $7AD6: 85 50     STA $50               
  $7AD8: 38        SEC                   
  $7AD9: A9 00     LDA #$00              
  $7ADB: E5 4E     SBC $4E               
  $7ADD: 85 A9     STA $A9               
  $7ADF: A5 AC     LDA $AC               
  $7AE1: E5 50     SBC $50               
  $7AE3: 85 AA     STA $AA               
  $7AE5: BD 29 E9  LDA $E929,X           
  $7AE8: 0A        ASL A                 
  $7AE9: 85 AC     STA $AC               
  $7AEB: AD B1 81  LDA PLAYER_Y_LO       
  $7AEE: 85 4E     STA $4E               
  $7AF0: AD DD 81  LDA PLAYER_Y_HI       
  $7AF3: 4A        LSR A                 
  $7AF4: 66 4E     ROR $4E               
  $7AF6: 4A        LSR A                 
  $7AF7: 66 4E     ROR $4E               
  $7AF9: 85 50     STA $50               
  $7AFB: 38        SEC                   
  $7AFC: A9 00     LDA #$00              
  $7AFE: E5 4E     SBC $4E               
  $7B00: 85 A5     STA $A5               
  $7B02: A5 AC     LDA $AC               
  $7B04: E5 50     SBC $50               
  $7B06: 85 4D     STA $4D               
  $7B08: 20 EB 3A  JSR MATH_ATAN2_16     
  $7B0B: 38        SEC                   
  $7B0C: A5 3E     LDA $3E               
  $7B0E: E5 A0     SBC $A0               
  $7B10: 30 08     BMI L_7B1A            
  $7B12: C9 30     CMP #$30               ; '0'
  $7B14: 90 0A     BCC L_7B20            
  $7B16: A9 2F     LDA #$2F               ; '/'
  $7B18: D0 06     BNE L_7B20            
L_7B1A:
  $7B1A: C9 D5     CMP #$D5              
  $7B1C: B0 02     BCS L_7B20            
  $7B1E: A9 D5     LDA #$D5              
L_7B20:
  $7B20: 18        CLC                   
  $7B21: 69 4C     ADC #$4C               ; 'L'
  $7B23: 85 07     STA $07               
  $7B25: A9 0A     LDA #$0A              
  $7B27: 85 09     STA $09               
  $7B29: AD 31 F1  LDA $F131             
  $7B2C: 20 D4 7F  JSR SET_DRAW_COLOR    
  $7B2F: 20 47 7C  JSR PLOT_PIXEL_3D     
  $7B32: E6 07     INC $07               
  $7B34: 20 47 7C  JSR PLOT_PIXEL_3D     
  $7B37: E6 07     INC $07               
  $7B39: 20 47 7C  JSR PLOT_PIXEL_3D     
  $7B3C: 60        RTS                   
UPDATE_WAYPOINT_MARKER_SPR:
  $7B3D: 18        CLC                   
  $7B3E: A9 05     LDA #$05              
  $7B40: 65 FF     ADC AUTOPILOT_FLAG    
  $7B42: AA        TAX                   
  $7B43: BC 1A 8D  LDY $8D1A,X           
  $7B46: A6 FF     LDX AUTOPILOT_FLAG    
  $7B48: 38        SEC                   
  $7B49: A9 1D     LDA #$1D              
  $7B4B: FD 29 E9  SBC $E929,X           
  $7B4E: 0A        ASL A                 
  $7B4F: 69 BA     ADC #$BA              
  $7B51: 99 5F 88  STA $885F,Y           
  $7B54: 38        SEC                   
  $7B55: BD 27 E9  LDA $E927,X           
  $7B58: E9 06     SBC #$06              
  $7B5A: 0A        ASL A                 
  $7B5B: 0A        ASL A                 
  $7B5C: 18        CLC                   
  $7B5D: 69 38     ADC #$38               ; '8'
  $7B5F: 99 37 88  STA $8837,Y           
  $7B62: 60        RTS                   
L_7B63:
  $7B63: A2 01     LDX #$01              
L_7B65:
  $7B65: BD 81 7B  LDA D_7B81,X          
  $7B68: 9D 82 7B  STA D_7B82,X          
  $7B6B: BD 84 7B  LDA D_7B84,X          
  $7B6E: 9D 85 7B  STA D_7B85,X          
  $7B71: CA        DEX                   
  $7B72: 10 F1     BPL L_7B65            
  $7B74: AD 61 82  LDA PLAYER_HDG_LO     
  $7B77: 8D 81 7B  STA D_7B81            
  $7B7A: AD 69 82  LDA PLAYER_PITCH      
  $7B7D: 8D 84 7B  STA D_7B84            
  $7B80: 60        RTS                   
D_7B81:
  $7B81:  .byte $00                                    ; |.|
D_7B82:
  $7B82:  .byte $00, $00                               ; |..|
D_7B84:
  $7B84:  .byte $00                                    ; |.|
D_7B85:
  $7B85:  .byte $00, $00                               ; |..|
DRAW_MFD_RADAR_BLIPS:
  $7B87: A2 06     LDX #$06              
  $7B89: 86 3D     STX $3D               
L_7B8B:
  $7B8B: A6 3D     LDX $3D               
  $7B8D: D0 06     BNE L_7B95            
  $7B8F: AD 31 F1  LDA $F131             
  $7B92: 20 D4 7F  JSR SET_DRAW_COLOR    
L_7B95:
  $7B95: BD C1 7B  LDA D_7BC1,X          
  $7B98: 30 14     BMI L_7BAE            
  $7B9A: 85 09     STA $09               
  $7B9C: BD C8 7B  LDA D_7BC8,X          
  $7B9F: 85 0D     STA $0D               
  $7BA1: BD B3 7B  LDA D_7BB3,X          
  $7BA4: 85 07     STA $07               
  $7BA6: BD BA 7B  LDA D_7BBA,X          
  $7BA9: 85 0B     STA $0B               
  $7BAB: 20 7C 7C  JSR DRAW_LINE_OR_DOT  
L_7BAE:
  $7BAE: C6 3D     DEC $3D               
  $7BB0: 10 D9     BPL L_7B8B            
  $7BB2: 60        RTS                   
D_7BB3:
  $7BB3:  .byte $18, $18, $89, $20, $16, $8A, $4D      ; |... ..M|
D_7BBA:
  $7BBA:  .byte $18, $18, $89, $7E, $17, $8B, $4D      ; |...~..M|
D_7BC1:
  $7BC1:  .byte $FF, $09, $09, $0A, $24, $24, $08      ; |....$$.|
D_7BC8:
  $7BC8:  .byte $40, $40, $40, $0A, $24, $24, $09      ; |@@@.$$.|
SFX_PLAY_SAM_ALERT:
  $7BCF: 20 66 C7  JSR SFX_SILENCE_VOICE3
  $7BD2: A9 07     LDA #$07              
  $7BD4: 8D CB C5  STA $C5CB             
  $7BD7: A9 0E     LDA #$0E              
  $7BD9: 8D D1 C5  STA $C5D1             
  $7BDC: 8D D0 C5  STA $C5D0             
SFX_PLAY_VOICE3_TONE_A:
  $7BDF: A2 21     LDX #$21               ; '!'
  $7BE1: A0 86     LDY #$86              
  $7BE3: A9 F2     LDA #$F2              
L_7BE5:
  $7BE5: 20 08 7C  JSR SFX_START_VOICE3  
  $7BE8: A2 00     LDX #$00              
  $7BEA: F0 26     BEQ L_7C12            
SFX_PLAY_VOICE3_TONE_B:
  $7BEC: A9 60     LDA #$60               ; '`'
  $7BEE: 8D D0 C5  STA $C5D0             
  $7BF1: A2 21     LDX #$21               ; '!'
  $7BF3: A0 37     LDY #$37               ; '7'
  $7BF5: A9 72     LDA #$72               ; 'r'
  $7BF7: D0 EC     BNE L_7BE5            
SFX_PLAY_VOICE3_LO_BEEP:
  $7BF9: A0 20     LDY #$20               ; ' '
  $7BFB: D0 02     BNE L_7BFF            
SFX_PLAY_VOICE3_HI_BEEP:
  $7BFD: A0 60     LDY #$60               ; '`'
L_7BFF:
  $7BFF: A2 11     LDX #$11              
  $7C01: A9 08     LDA #$08              
  $7C03: 8D 13 D4  STA SID_V3_AD         
  $7C06: A9 86     LDA #$86              
SFX_START_VOICE3:
  $7C08: 8D 14 D4  STA SID_V3_SR         
  $7C0B: 8E 12 D4  STX SID_V3_CTRL       
  $7C0E: 8C 0F D4  STY SID_V3_FREQHI     
  $7C11: CA        DEX                   
L_7C12:
  $7C12: 8E CE C5  STX $C5CE             
  $7C15: 60        RTS                   
SFX_PLAY_MISSILE_SWEEP:
  $7C16: A9 18     LDA #$18              
  $7C18: 8D CC C5  STA $C5CC             
  $7C1B: A9 FF     LDA #$FF              
  $7C1D: 8D 05 C6  STA $C605             
  $7C20: 30 0C     BMI L_7C2E            
SFX_PLAY_EXPLOSION_RUMBLE:
  $7C22: A9 00     LDA #$00              
  $7C24: 8D 0D D4  STA SID_V2_SR         
  $7C27: A9 18     LDA #$18              
  $7C29: 8D CF C5  STA $C5CF             
  $7C2C: A9 02     LDA #$02              
L_7C2E:
  $7C2E: A2 81     LDX #$81              
SFX_START_VOICE2:
  $7C30: 8E 0B D4  STX SID_V2_CTRL       
  $7C33: 8E CD C5  STX $C5CD             
  $7C36: 8D 08 D4  STA SID_V2_FREQHI     
  $7C39: 8D 07 D4  STA SID_V2_FREQLO     
  $7C3C: A9 FA     LDA #$FA              
  $7C3E: 8D 0D D4  STA SID_V2_SR         
  $7C41: A9 32     LDA #$32               ; '2'
  $7C43: 8D 0C D4  STA SID_V2_AD         
  $7C46: 60        RTS                   
PLOT_PIXEL_3D:
  $7C47: A5 07     LDA $07               
  $7C49: 4A        LSR A                 
  $7C4A: 4A        LSR A                 
  $7C4B: A8        TAY                   
  $7C4C: A5 09     LDA $09               
  $7C4E: 4A        LSR A                 
  $7C4F: 4A        LSR A                 
  $7C50: 4A        LSR A                 
  $7C51: AA        TAX                   
  $7C52: 18        CLC                   
  $7C53: BD F8 8F  LDA $8FF8,X           
  $7C56: 79 12 90  ADC $9012,Y           
  $7C59: 85 6F     STA $6F               
  $7C5B: BD 05 90  LDA $9005,X           
  $7C5E: 79 3A 90  ADC $903A,Y           
  $7C61: 05 44     ORA $44               
  $7C63: 85 70     STA $70               
  $7C65: A5 07     LDA $07               
  $7C67: 29 03     AND #$03              
  $7C69: 49 03     EOR #$03              
  $7C6B: AA        TAX                   
  $7C6C: A5 09     LDA $09               
  $7C6E: 29 07     AND #$07              
  $7C70: A8        TAY                   
  $7C71: B1 6F     LDA ($6F),Y           
  $7C73: 3D FA 03  AND $03FA,X           
  $7C76: 1D F0 02  ORA $02F0,X           
  $7C79: 91 6F     STA ($6F),Y           
  $7C7B: 60        RTS                   
DRAW_LINE_OR_DOT:
  $7C7C: A5 0B     LDA $0B               
  $7C7E: C5 07     CMP $07               
  $7C80: D0 09     BNE L_7C8B            
  $7C82: A5 09     LDA $09               
  $7C84: C5 0D     CMP $0D               
  $7C86: D0 15     BNE DRAW_LINE_3D      
  $7C88: 4C 47 7C  JMP PLOT_PIXEL_3D     
L_7C8B:
  $7C8B: B0 10     BCS DRAW_LINE_3D      
  $7C8D: A5 07     LDA $07               
  $7C8F: A4 0B     LDY $0B               
  $7C91: 84 07     STY $07               
  $7C93: 85 0B     STA $0B               
  $7C95: A5 09     LDA $09               
  $7C97: A4 0D     LDY $0D               
  $7C99: 84 09     STY $09               
  $7C9B: 85 0D     STA $0D               
DRAW_LINE_3D:
  $7C9D: A9 00     LDA #$00              
  $7C9F: 85 10     STA $10               
  $7CA1: 85 12     STA $12               
  $7CA3: 38        SEC                   
  $7CA4: A5 0B     LDA $0B               
  $7CA6: E5 07     SBC $07               
  $7CA8: 85 0F     STA $0F               
  $7CAA: 38        SEC                   
  $7CAB: A5 0D     LDA $0D               
  $7CAD: E5 09     SBC $09               
  $7CAF: 85 11     STA $11               
  $7CB1: 85 28     STA $28               
  $7CB3: B0 09     BCS L_7CBE            
  $7CB5: C6 12     DEC $12               
  $7CB7: 38        SEC                   
  $7CB8: A9 00     LDA #$00              
  $7CBA: E5 28     SBC $28               
  $7CBC: 85 28     STA $28               
L_7CBE:
  $7CBE: A5 07     LDA $07               
  $7CC0: 4A        LSR A                 
  $7CC1: 4A        LSR A                 
  $7CC2: A8        TAY                   
  $7CC3: A5 09     LDA $09               
  $7CC5: 4A        LSR A                 
  $7CC6: 4A        LSR A                 
  $7CC7: 4A        LSR A                 
  $7CC8: AA        TAX                   
  $7CC9: 18        CLC                   
  $7CCA: BD F8 8F  LDA $8FF8,X           
  $7CCD: 79 12 90  ADC $9012,Y           
  $7CD0: 85 6F     STA $6F               
  $7CD2: BD 05 90  LDA $9005,X           
  $7CD5: 79 3A 90  ADC $903A,Y           
  $7CD8: 05 44     ORA $44               
  $7CDA: 85 70     STA $70               
  $7CDC: A5 07     LDA $07               
  $7CDE: 29 03     AND #$03              
  $7CE0: 49 03     EOR #$03              
  $7CE2: AA        TAX                   
  $7CE3: A5 09     LDA $09               
  $7CE5: 29 07     AND #$07              
  $7CE7: A8        TAY                   
  $7CE8: A5 0F     LDA $0F               
  $7CEA: C5 28     CMP $28               
  $7CEC: B0 03     BCS L_7CF1            
  $7CEE: 4C CE 7D  JMP L_7DCE            
L_7CF1:
  $7CF1: A5 0F     LDA $0F               
  $7CF3: C9 1E     CMP #$1E              
  $7CF5: 90 09     BCC L_7D00            
  $7CF7: A5 11     LDA $11               
  $7CF9: F0 03     BEQ L_7CFE            
  $7CFB: 4C 2A 7F  JMP TRACE_POLY_EDGE_B 
L_7CFE:
  $7CFE: A5 0F     LDA $0F               
L_7D00:
  $7D00: 85 4F     STA $4F               
  $7D02: E6 4F     INC $4F               
  $7D04: 65 28     ADC $28               
  $7D06: 90 04     BCC L_7D0C            
  $7D08: 46 0F     LSR $0F               
  $7D0A: 46 28     LSR $28               
L_7D0C:
  $7D0C: A5 28     LDA $28               
  $7D0E: 8D 3A 7D  STA D_7D3A            
  $7D11: 8D 7D 7D  STA D_7D7D            
  $7D14: A5 0F     LDA $0F               
  $7D16: 8D 41 7D  STA D_7D41            
  $7D19: 8D 84 7D  STA D_7D84            
  $7D1C: 4A        LSR A                 
  $7D1D: 85 4C     STA $4C               
  $7D1F: A5 12     LDA $12               
  $7D21: 30 4A     BMI L_7D6D            
  $7D23: A5 11     LDA $11               
  $7D25: D0 03     BNE L_7D2A            
  $7D27: 4C AD 7D  JMP L_7DAD            
L_7D2A:
  $7D2A: B1 6F     LDA ($6F),Y           
  $7D2C: 3D FA 03  AND $03FA,X           
  $7D2F: 1D F0 02  ORA $02F0,X           
  $7D32: 91 6F     STA ($6F),Y           
  $7D34: C6 4F     DEC $4F               
  $7D36: F0 34     BEQ L_7D6C            
  $7D38: 18        CLC                   
  $7D39: A9 00     LDA #$00              
  $7D3B: 65 4C     ADC $4C               
  $7D3D: 85 4C     STA $4C               
  $7D3F: 38        SEC                   
  $7D40: E9 00     SBC #$00              
  $7D42: 90 16     BCC L_7D5A            
  $7D44: 85 4C     STA $4C               
  $7D46: C8        INY                   
  $7D47: C0 08     CPY #$08              
  $7D49: D0 0F     BNE L_7D5A            
  $7D4B: A0 00     LDY #$00              
  $7D4D: 18        CLC                   
  $7D4E: A9 40     LDA #$40               ; '@'
  $7D50: 65 6F     ADC $6F               
  $7D52: 85 6F     STA $6F               
  $7D54: 90 02     BCC L_7D58            
  $7D56: E6 70     INC $70               
L_7D58:
  $7D58: E6 70     INC $70               
L_7D5A:
  $7D5A: CA        DEX                   
  $7D5B: 10 CD     BPL L_7D2A            
  $7D5D: A2 03     LDX #$03              
  $7D5F: 18        CLC                   
  $7D60: A9 08     LDA #$08              
  $7D62: 65 6F     ADC $6F               
  $7D64: 85 6F     STA $6F               
  $7D66: 90 C2     BCC L_7D2A            
  $7D68: E6 70     INC $70               
  $7D6A: D0 BE     BNE L_7D2A            
L_7D6C:
  $7D6C: 60        RTS                   
L_7D6D:
  $7D6D: B1 6F     LDA ($6F),Y           
  $7D6F: 3D FA 03  AND $03FA,X           
  $7D72: 1D F0 02  ORA $02F0,X           
  $7D75: 91 6F     STA ($6F),Y           
  $7D77: C6 4F     DEC $4F               
  $7D79: F0 F1     BEQ L_7D6C            
  $7D7B: 18        CLC                   
  $7D7C: A9 00     LDA #$00              
  $7D7E: 65 4C     ADC $4C               
  $7D80: 85 4C     STA $4C               
  $7D82: 38        SEC                   
  $7D83: E9 00     SBC #$00              
  $7D85: 90 14     BCC L_7D9B            
  $7D87: 85 4C     STA $4C               
  $7D89: 88        DEY                   
  $7D8A: 10 0F     BPL L_7D9B            
  $7D8C: A0 07     LDY #$07              
  $7D8E: 38        SEC                   
  $7D8F: A5 6F     LDA $6F               
  $7D91: E9 40     SBC #$40               ; '@'
  $7D93: 85 6F     STA $6F               
  $7D95: B0 02     BCS L_7D99            
  $7D97: C6 70     DEC $70               
L_7D99:
  $7D99: C6 70     DEC $70               
L_7D9B:
  $7D9B: CA        DEX                   
  $7D9C: 10 CF     BPL L_7D6D            
  $7D9E: A2 03     LDX #$03              
  $7DA0: 18        CLC                   
  $7DA1: A9 08     LDA #$08              
  $7DA3: 65 6F     ADC $6F               
  $7DA5: 85 6F     STA $6F               
  $7DA7: 90 C4     BCC L_7D6D            
  $7DA9: E6 70     INC $70               
  $7DAB: D0 C0     BNE L_7D6D            
L_7DAD:
  $7DAD: B1 6F     LDA ($6F),Y           
  $7DAF: 3D FA 03  AND $03FA,X           
  $7DB2: 1D F0 02  ORA $02F0,X           
  $7DB5: 91 6F     STA ($6F),Y           
  $7DB7: C6 4F     DEC $4F               
  $7DB9: F0 12     BEQ L_7DCD            
  $7DBB: CA        DEX                   
  $7DBC: 10 EF     BPL L_7DAD            
  $7DBE: A2 03     LDX #$03              
  $7DC0: 18        CLC                   
  $7DC1: A9 08     LDA #$08              
  $7DC3: 65 6F     ADC $6F               
  $7DC5: 85 6F     STA $6F               
  $7DC7: 90 E4     BCC L_7DAD            
  $7DC9: E6 70     INC $70               
  $7DCB: D0 E0     BNE L_7DAD            
L_7DCD:
  $7DCD: 60        RTS                   
L_7DCE:
  $7DCE: A5 28     LDA $28               
  $7DD0: C9 1E     CMP #$1E              
  $7DD2: 90 03     BCC L_7DD7            
  $7DD4: 4C 7D 7E  JMP TRACE_POLY_EDGE_A 
L_7DD7:
  $7DD7: 85 4F     STA $4F               
  $7DD9: E6 4F     INC $4F               
  $7DDB: 65 0F     ADC $0F               
  $7DDD: 90 04     BCC L_7DE3            
  $7DDF: 46 0F     LSR $0F               
  $7DE1: 46 28     LSR $28               
L_7DE3:
  $7DE3: A5 0F     LDA $0F               
  $7DE5: 8D 0A 7E  STA D_7E0A            
  $7DE8: 8D 4C 7E  STA D_7E4C            
  $7DEB: A5 28     LDA $28               
  $7DED: 8D 11 7E  STA D_7E11            
  $7DF0: 8D 53 7E  STA D_7E53            
  $7DF3: 4A        LSR A                 
  $7DF4: 85 4C     STA $4C               
  $7DF6: A5 12     LDA $12               
  $7DF8: 30 42     BMI L_7E3C            
L_7DFA:
  $7DFA: B1 6F     LDA ($6F),Y           
  $7DFC: 3D FA 03  AND $03FA,X           
  $7DFF: 1D F0 02  ORA $02F0,X           
  $7E02: 91 6F     STA ($6F),Y           
  $7E04: C6 4F     DEC $4F               
  $7E06: F0 C5     BEQ L_7DCD            
  $7E08: 18        CLC                   
  $7E09: A9 00     LDA #$00              
  $7E0B: 65 4C     ADC $4C               
  $7E0D: 85 4C     STA $4C               
  $7E0F: 38        SEC                   
  $7E10: E9 00     SBC #$00              
  $7E12: 90 12     BCC L_7E26            
  $7E14: 85 4C     STA $4C               
  $7E16: CA        DEX                   
  $7E17: 10 0D     BPL L_7E26            
  $7E19: A2 03     LDX #$03              
  $7E1B: 18        CLC                   
  $7E1C: A9 08     LDA #$08              
  $7E1E: 65 6F     ADC $6F               
  $7E20: 85 6F     STA $6F               
  $7E22: 90 02     BCC L_7E26            
  $7E24: E6 70     INC $70               
L_7E26:
  $7E26: C8        INY                   
  $7E27: C0 08     CPY #$08              
  $7E29: D0 CF     BNE L_7DFA            
  $7E2B: A0 00     LDY #$00              
  $7E2D: 18        CLC                   
  $7E2E: A9 40     LDA #$40               ; '@'
  $7E30: 65 6F     ADC $6F               
  $7E32: 85 6F     STA $6F               
  $7E34: 90 02     BCC L_7E38            
  $7E36: E6 70     INC $70               
L_7E38:
  $7E38: E6 70     INC $70               
  $7E3A: D0 BE     BNE L_7DFA            
L_7E3C:
  $7E3C: B1 6F     LDA ($6F),Y           
  $7E3E: 3D FA 03  AND $03FA,X           
  $7E41: 1D F0 02  ORA $02F0,X           
  $7E44: 91 6F     STA ($6F),Y           
  $7E46: C6 4F     DEC $4F               
  $7E48: F0 32     BEQ L_7E7C            
  $7E4A: 18        CLC                   
  $7E4B: A9 00     LDA #$00              
  $7E4D: 65 4C     ADC $4C               
  $7E4F: 85 4C     STA $4C               
  $7E51: 38        SEC                   
  $7E52: E9 00     SBC #$00              
  $7E54: 90 12     BCC L_7E68            
  $7E56: 85 4C     STA $4C               
  $7E58: CA        DEX                   
  $7E59: 10 0D     BPL L_7E68            
  $7E5B: A2 03     LDX #$03              
  $7E5D: 18        CLC                   
  $7E5E: A9 08     LDA #$08              
  $7E60: 65 6F     ADC $6F               
  $7E62: 85 6F     STA $6F               
  $7E64: 90 02     BCC L_7E68            
  $7E66: E6 70     INC $70               
L_7E68:
  $7E68: 88        DEY                   
  $7E69: 10 D1     BPL L_7E3C            
  $7E6B: A0 07     LDY #$07              
  $7E6D: 38        SEC                   
  $7E6E: A5 6F     LDA $6F               
  $7E70: E9 40     SBC #$40               ; '@'
  $7E72: 85 6F     STA $6F               
  $7E74: B0 02     BCS L_7E78            
  $7E76: C6 70     DEC $70               
L_7E78:
  $7E78: C6 70     DEC $70               
  $7E7A: D0 C0     BNE L_7E3C            
L_7E7C:
  $7E7C: 60        RTS                   
TRACE_POLY_EDGE_A:
  $7E7D: 8E A7 7E  STX D_7EA7            
  $7E80: A9 80     LDA #$80              
  $7E82: 85 4C     STA $4C               
  $7E84: A9 FF     LDA #$FF              
  $7E86: 85 51     STA $51               
  $7E88: A2 08     LDX #$08              
  $7E8A: A5 28     LDA $28               
  $7E8C: 85 11     STA $11               
  $7E8E: A5 0F     LDA $0F               
L_7E90:
  $7E90: 0A        ASL A                 
  $7E91: B0 0C     BCS L_7E9F            
  $7E93: C5 11     CMP $11               
  $7E95: B0 08     BCS L_7E9F            
  $7E97: 06 51     ASL $51               
  $7E99: CA        DEX                   
  $7E9A: D0 F4     BNE L_7E90            
  $7E9C: 4C A6 7E  JMP L_7EA6            
L_7E9F:
  $7E9F: 26 51     ROL $51               
  $7EA1: E5 11     SBC $11               
  $7EA3: CA        DEX                   
  $7EA4: D0 EA     BNE L_7E90            
L_7EA6:
  $7EA6: A2 00     LDX #$00              
  $7EA8: E6 11     INC $11               
  $7EAA: A5 12     LDA $12               
  $7EAC: 30 3E     BMI L_7EEC            
  $7EAE: A5 51     LDA $51               
  $7EB0: 8D C0 7E  STA D_7EC0            
L_7EB3:
  $7EB3: B1 6F     LDA ($6F),Y           
  $7EB5: 3D FA 03  AND $03FA,X           
  $7EB8: 1D F0 02  ORA $02F0,X           
  $7EBB: 91 6F     STA ($6F),Y           
  $7EBD: A5 4C     LDA $4C               
  $7EBF: 69 00     ADC #$00              
  $7EC1: 85 4C     STA $4C               
  $7EC3: 90 0F     BCC L_7ED4            
  $7EC5: CA        DEX                   
  $7EC6: 10 0C     BPL L_7ED4            
  $7EC8: A2 03     LDX #$03              
  $7ECA: A5 6F     LDA $6F               
  $7ECC: 69 07     ADC #$07              
  $7ECE: 85 6F     STA $6F               
  $7ED0: 90 02     BCC L_7ED4            
  $7ED2: E6 70     INC $70               
L_7ED4:
  $7ED4: C8        INY                   
  $7ED5: C0 08     CPY #$08              
  $7ED7: D0 0E     BNE L_7EE7            
  $7ED9: A0 00     LDY #$00              
  $7EDB: A5 6F     LDA $6F               
  $7EDD: 69 3F     ADC #$3F               ; '?'
  $7EDF: 85 6F     STA $6F               
  $7EE1: A5 70     LDA $70               
  $7EE3: 69 01     ADC #$01              
  $7EE5: 85 70     STA $70               
L_7EE7:
  $7EE7: C6 11     DEC $11               
  $7EE9: D0 C8     BNE L_7EB3            
  $7EEB: 60        RTS                   
L_7EEC:
  $7EEC: A5 51     LDA $51               
  $7EEE: 8D FE 7E  STA D_7EFE            
L_7EF1:
  $7EF1: B1 6F     LDA ($6F),Y           
  $7EF3: 3D FA 03  AND $03FA,X           
  $7EF6: 1D F0 02  ORA $02F0,X           
  $7EF9: 91 6F     STA ($6F),Y           
  $7EFB: A5 4C     LDA $4C               
  $7EFD: 69 00     ADC #$00              
  $7EFF: 85 4C     STA $4C               
  $7F01: 90 10     BCC L_7F13            
  $7F03: CA        DEX                   
  $7F04: 10 0C     BPL L_7F12            
  $7F06: A2 03     LDX #$03              
  $7F08: A5 6F     LDA $6F               
  $7F0A: 69 07     ADC #$07              
  $7F0C: 85 6F     STA $6F               
  $7F0E: 90 03     BCC L_7F13            
  $7F10: E6 70     INC $70               
L_7F12:
  $7F12: 18        CLC                   
L_7F13:
  $7F13: 88        DEY                   
  $7F14: 10 0F     BPL L_7F25            
  $7F16: A0 07     LDY #$07              
  $7F18: A5 6F     LDA $6F               
  $7F1A: E9 3F     SBC #$3F               ; '?'
  $7F1C: 85 6F     STA $6F               
  $7F1E: A5 70     LDA $70               
  $7F20: E9 01     SBC #$01              
  $7F22: 85 70     STA $70               
  $7F24: 18        CLC                   
L_7F25:
  $7F25: C6 11     DEC $11               
  $7F27: D0 C8     BNE L_7EF1            
  $7F29: 60        RTS                   
TRACE_POLY_EDGE_B:
  $7F2A: 8E 50 7F  STX D_7F50            
  $7F2D: A9 80     LDA #$80              
  $7F2F: 85 4C     STA $4C               
  $7F31: A9 FF     LDA #$FF              
  $7F33: 85 51     STA $51               
  $7F35: A2 08     LDX #$08              
  $7F37: A5 28     LDA $28               
L_7F39:
  $7F39: 0A        ASL A                 
  $7F3A: B0 0C     BCS L_7F48            
  $7F3C: C5 0F     CMP $0F               
  $7F3E: B0 08     BCS L_7F48            
  $7F40: 06 51     ASL $51               
  $7F42: CA        DEX                   
  $7F43: D0 F4     BNE L_7F39            
  $7F45: 4C 4F 7F  JMP L_7F4F            
L_7F48:
  $7F48: 26 51     ROL $51               
  $7F4A: E5 0F     SBC $0F               
  $7F4C: CA        DEX                   
  $7F4D: D0 EA     BNE L_7F39            
L_7F4F:
  $7F4F: A2 00     LDX #$00              
  $7F51: E6 0F     INC $0F               
  $7F53: A5 12     LDA $12               
  $7F55: 30 3F     BMI L_7F96            
  $7F57: A5 51     LDA $51               
  $7F59: 8D 69 7F  STA D_7F69            
L_7F5C:
  $7F5C: B1 6F     LDA ($6F),Y           
  $7F5E: 3D FA 03  AND $03FA,X           
  $7F61: 1D F0 02  ORA $02F0,X           
  $7F64: 91 6F     STA ($6F),Y           
  $7F66: A5 4C     LDA $4C               
  $7F68: 69 00     ADC #$00              
  $7F6A: 85 4C     STA $4C               
  $7F6C: 90 13     BCC L_7F81            
  $7F6E: C8        INY                   
  $7F6F: C0 08     CPY #$08              
  $7F71: 90 0E     BCC L_7F81            
  $7F73: A0 00     LDY #$00              
  $7F75: A5 6F     LDA $6F               
  $7F77: 69 3F     ADC #$3F               ; '?'
  $7F79: 85 6F     STA $6F               
  $7F7B: A5 70     LDA $70               
  $7F7D: 69 01     ADC #$01              
  $7F7F: 85 70     STA $70               
L_7F81:
  $7F81: CA        DEX                   
  $7F82: 10 0D     BPL L_7F91            
  $7F84: A2 03     LDX #$03              
  $7F86: A5 6F     LDA $6F               
  $7F88: 69 08     ADC #$08              
  $7F8A: 85 6F     STA $6F               
  $7F8C: 90 03     BCC L_7F91            
  $7F8E: E6 70     INC $70               
  $7F90: 18        CLC                   
L_7F91:
  $7F91: C6 0F     DEC $0F               
  $7F93: D0 C7     BNE L_7F5C            
  $7F95: 60        RTS                   
L_7F96:
  $7F96: A5 51     LDA $51               
  $7F98: 8D A8 7F  STA D_7FA8            
L_7F9B:
  $7F9B: B1 6F     LDA ($6F),Y           
  $7F9D: 3D FA 03  AND $03FA,X           
  $7FA0: 1D F0 02  ORA $02F0,X           
  $7FA3: 91 6F     STA ($6F),Y           
  $7FA5: A5 4C     LDA $4C               
  $7FA7: 69 00     ADC #$00              
  $7FA9: 85 4C     STA $4C               
  $7FAB: 90 12     BCC L_7FBF            
  $7FAD: 88        DEY                   
  $7FAE: 10 0E     BPL L_7FBE            
  $7FB0: A0 07     LDY #$07              
  $7FB2: A5 6F     LDA $6F               
  $7FB4: E9 40     SBC #$40               ; '@'
  $7FB6: 85 6F     STA $6F               
  $7FB8: A5 70     LDA $70               
  $7FBA: E9 01     SBC #$01              
  $7FBC: 85 70     STA $70               
L_7FBE:
  $7FBE: 18        CLC                   
L_7FBF:
  $7FBF: CA        DEX                   
  $7FC0: 10 0D     BPL L_7FCF            
  $7FC2: A2 03     LDX #$03              
  $7FC4: A5 6F     LDA $6F               
  $7FC6: 69 08     ADC #$08              
  $7FC8: 85 6F     STA $6F               
  $7FCA: 90 03     BCC L_7FCF            
  $7FCC: E6 70     INC $70               
  $7FCE: 18        CLC                   
L_7FCF:
  $7FCF: C6 0F     DEC $0F               
  $7FD1: D0 C8     BNE L_7F9B            
  $7FD3: 60        RTS                   
SET_DRAW_COLOR:
  $7FD4: C9 00     CMP #$00              
  $7FD6: F0 25     BEQ L_7FFD            
  $7FD8: 8D D5 7F  STA D_7FD5            
  $7FDB: 0A        ASL A                 
  $7FDC: 0A        ASL A                 
  $7FDD: 69 F0     ADC #$F0              
  $7FDF: 8D 30 7D  STA D_7D30            
  $7FE2: 8D 73 7D  STA D_7D73            
  $7FE5: 8D B3 7D  STA D_7DB3            
  $7FE8: 8D 00 7E  STA D_7E00            
  $7FEB: 8D 42 7E  STA D_7E42            
  $7FEE: 8D B9 7E  STA D_7EB9            
  $7FF1: 8D F7 7E  STA D_7EF7            
  $7FF4: 8D 62 7F  STA D_7F62            
  $7FF7: 8D A1 7F  STA D_7FA1            
  $7FFA: 8D 77 7C  STA D_7C77            
L_7FFD:
  $7FFD: 60        RTS                   
