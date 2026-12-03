; Module: st (Side 1 main menu, pilot logbook & mission orchestrator)
; File:   data/extract/st (12174 bytes, PRG header=$8000)
; Base:   $0900-$388C (12172 bytes)
; Symbols: disasm/symbols/side1.json
; Mode:   flow-based recursive descent (group: st, in, br)
; Stats:  1900 instructions, 4323 B code (35.5%), 7849 B data/unreached
; Notice: indirect JMP(s) at $183E

ST_MAIN:
  $0900: A9 01     LDA #$01              
  $0902: 8D B9 14  STA D_14B9            
  $0905: A9 36     LDA #$36               ; '6'
  $0907: 85 01     STA CPU_PORT          
  $0909: 20 FF 17  JSR INLINE_LOAD       
  $090C: 49 4E 00 39  .inline "IN", $3900
  $0910: A9 0B     LDA #$0B              
  $0912: 8D 11 D0  STA VIC_CTRL1         
  $0915: 20 FF 17  JSR INLINE_LOAD       
  $0918: 42 52 00 5C  .inline "BR", $5C00
  $091C: AD 57 CF  LDA MISSION_REGION    
  $091F: 8D 39 8E  STA $8E39             
  $0922: AD 58 CF  LDA $CF58             
  $0925: 8D 3A 8E  STA $8E3A             
  $0928: AD 59 CF  LDA $CF59             
  $092B: 8D 3B 8E  STA $8E3B             
  $092E: AD A8 CE  LDA $CEA8             
  $0931: 8D 3C 8E  STA $8E3C             
  $0934: AD 5A CF  LDA $CF5A             
  $0937: 8D 3D 8E  STA $8E3D             
  $093A: 20 FF 17  JSR INLINE_LOAD       
  $093D: 41 4D 00 A0  .inline "AM", $A000
  $0941: A2 00     LDX #$00              
  $0943: A9 A0     LDA #$A0              
  $0945: 20 22 17  JSR RLE_DECOMPRESS    
  $0948: A9 A0     LDA #$A0              
  $094A: A2 D0     LDX #$D0              
  $094C: A0 10     LDY #$10              
  $094E: 20 1E 8F  JSR BR_MEMCPY_PAGES   
  $0951: 20 FF 17  JSR INLINE_LOAD       
  $0954: 43 4C 00 A0  .inline "CL", $A000
  $0958: A2 00     LDX #$00              
  $095A: A9 A0     LDA #$A0              
  $095C: 20 22 17  JSR RLE_DECOMPRESS    
  $095F: A9 A0     LDA #$A0              
  $0961: A2 E0     LDX #$E0              
  $0963: A0 10     LDY #$10              
  $0965: 20 1E 8F  JSR BR_MEMCPY_PAGES   
  $0968: 20 FF 17  JSR INLINE_LOAD       
  $096B: 4E 42 00 B0  .inline "NB", $B000
  $096F: A2 00     LDX #$00              
  $0971: A9 B0     LDA #$B0              
  $0973: 20 22 17  JSR RLE_DECOMPRESS    
  $0976: 20 FF 17  JSR INLINE_LOAD       
  $0979: 43 42 00 A0  .inline "CB", $A000
  $097D: A2 00     LDX #$00              
  $097F: A9 A0     LDA #$A0              
  $0981: 20 22 17  JSR RLE_DECOMPRESS    
  $0984: 20 E3 36  JSR ST_INIT_SPRITE_BANKS
  $0987: 20 00 04  JSR $0400             
  $098A: A5 52     LDA $52               
  $098C: 8D 30 03  STA LOAD_VEC_LO       
  $098F: A5 53     LDA $53               
  $0991: 8D 31 03  STA LOAD_VEC_HI       
  $0994: A0 0C     LDY #$0C              
L_0996:
  $0996: 20 77 13  JSR L_1377            
  $0999: 88        DEY                   
  $099A: D0 FA     BNE L_0996            
  $099C: A9 00     LDA #$00              
  $099E: 8D 00 DD  STA CIA2_PRA          
  $09A1: A9 FF     LDA #$FF              
  $09A3: 8D 56 CF  STA $CF56             
  $09A6: 4C E8 0A  JMP ST_PILOT_CLIPBOARD
ST_AIRCRAFT_ID_QUIZ:
  $09A9: A9 01     LDA #$01              
  $09AB: 85 30     STA $30               
  $09AD: A9 00     LDA #$00              
  $09AF: 8D 20 D0  STA VIC_BORDER        
  $09B2: A9 0B     LDA #$0B              
  $09B4: 8D 11 D0  STA VIC_CTRL1         
  $09B7: AD 04 DD  LDA CIA2_TALO         
  $09BA: 29 1F     AND #$1F              
  $09BC: C9 14     CMP #$14              
  $09BE: 90 02     BCC L_09C2            
  $09C0: E9 0C     SBC #$0C              
L_09C2:
  $09C2: 8D E5 0A  STA D_0AE5            
  $09C5: 18        CLC                   
  $09C6: 69 41     ADC #$41               ; 'A'
  $09C8: 8D D2 09  STA D_09D2            
  $09CB: 20 03 04  JSR $0403             
  $09CE: 20 FF 17  JSR INLINE_LOAD       
  $09D1: 50 41 00 C0  .inline "PA", $C000
  $09D5: 20 00 04  JSR $0400             
  $09D8: A5 52     LDA $52               
  $09DA: 8D 30 03  STA LOAD_VEC_LO       
  $09DD: A5 53     LDA $53               
  $09DF: 8D 31 03  STA LOAD_VEC_HI       
  $09E2: A2 00     LDX #$00              
  $09E4: A9 C0     LDA #$C0              
  $09E6: 20 22 17  JSR RLE_DECOMPRESS    
  $09E9: A9 16     LDA #$16              
  $09EB: A2 00     LDX #$00              
L_09ED:
  $09ED: 9D 00 F4  STA $F400,X           
  $09F0: 9D 00 F5  STA $F500,X           
  $09F3: 9D 00 F6  STA $F600,X           
  $09F6: E8        INX                   
  $09F7: D0 F4     BNE L_09ED            
  $09F9: A9 D0     LDA #$D0              
  $09FB: A2 F8     LDX #$F8              
  $09FD: A0 04     LDY #$04              
  $09FF: 20 1E 8F  JSR BR_MEMCPY_PAGES   
  $0A02: A9 00     LDA #$00              
  $0A04: 8D 20 D0  STA VIC_BORDER        
  $0A07: 8D 21 D0  STA VIC_BG0           
  $0A0A: A9 0C     LDA #$0C              
  $0A0C: 8D 22 D0  STA VIC_BG1           
  $0A0F: A9 0F     LDA #$0F              
  $0A11: 8D 23 D0  STA VIC_BG2           
  $0A14: A9 D0     LDA #$D0              
  $0A16: 8D 18 D0  STA VIC_MEMPTR        
  $0A19: A9 C8     LDA #$C8              
  $0A1B: 8D 16 D0  STA VIC_CTRL2         
  $0A1E: A9 00     LDA #$00              
  $0A20: 8D 15 D0  STA VIC_SPENA         
  $0A23: A9 00     LDA #$00              
  $0A25: 85 33     STA $33               
  $0A27: A9 27     LDA #$27               ; '''
  $0A29: 85 35     STA $35               
  $0A2B: A9 0C     LDA #$0C              
  $0A2D: 85 34     STA $34               
  $0A2F: A9 18     LDA #$18              
  $0A31: 85 36     STA $36               
  $0A33: A0 01     LDY #$01              
  $0A35: 20 99 18  JSR L_1899            
  $0A38: A9 0B     LDA #$0B              
  $0A3A: 20 43 18  JSR L_1843            
  $0A3D: A5 10     LDA $10               
  $0A3F: 85 18     STA $18               
  $0A41: A5 11     LDA $11               
  $0A43: 85 19     STA $19               
  $0A45: A0 02     LDY #$02              
  $0A47: A2 D0     LDX #$D0              
  $0A49: A9 16     LDA #$16              
  $0A4B: 20 5F 0E  JSR L_0E5F            
  $0A4E: 20 36 0E  JSR L_0E36            
  $0A51: A9 0B     LDA #$0B              
  $0A53: 85 34     STA $34               
  $0A55: A0 01     LDY #$01              
  $0A57: A2 A7     LDX #$A7              
  $0A59: A9 16     LDA #$16              
  $0A5B: 20 65 0E  JSR L_0E65            
  $0A5E: A9 00     LDA #$00              
  $0A60: 20 E1 35  JSR L_35E1            
  $0A63: A9 01     LDA #$01              
  $0A65: 8D 0F 15  STA D_150F            
  $0A68: A9 00     LDA #$00              
  $0A6A: 85 32     STA $32               
L_0A6C:
  $0A6C: 20 E8 18  JSR L_18E8            
  $0A6F: A5 32     LDA $32               
  $0A71: 20 F8 18  JSR L_18F8            
  $0A74: 20 76 14  JSR L_1476            
  $0A77: B0 0E     BCS L_0A87            
  $0A79: A5 32     LDA $32               
  $0A7B: C5 3F     CMP $3F               
  $0A7D: F0 ED     BEQ L_0A6C            
  $0A7F: A5 3F     LDA $3F               
  $0A81: 20 1F 19  JSR L_191F            
  $0A84: 4C 6C 0A  JMP L_0A6C            
L_0A87:
  $0A87: A9 00     LDA #$00              
  $0A89: 8D 0F 15  STA D_150F            
  $0A8C: A5 32     LDA $32               
  $0A8E: CD E5 0A  CMP D_0AE5            
  $0A91: F0 11     BEQ L_0AA4            
  $0A93: A0 02     LDY #$02              
  $0A95: A2 40     LDX #$40               ; '@'
  $0A97: A9 32     LDA #$32               ; '2'
  $0A99: 20 5F 0E  JSR L_0E5F            
  $0A9C: A9 01     LDA #$01              
  $0A9E: 8D E7 0A  STA D_0AE7            
  $0AA1: 4C B7 0A  JMP L_0AB7            
L_0AA4:
  $0AA4: A9 FF     LDA #$FF              
  $0AA6: 8D 56 CF  STA $CF56             
  $0AA9: A0 05     LDY #$05              
  $0AAB: A2 17     LDX #$17              
  $0AAD: A9 32     LDA #$32               ; '2'
  $0AAF: 20 5F 0E  JSR L_0E5F            
  $0AB2: A9 00     LDA #$00              
  $0AB4: 8D E7 0A  STA D_0AE7            
L_0AB7:
  $0AB7: A2 13     LDX #$13              
  $0AB9: 86 18     STX $18               
  $0ABB: A9 32     LDA #$32               ; '2'
  $0ABD: 85 19     STA $19               
  $0ABF: A2 0C     LDX #$0C              
  $0AC1: 8E E6 0A  STX D_0AE6            
L_0AC4:
  $0AC4: AD E7 0A  LDA D_0AE7            
  $0AC7: 20 05 19  JSR L_1905            
  $0ACA: 20 E8 18  JSR L_18E8            
  $0ACD: 20 77 13  JSR L_1377            
  $0AD0: CE E6 0A  DEC D_0AE6            
  $0AD3: D0 EF     BNE L_0AC4            
  $0AD5: A9 0B     LDA #$0B              
  $0AD7: 8D 11 D0  STA VIC_CTRL1         
  $0ADA: 20 18 36  JSR L_3618            
  $0ADD: AD 56 CF  LDA $CF56             
  $0AE0: D0 06     BNE ST_PILOT_CLIPBOARD
  $0AE2: 4C 74 0E  JMP L_0E74            
D_0AE5:
  $0AE5:  .byte $00                                    ; |.|
D_0AE6:
  $0AE6:  .byte $00                                    ; |.|
D_0AE7:
  $0AE7:  .byte $00                                    ; |.|
ST_PILOT_CLIPBOARD:
  $0AE8: A9 E0     LDA #$E0              
  $0AEA: 85 3D     STA $3D               
  $0AEC: A0 00     LDY #$00              
  $0AEE: 84 30     STY $30               
  $0AF0: 20 58 8F  JSR $8F58             
  $0AF3: A0 01     LDY #$01              
  $0AF5: 84 30     STY $30               
  $0AF7: 20 58 8F  JSR $8F58             
L_0AFA:
  $0AFA: 20 2A 37  JSR L_372A            
  $0AFD: AE 3A CF  LDX PILOT_STATUS      
  $0B00: F0 12     BEQ L_0B14            
  $0B02: A9 0C     LDA #$0C              
  $0B04: 8D 26 D0  STA VIC_SPMC1         
  $0B07: A0 03     LDY #$03              
  $0B09: A2 12     LDX #$12              
  $0B0B: A9 14     LDA #$14              
  $0B0D: 20 30 37  JSR ST_POSITION_CURSOR_SPR
  $0B10: A9 01     LDA #$01              
  $0B12: D0 02     BNE L_0B16            
L_0B14:
  $0B14: A9 04     LDA #$04              
L_0B16:
  $0B16: 85 32     STA $32               
ST_MENU_LOOP:
  $0B18: 20 84 93  JSR BR_CLEAR_DISPLAY  
  $0B1B: AD 3A CF  LDA PILOT_STATUS      
  $0B1E: F0 07     BEQ L_0B27            
  $0B20: A2 AB     LDX #$AB              
  $0B22: A9 15     LDA #$15              
  $0B24: 4C 2B 0B  JMP L_0B2B            
L_0B27:
  $0B27: A2 8F     LDX #$8F              
  $0B29: A9 15     LDA #$15              
L_0B2B:
  $0B2B: 20 C0 93  JSR $93C0             
  $0B2E: A2 3A     LDX #$3A               ; ':'
  $0B30: A9 CF     LDA #$CF              
  $0B32: 20 5D 96  JSR $965D             
  $0B35: A9 06     LDA #$06              
  $0B37: 85 33     STA $33               
  $0B39: A9 02     LDA #$02              
  $0B3B: 85 34     STA $34               
  $0B3D: A9 23     LDA #$23               ; '#'
  $0B3F: 85 35     STA $35               
  $0B41: A9 09     LDA #$09              
  $0B43: 85 36     STA $36               
  $0B45: A2 3A     LDX #$3A               ; ':'
  $0B47: A9 CF     LDA #$CF              
  $0B49: 20 A4 91  JSR $91A4             
  $0B4C: AD 3A CF  LDA PILOT_STATUS      
  $0B4F: F0 04     BEQ L_0B55            
  $0B51: A9 0C     LDA #$0C              
  $0B53: D0 02     BNE L_0B57            
L_0B55:
  $0B55: A9 07     LDA #$07              
L_0B57:
  $0B57: 20 43 18  JSR L_1843            
  $0B5A: A5 10     LDA $10               
  $0B5C: 85 18     STA $18               
  $0B5E: A5 11     LDA $11               
  $0B60: 85 19     STA $19               
  $0B62: 20 58 19  JSR L_1958            
L_0B65:
  $0B65: A5 32     LDA $32               
  $0B67: 20 02 16  JSR L_1602            
  $0B6A: 20 E8 18  JSR L_18E8            
  $0B6D: A5 32     LDA $32               
  $0B6F: 20 F8 18  JSR L_18F8            
  $0B72: 20 76 14  JSR L_1476            
  $0B75: B0 20     BCS L_0B97            
  $0B77: A5 32     LDA $32               
  $0B79: C5 3F     CMP $3F               
  $0B7B: F0 E8     BEQ L_0B65            
  $0B7D: AD 3A CF  LDA PILOT_STATUS      
  $0B80: F0 0D     BEQ L_0B8F            
  $0B82: A5 32     LDA $32               
  $0B84: C9 04     CMP #$04              
  $0B86: D0 07     BNE L_0B8F            
  $0B88: A5 3F     LDA $3F               
  $0B8A: 85 32     STA $32               
  $0B8C: 4C 65 0B  JMP L_0B65            
L_0B8F:
  $0B8F: A5 3F     LDA $3F               
  $0B91: 20 1F 19  JSR L_191F            
  $0B94: 4C 65 0B  JMP L_0B65            
L_0B97:
  $0B97: A5 32     LDA $32               
  $0B99: D0 26     BNE L_0BC1            
  $0B9B: 20 A4 37  JSR L_37A4            
  $0B9E: 20 FF 17  JSR INLINE_LOAD       
  $0BA1: 53 46 00 C0  .inline "SF", $C000
  $0BA5: B0 06     BCS L_0BAD            
  $0BA7: 20 C8 0C  JSR ST_DISPLAY_STATUS_MSG
  $0BAA: 4C 18 0B  JMP ST_MENU_LOOP      
L_0BAD:
  $0BAD: 20 D8 0C  JSR L_0CD8            
  $0BB0: 20 BD 37  JSR ST_DISK_FORMAT    
  $0BB3: F0 06     BEQ L_0BBB            
  $0BB5: 20 B8 0C  JSR L_0CB8            
  $0BB8: 4C 18 0B  JMP ST_MENU_LOOP      
L_0BBB:
  $0BBB: 20 E0 0C  JSR L_0CE0            
  $0BBE: 4C 18 0B  JMP ST_MENU_LOOP      
L_0BC1:
  $0BC1: C9 01     CMP #$01              
  $0BC3: D0 39     BNE L_0BFE            
  $0BC5: A0 02     LDY #$02              
  $0BC7: A2 F9     LDX #$F9              
  $0BC9: A9 16     LDA #$16              
  $0BCB: 20 5F 0E  JSR L_0E5F            
  $0BCE: 20 84 93  JSR BR_CLEAR_DISPLAY  
  $0BD1: A9 03     LDA #$03              
  $0BD3: 85 34     STA $34               
  $0BD5: 85 36     STA $36               
  $0BD7: A9 06     LDA #$06              
  $0BD9: 85 33     STA $33               
  $0BDB: A9 0D     LDA #$0D              
  $0BDD: 85 35     STA $35               
  $0BDF: A2 C8     LDX #$C8              
  $0BE1: A9 15     LDA #$15              
  $0BE3: 20 C0 93  JSR $93C0             
  $0BE6: 20 D0 93  JSR $93D0             
  $0BE9: 20 16 90  JSR $9016             
  $0BEC: 10 03     BPL L_0BF1            
  $0BEE: 4C 18 0B  JMP ST_MENU_LOOP      
L_0BF1:
  $0BF1: A9 00     LDA #$00              
  $0BF3: 8D 3A CF  STA PILOT_STATUS      
  $0BF6: A0 0A     LDY #$0A              
L_0BF8:
  $0BF8: 99 4B CF  STA PILOT_RANK,Y      
  $0BFB: 88        DEY                   
  $0BFC: 10 FA     BPL L_0BF8            
L_0BFE:
  $0BFE: C9 02     CMP #$02              
  $0C00: D0 57     BNE L_0C59            
  $0C02: 20 A4 37  JSR L_37A4            
  $0C05: 2C FF 17  BIT INLINE_LOAD       
  $0C08: EA        NOP                   
  $0C09: EA        NOP                   
  $0C0A: EA        NOP                   
  $0C0B: 38        SEC                   
  $0C0C: B0 06     BCS L_0C14            
  $0C0E: 20 D0 0C  JSR L_0CD0            
  $0C11: 4C 18 0B  JMP ST_MENU_LOOP      
L_0C14:
  $0C14: AD 39 8E  LDA $8E39             
  $0C17: 8D 57 CF  STA MISSION_REGION    
  $0C1A: AD 3A 8E  LDA $8E3A             
  $0C1D: 8D 58 CF  STA $CF58             
  $0C20: AD 3B 8E  LDA $8E3B             
  $0C23: 8D 59 CF  STA $CF59             
  $0C26: AD 3D 8E  LDA $8E3D             
  $0C29: 8D 5A CF  STA $CF5A             
  $0C2C: AD 3C 8E  LDA $8E3C             
  $0C2F: 8D 5B CF  STA $CF5B             
  $0C32: AD 85 CF  LDA $CF85             
  $0C35: 8D 5C CF  STA $CF5C             
  $0C38: A9 DC     LDA #$DC              
  $0C3A: A0 22     LDY #$22               ; '"'
L_0C3C:
  $0C3C: 59 3A CF  EOR PILOT_STATUS,Y    
  $0C3F: 88        DEY                   
  $0C40: 10 FA     BPL L_0C3C            
  $0C42: 8D 5D CF  STA $CF5D             
  $0C45: 20 E8 0C  JSR L_0CE8            
  $0C48: 20 F1 37  JSR ST_DISK_SAVE_PILOT
  $0C4B: F0 06     BEQ L_0C53            
  $0C4D: 20 C0 0C  JSR L_0CC0            
  $0C50: 4C 18 0B  JMP ST_MENU_LOOP      
L_0C53:
  $0C53: 20 F0 0C  JSR L_0CF0            
  $0C56: 4C 18 0B  JMP ST_MENU_LOOP      
L_0C59:
  $0C59: C9 03     CMP #$03              
  $0C5B: F0 03     BEQ L_0C60            
  $0C5D: 4C B2 0C  JMP L_0CB2            
L_0C60:
  $0C60: 20 D7 37  JSR ST_DISK_LOAD_PILOT
  $0C63: 90 06     BCC L_0C6B            
  $0C65: 20 F8 0C  JSR L_0CF8            
  $0C68: 4C 18 0B  JMP ST_MENU_LOOP      
L_0C6B:
  $0C6B: A9 DC     LDA #$DC              
  $0C6D: A0 22     LDY #$22               ; '"'
L_0C6F:
  $0C6F: 59 00 C0  EOR $C000,Y           
  $0C72: 88        DEY                   
  $0C73: 10 FA     BPL L_0C6F            
  $0C75: CD 23 C0  CMP $C023             
  $0C78: F0 06     BEQ L_0C80            
  $0C7A: 20 00 0D  JSR L_0D00            
  $0C7D: 4C 18 0B  JMP ST_MENU_LOOP      
L_0C80:
  $0C80: B9 00 C0  LDA $C000,Y           
  $0C83: 99 3A CF  STA PILOT_STATUS,Y    
  $0C86: C8        INY                   
  $0C87: C0 23     CPY #$23               ; '#'
  $0C89: 90 F5     BCC L_0C80            
  $0C8B: AD 57 CF  LDA MISSION_REGION    
  $0C8E: 8D 39 8E  STA $8E39             
  $0C91: AD 58 CF  LDA $CF58             
  $0C94: 8D 3A 8E  STA $8E3A             
  $0C97: AD 59 CF  LDA $CF59             
  $0C9A: 8D 3B 8E  STA $8E3B             
  $0C9D: AD 5A CF  LDA $CF5A             
  $0CA0: 8D 3D 8E  STA $8E3D             
  $0CA3: AD 5B CF  LDA $CF5B             
  $0CA6: 8D 3C 8E  STA $8E3C             
  $0CA9: AD 5C CF  LDA $CF5C             
  $0CAC: 8D 85 CF  STA $CF85             
  $0CAF: 4C FA 0A  JMP L_0AFA            
L_0CB2:
  $0CB2: 20 2A 37  JSR L_372A            
  $0CB5: 4C 9B 0E  JMP ST_MISSION_OPTIONS
L_0CB8:
  $0CB8: A2 D0     LDX #$D0              
  $0CBA: A9 0D     LDA #$0D              
  $0CBC: 38        SEC                   
  $0CBD: 4C 05 0D  JMP L_0D05            
L_0CC0:
  $0CC0: A2 F3     LDX #$F3              
  $0CC2: A9 0D     LDA #$0D              
  $0CC4: 38        SEC                   
  $0CC5: 4C 05 0D  JMP L_0D05            
ST_DISPLAY_STATUS_MSG:
  $0CC8: A2 7D     LDX #$7D               ; '}'
  $0CCA: A9 0D     LDA #$0D              
  $0CCC: 38        SEC                   
  $0CCD: 4C 05 0D  JMP L_0D05            
L_0CD0:
  $0CD0: A2 90     LDX #$90              
  $0CD2: A9 0D     LDA #$0D              
  $0CD4: 38        SEC                   
  $0CD5: 4C 05 0D  JMP L_0D05            
L_0CD8:
  $0CD8: A2 3C     LDX #$3C               ; '<'
  $0CDA: A9 0D     LDA #$0D              
  $0CDC: 18        CLC                   
  $0CDD: 4C 05 0D  JMP L_0D05            
L_0CE0:
  $0CE0: A2 4E     LDX #$4E               ; 'N'
  $0CE2: A9 0D     LDA #$0D              
  $0CE4: 38        SEC                   
  $0CE5: 4C 05 0D  JMP L_0D05            
L_0CE8:
  $0CE8: A2 60     LDX #$60               ; '`'
  $0CEA: A9 0D     LDA #$0D              
  $0CEC: 18        CLC                   
  $0CED: 4C 05 0D  JMP L_0D05            
L_0CF0:
  $0CF0: A2 6F     LDX #$6F               ; 'o'
  $0CF2: A9 0D     LDA #$0D              
  $0CF4: 38        SEC                   
  $0CF5: 4C 05 0D  JMP L_0D05            
L_0CF8:
  $0CF8: A2 A7     LDX #$A7              
  $0CFA: A9 0D     LDA #$0D              
  $0CFC: 38        SEC                   
  $0CFD: 4C 05 0D  JMP L_0D05            
L_0D00:
  $0D00: A2 11     LDX #$11              
  $0D02: A9 0E     LDA #$0E              
  $0D04: 38        SEC                   
L_0D05:
  $0D05: 08        PHP                   
  $0D06: 48        PHA                   
  $0D07: 8A        TXA                   
  $0D08: 48        PHA                   
  $0D09: A9 01     LDA #$01              
  $0D0B: 85 30     STA $30               
  $0D0D: 20 84 93  JSR BR_CLEAR_DISPLAY  
  $0D10: 68        PLA                   
  $0D11: AA        TAX                   
  $0D12: 68        PLA                   
  $0D13: 20 C0 93  JSR $93C0             
  $0D16: A0 06     LDY #$06              
  $0D18: 84 33     STY $33               
  $0D1A: A0 02     LDY #$02              
  $0D1C: 84 34     STY $34               
  $0D1E: A0 23     LDY #$23               ; '#'
  $0D20: 84 35     STY $35               
  $0D22: A0 09     LDY #$09              
  $0D24: 84 36     STY $36               
  $0D26: 20 D0 93  JSR $93D0             
  $0D29: 20 58 19  JSR L_1958            
  $0D2C: 28        PLP                   
  $0D2D: 90 0C     BCC L_0D3B            
  $0D2F: A0 02     LDY #$02              
  $0D31: A2 EA     LDX #$EA              
  $0D33: A9 31     LDA #$31               ; '1'
  $0D35: 20 5F 0E  JSR L_0E5F            
  $0D38: 20 59 14  JSR L_1459            
L_0D3B:
  $0D3B: 60        RTS                   
  $0D3C:  .byte $05                                    ; |.|
  $0D3D:  .text "Formatting Disk."
  $0D4D:  .byte $00, $05                               ; |..|
  $0D4F:  .text "Format complete."
  $0D5F:  .byte $00, $05                               ; |..|
  $0D61:  .text "Saving Pilot."
  $0D6E:  .byte $00, $05                               ; |..|
  $0D70:  .text "Pilot saved."
  $0D7C:  .byte $00, $02                               ; |..|
  $0D7E:  .text "Not a Blank Disk."
  $0D8F:  .byte $00, $02                               ; |..|
  $0D91:  .text "Not a Formatted Disk."
  $0DA6:  .byte $00, $02                               ; |..|
  $0DA8:  .text "There are no pilots saved on this disk."
  $0DCF:  .byte $00, $02                               ; |..|
  $0DD1:  .text "Format error. Disk not formatted."
  $0DF2:  .byte $00, $02                               ; |..|
  $0DF4:  .text "Disk error. Pilot not saved."
  $0E10:  .byte $00, $02                               ; |..|
  $0E12:  .text "Load error. Unable to recall pilot."
  $0E35:  .byte $00                                    ; |.|
L_0E36:
  $0E36: A2 07     LDX #$07              
L_0E38:
  $0E38: BD 57 0E  LDA D_0E57,X          
  $0E3B: 9D 98 FA  STA $FA98,X           
  $0E3E: CA        DEX                   
  $0E3F: 10 F7     BPL L_0E38            
  $0E41: A2 27     LDX #$27               ; '''
L_0E43:
  $0E43: A9 53     LDA #$53               ; 'S'
  $0E45: 9D 00 F4  STA $F400,X           
  $0E48: 9D 98 F7  STA $F798,X           
  $0E4B: A9 09     LDA #$09              
  $0E4D: 9D 00 D8  STA $D800,X           
  $0E50: 9D 98 DB  STA $DB98,X           
  $0E53: CA        DEX                   
  $0E54: 10 ED     BPL L_0E43            
  $0E56: 60        RTS                   
D_0E57:
  $0E57:  .byte $00, $55, $AA, $FF, $FF, $AA, $55, $00 ; |.U....U.|
L_0E5F:
  $0E5F: 48        PHA                   
  $0E60: A9 18     LDA #$18              
  $0E62: 85 34     STA $34               
  $0E64: 68        PLA                   
L_0E65:
  $0E65: 84 38     STY $38               
  $0E67: 86 08     STX $08               
  $0E69: 85 09     STA $09               
  $0E6B: A9 00     LDA #$00              
  $0E6D: 85 33     STA $33               
  $0E6F: A4 30     LDY $30               
  $0E71: 4C CB 18  JMP L_18CB            
L_0E74:
  $0E74: A9 01     LDA #$01              
  $0E76: 85 30     STA $30               
  $0E78: A9 00     LDA #$00              
  $0E7A: 8D 15 D0  STA VIC_SPENA         
  $0E7D: A9 A0     LDA #$A0              
  $0E7F: 85 3D     STA $3D               
  $0E81: 20 58 8F  JSR $8F58             
  $0E84: A9 01     LDA #$01              
  $0E86: 20 54 18  JSR L_1854            
  $0E89: A0 02     LDY #$02              
  $0E8B: A2 EA     LDX #$EA              
  $0E8D: A9 31     LDA #$31               ; '1'
  $0E8F: 20 5F 0E  JSR L_0E5F            
  $0E92: 20 58 19  JSR L_1958            
  $0E95: 20 59 14  JSR L_1459            
  $0E98: 4C E0 0E  JMP L_0EE0            
ST_MISSION_OPTIONS:
  $0E9B: A9 00     LDA #$00              
  $0E9D: 85 38     STA $38               
  $0E9F: A9 00     LDA #$00              
  $0EA1: 85 31     STA $31               
L_0EA3:
  $0EA3: A6 31     LDX $31               
  $0EA5: BD 39 8E  LDA $8E39,X           
  $0EA8: 85 32     STA $32               
  $0EAA: E0 02     CPX #$02              
  $0EAC: D0 24     BNE L_0ED2            
  $0EAE: AD 39 8E  LDA $8E39             
  $0EB1: D0 0D     BNE L_0EC0            
  $0EB3: A9 06     LDA #$06              
  $0EB5: 85 31     STA $31               
  $0EB7: 20 9D 13  JSR L_139D            
  $0EBA: A9 02     LDA #$02              
  $0EBC: 85 31     STA $31               
  $0EBE: D0 15     BNE L_0ED5            
L_0EC0:
  $0EC0: AD 3A 8E  LDA $8E3A             
  $0EC3: F0 0D     BEQ L_0ED2            
  $0EC5: A9 05     LDA #$05              
  $0EC7: 85 31     STA $31               
  $0EC9: 20 9D 13  JSR L_139D            
  $0ECC: A9 02     LDA #$02              
  $0ECE: 85 31     STA $31               
  $0ED0: D0 03     BNE L_0ED5            
L_0ED2:
  $0ED2: 20 9D 13  JSR L_139D            
L_0ED5:
  $0ED5: A5 31     LDA $31               
  $0ED7: C9 04     CMP #$04              
  $0ED9: B0 05     BCS L_0EE0            
  $0EDB: E6 31     INC $31               
  $0EDD: 4C A3 0E  JMP L_0EA3            
L_0EE0:
  $0EE0: 20 00 5C  JSR BR_BRIEFING_MAIN  
  $0EE3: A9 04     LDA #$04              
  $0EE5: 85 32     STA $32               
  $0EE7: 4C BD 0F  JMP L_0FBD            
ST_NOTEBOOK_HUB:
  $0EEA: A9 0B     LDA #$0B              
  $0EEC: 8D 11 D0  STA VIC_CTRL1         
  $0EEF: 20 52 14  JSR L_1452            
  $0EF2: A9 B0     LDA #$B0              
  $0EF4: 85 3D     STA $3D               
  $0EF6: 20 58 8F  JSR $8F58             
  $0EF9: AD 56 CF  LDA $CF56             
  $0EFC: D0 04     BNE L_0F02            
  $0EFE: A9 08     LDA #$08              
  $0F00: D0 02     BNE L_0F04            
L_0F02:
  $0F02: A9 0A     LDA #$0A              
L_0F04:
  $0F04: 20 43 18  JSR L_1843            
  $0F07: A5 10     LDA $10               
  $0F09: 85 18     STA $18               
  $0F0B: A5 11     LDA $11               
  $0F0D: 85 19     STA $19               
  $0F0F: A0 00     LDY #$00              
  $0F11: A2 C1     LDX #$C1              
  $0F13: A9 31     LDA #$31               ; '1'
  $0F15: 20 5F 0E  JSR L_0E5F            
  $0F18: AD 56 CF  LDA $CF56             
  $0F1B: D0 0E     BNE L_0F2B            
  $0F1D: A9 0C     LDA #$0C              
  $0F1F: 8D 26 D0  STA VIC_SPMC1         
  $0F22: A0 04     LDY #$04              
  $0F24: A2 0E     LDX #$0E              
  $0F26: A9 0D     LDA #$0D              
  $0F28: 20 30 37  JSR ST_POSITION_CURSOR_SPR
L_0F2B:
  $0F2B: 20 58 19  JSR L_1958            
L_0F2E:
  $0F2E: 20 E8 18  JSR L_18E8            
  $0F31: A5 32     LDA $32               
  $0F33: 20 F8 18  JSR L_18F8            
  $0F36: 20 76 14  JSR L_1476            
  $0F39: B0 1D     BCS L_0F58            
  $0F3B: A5 32     LDA $32               
  $0F3D: C5 3F     CMP $3F               
  $0F3F: F0 ED     BEQ L_0F2E            
  $0F41: AE 56 CF  LDX $CF56             
  $0F44: D0 0A     BNE L_0F50            
  $0F46: C9 01     CMP #$01              
  $0F48: D0 06     BNE L_0F50            
  $0F4A: A5 3F     LDA $3F               
  $0F4C: 49 02     EOR #$02              
  $0F4E: 85 32     STA $32               
L_0F50:
  $0F50: A5 3F     LDA $3F               
  $0F52: 20 1F 19  JSR L_191F            
  $0F55: 4C 2E 0F  JMP L_0F2E            
L_0F58:
  $0F58: A9 0B     LDA #$0B              
  $0F5A: 8D 11 D0  STA VIC_CTRL1         
  $0F5D: 20 2A 37  JSR L_372A            
  $0F60: A5 32     LDA $32               
  $0F62: D0 0B     BNE L_0F6F            
  $0F64: AD 56 CF  LDA $CF56             
  $0F67: F0 03     BEQ L_0F6C            
  $0F69: 4C E8 0A  JMP ST_PILOT_CLIPBOARD
L_0F6C:
  $0F6C: 4C A9 09  JMP ST_AIRCRAFT_ID_QUIZ
L_0F6F:
  $0F6F: C9 01     CMP #$01              
  $0F71: D0 19     BNE L_0F8C            
  $0F73: A9 E0     LDA #$E0              
  $0F75: 85 3D     STA $3D               
  $0F77: A0 00     LDY #$00              
  $0F79: 84 30     STY $30               
  $0F7B: 20 58 8F  JSR $8F58             
  $0F7E: A0 01     LDY #$01              
  $0F80: 84 30     STY $30               
  $0F82: 20 58 8F  JSR $8F58             
  $0F85: A9 02     LDA #$02              
  $0F87: 85 31     STA $31               
  $0F89: 4C A3 0E  JMP L_0EA3            
L_0F8C:
  $0F8C: C9 02     CMP #$02              
  $0F8E: D0 29     BNE L_0FB9            
  $0F90: A9 0B     LDA #$0B              
  $0F92: 8D 11 D0  STA VIC_CTRL1         
  $0F95: 20 52 14  JSR L_1452            
  $0F98: A9 A0     LDA #$A0              
  $0F9A: 85 3D     STA $3D               
  $0F9C: 20 58 8F  JSR $8F58             
  $0F9F: A9 00     LDA #$00              
  $0FA1: 8D 15 D0  STA VIC_SPENA         
  $0FA4: 20 B4 32  JSR ST_PRINT_INTEL_BRIEF
  $0FA7: A0 02     LDY #$02              
  $0FA9: A2 EA     LDX #$EA              
  $0FAB: A9 31     LDA #$31               ; '1'
  $0FAD: 20 5F 0E  JSR L_0E5F            
  $0FB0: 20 58 19  JSR L_1958            
  $0FB3: 20 59 14  JSR L_1459            
  $0FB6: 4C EA 0E  JMP ST_NOTEBOOK_HUB   
L_0FB9:
  $0FB9: C9 03     CMP #$03              
  $0FBB: D0 29     BNE ST_WEAPONS_LOADOUT
L_0FBD:
  $0FBD: A9 0B     LDA #$0B              
  $0FBF: 8D 11 D0  STA VIC_CTRL1         
  $0FC2: 20 52 14  JSR L_1452            
  $0FC5: A9 A0     LDA #$A0              
  $0FC7: 85 3D     STA $3D               
  $0FC9: 20 58 8F  JSR $8F58             
  $0FCC: A9 00     LDA #$00              
  $0FCE: 8D 15 D0  STA VIC_SPENA         
  $0FD1: 20 B6 34  JSR ST_PRINT_MISSION_BRIEF
  $0FD4: A0 02     LDY #$02              
  $0FD6: A2 EA     LDX #$EA              
  $0FD8: A9 31     LDA #$31               ; '1'
  $0FDA: 20 5F 0E  JSR L_0E5F            
  $0FDD: 20 58 19  JSR L_1958            
  $0FE0: 20 59 14  JSR L_1459            
  $0FE3: 4C EA 0E  JMP ST_NOTEBOOK_HUB   
ST_WEAPONS_LOADOUT:
  $0FE6: A9 00     LDA #$00              
  $0FE8: 85 C6     STA $C6               
  $0FEA: A2 00     LDX #$00              
  $0FEC: 20 C6 FF  JSR KERNAL_CHKIN      
  $0FEF: A0 03     LDY #$03              
L_0FF1:
  $0FF1: BE 5C 8E  LDX $8E5C,Y           
  $0FF4: BD C3 11  LDA D_11C3,X          
  $0FF7: 99 5C 8E  STA $8E5C,Y           
  $0FFA: 88        DEY                   
  $0FFB: 10 F4     BPL L_0FF1            
  $0FFD: A9 D0     LDA #$D0              
  $0FFF: 85 3D     STA $3D               
  $1001: A0 00     LDY #$00              
  $1003: 84 30     STY $30               
  $1005: 20 58 8F  JSR $8F58             
  $1008: A0 01     LDY #$01              
  $100A: 84 30     STY $30               
  $100C: 20 58 8F  JSR $8F58             
  $100F: A9 04     LDA #$04              
  $1011: 20 54 18  JSR L_1854            
  $1014: A5 10     LDA $10               
  $1016: 8D 5F 13  STA D_135F            
  $1019: A5 11     LDA $11               
  $101B: 8D 60 13  STA D_1360            
  $101E: A9 09     LDA #$09              
  $1020: 20 43 18  JSR L_1843            
  $1023: A5 10     LDA $10               
  $1025: 85 18     STA $18               
  $1027: A5 11     LDA $11               
  $1029: 85 19     STA $19               
  $102B: A9 01     LDA #$01              
  $102D: 20 E1 35  JSR L_35E1            
  $1030: A9 01     LDA #$01              
  $1032: 8D 0F 15  STA D_150F            
  $1035: A9 13     LDA #$13              
  $1037: 85 32     STA $32               
  $1039: A9 00     LDA #$00              
  $103B: 8D 61 13  STA D_1361            
L_103E:
  $103E: 20 52 14  JSR L_1452            
  $1041: 20 84 93  JSR BR_CLEAR_DISPLAY  
  $1044: 18        CLC                   
  $1045: A5 32     LDA $32               
  $1047: 6D 7C 19  ADC D_197C            
  $104A: 0A        ASL A                 
  $104B: A8        TAY                   
  $104C: B9 7D 19  LDA D_197D,Y          
  $104F: AA        TAX                   
  $1050: B9 7E 19  LDA D_197E,Y          
  $1053: 20 C0 93  JSR $93C0             
  $1056: A9 15     LDA #$15              
  $1058: 85 33     STA $33               
  $105A: A9 06     LDA #$06              
  $105C: 85 34     STA $34               
  $105E: A9 26     LDA #$26               ; '&'
  $1060: 85 35     STA $35               
  $1062: A9 0A     LDA #$0A              
  $1064: 85 36     STA $36               
  $1066: 20 D0 93  JSR $93D0             
  $1069: A0 02     LDY #$02              
  $106B: A2 98     LDX #$98              
  $106D: A9 31     LDA #$31               ; '1'
  $106F: 20 5F 0E  JSR L_0E5F            
  $1072: 20 58 19  JSR L_1958            
L_1075:
  $1075: A2 00     LDX #$00              
  $1077: 8E E9 11  STX D_11E9            
L_107A:
  $107A: BD 5C 8E  LDA $8E5C,X           
  $107D: C9 11     CMP #$11              
  $107F: D0 03     BNE L_1084            
  $1081: 8D E9 11  STA D_11E9            
L_1084:
  $1084: E8        INX                   
  $1085: E0 04     CPX #$04              
  $1087: 90 F1     BCC L_107A            
  $1089: A2 00     LDX #$00              
  $108B: 86 31     STX $31               
L_108D:
  $108D: A6 31     LDX $31               
  $108F: BD 5C 8E  LDA $8E5C,X           
  $1092: 0A        ASL A                 
  $1093: 0A        ASL A                 
  $1094: A8        TAY                   
  $1095: B1 18     LDA ($18),Y           
  $1097: 85 08     STA $08               
  $1099: C8        INY                   
  $109A: B1 18     LDA ($18),Y           
  $109C: 85 09     STA $09               
  $109E: A9 03     LDA #$03              
  $10A0: 85 33     STA $33               
  $10A2: A4 31     LDY $31               
  $10A4: C8        INY                   
  $10A5: 84 34     STY $34               
  $10A7: A9 05     LDA #$05              
  $10A9: 85 38     STA $38               
  $10AB: A0 00     LDY #$00              
  $10AD: 20 CB 18  JSR L_18CB            
  $10B0: A0 01     LDY #$01              
  $10B2: 20 CB 18  JSR L_18CB            
  $10B5: E6 31     INC $31               
  $10B7: A5 31     LDA $31               
  $10B9: C9 04     CMP #$04              
  $10BB: 90 D0     BCC L_108D            
  $10BD: 20 84 93  JSR BR_CLEAR_DISPLAY  
  $10C0: A9 64     LDA #$64               ; 'd'
  $10C2: A0 03     LDY #$03              
L_10C4:
  $10C4: BE 5C 8E  LDX $8E5C,Y           
  $10C7: E0 12     CPX #$12              
  $10C9: D0 03     BNE L_10CE            
  $10CB: 18        CLC                   
  $10CC: 69 0F     ADC #$0F              
L_10CE:
  $10CE: 88        DEY                   
  $10CF: 10 F3     BPL L_10C4            
  $10D1: AA        TAX                   
  $10D2: A9 00     LDA #$00              
  $10D4: A0 05     LDY #$05              
  $10D6: 20 4C 8D  JSR $8D4C             
  $10D9: 20 C0 93  JSR $93C0             
  $10DC: A2 D2     LDX #$D2              
  $10DE: A9 15     LDA #$15              
  $10E0: 20 C0 93  JSR $93C0             
  $10E3: A9 05     LDA #$05              
  $10E5: 85 34     STA $34               
  $10E7: 85 36     STA $36               
  $10E9: A9 07     LDA #$07              
  $10EB: 85 33     STA $33               
  $10ED: A9 10     LDA #$10              
  $10EF: 85 35     STA $35               
  $10F1: 20 D0 93  JSR $93D0             
  $10F4: 20 52 14  JSR L_1452            
  $10F7: 20 D0 93  JSR $93D0             
  $10FA: 20 52 14  JSR L_1452            
  $10FD: 20 84 93  JSR BR_CLEAR_DISPLAY  
  $1100: A2 D8     LDX #$D8              
  $1102: A9 15     LDA #$15              
  $1104: AC E9 11  LDY D_11E9            
  $1107: F0 04     BEQ L_110D            
  $1109: A2 EC     LDX #$EC              
  $110B: A9 15     LDA #$15              
L_110D:
  $110D: 20 C0 93  JSR $93C0             
  $1110: A9 13     LDA #$13              
  $1112: 85 34     STA $34               
  $1114: 85 36     STA $36               
  $1116: A9 14     LDA #$14              
  $1118: 85 33     STA $33               
  $111A: A9 27     LDA #$27               ; '''
  $111C: 85 35     STA $35               
  $111E: 20 D0 93  JSR $93D0             
  $1121: 20 52 14  JSR L_1452            
  $1124: 20 D0 93  JSR $93D0             
  $1127: 20 52 14  JSR L_1452            
  $112A: AD E9 11  LDA D_11E9            
  $112D: 8D E2 36  STA D_36E2            
  $1130: 20 E8 18  JSR L_18E8            
  $1133: A5 32     LDA $32               
  $1135: 20 F8 18  JSR L_18F8            
  $1138: 20 E4 FF  JSR KERNAL_GETIN      
  $113B: C9 89     CMP #$89              
  $113D: B0 04     BCS L_1143            
  $113F: C9 85     CMP #$85              
  $1141: B0 6B     BCS L_11AE            
L_1143:
  $1143: 20 76 14  JSR L_1476            
  $1146: B0 2D     BCS L_1175            
  $1148: A5 32     LDA $32               
  $114A: C5 3F     CMP $3F               
  $114C: D0 03     BNE L_1151            
  $114E: 4C 75 10  JMP L_1075            
L_1151:
  $1151: AD E9 11  LDA D_11E9            
  $1154: F0 17     BEQ L_116D            
  $1156: A5 32     LDA $32               
  $1158: C9 11     CMP #$11              
  $115A: D0 11     BNE L_116D            
  $115C: A5 3F     LDA $3F               
  $115E: C9 07     CMP #$07              
  $1160: D0 05     BNE L_1167            
  $1162: 85 32     STA $32               
  $1164: 4C 75 10  JMP L_1075            
L_1167:
  $1167: A5 3F     LDA $3F               
  $1169: 49 02     EOR #$02              
  $116B: 85 32     STA $32               
L_116D:
  $116D: A5 3F     LDA $3F               
  $116F: 20 1F 19  JSR L_191F            
  $1172: 4C 3E 10  JMP L_103E            
L_1175:
  $1175: 20 62 13  JSR L_1362            
  $1178: AD 61 13  LDA D_1361            
  $117B: 20 1F 19  JSR L_191F            
  $117E: 20 62 13  JSR L_1362            
  $1181: A5 3F     LDA $3F               
  $1183: 20 1F 19  JSR L_191F            
  $1186: A5 32     LDA $32               
  $1188: C9 09     CMP #$09              
  $118A: F0 10     BEQ L_119C            
  $118C: C9 13     CMP #$13              
  $118E: F0 5A     BEQ L_11EA            
  $1190: AE 61 13  LDX D_1361            
  $1193: 9D 5C 8E  STA $8E5C,X           
  $1196: C9 11     CMP #$11              
  $1198: D0 02     BNE L_119C            
  $119A: E6 32     INC $32               
L_119C:
  $119C: EE 61 13  INC D_1361            
  $119F: AD 61 13  LDA D_1361            
  $11A2: C9 04     CMP #$04              
  $11A4: 90 05     BCC L_11AB            
  $11A6: A9 00     LDA #$00              
  $11A8: 8D 61 13  STA D_1361            
L_11AB:
  $11AB: 4C 3E 10  JMP L_103E            
L_11AE:
  $11AE: E9 85     SBC #$85              
  $11B0: A8        TAY                   
  $11B1: 20 62 13  JSR L_1362            
  $11B4: AD 61 13  LDA D_1361            
  $11B7: 8C 61 13  STY D_1361            
  $11BA: 20 1F 19  JSR L_191F            
  $11BD: 20 62 13  JSR L_1362            
  $11C0: 4C 75 10  JMP L_1075            
D_11C3:
  $11C3:  .byte $00, $01, $02, $03, $04, $05, $06, $07 ; |........|
  $11CB:  .byte $08, $0A, $0B, $0C, $0D, $0E, $0F, $10 ; |........|
  $11D3:  .byte $11, $12                               ; |..|
D_11D5:
  $11D5:  .byte $00, $01, $02, $03, $04, $05, $06, $07 ; |........|
  $11DD:  .byte $08, $FF, $09, $0A, $0B, $0C, $0D, $0E ; |........|
  $11E5:  .byte $0F, $10, $11, $FF                     ; |....|
D_11E9:
  $11E9:  .byte $00                                    ; |.|
L_11EA:
  $11EA: A0 03     LDY #$03              
L_11EC:
  $11EC: BE 5C 8E  LDX $8E5C,Y           
  $11EF: BD D5 11  LDA D_11D5,X          
  $11F2: 99 5C 8E  STA $8E5C,Y           
  $11F5: 88        DEY                   
  $11F6: 10 F4     BPL L_11EC            
  $11F8: A9 0B     LDA #$0B              
  $11FA: 8D 11 D0  STA VIC_CTRL1         
  $11FD: 20 18 36  JSR L_3618            
  $1200: 20 2A 37  JSR L_372A            
ST_LOAD_THEATER_ASSETS:
  $1203: 20 A4 37  JSR L_37A4            
  $1206: 20 FF 17  JSR INLINE_LOAD       
  $1209: 51 30 00 C0  .inline "Q0", $C000
  $120D: 90 08     BCC L_1217            
  $120F: A9 01     LDA #$01              
  $1211: 20 A6 12  JSR ST_PROMPT_DISK_SWAP
  $1214: 4C 03 12  JMP ST_LOAD_THEATER_ASSETS
L_1217:
  $1217: 20 03 04  JSR $0403             
  $121A: AD 39 8E  LDA $8E39             
  $121D: 09 30     ORA #$30               ; '0'
  $121F: 8D 2F 12  STA D_122F            
  $1222: 8D 3D 12  STA D_123D            
  $1225: 8D 4B 12  STA D_124B            
  $1228: 8D 59 12  STA D_1259            
  $122B: 20 FF 17  JSR INLINE_LOAD       
  $122E: 57 30 00 A0  .inline "W0", $A000
  $1232: A2 00     LDX #$00              
  $1234: A9 A0     LDA #$A0              
  $1236: 20 22 17  JSR RLE_DECOMPRESS    
  $1239: 20 FF 17  JSR INLINE_LOAD       
  $123C: 4D 30 00 78  .inline "M0", $7800
  $1240: A2 00     LDX #$00              
  $1242: A9 78     LDA #$78               ; 'x'
  $1244: 20 22 17  JSR RLE_DECOMPRESS    
  $1247: 20 FF 17  JSR INLINE_LOAD       
  $124A: 4A 30 31 81  .inline "J0", $8131
  $124E: A2 31     LDX #$31               ; '1'
  $1250: A9 81     LDA #$81              
  $1252: 20 22 17  JSR RLE_DECOMPRESS    
  $1255: 20 FF 17  JSR INLINE_LOAD       
  $1258: 46 30 00 C0  .inline "F0", $C000
  $125C: A2 00     LDX #$00              
  $125E: A9 C0     LDA #$C0              
  $1260: 20 22 17  JSR RLE_DECOMPRESS    
  $1263: 18        CLC                   
  $1264: AD 62 8E  LDA $8E62             
  $1267: 69 3F     ADC #$3F               ; '?'
  $1269: 8D 86 12  STA D_1286            
  $126C: AD 6C 8E  LDA $8E6C             
  $126F: C9 02     CMP #$02              
  $1271: B0 02     BCS L_1275            
  $1273: A9 02     LDA #$02              
L_1275:
  $1275: 18        CLC                   
  $1276: 69 3F     ADC #$3F               ; '?'
  $1278: 8D 7F 12  STA D_127F            
  $127B: 20 FF 17  JSR INLINE_LOAD       
  $127E: 5A 41 40 72  .inline "ZA", $7240
  $1282: 20 FF 17  JSR INLINE_LOAD       
  $1285: 5A 41 40 70  .inline "ZA", $7040
  $1289: 20 00 04  JSR $0400             
  $128C: A5 52     LDA $52               
  $128E: 8D 30 03  STA LOAD_VEC_LO       
  $1291: A5 53     LDA $53               
  $1293: 8D 31 03  STA LOAD_VEC_HI       
  $1296: A0 0C     LDY #$0C              
L_1298:
  $1298: 20 77 13  JSR L_1377            
  $129B: 88        DEY                   
  $129C: D0 FA     BNE L_1298            
  $129E: A9 02     LDA #$02              
  $12A0: 20 A6 12  JSR ST_PROMPT_DISK_SWAP
  $12A3: 4C 00 39  JMP IN_STAGE_SIDE2    
ST_PROMPT_DISK_SWAP:
  $12A6: A2 02     LDX #$02              
  $12A8: C9 01     CMP #$01              
  $12AA: D0 0C     BNE L_12B8            
L_12AC:
  $12AC: BD 59 13  LDA D_1359,X          
  $12AF: 9D 34 13  STA D_1334,X          
  $12B2: CA        DEX                   
  $12B3: 10 F7     BPL L_12AC            
  $12B5: 4C C1 12  JMP L_12C1            
L_12B8:
  $12B8: BD 5C 13  LDA D_135C,X          
  $12BB: 9D 34 13  STA D_1334,X          
  $12BE: CA        DEX                   
  $12BF: 10 F7     BPL L_12B8            
L_12C1:
  $12C1: 20 84 93  JSR BR_CLEAR_DISPLAY  
  $12C4: A2 EA     LDX #$EA              
  $12C6: A9 12     LDA #$12              
  $12C8: 20 C0 93  JSR $93C0             
  $12CB: A0 00     LDY #$00              
  $12CD: 84 33     STY $33               
  $12CF: 84 34     STY $34               
  $12D1: A0 27     LDY #$27               ; '''
  $12D3: 84 35     STY $35               
  $12D5: A0 18     LDY #$18              
  $12D7: 84 36     STY $36               
  $12D9: 20 D0 93  JSR $93D0             
  $12DC: A9 1B     LDA #$1B              
  $12DE: 8D 11 D0  STA VIC_CTRL1         
  $12E1: 20 59 14  JSR L_1459            
  $12E4: A9 0B     LDA #$0B              
  $12E6: 8D 11 D0  STA VIC_CTRL1         
  $12E9: 60        RTS                   
  $12EA:  .byte $01, $0D, $0D, $0D, $0D, $0D, $0D, $0D ; |........|
  $12F2:  .byte $0D, $20, $20, $20, $20, $20, $20, $20 ; |.       |
  $12FA:  .text "       Please insert"
  $130E:  .byte $0D, $0D                               ; |..|
  $1310:  .text " Project: Stealth Fighter (TM) side "
D_1334:
  $1334:  .byte $74, $77, $6F, $2C, $0D, $0D, $20, $20 ; |two,..  |
  $133C:  .text "         then press trigger."
  $1358:  .byte $00                                    ; |.|
D_1359:
  $1359:  .byte $6F, $6E, $65                          ; |one|
D_135C:
  $135C:  .byte $74, $77, $6F                          ; |two|
D_135F:
  $135F:  .byte $00                                    ; |.|
D_1360:
  $1360:  .byte $00                                    ; |.|
D_1361:
  $1361:  .byte $00                                    ; |.|
L_1362:
  $1362: AD 5F 13  LDA D_135F            
  $1365: A6 18     LDX $18               
  $1367: 85 18     STA $18               
  $1369: 8E 5F 13  STX D_135F            
  $136C: AD 60 13  LDA D_1360            
  $136F: A6 19     LDX $19               
  $1371: 85 19     STA $19               
  $1373: 8E 60 13  STX D_1360            
  $1376: 60        RTS                   
L_1377:
  $1377: A2 0A     LDX #$0A              
L_1379:
  $1379: 20 80 13  JSR L_1380            
  $137C: CA        DEX                   
  $137D: D0 FA     BNE L_1379            
  $137F: 60        RTS                   
L_1380:
  $1380: AD 12 D0  LDA VIC_RASTER        
  $1383: C9 14     CMP #$14              
  $1385: B0 F9     BCS L_1380            
  $1387: AD 11 D0  LDA VIC_CTRL1         
  $138A: 29 80     AND #$80              
  $138C: D0 F2     BNE L_1380            
L_138E:
  $138E: AD 12 D0  LDA VIC_RASTER        
  $1391: C9 14     CMP #$14              
  $1393: 90 F9     BCC L_138E            
  $1395: AD 11 D0  LDA VIC_CTRL1         
  $1398: 29 80     AND #$80              
  $139A: D0 F2     BNE L_138E            
  $139C: 60        RTS                   
L_139D:
  $139D: A9 10     LDA #$10              
  $139F: 85 33     STA $33               
  $13A1: A9 0E     LDA #$0E              
  $13A3: 85 34     STA $34               
  $13A5: A9 22     LDA #$22               ; '"'
  $13A7: 85 35     STA $35               
  $13A9: A9 16     LDA #$16              
  $13AB: 85 36     STA $36               
  $13AD: A0 00     LDY #$00              
  $13AF: 20 99 18  JSR L_1899            
  $13B2: A0 01     LDY #$01              
  $13B4: 20 99 18  JSR L_1899            
  $13B7: A5 31     LDA $31               
  $13B9: 20 43 18  JSR L_1843            
  $13BC: A6 39     LDX $39               
  $13BE: E4 32     CPX $32               
  $13C0: F0 02     BEQ L_13C4            
  $13C2: B0 03     BCS L_13C7            
L_13C4:
  $13C4: CA        DEX                   
  $13C5: 86 32     STX $32               
L_13C7:
  $13C7: A5 10     LDA $10               
  $13C9: 85 18     STA $18               
  $13CB: A5 11     LDA $11               
  $13CD: 85 19     STA $19               
L_13CF:
  $13CF: 20 52 14  JSR L_1452            
  $13D2: 20 84 93  JSR BR_CLEAR_DISPLAY  
  $13D5: 18        CLC                   
  $13D6: A5 32     LDA $32               
  $13D8: A6 31     LDX $31               
  $13DA: 7D 75 19  ADC D_1975,X          
  $13DD: 0A        ASL A                 
  $13DE: A8        TAY                   
  $13DF: B9 7D 19  LDA D_197D,Y          
  $13E2: AA        TAX                   
  $13E3: B9 7E 19  LDA D_197E,Y          
  $13E6: 20 C0 93  JSR $93C0             
  $13E9: A9 06     LDA #$06              
  $13EB: 85 33     STA $33               
  $13ED: A9 02     LDA #$02              
  $13EF: 85 34     STA $34               
  $13F1: A9 23     LDA #$23               ; '#'
  $13F3: 85 35     STA $35               
  $13F5: A9 09     LDA #$09              
  $13F7: 85 36     STA $36               
  $13F9: 20 D0 93  JSR $93D0             
  $13FC: A0 02     LDY #$02              
  $13FE: A2 98     LDX #$98              
  $1400: A9 31     LDA #$31               ; '1'
  $1402: 20 5F 0E  JSR L_0E5F            
  $1405: A4 30     LDY $30               
  $1407: 20 25 15  JSR L_1525            
  $140A: 20 58 19  JSR L_1958            
L_140D:
  $140D: 20 E8 18  JSR L_18E8            
  $1410: A5 32     LDA $32               
  $1412: 20 F8 18  JSR L_18F8            
  $1415: 20 76 14  JSR L_1476            
  $1418: B0 37     BCS L_1451            
  $141A: A5 32     LDA $32               
  $141C: C5 3F     CMP $3F               
  $141E: F0 ED     BEQ L_140D            
  $1420: A6 31     LDX $31               
  $1422: D0 1C     BNE L_1440            
  $1424: C9 00     CMP #$00              
  $1426: F0 0C     BEQ L_1434            
  $1428: AC 39 8E  LDY $8E39             
  $142B: D0 19     BNE L_1446            
  $142D: A0 01     LDY #$01              
  $142F: 8C 3B 8E  STY $8E3B             
  $1432: D0 12     BNE L_1446            
L_1434:
  $1434: AC 39 8E  LDY $8E39             
  $1437: F0 0D     BEQ L_1446            
  $1439: A0 00     LDY #$00              
  $143B: 8C 3B 8E  STY $8E3B             
  $143E: F0 06     BEQ L_1446            
L_1440:
  $1440: E0 05     CPX #$05              
  $1442: 90 02     BCC L_1446            
  $1444: A2 02     LDX #$02              
L_1446:
  $1446: 9D 39 8E  STA $8E39,X           
  $1449: A5 3F     LDA $3F               
  $144B: 20 1F 19  JSR L_191F            
  $144E: 4C CF 13  JMP L_13CF            
L_1451:
  $1451: 60        RTS                   
L_1452:
  $1452: A5 30     LDA $30               
  $1454: 49 01     EOR #$01              
  $1456: 85 30     STA $30               
  $1458: 60        RTS                   
L_1459:
  $1459: 20 10 15  JSR L_1510            
L_145C:
  $145C: 20 80 13  JSR L_1380            
  $145F: AD 00 DC  LDA CIA1_PRA          
  $1462: 29 10     AND #$10              
  $1464: D0 F6     BNE L_145C            
  $1466: 20 80 13  JSR L_1380            
  $1469: AD 00 DC  LDA CIA1_PRA          
  $146C: 29 10     AND #$10              
  $146E: D0 EC     BNE L_145C            
  $1470: A9 01     LDA #$01              
  $1472: 8D B9 14  STA D_14B9            
  $1475: 60        RTS                   
L_1476:
  $1476: A5 32     LDA $32               
  $1478: 85 3F     STA $3F               
  $147A: AD B9 14  LDA D_14B9            
  $147D: F0 03     BEQ L_1482            
  $147F: 20 10 15  JSR L_1510            
L_1482:
  $1482: A0 00     LDY #$00              
  $1484: 8C B9 14  STY D_14B9            
  $1487: A2 0A     LDX #$0A              
L_1489:
  $1489: 20 80 13  JSR L_1380            
  $148C: AD 00 DC  LDA CIA1_PRA          
  $148F: 29 10     AND #$10              
  $1491: D0 07     BNE L_149A            
  $1493: C8        INY                   
  $1494: C0 02     CPY #$02              
  $1496: B0 18     BCS L_14B0            
  $1498: 90 02     BCC L_149C            
L_149A:
  $149A: A0 00     LDY #$00              
L_149C:
  $149C: CA        DEX                   
  $149D: D0 EA     BNE L_1489            
  $149F: AD 00 DC  LDA CIA1_PRA          
  $14A2: 6A        ROR A                 
  $14A3: 90 2F     BCC L_14D4            
  $14A5: 6A        ROR A                 
  $14A6: 90 12     BCC L_14BA            
  $14A8: 6A        ROR A                 
  $14A9: 90 42     BCC L_14ED            
  $14AB: 6A        ROR A                 
  $14AC: 90 4F     BCC L_14FD            
L_14AE:
  $14AE: 18        CLC                   
  $14AF: 60        RTS                   
L_14B0:
  $14B0: A9 01     LDA #$01              
  $14B2: 8D B9 14  STA D_14B9            
  $14B5: 38        SEC                   
  $14B6: A5 32     LDA $32               
  $14B8: 60        RTS                   
D_14B9:
  $14B9:  .byte $00                                    ; |.|
L_14BA:
  $14BA: AD 0F 15  LDA D_150F            
  $14BD: F0 06     BEQ L_14C5            
  $14BF: A5 32     LDA $32               
  $14C1: C9 09     CMP #$09              
  $14C3: F0 E9     BEQ L_14AE            
L_14C5:
  $14C5: E6 32     INC $32               
  $14C7: A5 32     LDA $32               
  $14C9: C5 39     CMP $39               
  $14CB: B0 18     BCS L_14E5            
  $14CD: 60        RTS                   
L_14CE:
  $14CE: A9 00     LDA #$00              
  $14D0: 85 32     STA $32               
  $14D2: 18        CLC                   
  $14D3: 60        RTS                   
L_14D4:
  $14D4: AD 0F 15  LDA D_150F            
  $14D7: F0 06     BEQ L_14DF            
  $14D9: A5 32     LDA $32               
  $14DB: C9 0A     CMP #$0A              
  $14DD: F0 CF     BEQ L_14AE            
L_14DF:
  $14DF: C6 32     DEC $32               
  $14E1: 30 EB     BMI L_14CE            
  $14E3: 18        CLC                   
  $14E4: 60        RTS                   
L_14E5:
  $14E5: A5 39     LDA $39               
  $14E7: 85 32     STA $32               
  $14E9: C6 32     DEC $32               
  $14EB: 18        CLC                   
  $14EC: 60        RTS                   
L_14ED:
  $14ED: AD 0F 15  LDA D_150F            
  $14F0: F0 BC     BEQ L_14AE            
  $14F2: 38        SEC                   
  $14F3: A5 32     LDA $32               
  $14F5: E9 0A     SBC #$0A              
  $14F7: 90 B5     BCC L_14AE            
  $14F9: 85 32     STA $32               
  $14FB: 18        CLC                   
  $14FC: 60        RTS                   
L_14FD:
  $14FD: AD 0F 15  LDA D_150F            
  $1500: F0 AC     BEQ L_14AE            
  $1502: 18        CLC                   
  $1503: A5 32     LDA $32               
  $1505: 69 0A     ADC #$0A              
  $1507: C9 14     CMP #$14              
  $1509: B0 A3     BCS L_14AE            
  $150B: 85 32     STA $32               
  $150D: 18        CLC                   
  $150E: 60        RTS                   
D_150F:
  $150F:  .byte $00                                    ; |.|
L_1510:
  $1510: 20 80 13  JSR L_1380            
  $1513: AD 00 DC  LDA CIA1_PRA          
  $1516: 29 10     AND #$10              
  $1518: F0 F6     BEQ L_1510            
  $151A: 20 80 13  JSR L_1380            
  $151D: AD 00 DC  LDA CIA1_PRA          
  $1520: 29 10     AND #$10              
  $1522: F0 EC     BEQ L_1510            
  $1524: 60        RTS                   
L_1525:
  $1525: 18        CLC                   
  $1526: AE 39 8E  LDX $8E39             
  $1529: F0 3D     BEQ L_1568            
  $152B: BD 7F 15  LDA D_157F,X          
  $152E: AE 3A 8E  LDX $8E3A             
  $1531: 7D 84 15  ADC D_1584,X          
  $1534: AE 3B 8E  LDX $8E3B             
  $1537: 7D 87 15  ADC D_1587,X          
  $153A: AE 3C 8E  LDX $8E3C             
  $153D: 7D 89 15  ADC D_1589,X          
  $1540: AE 3D 8E  LDX $8E3D             
  $1543: 7D 8C 15  ADC D_158C,X          
  $1546: C9 05     CMP #$05              
  $1548: B0 04     BCS L_154E            
  $154A: A2 00     LDX #$00              
  $154C: F0 1A     BEQ L_1568            
L_154E:
  $154E: C9 0A     CMP #$0A              
  $1550: B0 04     BCS L_1556            
  $1552: A2 01     LDX #$01              
  $1554: D0 12     BNE L_1568            
L_1556:
  $1556: C9 0F     CMP #$0F              
  $1558: B0 04     BCS L_155E            
  $155A: A2 02     LDX #$02              
  $155C: D0 0A     BNE L_1568            
L_155E:
  $155E: C9 14     CMP #$14              
  $1560: B0 04     BCS L_1566            
  $1562: A2 03     LDX #$03              
  $1564: D0 02     BNE L_1568            
L_1566:
  $1566: A2 04     LDX #$04              
L_1568:
  $1568: BD D8 20  LDA D_20D8,X          
  $156B: 85 08     STA $08               
  $156D: BD DD 20  LDA D_20DD,X          
  $1570: 85 09     STA $09               
  $1572: A9 13     LDA #$13              
  $1574: 85 33     STA $33               
  $1576: A9 16     LDA #$16              
  $1578: 85 34     STA $34               
  $157A: A4 30     LDY $30               
  $157C: 4C CB 18  JMP L_18CB            
D_157F:
  $157F:  .byte $00, $00, $01, $03, $05                ; |.....|
D_1584:
  $1584:  .byte $00, $02, $04                          ; |...|
D_1587:
  $1587:  .byte $00, $02                               ; |..|
D_1589:
  $1589:  .byte $00, $03, $06                          ; |...|
D_158C:
  $158C:  .byte $00, $04, $06, $06                     ; |....|
  $1590:  .text "Next Mission Assigned to:"
  $15A9:  .byte $0D, $00, $06                          ; |...|
  $15AC:  .text "Previous Mission Flown by:"
  $15C6:  .byte $0D, $00, $00                          ; |...|
  $15C9:  .text "2nd Lt. "
  $15D1:  .byte $00, $05, $20, $6C, $62, $73, $00, $01 ; |.. lbs..|
  $15D9:  .text " 1x135mm/IR Camera"
  $15EB:  .byte $00, $00, $2A, $3F, $22, $3F, $40, $3D ; |..*?"?@=|
  $15F3:  .byte $21, $21, $25, $60, $5F, $2A, $5B, $5C ; |!!%`_*[\|
  $15FB:  .byte $21, $5D, $5E, $5C, $2A, $2A, $00      ; |!]^\**.|
L_1602:
  $1602: A0 02     LDY #$02              
  $1604: C9 00     CMP #$00              
  $1606: F0 0F     BEQ L_1617            
  $1608: C9 02     CMP #$02              
  $160A: F0 12     BEQ L_161E            
  $160C: C9 03     CMP #$03              
  $160E: F0 15     BEQ L_1625            
  $1610: A2 EA     LDX #$EA              
  $1612: A9 31     LDA #$31               ; '1'
  $1614: 4C 5F 0E  JMP L_0E5F            
L_1617:
  $1617: A2 2C     LDX #$2C               ; ','
  $1619: A9 16     LDA #$16              
  $161B: 4C 5F 0E  JMP L_0E5F            
L_161E:
  $161E: A2 55     LDX #$55               ; 'U'
  $1620: A9 16     LDA #$16              
  $1622: 4C 5F 0E  JMP L_0E5F            
L_1625:
  $1625: A2 7E     LDX #$7E               ; '~'
  $1627: A9 16     LDA #$16              
  $1629: 4C 5F 0E  JMP L_0E5F            
  $162C:  .text "   Insert a blank disk, press trigger.  "
  $1654:  .byte $00                                    ; |.|
  $1655:  .text " Insert a Formatted disk, press trigger."
  $167D:  .byte $00                                    ; |.|
  $167E:  .text " Insert Saved Pilot disk, press trigger."
  $16A6:  .byte $00                                    ; |.|
  $16A7:  .text "AIRCRAFT IDENTIFICATION:                "
  $16CF:  .byte $00                                    ; |.|
  $16D0:  .text "Select correct aircraft, press trigger. "
  $16F8:  .byte $00, $A0, $A0, $D4, $F9, $F0, $E5, $A0 ; |........|
  $1700:  .byte $F9, $EF, $F5, $F2, $A0, $F0, $E9, $EC ; |........|
  $1708:  .byte $EF, $F4, $A7, $F3, $A0, $EE, $E1, $ED ; |........|
  $1710:  .byte $E5, $AC, $A0, $F0, $F2, $E5, $F3, $F3 ; |........|
  $1718:  .byte $A0, $D2, $C5, $D4, $D5, $D2, $CE, $AE ; |........|
  $1720:  .byte $A0, $00                               ; |..|
RLE_DECOMPRESS:
  $1722: 86 06     STX $06               
  $1724: 85 07     STA $07               
  $1726: A0 00     LDY #$00              
  $1728: B1 06     LDA ($06),Y           
  $172A: 8D FA 17  STA D_17FA            
  $172D: C8        INY                   
  $172E: 18        CLC                   
  $172F: B1 06     LDA ($06),Y           
  $1731: 65 06     ADC $06               
  $1733: 85 04     STA $04               
  $1735: 8D FD 17  STA D_17FD            
  $1738: C8        INY                   
  $1739: B1 06     LDA ($06),Y           
  $173B: 65 07     ADC $07               
  $173D: 85 05     STA $05               
  $173F: 8D FE 17  STA D_17FE            
  $1742: C8        INY                   
  $1743: 18        CLC                   
  $1744: B1 06     LDA ($06),Y           
  $1746: 65 06     ADC $06               
  $1748: 85 02     STA $02               
  $174A: C8        INY                   
  $174B: B1 06     LDA ($06),Y           
  $174D: 65 07     ADC $07               
  $174F: 85 03     STA $03               
  $1751: A0 00     LDY #$00              
L_1753:
  $1753: A5 02     LDA $02               
  $1755: D0 02     BNE L_1759            
  $1757: C6 03     DEC $03               
L_1759:
  $1759: C6 02     DEC $02               
  $175B: A5 04     LDA $04               
  $175D: D0 02     BNE L_1761            
  $175F: C6 05     DEC $05               
L_1761:
  $1761: C6 04     DEC $04               
  $1763: B1 02     LDA ($02),Y           
  $1765: 91 04     STA ($04),Y           
  $1767: A5 03     LDA $03               
  $1769: C5 07     CMP $07               
  $176B: D0 E6     BNE L_1753            
  $176D: A5 02     LDA $02               
  $176F: C5 06     CMP $06               
  $1771: D0 E0     BNE L_1753            
  $1773: 18        CLC                   
  $1774: A5 04     LDA $04               
  $1776: 69 05     ADC #$05              
  $1778: 85 02     STA $02               
  $177A: A5 05     LDA $05               
  $177C: 69 00     ADC #$00              
  $177E: 85 03     STA $03               
  $1780: A5 06     LDA $06               
  $1782: 85 04     STA $04               
  $1784: A5 07     LDA $07               
  $1786: 85 05     STA $05               
L_1788:
  $1788: 20 D4 17  JSR L_17D4            
  $178B: CD FA 17  CMP D_17FA            
  $178E: D0 3E     BNE L_17CE            
  $1790: 20 D4 17  JSR L_17D4            
  $1793: 8D FB 17  STA D_17FB            
  $1796: 20 D4 17  JSR L_17D4            
  $1799: 8D FC 17  STA D_17FC            
  $179C: AA        TAX                   
  $179D: AD FB 17  LDA D_17FB            
  $17A0: 20 DF 17  JSR L_17DF            
  $17A3: 20 DF 17  JSR L_17DF            
  $17A6: 20 DF 17  JSR L_17DF            
  $17A9: 20 DF 17  JSR L_17DF            
  $17AC: 4C B6 17  JMP L_17B6            
L_17AF:
  $17AF: 20 D4 17  JSR L_17D4            
  $17B2: 8D FC 17  STA D_17FC            
  $17B5: AA        TAX                   
L_17B6:
  $17B6: E0 00     CPX #$00              
  $17B8: F0 0A     BEQ L_17C4            
  $17BA: AD FB 17  LDA D_17FB            
  $17BD: 20 DF 17  JSR L_17DF            
  $17C0: CA        DEX                   
  $17C1: 4C B6 17  JMP L_17B6            
L_17C4:
  $17C4: AD FC 17  LDA D_17FC            
  $17C7: C9 FF     CMP #$FF              
  $17C9: F0 E4     BEQ L_17AF            
  $17CB: 4C 88 17  JMP L_1788            
L_17CE:
  $17CE: 20 DF 17  JSR L_17DF            
  $17D1: 4C 88 17  JMP L_1788            
L_17D4:
  $17D4: A0 00     LDY #$00              
  $17D6: B1 02     LDA ($02),Y           
  $17D8: E6 02     INC $02               
  $17DA: D0 02     BNE L_17DE            
  $17DC: E6 03     INC $03               
L_17DE:
  $17DE: 60        RTS                   
L_17DF:
  $17DF: A0 00     LDY #$00              
  $17E1: 91 04     STA ($04),Y           
  $17E3: E6 04     INC $04               
  $17E5: D0 02     BNE L_17E9            
  $17E7: E6 05     INC $05               
L_17E9:
  $17E9: A4 05     LDY $05               
  $17EB: CC FE 17  CPY D_17FE            
  $17EE: D0 09     BNE L_17F9            
  $17F0: A4 04     LDY $04               
  $17F2: CC FD 17  CPY D_17FD            
  $17F5: D0 02     BNE L_17F9            
  $17F7: 68        PLA                   
  $17F8: 68        PLA                   
L_17F9:
  $17F9: 60        RTS                   
D_17FA:
  $17FA:  .byte $00                                    ; |.|
D_17FB:
  $17FB:  .byte $00                                    ; |.|
D_17FC:
  $17FC:  .byte $00                                    ; |.|
D_17FD:
  $17FD:  .byte $00                                    ; |.|
D_17FE:
  $17FE:  .byte $00                                    ; |.|
INLINE_LOAD:
  $17FF: 68        PLA                   
  $1800: 85 FD     STA $FD               
  $1802: 68        PLA                   
  $1803: 85 FE     STA $FE               
  $1805: A0 01     LDY #$01              
  $1807: B1 FD     LDA ($FD),Y           
  $1809: 8D 41 18  STA D_1841            
  $180C: C8        INY                   
  $180D: B1 FD     LDA ($FD),Y           
  $180F: 8D 42 18  STA D_1842            
  $1812: A9 00     LDA #$00              
  $1814: A2 08     LDX #$08              
  $1816: A8        TAY                   
  $1817: 20 BA FF  JSR KERNAL_SETLFS     
  $181A: A2 41     LDX #$41               ; 'A'
  $181C: A0 18     LDY #$18              
  $181E: A9 02     LDA #$02              
  $1820: 20 BD FF  JSR KERNAL_SETNAM     
  $1823: A0 03     LDY #$03              
  $1825: B1 FD     LDA ($FD),Y           
  $1827: AA        TAX                   
  $1828: C8        INY                   
  $1829: B1 FD     LDA ($FD),Y           
  $182B: A8        TAY                   
  $182C: A9 00     LDA #$00              
  $182E: 20 D5 FF  JSR KERNAL_LOAD       
  $1831: 08        PHP                   
  $1832: 18        CLC                   
  $1833: A5 FD     LDA $FD               
  $1835: 69 05     ADC #$05              
  $1837: 85 FD     STA $FD               
  $1839: 90 02     BCC L_183D            
  $183B: E6 FE     INC $FE               
L_183D:
  $183D: 28        PLP                   
  $183E: 6C FD 00  JMP ($00FD)            ; indirect jump
D_1841:
  $1841:  .byte $44                                    ; |D|
D_1842:
  $1842:  .byte $43                                    ; |C|
L_1843:
  $1843: 18        CLC                   
  $1844: 69 05     ADC #$05              
  $1846: 20 54 18  JSR L_1854            
  $1849: 85 39     STA $39               
  $184B: A5 10     LDA $10               
  $184D: 85 16     STA $16               
  $184F: A5 11     LDA $11               
  $1851: 85 17     STA $17               
  $1853: 60        RTS                   
L_1854:
  $1854: 0A        ASL A                 
  $1855: AA        TAX                   
  $1856: BD 7D 19  LDA D_197D,X          
  $1859: 85 10     STA $10               
  $185B: BD 7E 19  LDA D_197E,X          
  $185E: 85 11     STA $11               
  $1860: A0 00     LDY #$00              
  $1862: 84 3E     STY $3E               
L_1864:
  $1864: A4 3E     LDY $3E               
  $1866: B1 10     LDA ($10),Y           
  $1868: 85 08     STA $08               
  $186A: C8        INY                   
  $186B: B1 10     LDA ($10),Y           
  $186D: F0 25     BEQ L_1894            
  $186F: 85 09     STA $09               
  $1871: C8        INY                   
  $1872: B1 10     LDA ($10),Y           
  $1874: 85 33     STA $33               
  $1876: C8        INY                   
  $1877: B1 10     LDA ($10),Y           
  $1879: 4A        LSR A                 
  $187A: 4A        LSR A                 
  $187B: 4A        LSR A                 
  $187C: 85 34     STA $34               
  $187E: B1 10     LDA ($10),Y           
  $1880: 29 07     AND #$07              
  $1882: 85 38     STA $38               
  $1884: C8        INY                   
  $1885: 84 3E     STY $3E               
  $1887: A0 00     LDY #$00              
  $1889: 20 CB 18  JSR L_18CB            
  $188C: A0 01     LDY #$01              
  $188E: 20 CB 18  JSR L_18CB            
  $1891: 4C 64 18  JMP L_1864            
L_1894:
  $1894: A5 3E     LDA $3E               
  $1896: 4A        LSR A                 
  $1897: 4A        LSR A                 
  $1898: 60        RTS                   
L_1899:
  $1899: A0 00     LDY #$00              
  $189B: 20 A0 18  JSR L_18A0            
  $189E: A0 01     LDY #$01              
L_18A0:
  $18A0: 84 3B     STY $3B               
  $18A2: A5 34     LDA $34               
  $18A4: 85 37     STA $37               
L_18A6:
  $18A6: A4 3B     LDY $3B               
  $18A8: 20 8D 8E  JSR $8E8D             
  $18AB: A6 33     LDX $33               
  $18AD: A9 00     LDA #$00              
  $18AF: A8        TAY                   
L_18B0:
  $18B0: 91 0A     STA ($0A),Y           
  $18B2: 91 0E     STA ($0E),Y           
  $18B4: C8        INY                   
  $18B5: E4 35     CPX $35               
  $18B7: F0 03     BEQ L_18BC            
  $18B9: E8        INX                   
  $18BA: D0 F4     BNE L_18B0            
L_18BC:
  $18BC: A5 34     LDA $34               
  $18BE: C5 36     CMP $36               
  $18C0: F0 04     BEQ L_18C6            
  $18C2: E6 34     INC $34               
  $18C4: D0 E0     BNE L_18A6            
L_18C6:
  $18C6: A5 37     LDA $37               
  $18C8: 85 34     STA $34               
  $18CA: 60        RTS                   
L_18CB:
  $18CB: 86 3A     STX $3A               
  $18CD: 20 8D 8E  JSR $8E8D             
  $18D0: A0 00     LDY #$00              
L_18D2:
  $18D2: B1 08     LDA ($08),Y           
  $18D4: F0 0F     BEQ L_18E5            
  $18D6: 29 7F     AND #$7F              
  $18D8: AA        TAX                   
  $18D9: BD A3 8E  LDA $8EA3,X           
  $18DC: 91 0A     STA ($0A),Y           
  $18DE: A5 38     LDA $38               
  $18E0: 91 0E     STA ($0E),Y           
  $18E2: C8        INY                   
  $18E3: D0 ED     BNE L_18D2            
L_18E5:
  $18E5: A6 3A     LDX $3A               
  $18E7: 60        RTS                   
L_18E8:
  $18E8: EE 02 19  INC D_1902            
  $18EB: AC 02 19  LDY D_1902            
  $18EE: C0 02     CPY #$02              
  $18F0: D0 05     BNE L_18F7            
  $18F2: A0 00     LDY #$00              
  $18F4: 8C 02 19  STY D_1902            
L_18F7:
  $18F7: 60        RTS                   
L_18F8:
  $18F8: AC 02 19  LDY D_1902            
  $18FB: BE 03 19  LDX D_1903,Y          
  $18FE: 38        SEC                   
  $18FF: 4C 20 19  JMP L_1920            
D_1902:
  $1902:  .byte $00                                    ; |.|
D_1903:
  $1903:  .byte $02, $05                               ; |..|
L_1905:
  $1905: AC 02 19  LDY D_1902            
  $1908: C9 00     CMP #$00              
  $190A: D0 06     BNE L_1912            
  $190C: BE 1B 19  LDX D_191B,Y          
  $190F: 4C 15 19  JMP L_1915            
L_1912:
  $1912: BE 1D 19  LDX D_191D,Y          
L_1915:
  $1915: 38        SEC                   
  $1916: A9 00     LDA #$00              
  $1918: 4C 20 19  JMP L_1920            
D_191B:
  $191B:  .byte $05, $00                               ; |..|
D_191D:
  $191D:  .byte $02, $00                               ; |..|
L_191F:
  $191F: 18        CLC                   
L_1920:
  $1920: 08        PHP                   
  $1921: 86 3A     STX $3A               
  $1923: 0A        ASL A                 
  $1924: 0A        ASL A                 
  $1925: A8        TAY                   
  $1926: B1 18     LDA ($18),Y           
  $1928: 85 08     STA $08               
  $192A: C8        INY                   
  $192B: B1 18     LDA ($18),Y           
  $192D: 85 09     STA $09               
  $192F: C8        INY                   
  $1930: B1 18     LDA ($18),Y           
  $1932: 85 33     STA $33               
  $1934: C8        INY                   
  $1935: B1 18     LDA ($18),Y           
  $1937: 4A        LSR A                 
  $1938: 4A        LSR A                 
  $1939: 4A        LSR A                 
  $193A: 85 34     STA $34               
  $193C: B1 18     LDA ($18),Y           
  $193E: 29 07     AND #$07              
  $1940: 28        PLP                   
  $1941: B0 02     BCS L_1945            
  $1943: 85 3A     STA $3A               
L_1945:
  $1945: A0 00     LDY #$00              
  $1947: 20 8D 8E  JSR $8E8D             
  $194A: A0 00     LDY #$00              
L_194C:
  $194C: B1 08     LDA ($08),Y           
  $194E: F0 07     BEQ L_1957            
  $1950: A5 3A     LDA $3A               
  $1952: 91 0E     STA ($0E),Y           
  $1954: C8        INY                   
  $1955: D0 F5     BNE L_194C            
L_1957:
  $1957: 60        RTS                   
L_1958:
  $1958: A4 30     LDY $30               
  $195A: D0 04     BNE L_1960            
  $195C: A9 CE     LDA #$CE              
  $195E: D0 02     BNE L_1962            
L_1960:
  $1960: A9 DE     LDA #$DE              
L_1962:
  $1962: 8D 18 D0  STA VIC_MEMPTR        
  $1965: A9 D8     LDA #$D8              
  $1967: 8D 16 D0  STA VIC_CTRL2         
  $196A: AD 11 D0  LDA VIC_CTRL1         
  $196D: 09 10     ORA #$10              
  $196F: 29 5F     AND #$5F               ; '_'
  $1971: 8D 11 D0  STA VIC_CTRL1         
  $1974: 60        RTS                   
D_1975:
  $1975:  .byte $12, $17, $1A, $1C, $1F, $22, $38      ; |....."8|
D_197C:
  $197C:  .byte $24                                    ; |$|
D_197D:
  $197D:  .byte $00                                    ; |.|
D_197E:
  $197E:  .byte $00, $F3, $19, $15, $1A, $17, $1A, $19 ; |........|
  $1986:  .byte $1A, $2F, $1A, $45, $1A, $53, $1A, $5D ; |./.E.S.]|
  $198E:  .byte $1A, $6B, $1A, $79, $1A, $69, $1B, $D5 ; |.k.y.i..|
  $1996:  .byte $1A, $EB, $1A, $01, $1B, $53, $1B, $83 ; |.....S..|
  $199E:  .byte $1A, $77, $1B, $E2, $20, $95, $21, $26 ; |.w.. .!&|
  $19A6:  .byte $22, $DA, $22, $76, $23, $FE, $23, $81 ; |"."v#.#.|
  $19AE:  .byte $24, $24, $25, $AB, $25, $1C, $26, $80 ; |$$%.%.&.|
  $19B6:  .byte $26, $F7, $26, $93, $27, $1B, $28, $CF ; |&.&.'.(.|
  $19BE:  .byte $28, $5F, $29, $F5, $29, $6C, $2A, $D4 ; |(_).)l*.|
  $19C6:  .byte $2A, $1F, $2B, $68, $2B, $FE, $2B, $D5 ; |*.+h+.+.|
  $19CE:  .byte $2F, $AE, $2B, $4D, $2C, $96, $2C, $B7 ; |/.+M,.,.|
  $19D6:  .byte $2D, $21, $30, $FC, $2D, $4F, $2E, $97 ; |-!0.-O..|
  $19DE:  .byte $2E, $E5, $2E, $38, $2F, $85, $2F, $E4 ; |...8/./.|
  $19E6:  .text ",,-k-C0f0"
  $19EF:  .byte $B2, $30, $1D, $31, $8D, $1B, $03, $22 ; |.0.1..."|
  $19F7:  .byte $B0, $1B, $0C, $31, $C1, $1B, $09, $39 ; |...1...9|
  $19FF:  .byte $D8, $1B, $05, $49, $F8, $1B, $07, $51 ; |...I...Q|
  $1A07:  .byte $10, $1C, $04, $59, $33, $1C, $07, $61 ; |...Y3..a|
  $1A0F:  .byte $48, $1C, $02, $69, $00, $00, $00, $00 ; |H..i....|
  $1A17:  .byte $00, $00, $65, $1C, $01, $0D, $68, $1C ; |..e...h.|
  $1A1F:  .byte $01, $15, $6B, $1C, $01, $1D, $6E, $1C ; |..k...n.|
  $1A27:  .byte $01, $25, $71, $1C, $01, $2D, $00, $00 ; |.%q..-..|
  $1A2F:  .byte $77, $1C, $13, $78, $86, $1C, $13, $80 ; |w..x....|
  $1A37:  .byte $8C, $1C, $13, $88, $99, $1C, $13, $90 ; |........|
  $1A3F:  .byte $A4, $1C, $13, $98, $00, $00, $B3, $1C ; |........|
  $1A47:  .byte $12, $78, $BC, $1C, $12, $80, $C8, $1C ; |.x......|
  $1A4F:  .byte $12, $88, $00, $00, $D9, $1C, $11, $78 ; |.......x|
  $1A57:  .byte $EA, $1C, $11, $80, $00, $00, $2C, $1D ; |......,.|
  $1A5F:  .byte $11, $78, $3C, $1D, $11, $80, $4E, $1D ; |.x<...N.|
  $1A67:  .byte $11, $88, $00, $00, $60, $1D, $11, $78 ; |....`..x|
  $1A6F:  .byte $6B, $1D, $11, $80, $79, $1D, $11, $88 ; |k...y...|
  $1A77:  .byte $00, $00, $D9, $1C, $11, $78, $EA, $1C ; |.....x..|
  $1A7F:  .byte $11, $80, $00, $00, $8C, $1D, $00, $69 ; |.......i|
  $1A87:  .byte $99, $1D, $00, $71, $A5, $1D, $00, $79 ; |...q...y|
  $1A8F:  .byte $B2, $1D, $00, $81, $C0, $1D, $00, $89 ; |........|
  $1A97:  .byte $CE, $1D, $00, $91, $DC, $1D, $00, $99 ; |........|
  $1A9F:  .byte $EA, $1D, $00, $A1, $FC, $1D, $00, $A9 ; |........|
  $1AA7:  .byte $08, $1E, $00, $B1, $14, $1E, $17, $69 ; |.......i|
  $1AAF:  .byte $23, $1E, $17, $71, $31, $1E, $17, $79 ; |#..q1..y|
  $1AB7:  .byte $40, $1E, $17, $81, $4F, $1E, $17, $89 ; |@...O...|
  $1ABF:  .byte $5F, $1E, $17, $91, $6C, $1E, $17, $99 ; |_...l...|
  $1AC7:  .byte $7A, $1E, $17, $A1, $88, $1E, $17, $A9 ; |z.......|
  $1ACF:  .byte $97, $1E, $17, $B1, $00, $00, $A6, $1E ; |........|
  $1AD7:  .byte $12, $78, $B6, $1E, $12, $80, $C6, $1E ; |.x......|
  $1ADF:  .byte $12, $88, $D6, $1E, $12, $90, $E3, $1E ; |........|
  $1AE7:  .byte $12, $A0, $00, $00, $03, $1F, $0E, $58 ; |.......X|
  $1AEF:  .byte $0F, $1F, $0E, $69, $24, $1F, $0E, $78 ; |...i$..x|
  $1AF7:  .byte $37, $1F, $0E, $88, $45, $1F, $0E, $98 ; |7...E...|
  $1AFF:  .byte $00, $00, $67, $1F, $00, $61, $7A, $1F ; |..g..az.|
  $1B07:  .byte $00, $69, $8D, $1F, $00, $71, $A0, $1F ; |.i...q..|
  $1B0F:  .byte $00, $79, $B3, $1F, $00, $81, $C6, $1F ; |.y......|
  $1B17:  .byte $00, $89, $D9, $1F, $00, $91, $EC, $1F ; |........|
  $1B1F:  .byte $00, $99, $FF, $1F, $00, $A1, $BD, $20 ; |....... |
  $1B27:  .byte $00, $B5, $12, $20, $15, $61, $25, $20 ; |... .a% |
  $1B2F:  .byte $15, $69, $38, $20, $15, $71, $4B, $20 ; |.i8 .qK |
  $1B37:  .byte $15, $79, $5E, $20, $15, $81, $71, $20 ; |.y^ ..q |
  $1B3F:  .byte $15, $89, $84, $20, $15, $91, $97, $20 ; |... ... |
  $1B47:  .byte $15, $99, $AA, $20, $15, $A1, $C8, $20 ; |... ... |
  $1B4F:  .byte $15, $B5, $00, $00, $03, $1F, $0E, $58 ; |.......X|
  $1B57:  .byte $54, $1F, $0E, $68, $24, $1F, $0E, $78 ; |T..h$..x|
  $1B5F:  .byte $37, $1F, $0E, $88, $45, $1F, $0E, $98 ; |7...E...|
  $1B67:  .byte $00, $00, $FA, $1C, $11, $78, $0B, $1D ; |.....x..|
  $1B6F:  .byte $11, $80, $1C, $1D, $11, $88, $00, $00 ; |........|
  $1B77:  .byte $A6, $1E, $12, $78, $B6, $1E, $12, $80 ; |...x....|
  $1B7F:  .byte $C6, $1E, $12, $88, $D6, $1E, $12, $90 ; |........|
  $1B87:  .byte $F3, $1E, $12, $A1, $00, $00           ; |......|
  $1B8D:  .text "Aircraft Identification Incorrect!"
  $1BAF:  .byte $00                                    ; |.|
  $1BB0:  .text "You are assigned"
  $1BC0:  .byte $00                                    ; |.|
  $1BC1:  .text "the following mission:"
  $1BD7:  .byte $00                                    ; |.|
  $1BD8:  .text "REGION OF WORLD: Libya Training"
  $1BF7:  .byte $00                                    ; |.|
  $1BF8:  .text "WORLD TENSION: Cold War"
  $1C0F:  .byte $00                                    ; |.|
  $1C10:  .text "MISSION CATEGORY: Bombing Practice"
  $1C32:  .byte $00                                    ; |.|
  $1C33:  .text "ENEMY QUALITY: Green"
  $1C47:  .byte $00                                    ; |.|
  $1C48:  .text "FLIGHT PERFORMANCE: No Crash"
  $1C64:  .byte $00, $31, $3A, $00, $32, $3A, $00, $33 ; |.1:.2:.3|
  $1C6C:  .byte $3A, $00, $34, $3A, $00, $46, $75, $65 ; |:.4:.Fue|
  $1C74:  .byte $6C, $3A, $00                          ; |l:.|
  $1C77:  .text "Libya Training"
  $1C85:  .byte $00, $4C, $69, $62, $79, $61, $00      ; |.Libya.|
  $1C8C:  .text "Persian Gulf"
  $1C98:  .byte $00                                    ; |.|
  $1C99:  .text "North Cape"
  $1CA3:  .byte $00                                    ; |.|
  $1CA4:  .text "Central Europe"
  $1CB2:  .byte $00                                    ; |.|
  $1CB3:  .text "Cold War"
  $1CBB:  .byte $00                                    ; |.|
  $1CBC:  .text "Limited War"
  $1CC7:  .byte $00                                    ; |.|
  $1CC8:  .text "Conventional War"
  $1CD8:  .byte $00                                    ; |.|
  $1CD9:  .text "Air-Air Missions"
  $1CE9:  .byte $00                                    ; |.|
  $1CEA:  .text "Strike Missions"
  $1CF9:  .byte $00                                    ; |.|
  $1CFA:  .text "Bombing Practice"
  $1D0A:  .byte $00                                    ; |.|
  $1D0B:  .text "Air-Air Practice"
  $1D1B:  .byte $00                                    ; |.|
  $1D1C:  .text "Dress Rehearsal"
  $1D2B:  .byte $00                                    ; |.|
  $1D2C:  .text "Green Opponents"
  $1D3B:  .byte $00                                    ; |.|
  $1D3C:  .text "Regular Opponents"
  $1D4D:  .byte $00                                    ; |.|
  $1D4E:  .text "Veteran Opponents"
  $1D5F:  .byte $00                                    ; |.|
  $1D60:  .text "No Crashes"
  $1D6A:  .byte $00                                    ; |.|
  $1D6B:  .text "Easy Landings"
  $1D78:  .byte $00                                    ; |.|
  $1D79:  .text "Realistic Landings"
  $1D8B:  .byte $00                                    ; |.|
  $1D8C:  .text "F-14D Tomcat"
  $1D98:  .byte $00                                    ; |.|
  $1D99:  .text "F-15C Eagle"
  $1DA4:  .byte $00                                    ; |.|
  $1DA5:  .text "F-16C Falcon"
  $1DB1:  .byte $00                                    ; |.|
  $1DB2:  .text "F/A-18 Hornet"
  $1DBF:  .byte $00                                    ; |.|
  $1DC0:  .text "AV-8B Harrier"
  $1DCD:  .byte $00                                    ; |.|
  $1DCE:  .text "EF-111A Raven"
  $1DDB:  .byte $00                                    ; |.|
  $1DDC:  .text "A-6E Intruder"
  $1DE9:  .byte $00                                    ; |.|
  $1DEA:  .text "A-10A Thunderbolt"
  $1DFB:  .byte $00                                    ; |.|
  $1DFC:  .text "B-1B Bomber"
  $1E07:  .byte $00                                    ; |.|
  $1E08:  .text "E-3C Sentry"
  $1E13:  .byte $00                                    ; |.|
  $1E14:  .text "MiG-21 Fishbed"
  $1E22:  .byte $00                                    ; |.|
  $1E23:  .text "MiG-25 Foxbat"
  $1E30:  .byte $00                                    ; |.|
  $1E31:  .text "MiG-23 Flogger"
  $1E3F:  .byte $00                                    ; |.|
  $1E40:  .text "MiG-29 Fulcrum"
  $1E4E:  .byte $00                                    ; |.|
  $1E4F:  .text "MiG-31 Foxhound"
  $1E5E:  .byte $00                                    ; |.|
  $1E5F:  .text "Su-24 Fencer"
  $1E6B:  .byte $00                                    ; |.|
  $1E6C:  .text "Yak-38 Forger"
  $1E79:  .byte $00                                    ; |.|
  $1E7A:  .text "Su-27 Flanker"
  $1E87:  .byte $00                                    ; |.|
  $1E88:  .text "Tu-26 Backfire"
  $1E96:  .byte $00                                    ; |.|
  $1E97:  .text "Il-76 Mainstay"
  $1EA5:  .byte $00                                    ; |.|
  $1EA6:  .text "Format New Disk"
  $1EB5:  .byte $00                                    ; |.|
  $1EB6:  .text "Start New Pilot"
  $1EC5:  .byte $00                                    ; |.|
  $1EC6:  .text "Save This Pilot"
  $1ED5:  .byte $00                                    ; |.|
  $1ED6:  .text "Recall Pilot"
  $1EE2:  .byte $00                                    ; |.|
  $1EE3:  .text "Begin a Mission"
  $1EF2:  .byte $00, $25, $26, $22, $3D, $60, $2A, $5B ; |.%&"=`*[|
  $1EFA:  .byte $2A, $5C, $3D, $5D, $5D, $3D, $5E, $60 ; |*\=]]=^`|
  $1F02:  .byte $00                                    ; |.|
  $1F03:  .text "GZ OX Leake"
  $1F0E:  .byte $00                                    ; |.|
  $1F0F:  .text "HEKECTD\"E"
  $1F18:  .byte $A7                                    ; |.|
  $1F19:  .text "DQJVVJURDD"
  $1F23:  .byte $00                                    ; |.|
  $1F24:  .text "IXhelligeXce Bbief"
  $1F36:  .byte $00                                    ; |.|
  $1F37:  .text "MiddiZX Bbief"
  $1F44:  .byte $00                                    ; |.|
  $1F45:  .text "Abm YZjb PlaXe"
  $1F53:  .byte $00                                    ; |.|
  $1F54:  .text "Selech NeW MiddiZX"
  $1F66:  .byte $00                                    ; |.|
  $1F67:  .text "4xAIM-9M Sidewindr"
  $1F79:  .byte $00                                    ; |.|
  $1F7A:  .text "3xAIM-120A AMRAAM "
  $1F8C:  .byte $00                                    ; |.|
  $1F8D:  .text "1xAGM-88A HARM    "
  $1F9F:  .byte $00                                    ; |.|
  $1FA0:  .text "2xPenguin-3 ASM   "
  $1FB2:  .byte $00                                    ; |.|
  $1FB3:  .text "1xAGM-84A Harpoon "
  $1FC5:  .byte $00                                    ; |.|
  $1FC6:  .text "2xAGM-65D Maverick"
  $1FD8:  .byte $00                                    ; |.|
  $1FD9:  .text "2xGBU-12 Paveway  "
  $1FEB:  .byte $00                                    ; |.|
  $1FEC:  .text "2xMk 20 Rockeye   "
  $1FFE:  .byte $00                                    ; |.|
  $1FFF:  .text "2xDurandal Bomb   "
  $2011:  .byte $00                                    ; |.|
  $2012:  .text "3xMk 82-0 Slick   "
  $2024:  .byte $00                                    ; |.|
  $2025:  .text "3xMk 82-1 Snakeye "
  $2037:  .byte $00                                    ; |.|
  $2038:  .text "2xMk 20 Rockeye II"
  $204A:  .byte $00                                    ; |.|
  $204B:  .text "2xMk 122 Fireye   "
  $205D:  .byte $00                                    ; |.|
  $205E:  .text "2xCBU-72 FAE      "
  $2070:  .byte $00                                    ; |.|
  $2071:  .text "2xMk 35 IN Cluster"
  $2083:  .byte $00                                    ; |.|
  $2084:  .text "1xISC B-1 Minelets"
  $2096:  .byte $00                                    ; |.|
  $2097:  .text "1x135mm/IR Camera "
  $20A9:  .byte $00, $31, $78, $31                     ; |.1x1|
  $20AD:  .text "500 lbs fuel   "
  $20BC:  .byte $00                                    ; |.|
  $20BD:  .text "Change Bay"
  $20C7:  .byte $00                                    ; |.|
  $20C8:  .text "Arming Complete"
  $20D7:  .byte $00                                    ; |.|
D_20D8:
  $20D8:  .byte $69, $78, $87, $96, $A5                ; |ix...|
D_20DD:
  $20DD:  .byte $32, $32, $32, $32, $32, $00           ; |22222.|
  $20E3:  .text "This simulation of expected combat condi"
  $210B:  .text "tions over Libya allows you to experimen"
  $2133:  .text "t with flying and attack methods. To fac"
  $215B:  .text "ilitate learning, enemy weapons inflict "
  $2183:  .text "no damage on you."
  $2194:  .byte $00, $00                               ; |..|
  $2196:  .text "From an aircraft carrier and land bases "
  $21BE:  .text "in the Central Mediterranean, you will f"
  $21E6:  .text "ly missions against Libya, a modestly ar"
  $220E:  .text "med third world nation."
  $2225:  .byte $00, $00, $D9, $EF, $F5, $A7, $EC, $EC ; |........|
  $222D:  .byte $A0, $E2, $E5, $A0, $E6, $EC, $F9, $E9 ; |........|
  $2235:  .byte $EE, $E7, $A0, $E6, $F2, $EF, $ED, $A0 ; |........|
  $223D:  .byte $E2, $E1, $F3, $E5, $F3, $A0           ; |......|
  $2243:  .text "in friendly Arab powers on the south sid"
  $226B:  .text "e of the Gulf. Your mission objectives a"
  $2293:  .text "re in Iran, "
  $229F:  .byte $F4, $E8, $E5, $A0, $F7, $EF, $F2, $EC ; |........|
  $22A7:  .byte $E4, $A7, $F3, $A0, $E6, $EF, $F2, $E5 ; |........|
  $22AF:  .byte $ED, $EF, $F3, $F4, $A0, $F3, $F5, $F0 ; |........|
  $22B7:  .byte $F0, $EF, $F2, $F4, $E5, $F2, $A0      ; |.......|
  $22BE:  .text "of international terrorism."
  $22D9:  .byte $00, $00                               ; |..|
  $22DB:  .text "Stealth missions will be staged from bas"
  $2303:  .text "es in northern Norway. "
  $231A:  .byte $D9, $EF, $F5, $F2, $A0, $F4, $E1, $F2 ; |........|
  $2322:  .byte $E7, $E5, $F4, $F3, $A0, $F7, $E9, $EC ; |........|
  $232A:  .byte $EC, $A0, $E2, $E5, $A0, $E9, $EE, $A0 ; |........|
  $2332:  .byte $D2, $F5, $F3, $F3, $E9, $E1, $A7, $F3 ; |........|
  $233A:  .byte $A0                                    ; |.|
  $233B:  .text "Kola Peninsula, a huge land, sea and air"
  $2363:  .text " military complex."
  $2375:  .byte $00, $00                               ; |..|
  $2377:  .text "NATO bases in Western Europe will suppor"
  $239F:  .text "t your missions "
  $23AF:  .byte $E1, $E7, $E1, $E9, $EE, $F3, $F4, $A0 ; |........|
  $23B7:  .byte $F4, $E8, $E5, $A0, $F7, $EF, $F2, $EC ; |........|
  $23BF:  .byte $E4, $A7, $F3, $A0, $EC, $E1, $F2, $E7 ; |........|
  $23C7:  .byte $E5, $F3, $F4, $A0                     ; |....|
  $23CB:  .text "military force: the Warsaw Pact in Easte"
  $23F3:  .text "rn Europe."
  $23FD:  .byte $00, $00                               ; |..|
  $23FF:  .text "Hard-line diplomacy and international te"
  $2427:  .text "rrorism have increased world tension. Ho"
  $244F:  .text "wever, military forces remain on peaceti"
  $2477:  .text "me alert."
  $2480:  .byte $00, $00                               ; |..|
  $2482:  .text "The diplomatic situation has deteriorate"
  $24AA:  .text "d to the point where nations are using l"
  $24D2:  .text "imited military action in this region. O"
  $24FA:  .text "pposing military forces are now on alert"
  $2522:  .byte $2E, $00, $00                          ; |...|
  $2525:  .text "Full scale conventional (non-nuclear) wa"
  $254D:  .text "r has begun in this region. Enemy milita"
  $2575:  .text "ry forces are ready for battle, or alrea"
  $259D:  .text "dy in action."
  $25AA:  .byte $00, $00                               ; |..|
  $25AC:  .text "You must destroy covertly the assigned e"
  $25D4:  .text "nemy aircraft. Try to keep your identity"
  $25FC:  .text " secret throughout the mission."
  $261B:  .byte $00, $00                               ; |..|
  $261D:  .text "Photo-recon and occasional clandestine s"
  $2645:  .text "trike missions on various ground targets"
  $266D:  .text " will be required."
  $267F:  .byte $00, $00                               ; |..|
  $2681:  .text "The training and proficiency of enemy pe"
  $26A9:  .text "rsonnel is very low. Their equipment is "
  $26D1:  .text "often outdated and poorly maintained."
  $26F6:  .byte $00, $00                               ; |..|
  $26F8:  .text "Opposing personnel have up-to-date equip"
  $2720:  .text "ment and training. However, they have li"
  $2748:  .text "ttle combat experience. This causes slow"
  $2770:  .text " reactions and errors in judgment."
  $2792:  .byte $00, $00                               ; |..|
  $2794:  .text "The enemy has the latest equipment and f"
  $27BC:  .text "ield upgrades. Enemy personnel are all c"
  $27E4:  .text "ombat veterans. They can be expected to "
  $280C:  .text "react quickly."
  $281A:  .byte $00, $00                               ; |..|
  $281C:  .text "The plane cannot crash into the ground. "
  $2844:  .text "Instead it rattles and bounces. Any touc"
  $286C:  .text "hdown on a runway is automatically a saf"
  $2894:  .text "e landing. The airframe is especially re"
  $28BC:  .text "sistant to damage."
  $28CE:  .byte $00, $00                               ; |..|
  $28D0:  .text "For a safe touchdown, your airspeed shou"
  $28F8:  .text "ld be under 300 kts, pitch between -9@ u"
  $2920:  .text "p to 45@, roll no greater than 45@, and "
  $2948:  .text "a modest descent rate."
  $295E:  .byte $00, $00                               ; |..|
  $2960:  .text "A safe touchdown requires that your airs"
  $2988:  .text "peed be under 200 kts, pitch between 0@ "
  $29B0:  .text "to 20@, roll no greater than 16@, and a "
  $29D8:  .text "very gentle rate of descent."
  $29F4:  .byte $00, $00                               ; |..|
  $29F6:  .text "Your target will be important, well-defe"
  $2A1E:  .text "nded enemy aircraft that cannot be inter"
  $2A46:  .text "cepted and destroyed by normal means."
  $2A6B:  .byte $00, $00                               ; |..|
  $2A6D:  .text "Frequent strike and occasional photo-rec"
  $2A95:  .text "on missions are required against various"
  $2ABD:  .text " ground installations."
  $2AD3:  .byte $00, $03                               ; |..|
  $2AD5:  .text "Guided Missile:"
  $2AE4:  .byte $0D                                    ; |.|
  $2AE5:  .text "short-range IR"
  $2AF3:  .byte $0D                                    ; |.|
  $2AF4:  .text "air-air weapon."
  $2B03:  .byte $0D                                    ; |.|
  $2B04:  .text "Launch at:"
  $2B0E:  .byte $0D, $B3, $B0, $B0, $A7, $A0, $EF, $F2 ; |........|
  $2B16:  .byte $A0, $E8, $E9, $E7, $E8, $E5, $F2, $AE ; |........|
  $2B1E:  .byte $00, $03                               ; |..|
  $2B20:  .text "Guided Missile:"
  $2B2F:  .byte $0D                                    ; |.|
  $2B30:  .text "medium-range"
  $2B3C:  .byte $0D                                    ; |.|
  $2B3D:  .text "air-air weapon."
  $2B4C:  .byte $0D                                    ; |.|
  $2B4D:  .text "Launch at:"
  $2B57:  .byte $0D, $B3, $B0, $B0, $A7, $A0, $EF, $F2 ; |........|
  $2B5F:  .byte $A0, $E8, $E9, $E7, $E8, $E5, $F2, $AE ; |........|
  $2B67:  .byte $00, $03                               ; |..|
  $2B69:  .text "Guided Missile:"
  $2B78:  .byte $0D                                    ; |.|
  $2B79:  .text "homes on enemy"
  $2B87:  .byte $0D                                    ; |.|
  $2B88:  .text "radars."
  $2B8F:  .byte $0D                                    ; |.|
  $2B90:  .text "Launch at:"
  $2B9A:  .byte $0D, $B1, $AC, $B0, $B0, $B0, $A7, $A0 ; |........|
  $2BA2:  .byte $F4, $EF, $A0, $B6, $B0, $AC, $B0, $B0 ; |........|
  $2BAA:  .byte $B0, $A7, $AE, $00, $03                ; |.....|
  $2BAF:  .text "Guided Missile:"
  $2BBE:  .byte $0D                                    ; |.|
  $2BBF:  .text "vs bunkers, AFVs,"
  $2BD0:  .byte $0D                                    ; |.|
  $2BD1:  .text "ships, missiles."
  $2BE1:  .byte $0D                                    ; |.|
  $2BE2:  .text "Launch at:"
  $2BEC:  .byte $0D, $B5, $B0, $B0, $A7, $A0, $F4, $EF ; |........|
  $2BF4:  .byte $A0, $B3, $B0, $AC, $B0, $B0, $B0, $A7 ; |........|
  $2BFC:  .byte $AE, $00, $03                          ; |...|
  $2BFF:  .text "Guided Missile:"
  $2C0E:  .byte $0D                                    ; |.|
  $2C0F:  .text "direct flight"
  $2C1C:  .byte $0D                                    ; |.|
  $2C1D:  .text "anti-ship weapon."
  $2C2E:  .byte $0D                                    ; |.|
  $2C2F:  .text "Launch at:"
  $2C39:  .byte $0D, $B1, $AC, $B0, $B0, $B0, $A7, $A0 ; |........|
  $2C41:  .byte $F4, $EF, $A0, $B3, $B0, $AC, $B0, $B0 ; |........|
  $2C49:  .byte $B0, $A7, $AE, $00, $03                ; |.....|
  $2C4E:  .text "Laser Guided Bomb:"
  $2C60:  .byte $0D                                    ; |.|
  $2C61:  .text "vs buildings"
  $2C6D:  .byte $0D                                    ; |.|
  $2C6E:  .text "and bunkers."
  $2C7A:  .byte $0D                                    ; |.|
  $2C7B:  .text "Launch at:"
  $2C85:  .byte $0D, $B5, $B0, $B0, $A7, $A0, $F4, $EF ; |........|
  $2C8D:  .byte $A0, $B2, $AC, $B0, $B0, $B0, $A7, $AE ; |........|
  $2C95:  .byte $00, $03                               ; |..|
  $2C97:  .text "Retarded Fall Bomb"
  $2CA9:  .byte $0D                                    ; |.|
  $2CAA:  .text "vs buildings,"
  $2CB7:  .byte $0D                                    ; |.|
  $2CB8:  .text "missiles, ships."
  $2CC8:  .byte $0D                                    ; |.|
  $2CC9:  .text "Drop from:"
  $2CD3:  .byte $0D, $B5, $B0, $B0, $A7, $A0, $F4, $EF ; |........|
  $2CDB:  .byte $A0, $B2, $AC, $B0, $B0, $B0, $A7, $AE ; |........|
  $2CE3:  .byte $00, $03                               ; |..|
  $2CE5:  .text "Retarded Fall Bomb"
  $2CF7:  .byte $0D                                    ; |.|
  $2CF8:  .text "vs missiles"
  $2D03:  .byte $0D                                    ; |.|
  $2D04:  .text "and runways."
  $2D10:  .byte $0D                                    ; |.|
  $2D11:  .text "Drop from:"
  $2D1B:  .byte $0D, $B5, $B0, $B0, $A7, $A0, $F4, $EF ; |........|
  $2D23:  .byte $A0, $B2, $AC, $B0, $B0, $B0, $A7, $AE ; |........|
  $2D2B:  .byte $00, $03                               ; |..|
  $2D2D:  .text "500-frame 135mm"
  $2D3C:  .byte $0D                                    ; |.|
  $2D3D:  .text "photo-recon"
  $2D48:  .byte $0D                                    ; |.|
  $2D49:  .text "cameras."
  $2D51:  .byte $0D                                    ; |.|
  $2D52:  .text "Use from:"
  $2D5B:  .byte $0D, $B2, $B0, $A0, $F4, $EF, $A0, $B2 ; |........|
  $2D63:  .byte $B4, $AC, $B0, $B0, $B0, $A7, $AE, $00 ; |........|
  $2D6B:  .byte $03                                    ; |.|
  $2D6C:  .text "One 250 gallon"
  $2D7A:  .byte $0D                                    ; |.|
  $2D7B:  .text "fuel tank that"
  $2D89:  .byte $0D                                    ; |.|
  $2D8A:  .text "increases fuel"
  $2D98:  .byte $0D                                    ; |.|
  $2D99:  .text "load and range by"
  $2DAA:  .byte $0D                                    ; |.|
  $2DAB:  .text "15 percent."
  $2DB6:  .byte $00, $03                               ; |..|
  $2DB8:  .text "Retarded fall "
  $2DC6:  .byte $0D                                    ; |.|
  $2DC7:  .text "runway pene-"
  $2DD3:  .byte $0D                                    ; |.|
  $2DD4:  .text "trator bomb."
  $2DE0:  .byte $0D                                    ; |.|
  $2DE1:  .text "Drop from:"
  $2DEB:  .byte $0D, $B5, $B0, $B0, $A7, $A0, $F4, $EF ; |........|
  $2DF3:  .byte $A0, $B2, $AC, $B0, $B0, $B0, $A7, $AE ; |........|
  $2DFB:  .byte $00, $03                               ; |..|
  $2DFD:  .text "Free Fall Bomb:"
  $2E0C:  .byte $0D                                    ; |.|
  $2E0D:  .text "buildings, ships,"
  $2E1E:  .byte $0D                                    ; |.|
  $2E1F:  .text "bunkers, missiles."
  $2E31:  .byte $0D                                    ; |.|
  $2E32:  .text "Drop from:"
  $2E3C:  .byte $0D, $B2, $AC, $B0, $B0, $B0, $A7, $A0 ; |........|
  $2E44:  .byte $F4, $EF, $A0, $B8, $AC, $B0, $B0, $B0 ; |........|
  $2E4C:  .byte $A7, $AE, $00, $03                     ; |....|
  $2E50:  .text "Retarded Fall Bomb"
  $2E62:  .byte $0D                                    ; |.|
  $2E63:  .text "vs buildings "
  $2E70:  .byte $0D                                    ; |.|
  $2E71:  .text "and ships."
  $2E7B:  .byte $0D                                    ; |.|
  $2E7C:  .text "Drop from:"
  $2E86:  .byte $0D, $B5, $B0, $B0, $A7, $A0, $F4, $EF ; |........|
  $2E8E:  .byte $A0, $B2, $AC, $B0, $B0, $B0, $A7, $AE ; |........|
  $2E96:  .byte $00, $03                               ; |..|
  $2E98:  .text "Laser Guided Bomb"
  $2EA9:  .byte $0D                                    ; |.|
  $2EAA:  .text "cluster: bunkers"
  $2EBA:  .byte $0D                                    ; |.|
  $2EBB:  .text "and buildings."
  $2EC9:  .byte $0D                                    ; |.|
  $2ECA:  .text "Launch at:"
  $2ED4:  .byte $0D, $B5, $B0, $B0, $A7, $A0, $F4, $EF ; |........|
  $2EDC:  .byte $A0, $B2, $AC, $B0, $B0, $B0, $A7, $AE ; |........|
  $2EE4:  .byte $00, $03                               ; |..|
  $2EE6:  .text "Free Fall Bomb:"
  $2EF5:  .byte $0D                                    ; |.|
  $2EF6:  .text "buildings, ships,"
  $2F07:  .byte $0D                                    ; |.|
  $2F08:  .text "bunkers, missiles."
  $2F1A:  .byte $0D                                    ; |.|
  $2F1B:  .text "Drop from:"
  $2F25:  .byte $0D, $B2, $AC, $B0, $B0, $B0, $A7, $A0 ; |........|
  $2F2D:  .byte $F4, $EF, $A0, $B8, $AC, $B0, $B0, $B0 ; |........|
  $2F35:  .byte $A7, $AE, $00, $03                     ; |....|
  $2F39:  .text "Retarded Fall FAE"
  $2F4A:  .byte $0D                                    ; |.|
  $2F4B:  .text "vs bunkers and"
  $2F59:  .byte $0D                                    ; |.|
  $2F5A:  .text "submarine pens."
  $2F69:  .byte $0D                                    ; |.|
  $2F6A:  .text "Drop from:"
  $2F74:  .byte $0D, $B5, $B0, $B0, $A7, $A0, $F4, $EF ; |........|
  $2F7C:  .byte $A0, $B2, $AC, $B0, $B0, $B0, $A7, $AE ; |........|
  $2F84:  .byte $00, $03                               ; |..|
  $2F86:  .text "Retarded Fall Bomb"
  $2F98:  .byte $0D                                    ; |.|
  $2F99:  .text "vs buildings,"
  $2FA6:  .byte $0D                                    ; |.|
  $2FA7:  .text "bunkers, missiles."
  $2FB9:  .byte $0D                                    ; |.|
  $2FBA:  .text "Drop from:"
  $2FC4:  .byte $0D, $B5, $B0, $B0, $A7, $A0, $F4, $EF ; |........|
  $2FCC:  .byte $A0, $B2, $AC, $B0, $B0, $B0, $A7, $AE ; |........|
  $2FD4:  .byte $00, $03                               ; |..|
  $2FD6:  .text "Guided Missile:"
  $2FE5:  .byte $0D                                    ; |.|
  $2FE6:  .text "sea-skimming"
  $2FF2:  .byte $0D                                    ; |.|
  $2FF3:  .text "anti-ship weapon."
  $3004:  .byte $0D                                    ; |.|
  $3005:  .text "Launch at:"
  $300F:  .byte $0D, $B3, $B0, $B0, $A7, $A0, $F4, $EF ; |........|
  $3017:  .byte $A0, $B3, $B0, $AC, $B0, $B0, $B0, $A7 ; |........|
  $301F:  .byte $AE, $00, $02, $0D                     ; |....|
  $3023:  .text "   Selects next"
  $3032:  .byte $0D                                    ; |.|
  $3033:  .text "    weapon bay."
  $3042:  .byte $00, $02, $0D                          ; |...|
  $3045:  .text "    Preflight"
  $3052:  .byte $0D                                    ; |.|
  $3053:  .text "checkout complete."
  $3065:  .byte $00, $00                               ; |..|
  $3067:  .text "Practice bombing runs against unprotecte"
  $308F:  .text "d targets along the Gulf of Sirte."
  $30B1:  .byte $00, $00                               ; |..|
  $30B3:  .text "Simulated air-to-air combat over Benghaz"
  $30DB:  .text "i and the Benina airbase. No enemy SAMs "
  $3103:  .text "are located in this area."
  $311C:  .byte $00, $00                               ; |..|
  $311E:  .text "A complete simulated mission against Tri"
  $3146:  .text "poli, defended by both enemy surface-to-"
  $316E:  .text "air missiles (SAMs) and fighter aircraft"
  $3196:  .byte $2E, $00                               ; |..|
  $3198:  .text "    Select an option, press trigger.    "
  $31C0:  .byte $00                                    ; |.|
  $31C1:  .text "    Selech aX ZFhiZX, Fbedd hbiggeb.    "
  $31E9:  .byte $00, $20, $20, $20                     ; |.   |
  $31ED:  .text "    Press trigger to continue.       "
  $3212:  .byte $00, $17, $32, $00, $C2, $20, $20, $20 ; |..2..   |
  $321A:  .text "      Correct Identification         "
  $323F:  .byte $00                                    ; |.|
  $3240:  .text "Error  -  Wrong Identification  -  Error"
  $3268:  .byte $00                                    ; |.|
  $3269:  .text "Risk: Low     "
  $3277:  .byte $00                                    ; |.|
  $3278:  .text "Risk: Moderate"
  $3286:  .byte $00                                    ; |.|
  $3287:  .text "Risk: High    "
  $3295:  .byte $00                                    ; |.|
  $3296:  .text "Risk: Extreme "
  $32A4:  .byte $00                                    ; |.|
  $32A5:  .text "Risk: Ultimate"
  $32B3:  .byte $00                                    ; |.|
ST_PRINT_INTEL_BRIEF:
  $32B4: 20 84 93  JSR BR_CLEAR_DISPLAY  
  $32B7: A2 4F     LDX #$4F               ; 'O'
  $32B9: A9 33     LDA #$33               ; '3'
  $32BB: 20 C0 93  JSR $93C0             
  $32BE: A2 6E     LDX #$6E               ; 'n'
  $32C0: A9 33     LDA #$33               ; '3'
  $32C2: 20 C0 93  JSR $93C0             
  $32C5: AE 4C 8E  LDX $8E4C             
  $32C8: AD 4D 8E  LDA $8E4D             
  $32CB: 20 C0 93  JSR $93C0             
  $32CE: A2 8B     LDX #$8B              
  $32D0: A9 33     LDA #$33               ; '3'
  $32D2: 20 C0 93  JSR $93C0             
  $32D5: A0 00     LDY #$00              
  $32D7: 8C 4E 33  STY D_334E            
L_32DA:
  $32DA: B9 4F 8E  LDA $8E4F,Y           
  $32DD: F0 25     BEQ L_3304            
  $32DF: C0 00     CPY #$00              
  $32E1: F0 07     BEQ L_32EA            
  $32E3: A2 A1     LDX #$A1              
  $32E5: A9 33     LDA #$33               ; '3'
  $32E7: 20 C0 93  JSR $93C0             
L_32EA:
  $32EA: AC 4E 33  LDY D_334E            
  $32ED: B9 4E 8E  LDA $8E4E,Y           
  $32F0: AA        TAX                   
  $32F1: B9 4F 8E  LDA $8E4F,Y           
  $32F4: 20 C0 93  JSR $93C0             
  $32F7: EE 4E 33  INC D_334E            
  $32FA: EE 4E 33  INC D_334E            
  $32FD: AC 4E 33  LDY D_334E            
  $3300: C0 08     CPY #$08              
  $3302: 90 D6     BCC L_32DA            
L_3304:
  $3304: A2 A5     LDX #$A5              
  $3306: A9 33     LDA #$33               ; '3'
  $3308: 20 C0 93  JSR $93C0             
  $330B: AE 56 8E  LDX $8E56             
  $330E: AD 57 8E  LDA $8E57             
  $3311: 20 C0 93  JSR $93C0             
  $3314: A2 DC     LDX #$DC              
  $3316: A9 33     LDA #$33               ; '3'
  $3318: 20 C0 93  JSR $93C0             
  $331B: AE 58 8E  LDX $8E58             
  $331E: AD 59 8E  LDA $8E59             
  $3321: 20 C0 93  JSR $93C0             
  $3324: A2 3F     LDX #$3F               ; '?'
  $3326: A9 34     LDA #$34               ; '4'
  $3328: 20 C0 93  JSR $93C0             
  $332B: AE 5A 8E  LDX $8E5A             
  $332E: AD 5B 8E  LDA $8E5B             
  $3331: 20 C0 93  JSR $93C0             
  $3334: A2 8F     LDX #$8F              
  $3336: A9 34     LDA #$34               ; '4'
  $3338: 20 C0 93  JSR $93C0             
  $333B: A9 03     LDA #$03              
  $333D: 85 33     STA $33               
  $333F: A9 24     LDA #$24               ; '$'
  $3341: 85 35     STA $35               
  $3343: A9 04     LDA #$04              
  $3345: 85 34     STA $34               
  $3347: A9 12     LDA #$12              
  $3349: 85 36     STA $36               
  $334B: 4C D0 93  JMP $93D0             
D_334E:
  $334E:  .byte $00, $02, $20                          ; |.. |
  $3351:  .text "    INTELLIGENCE BRIEFING:"
  $336B:  .byte $0D, $0D, $00, $01                     ; |....|
  $336F:  .text "Enemy air defenses include "
  $338A:  .byte $00, $01                               ; |..|
  $338C:  .text " radars controlling "
  $33A0:  .byte $00, $01, $2C, $20, $00, $01           ; |.., ..|
  $33A6:  .text " surface-to-air missiles, among other we"
  $33CE:  .text "apons. Enemy "
  $33DB:  .byte $00, $01                               ; |..|
  $33DD:  .text " fighter-interceptors are based at numer"
  $3405:  .text "ous airfields. Enemy SAM crews and fight"
  $342D:  .text "er pilots have a "
  $343E:  .byte $00, $01                               ; |..|
  $3440:  .text " proficiency level. An enemy AEW&C (Airb"
  $3468:  .text "orne Early Warning and Control) plane "
  $348E:  .byte $00, $01                               ; |..|
  $3490:  .text " believed to be present in this area."
  $34B5:  .byte $00                                    ; |.|
ST_PRINT_MISSION_BRIEF:
  $34B6: 20 84 93  JSR BR_CLEAR_DISPLAY  
  $34B9: A2 52     LDX #$52               ; 'R'
  $34BB: A9 35     LDA #$35               ; '5'
  $34BD: 20 C0 93  JSR $93C0             
  $34C0: AE 3E 8E  LDX $8E3E             
  $34C3: AD 3F 8E  LDA $8E3F             
  $34C6: 20 C0 93  JSR $93C0             
  $34C9: AE 42 8E  LDX $8E42             
  $34CC: AD 43 8E  LDA $8E43             
  $34CF: 20 C0 93  JSR $93C0             
  $34D2: AE 40 8E  LDX $8E40             
  $34D5: AD 41 8E  LDA $8E41             
  $34D8: 20 C0 93  JSR $93C0             
  $34DB: A9 03     LDA #$03              
  $34DD: 85 33     STA $33               
  $34DF: A9 24     LDA #$24               ; '$'
  $34E1: 85 35     STA $35               
  $34E3: A9 03     LDA #$03              
  $34E5: 85 34     STA $34               
  $34E7: A9 0C     LDA #$0C              
  $34E9: 85 36     STA $36               
  $34EB: 20 D0 93  JSR $93D0             
  $34EE: 20 84 93  JSR BR_CLEAR_DISPLAY  
  $34F1: A2 6C     LDX #$6C               ; 'l'
  $34F3: A9 35     LDA #$35               ; '5'
  $34F5: 20 C0 93  JSR $93C0             
  $34F8: A2 80     LDX #$80              
  $34FA: A9 35     LDA #$35               ; '5'
  $34FC: 20 C0 93  JSR $93C0             
  $34FF: AE 44 8E  LDX $8E44             
  $3502: AD 45 8E  LDA $8E45             
  $3505: 20 C0 93  JSR $93C0             
  $3508: A2 91     LDX #$91              
  $350A: A9 35     LDA #$35               ; '5'
  $350C: 20 C0 93  JSR $93C0             
  $350F: AE 46 8E  LDX $8E46             
  $3512: AD 47 8E  LDA $8E47             
  $3515: 20 C0 93  JSR $93C0             
  $3518: A2 A0     LDX #$A0              
  $351A: A9 35     LDA #$35               ; '5'
  $351C: 20 C0 93  JSR $93C0             
  $351F: AE 48 8E  LDX $8E48             
  $3522: AD 49 8E  LDA $8E49             
  $3525: 20 C0 93  JSR $93C0             
  $3528: A2 B8     LDX #$B8              
  $352A: A9 35     LDA #$35               ; '5'
  $352C: 20 C0 93  JSR $93C0             
  $352F: AE 4A 8E  LDX $8E4A             
  $3532: AD 4B 8E  LDA $8E4B             
  $3535: 20 C0 93  JSR $93C0             
  $3538: A2 DB     LDX #$DB              
  $353A: A9 35     LDA #$35               ; '5'
  $353C: 20 C0 93  JSR $93C0             
  $353F: A9 03     LDA #$03              
  $3541: 85 33     STA $33               
  $3543: A9 25     LDA #$25               ; '%'
  $3545: 85 35     STA $35               
  $3547: A9 0D     LDA #$0D              
  $3549: 85 34     STA $34               
  $354B: A9 12     LDA #$12              
  $354D: 85 36     STA $36               
  $354F: 4C D0 93  JMP $93D0             
  $3552:  .byte $02, $20                               ; |. |
  $3554:  .text "    MISSION BRIEFING:"
  $3569:  .byte $0D, $0D, $00, $02, $20                ; |.... |
  $356E:  .text "    FLIGHT PLAN:"
  $357E:  .byte $0D, $00, $01, $0D                     ; |....|
  $3582:  .text "TAKEOFF: From "
  $3590:  .byte $00, $01, $0D                          ; |...|
  $3593:  .text "LANDING: At "
  $359F:  .byte $00, $01, $0D                          ; |...|
  $35A2:  .text "TIME: This will be a "
  $35B7:  .byte $00, $01                               ; |..|
  $35B9:  .text " mission"
  $35C1:  .byte $0D                                    ; |.|
  $35C2:  .text "FUEL: Minimum required: "
  $35DA:  .byte $00, $01, $20, $6C, $62, $73, $00      ; |.. lbs.|
L_35E1:
  $35E1: 78        SEI                   
  $35E2: A2 7F     LDX #$7F              
  $35E4: 8E 0D DC  STX CIA1_ICR          
  $35E7: AE 0D DC  LDX CIA1_ICR          
  $35EA: AE 14 03  LDX IRQ_VEC_LO        
  $35ED: 8E 1A 36  STX D_361A            
  $35F0: AE 15 03  LDX IRQ_VEC_HI        
  $35F3: 8E 1F 36  STX D_361F            
  $35F6: 0A        ASL A                 
  $35F7: A8        TAY                   
  $35F8: B9 37 36  LDA ST_IRQ_HANDLER_TBL,Y
  $35FB: 8D 14 03  STA IRQ_VEC_LO        
  $35FE: B9 38 36  LDA D_3638,Y          
  $3601: 8D 15 03  STA IRQ_VEC_HI        
  $3604: AD 11 D0  LDA VIC_CTRL1         
  $3607: 29 7F     AND #$7F              
  $3609: 8D 11 D0  STA VIC_CTRL1         
  $360C: A9 00     LDA #$00              
  $360E: 8D 12 D0  STA VIC_RASTER        
  $3611: A9 01     LDA #$01              
  $3613: 8D 1A D0  STA VIC_IMR           
  $3616: 58        CLI                   
  $3617: 60        RTS                   
L_3618:
  $3618: 78        SEI                   
  $3619: A9 00     LDA #$00              
  $361B: 8D 14 03  STA IRQ_VEC_LO        
  $361E: A9 00     LDA #$00              
  $3620: 8D 15 03  STA IRQ_VEC_HI        
  $3623: A9 81     LDA #$81              
  $3625: 8D 0D DC  STA CIA1_ICR          
  $3628: AD 0D DC  LDA CIA1_ICR          
  $362B: A9 00     LDA #$00              
  $362D: 8D 1A D0  STA VIC_IMR           
  $3630: A9 0F     LDA #$0F              
  $3632: 8D 19 D0  STA VIC_IRR           
  $3635: 58        CLI                   
  $3636: 60        RTS                   
ST_IRQ_HANDLER_TBL:
  $3637:  .byte $3B                                    ; |;|
D_3638:
  $3638:  .byte $36, $9A, $36                          ; |6.6|
ST_RASTER_IRQ_SPLIT:
  $363B: AD 12 D0  LDA VIC_RASTER        
  $363E: C9 39     CMP #$39               ; '9'
  $3640: 90 41     BCC L_3683            
  $3642: C9 89     CMP #$89              
  $3644: 90 17     BCC L_365D            
  $3646: A9 00     LDA #$00              
  $3648: 8D 12 D0  STA VIC_RASTER        
  $364B: A9 DE     LDA #$DE              
  $364D: 8D 18 D0  STA VIC_MEMPTR        
  $3650: A9 1B     LDA #$1B              
  $3652: 8D 11 D0  STA VIC_CTRL1         
  $3655: A9 D8     LDA #$D8              
  $3657: 8D 16 D0  STA VIC_CTRL2         
  $365A: 4C D7 36  JMP L_36D7            
L_365D:
  $365D: A9 89     LDA #$89              
  $365F: 8D 12 D0  STA VIC_RASTER        
  $3662: 20 99 36  JSR L_3699            
  $3665: 20 99 36  JSR L_3699            
  $3668: 20 99 36  JSR L_3699            
  $366B: 20 99 36  JSR L_3699            
  $366E: 48        PHA                   
  $366F: 68        PLA                   
  $3670: EA        NOP                   
  $3671: EA        NOP                   
  $3672: A9 C8     LDA #$C8              
  $3674: 8D 16 D0  STA VIC_CTRL2         
  $3677: A9 3B     LDA #$3B               ; ';'
  $3679: 8D 11 D0  STA VIC_CTRL1         
  $367C: A9 D0     LDA #$D0              
  $367E: 8D 18 D0  STA VIC_MEMPTR        
  $3681: D0 54     BNE L_36D7            
L_3683:
  $3683: A9 39     LDA #$39               ; '9'
  $3685: 8D 12 D0  STA VIC_RASTER        
  $3688: A9 DE     LDA #$DE              
  $368A: 8D 18 D0  STA VIC_MEMPTR        
  $368D: A9 1B     LDA #$1B              
  $368F: 8D 11 D0  STA VIC_CTRL1         
  $3692: A9 D8     LDA #$D8              
  $3694: 8D 16 D0  STA VIC_CTRL2         
  $3697: D0 3E     BNE L_36D7            
L_3699:
  $3699: 60        RTS                   
ST_RASTER_IRQ_SPRITES:
  $369A: AD 12 D0  LDA VIC_RASTER        
  $369D: C9 C2     CMP #$C2              
  $369F: 90 1C     BCC L_36BD            
  $36A1: A9 00     LDA #$00              
  $36A3: AE E2 36  LDX D_36E2            
  $36A6: F0 02     BEQ L_36AA            
  $36A8: A9 0C     LDA #$0C              
L_36AA:
  $36AA: 8D 26 D0  STA VIC_SPMC1         
  $36AD: A0 04     LDY #$04              
  $36AF: A2 14     LDX #$14              
  $36B1: A9 13     LDA #$13              
  $36B3: 20 30 37  JSR ST_POSITION_CURSOR_SPR
  $36B6: A9 00     LDA #$00              
  $36B8: 8D 12 D0  STA VIC_RASTER        
  $36BB: F0 1A     BEQ L_36D7            
L_36BD:
  $36BD: 20 9F FF  JSR KERNAL_SCNKEY     
  $36C0: A9 0D     LDA #$0D              
  $36C2: 8D 26 D0  STA VIC_SPMC1         
  $36C5: A0 04     LDY #$04              
  $36C7: A2 01     LDX #$01              
  $36C9: 18        CLC                   
  $36CA: AD 61 13  LDA D_1361            
  $36CD: 69 01     ADC #$01              
  $36CF: 20 30 37  JSR ST_POSITION_CURSOR_SPR
  $36D2: A9 C2     LDA #$C2              
  $36D4: 8D 12 D0  STA VIC_RASTER        
L_36D7:
  $36D7: A9 01     LDA #$01              
  $36D9: 8D 19 D0  STA VIC_IRR           
  $36DC: 68        PLA                   
  $36DD: A8        TAY                   
  $36DE: 68        PLA                   
  $36DF: AA        TAX                   
  $36E0: 68        PLA                   
  $36E1: 40        RTI                   
D_36E2:
  $36E2:  .byte $00                                    ; |.|
ST_INIT_SPRITE_BANKS:
  $36E3: A0 00     LDY #$00              
  $36E5: A9 FF     LDA #$FF              
L_36E7:
  $36E7: 99 00 E4  STA $E400,Y           
  $36EA: C8        INY                   
  $36EB: C0 0C     CPY #$0C              
  $36ED: D0 F8     BNE L_36E7            
  $36EF: A9 00     LDA #$00              
L_36F1:
  $36F1: 99 00 E4  STA $E400,Y           
  $36F4: C8        INY                   
  $36F5: C0 40     CPY #$40               ; '@'
  $36F7: D0 F8     BNE L_36F1            
  $36F9: A0 00     LDY #$00              
  $36FB: A9 90     LDA #$90              
L_36FD:
  $36FD: 99 F8 F3  STA $F3F8,Y           
  $3700: 99 F8 F7  STA $F7F8,Y           
  $3703: C8        INY                   
  $3704: C0 08     CPY #$08              
  $3706: D0 F5     BNE L_36FD            
  $3708: A0 00     LDY #$00              
  $370A: 98        TYA                   
L_370B:
  $370B: 99 00 D0  STA VIC_SP0X,Y        
  $370E: C8        INY                   
  $370F: C0 11     CPY #$11              
  $3711: D0 F8     BNE L_370B            
  $3713: A9 00     LDA #$00              
  $3715: 8D 1A D0  STA VIC_IMR           
  $3718: A9 FF     LDA #$FF              
  $371A: 8D 17 D0  STA VIC_YXPAND        
  $371D: 8D 1D D0  STA VIC_XXPAND        
  $3720: 8D 1B D0  STA VIC_SPBGPR        
  $3723: 8D 15 D0  STA VIC_SPENA         
  $3726: 8D 1C D0  STA VIC_SPMC          
  $3729: 60        RTS                   
L_372A:
  $372A: A9 00     LDA #$00              
  $372C: 8D 15 D0  STA VIC_SPENA         
  $372F: 60        RTS                   
ST_POSITION_CURSOR_SPR:
  $3730: 0A        ASL A                 
  $3731: 0A        ASL A                 
  $3732: 0A        ASL A                 
  $3733: 69 32     ADC #$32               ; '2'
  $3735: 8D 8A 37  STA D_378A            
  $3738: 8A        TXA                   
  $3739: 0A        ASL A                 
  $373A: 0A        ASL A                 
  $373B: 69 0C     ADC #$0C              
  $373D: 8D 89 37  STA D_3789            
  $3740: BE 8B 37  LDX D_378B,Y          
  $3743: 8E 15 D0  STX VIC_SPENA         
  $3746: 98        TYA                   
  $3747: 0A        ASL A                 
  $3748: A8        TAY                   
L_3749:
  $3749: 88        DEY                   
  $374A: 88        DEY                   
  $374B: AD 89 37  LDA D_3789            
  $374E: 0A        ASL A                 
  $374F: 99 00 D0  STA VIC_SP0X,Y        
  $3752: B9 94 37  LDA D_3794,Y          
  $3755: 90 06     BCC L_375D            
  $3757: 0D 10 D0  ORA VIC_MSIGX         
  $375A: 4C 62 37  JMP L_3762            
L_375D:
  $375D: 49 FF     EOR #$FF              
  $375F: 2D 10 D0  AND VIC_MSIGX         
L_3762:
  $3762: 8D 10 D0  STA VIC_MSIGX         
  $3765: AD 8A 37  LDA D_378A            
  $3768: 99 01 D0  STA VIC_SP0Y,Y        
  $376B: C0 02     CPY #$02              
  $376D: D0 0C     BNE L_377B            
  $376F: 18        CLC                   
  $3770: AD 89 37  LDA D_3789            
  $3773: 69 10     ADC #$10              
  $3775: 8D 89 37  STA D_3789            
  $3778: 4C 49 37  JMP L_3749            
L_377B:
  $377B: 18        CLC                   
  $377C: AD 89 37  LDA D_3789            
  $377F: 69 14     ADC #$14              
  $3781: 8D 89 37  STA D_3789            
  $3784: C0 00     CPY #$00              
  $3786: D0 C1     BNE L_3749            
  $3788: 60        RTS                   
D_3789:
  $3789:  .byte $00                                    ; |.|
D_378A:
  $378A:  .byte $00                                    ; |.|
D_378B:
  $378B:  .byte $00, $01, $03, $07, $0F, $1F, $3F, $7F ; |......?.|
  $3793:  .byte $FF                                    ; |.|
D_3794:
  $3794:  .byte $01, $00, $02, $00, $04, $00, $08, $00 ; |........|
  $379C:  .byte $10, $00, $20, $00, $40, $00, $80, $00 ; |.. .@...|
L_37A4:
  $37A4: A9 0F     LDA #$0F              
  $37A6: A2 08     LDX #$08              
  $37A8: A8        TAY                   
  $37A9: 20 BA FF  JSR KERNAL_SETLFS     
  $37AC: A9 02     LDA #$02              
  $37AE: A0 38     LDY #$38               ; '8'
  $37B0: A2 67     LDX #$67               ; 'g'
  $37B2: 20 BD FF  JSR KERNAL_SETNAM     
  $37B5: 20 C0 FF  JSR KERNAL_OPEN       
  $37B8: A9 0F     LDA #$0F              
  $37BA: 4C C3 FF  JMP KERNAL_CLOSE      
ST_DISK_FORMAT:
  $37BD: 20 A4 37  JSR L_37A4            
  $37C0: A9 0F     LDA #$0F              
  $37C2: A2 08     LDX #$08              
  $37C4: A8        TAY                   
  $37C5: 20 BA FF  JSR KERNAL_SETLFS     
  $37C8: A9 13     LDA #$13              
  $37CA: A0 38     LDY #$38               ; '8'
  $37CC: A2 69     LDX #$69               ; 'i'
  $37CE: 20 BD FF  JSR KERNAL_SETNAM     
  $37D1: 20 C0 FF  JSR KERNAL_OPEN       
  $37D4: 4C 2E 38  JMP L_382E            
ST_DISK_LOAD_PILOT:
  $37D7: A9 00     LDA #$00              
  $37D9: A2 08     LDX #$08              
  $37DB: A8        TAY                   
  $37DC: 20 BA FF  JSR KERNAL_SETLFS     
  $37DF: A9 0D     LDA #$0D              
  $37E1: A2 7F     LDX #$7F              
  $37E3: A0 38     LDY #$38               ; '8'
  $37E5: 20 BD FF  JSR KERNAL_SETNAM     
  $37E8: A9 00     LDA #$00              
  $37EA: A2 00     LDX #$00              
  $37EC: A0 C0     LDY #$C0              
  $37EE: 4C D5 FF  JMP KERNAL_LOAD       
ST_DISK_SAVE_PILOT:
  $37F1: A9 0F     LDA #$0F              
  $37F3: A2 08     LDX #$08              
  $37F5: A8        TAY                   
  $37F6: 20 BA FF  JSR KERNAL_SETLFS     
  $37F9: A9 10     LDA #$10              
  $37FB: A0 38     LDY #$38               ; '8'
  $37FD: A2 7C     LDX #$7C               ; '|'
  $37FF: 20 BD FF  JSR KERNAL_SETNAM     
  $3802: 20 C0 FF  JSR KERNAL_OPEN       
  $3805: 20 2E 38  JSR L_382E            
  $3808: A9 0F     LDA #$0F              
  $380A: A2 08     LDX #$08              
  $380C: A0 00     LDY #$00              
  $380E: 20 BA FF  JSR KERNAL_SETLFS     
  $3811: A9 0D     LDA #$0D              
  $3813: A0 38     LDY #$38               ; '8'
  $3815: A2 7F     LDX #$7F              
  $3817: 20 BD FF  JSR KERNAL_SETNAM     
  $381A: A9 3A     LDA #$3A               ; ':'
  $381C: 85 F0     STA $F0               
  $381E: A9 CF     LDA #$CF              
  $3820: 85 F1     STA $F1               
  $3822: A9 F0     LDA #$F0              
  $3824: A2 5E     LDX #$5E               ; '^'
  $3826: A0 CF     LDY #$CF              
  $3828: 20 D8 FF  JSR KERNAL_SAVE       
  $382B: 4C 2E 38  JMP L_382E            
L_382E:
  $382E: 20 E7 FF  JSR KERNAL_CLALL      
  $3831: A9 0F     LDA #$0F              
  $3833: A2 08     LDX #$08              
  $3835: A8        TAY                   
  $3836: 20 BA FF  JSR KERNAL_SETLFS     
  $3839: A9 00     LDA #$00              
  $383B: 20 BD FF  JSR KERNAL_SETNAM     
  $383E: 20 C0 FF  JSR KERNAL_OPEN       
  $3841: A2 0F     LDX #$0F              
  $3843: 20 C6 FF  JSR KERNAL_CHKIN      
  $3846: 20 E4 FF  JSR KERNAL_GETIN      
  $3849: 38        SEC                   
  $384A: E9 30     SBC #$30               ; '0'
  $384C: 0A        ASL A                 
  $384D: 0A        ASL A                 
  $384E: 0A        ASL A                 
  $384F: 0A        ASL A                 
  $3850: 8D 66 38  STA D_3866            
  $3853: 20 E4 FF  JSR KERNAL_GETIN      
  $3856: 38        SEC                   
  $3857: E9 30     SBC #$30               ; '0'
  $3859: 0D 66 38  ORA D_3866            
  $385C: 8D 66 38  STA D_3866            
  $385F: 20 E7 FF  JSR KERNAL_CLALL      
  $3862: AD 66 38  LDA D_3866            
  $3865: 60        RTS                   
D_3866:
  $3866:  .byte $00                                    ; |.|
  $3867:  .text "I0N0:STEALTH PILOT,MPS0:STEALTH PILOT"
