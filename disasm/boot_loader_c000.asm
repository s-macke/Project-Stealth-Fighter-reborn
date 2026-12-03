; File:   build/unpacked/boot_loader_c000.prg (PRG header=$C000, base=$C000-$D7B2)
; Symbols: disasm/symbols/title.json
; Mode:   flow-based recursive descent (group: boot_loader_c000.prg)
; Stats:  559 instructions, 1255 B code (20.7%), 4811 B data/unreached
; Notice: indirect JMP(s) at $C7ED

BOOT_MAIN:
  $C000: 78        SEI                   
  $C001: A9 7F     LDA #$7F              
  $C003: 8D 0D DC  STA CIA1_ICR          
  $C006: 8D 0D DD  STA CIA2_ICR          
  $C009: AD 0D DC  LDA CIA1_ICR          
  $C00C: AD 0D DD  LDA CIA2_ICR          
  $C00F: A9 00     LDA #$00              
  $C011: 8D 1A D0  STA VIC_IMR           
  $C014: A9 0F     LDA #$0F              
  $C016: 8D 19 D0  STA VIC_IRR           
  $C019: 58        CLI                   
  $C01A: A9 80     LDA #$80              
  $C01C: 8D 18 D4  STA SID_MODVOL        
  $C01F: A9 FF     LDA #$FF              
  $C021: 8D 0E D4  STA SID_V3_FREQLO     
  $C024: A9 FF     LDA #$FF              
  $C026: 8D 0F D4  STA SID_V3_FREQHI     
  $C029: A9 80     LDA #$80              
  $C02B: 8D 12 D4  STA SID_V3_CTRL       
  $C02E: A9 00     LDA #$00              
  $C030: 85 C6     STA $C6               
  $C032: 20 90 FF  JSR KERNAL_SETMSG     
  $C035: A9 08     LDA #$08              
  $C037: 20 D2 FF  JSR KERNAL_CHROUT     
  $C03A: 20 AE C7  JSR TT_INLINE_LOAD    
  $C03D: 4D 53 00 08  .inline "MS", $0800
  $C041: 20 AE C7  JSR TT_INLINE_LOAD    
  $C044: 43 52 00 CB  .inline "CR", $CB00
  $C048: AD 1B D4  LDA SID_OSC3          
  $C04B: 8D 04 DD  STA CIA2_TALO         
  $C04E: 8D 05 DD  STA CIA2_TAHI         
  $C051: A9 11     LDA #$11              
  $C053: 8D 0E DD  STA CIA2_CRA          
  $C056: A9 FF     LDA #$FF              
  $C058: 8D 04 DD  STA CIA2_TALO         
  $C05B: 8D 05 DD  STA CIA2_TAHI         
  $C05E: 20 64 C3  JSR BOOT_INSTALL_IRQ  
  $C061: A9 00     LDA #$00              
  $C063: 8D 15 D0  STA VIC_SPENA         
  $C066: 8D 20 D0  STA VIC_BORDER        
  $C069: 8D 21 D0  STA VIC_BG0           
  $C06C: A9 F7     LDA #$F7              
  $C06E: 8D 18 D0  STA VIC_MEMPTR        
  $C071: A9 03     LDA #$03              
  $C073: 8D 00 DD  STA CIA2_PRA          
  $C076: 20 4D C2  JSR BOOT_CLEAR_TEXT_SCR
  $C079: A9 1B     LDA #$1B              
  $C07B: 8D 11 D0  STA VIC_CTRL1         
  $C07E: A9 C8     LDA #$C8              
  $C080: 8D 16 D0  STA VIC_CTRL2         
  $C083: 20 FC C1  JSR BOOT_SHOW_CREDITS_PAGE
  $C086: A9 C8     LDA #$C8              
  $C088: 8D E0 C3  STA D_C3E0            
L_C08B:
  $C08B: AD E0 C3  LDA D_C3E0            
  $C08E: D0 FB     BNE L_C08B            
  $C090: A9 20     LDA #$20               ; ' '
  $C092: 20 F5 C2  JSR BOOT_PRINT_CHAR   
  $C095: 20 13 C2  JSR BOOT_SHOW_TECH_ORDER
  $C098: 20 AE C7  JSR TT_INLINE_LOAD    
  $C09B: 44 33 00 81  .inline "D3", $8100
  $C09F: 20 AE C7  JSR TT_INLINE_LOAD    
  $C0A2: 57 44 FB 97  .inline "WD", $97FB
  $C0A6: 20 AE C7  JSR TT_INLINE_LOAD    
  $C0A9: 54 54 00 20  .inline "TT", $2000
  $C0AD: 20 0C 08  JSR SID_SILENCE       
  $C0B0: A9 01     LDA #$01              
  $C0B2: 8D E1 C3  STA D_C3E1            
  $C0B5: A9 00     LDA #$00              
  $C0B7: 8D 20 D0  STA VIC_BORDER        
  $C0BA: 20 77 C2  JSR BOOT_SCROLL_TEXT_PAGE
  $C0BD: A9 20     LDA #$20               ; ' '
  $C0BF: 20 F5 C2  JSR BOOT_PRINT_CHAR   
  $C0C2: 20 00 81  JSR BLUEPRINT_MAIN    
  $C0C5: A9 36     LDA #$36               ; '6'
  $C0C7: 85 01     STA CPU_PORT          
  $C0C9: A9 00     LDA #$00              
  $C0CB: 85 23     STA $23               
  $C0CD: A9 8C     LDA #$8C              
  $C0CF: 85 24     STA $24               
  $C0D1: A9 00     LDA #$00              
  $C0D3: 85 25     STA $25               
  $C0D5: A9 4C     LDA #$4C               ; 'L'
  $C0D7: 85 26     STA $26               
  $C0D9: A0 00     LDY #$00              
L_C0DB:
  $C0DB: B1 23     LDA ($23),Y           
  $C0DD: 91 25     STA ($25),Y           
  $C0DF: C8        INY                   
  $C0E0: D0 F9     BNE L_C0DB            
  $C0E2: E6 24     INC $24               
  $C0E4: E6 26     INC $26               
  $C0E6: A5 26     LDA $26               
  $C0E8: C9 80     CMP #$80              
  $C0EA: D0 EF     BNE L_C0DB            
  $C0EC: A9 02     LDA #$02              
  $C0EE: 8D 00 DD  STA CIA2_PRA          
  $C0F1: 20 00 20  JSR TITLE_MAIN        
L_C0F4:
  $C0F4: A9 00     LDA #$00              
  $C0F6: 8D 15 D0  STA VIC_SPENA         
  $C0F9: 8D 20 D0  STA VIC_BORDER        
  $C0FC: 8D 21 D0  STA VIC_BG0           
  $C0FF: A9 2B     LDA #$2B               ; '+'
  $C101: 8D 11 D0  STA VIC_CTRL1         
  $C104: A2 FF     LDX #$FF              
  $C106: 9A        TXS                   
  $C107: 20 00 08  JSR SID_INIT          
  $C10A: A9 01     LDA #$01              
  $C10C: 8D 00 DD  STA CIA2_PRA          
  $C10F: A9 38     LDA #$38               ; '8'
  $C111: 8D 18 D0  STA VIC_MEMPTR        
  $C114: A9 C8     LDA #$C8              
  $C116: 8D 16 D0  STA VIC_CTRL2         
  $C119: 78        SEI                   
  $C11A: A9 32     LDA #$32               ; '2'
  $C11C: 85 01     STA CPU_PORT          
  $C11E: A0 00     LDY #$00              
L_C120:
  $C120: A9 20     LDA #$20               ; ' '
  $C122: 99 00 8C  STA $8C00,Y           
  $C125: 99 00 8D  STA $8D00,Y           
  $C128: 99 00 8E  STA $8E00,Y           
  $C12B: 99 00 8F  STA $8F00,Y           
  $C12E: B9 00 CB  LDA D_CB00,Y          
  $C131: 99 00 A0  STA $A000,Y           
  $C134: B9 00 CC  LDA D_CC00,Y          
  $C137: 99 00 A1  STA $A100,Y           
  $C13A: B9 00 CD  LDA D_CD00,Y          
  $C13D: 99 00 A2  STA $A200,Y           
  $C140: C8        INY                   
  $C141: D0 DD     BNE L_C120            
  $C143: A2 00     LDX #$00              
  $C145: A9 A0     LDA #$A0              
  $C147: 20 F2 C7  JSR BOOT_RLE_DECOMPRESS
  $C14A: A2 94     LDX #$94              
  $C14C: A9 C6     LDA #$C6              
  $C14E: 86 21     STX $21               
  $C150: 85 22     STA $22               
  $C152: A2 00     LDX #$00              
  $C154: A9 A0     LDA #$A0              
  $C156: 8E FA C1  STX D_C1FA            
  $C159: 86 23     STX $23               
  $C15B: 8D FB C1  STA D_C1FB            
  $C15E: 85 24     STA $24               
L_C160:
  $C160: A0 00     LDY #$00              
  $C162: B1 21     LDA ($21),Y           
  $C164: F0 59     BEQ L_C1BF            
  $C166: C9 0D     CMP #$0D              
  $C168: F0 3E     BEQ L_C1A8            
  $C16A: C9 60     CMP #$60               ; '`'
  $C16C: 90 02     BCC L_C170            
  $C16E: E9 60     SBC #$60               ; '`'
L_C170:
  $C170: 0A        ASL A                 
  $C171: 26 26     ROL $26               
  $C173: 0A        ASL A                 
  $C174: 26 26     ROL $26               
  $C176: 0A        ASL A                 
  $C177: 26 26     ROL $26               
  $C179: 85 25     STA $25               
  $C17B: A5 26     LDA $26               
  $C17D: 29 07     AND #$07              
  $C17F: 09 D8     ORA #$D8              
  $C181: 85 26     STA $26               
  $C183: A0 00     LDY #$00              
L_C185:
  $C185: B1 25     LDA ($25),Y           
  $C187: 51 23     EOR ($23),Y           
  $C189: 91 23     STA ($23),Y           
  $C18B: C8        INY                   
  $C18C: C0 08     CPY #$08              
  $C18E: 90 F5     BCC L_C185            
  $C190: 18        CLC                   
  $C191: A5 23     LDA $23               
  $C193: 69 08     ADC #$08              
  $C195: 85 23     STA $23               
  $C197: A5 24     LDA $24               
  $C199: 69 00     ADC #$00              
  $C19B: 85 24     STA $24               
L_C19D:
  $C19D: E6 21     INC $21               
  $C19F: D0 BF     BNE L_C160            
  $C1A1: E6 22     INC $22               
  $C1A3: D0 BB     BNE L_C160            
  $C1A5: 4C 60 C1  JMP L_C160            
L_C1A8:
  $C1A8: 18        CLC                   
  $C1A9: AD FA C1  LDA D_C1FA            
  $C1AC: 69 40     ADC #$40               ; '@'
  $C1AE: 8D FA C1  STA D_C1FA            
  $C1B1: 85 23     STA $23               
  $C1B3: AD FB C1  LDA D_C1FB            
  $C1B6: 69 01     ADC #$01              
  $C1B8: 8D FB C1  STA D_C1FB            
  $C1BB: 85 24     STA $24               
  $C1BD: D0 DE     BNE L_C19D            
L_C1BF:
  $C1BF: A9 36     LDA #$36               ; '6'
  $C1C1: 85 01     STA CPU_PORT          
  $C1C3: 58        CLI                   
  $C1C4: A9 3B     LDA #$3B               ; ';'
  $C1C6: 8D 11 D0  STA VIC_CTRL1         
  $C1C9: A0 00     LDY #$00              
  $C1CB: 98        TYA                   
L_C1CC:
  $C1CC: 99 00 CE  STA D_CE00,Y          
  $C1CF: 99 00 CF  STA D_CF00,Y          
  $C1D2: C8        INY                   
  $C1D3: D0 F7     BNE L_C1CC            
L_C1D5:
  $C1D5: B9 EA C1  LDA D_C1EA,Y          
  $C1D8: 99 3B CF  STA D_CF3B,Y          
  $C1DB: C8        INY                   
  $C1DC: C0 10     CPY #$10              
  $C1DE: 90 F5     BCC L_C1D5            
  $C1E0: 20 AE C7  JSR TT_INLINE_LOAD    
  $C1E3: 53 54 00 09  .inline "ST", $0900
  $C1E7: 4C 00 09  JMP $0900             
D_C1EA:
  $C1EA:  .byte $0F                                    ; |.|
  $C1EB:  .text "Erase Me       "
D_C1FA:
  $C1FA:  .byte $00                                    ; |.|
D_C1FB:
  $C1FB:  .byte $00                                    ; |.|
BOOT_SHOW_CREDITS_PAGE:
  $C1FC: 20 0C 08  JSR SID_SILENCE       
  $C1FF: A9 01     LDA #$01              
  $C201: 8D E1 C3  STA D_C3E1            
  $C204: 20 77 C2  JSR BOOT_SCROLL_TEXT_PAGE
  $C207: 20 0C 08  JSR SID_SILENCE       
  $C20A: A2 ED     LDX #$ED              
  $C20C: A9 C3     LDA #$C3              
  $C20E: A0 01     LDY #$01              
  $C210: 4C 2A C2  JMP L_C22A            
BOOT_SHOW_TECH_ORDER:
  $C213: 20 0C 08  JSR SID_SILENCE       
  $C216: A9 01     LDA #$01              
  $C218: 8D E1 C3  STA D_C3E1            
  $C21B: 20 77 C2  JSR BOOT_SCROLL_TEXT_PAGE
  $C21E: 20 0C 08  JSR SID_SILENCE       
  $C221: A2 8F     LDX #$8F              
  $C223: A9 C4     LDA #$C4              
  $C225: A0 01     LDY #$01              
  $C227: 4C 2A C2  JMP L_C22A            
L_C22A:
  $C22A: 86 27     STX $27               
  $C22C: 85 28     STA $28               
  $C22E: 8C F4 C2  STY D_C2F4            
L_C231:
  $C231: A0 00     LDY #$00              
  $C233: B1 27     LDA ($27),Y           
  $C235: F0 15     BEQ L_C24C            
  $C237: C9 08     CMP #$08              
  $C239: B0 05     BCS L_C240            
  $C23B: 85 2B     STA $2B               
  $C23D: 4C 43 C2  JMP L_C243            
L_C240:
  $C240: 20 C0 C2  JSR L_C2C0            
L_C243:
  $C243: E6 27     INC $27               
  $C245: D0 02     BNE L_C249            
  $C247: E6 28     INC $28               
L_C249:
  $C249: 4C 31 C2  JMP L_C231            
L_C24C:
  $C24C: 60        RTS                   
BOOT_CLEAR_TEXT_SCR:
  $C24D: A0 00     LDY #$00              
L_C24F:
  $C24F: A9 20     LDA #$20               ; ' '
  $C251: 99 00 3C  STA $3C00,Y           
  $C254: 99 00 3D  STA $3D00,Y           
  $C257: 99 00 3E  STA $3E00,Y           
  $C25A: 99 00 3F  STA $3F00,Y           
  $C25D: A9 01     LDA #$01              
  $C25F: 99 00 D8  STA $D800,Y           
  $C262: 99 00 D9  STA $D900,Y           
  $C265: 99 00 DA  STA $DA00,Y           
  $C268: 99 00 DB  STA $DB00,Y           
  $C26B: C8        INY                   
  $C26C: D0 E1     BNE L_C24F            
  $C26E: A9 00     LDA #$00              
  $C270: 85 2A     STA $2A               
  $C272: 85 29     STA $29               
  $C274: 4C 29 C3  JMP L_C329            
BOOT_SCROLL_TEXT_PAGE:
  $C277: A9 01     LDA #$01              
  $C279: 85 2B     STA $2B               
  $C27B: A9 00     LDA #$00              
  $C27D: 85 2A     STA $2A               
  $C27F: 85 29     STA $29               
  $C281: 20 29 C3  JSR L_C329            
  $C284: A9 E8     LDA #$E8              
  $C286: 85 27     STA $27               
  $C288: A9 03     LDA #$03              
  $C28A: 85 28     STA $28               
L_C28C:
  $C28C: A9 A0     LDA #$A0              
  $C28E: 20 F5 C2  JSR BOOT_PRINT_CHAR   
  $C291: A9 9D     LDA #$9D              
  $C293: 20 F5 C2  JSR BOOT_PRINT_CHAR   
  $C296: 20 5E C3  JSR L_C35E            
  $C299: A9 20     LDA #$20               ; ' '
  $C29B: 20 F5 C2  JSR BOOT_PRINT_CHAR   
  $C29E: A5 27     LDA $27               
  $C2A0: D0 02     BNE L_C2A4            
  $C2A2: C6 28     DEC $28               
L_C2A4:
  $C2A4: C6 27     DEC $27               
  $C2A6: A5 27     LDA $27               
  $C2A8: 05 28     ORA $28               
  $C2AA: D0 E0     BNE L_C28C            
  $C2AC: A9 00     LDA #$00              
  $C2AE: 85 2A     STA $2A               
  $C2B0: 85 29     STA $29               
  $C2B2: 20 29 C3  JSR L_C329            
  $C2B5: A9 A0     LDA #$A0              
  $C2B7: 20 F5 C2  JSR BOOT_PRINT_CHAR   
  $C2BA: A9 9D     LDA #$9D              
  $C2BC: 20 F5 C2  JSR BOOT_PRINT_CHAR   
  $C2BF: 60        RTS                   
L_C2C0:
  $C2C0: C9 0D     CMP #$0D              
  $C2C2: F0 06     BEQ L_C2CA            
  $C2C4: 20 F5 C2  JSR BOOT_PRINT_CHAR   
  $C2C7: 4C D8 C2  JMP L_C2D8            
L_C2CA:
  $C2CA: A9 20     LDA #$20               ; ' '
  $C2CC: 20 F5 C2  JSR BOOT_PRINT_CHAR   
  $C2CF: A9 00     LDA #$00              
  $C2D1: 85 2A     STA $2A               
  $C2D3: E6 29     INC $29               
  $C2D5: 20 29 C3  JSR L_C329            
L_C2D8:
  $C2D8: A9 A0     LDA #$A0              
  $C2DA: 20 F5 C2  JSR BOOT_PRINT_CHAR   
  $C2DD: A9 9D     LDA #$9D              
  $C2DF: 20 F5 C2  JSR BOOT_PRINT_CHAR   
  $C2E2: AD F4 C2  LDA D_C2F4            
  $C2E5: F0 0C     BEQ L_C2F3            
  $C2E7: 20 5E C3  JSR L_C35E            
  $C2EA: 20 5E C3  JSR L_C35E            
  $C2ED: 20 5E C3  JSR L_C35E            
  $C2F0: 20 5E C3  JSR L_C35E            
L_C2F3:
  $C2F3: 60        RTS                   
D_C2F4:
  $C2F4:  .byte $00                                    ; |.|
BOOT_PRINT_CHAR:
  $C2F5: C9 9D     CMP #$9D              
  $C2F7: D0 11     BNE L_C30A            
  $C2F9: A5 23     LDA $23               
  $C2FB: D0 02     BNE L_C2FF            
  $C2FD: C6 24     DEC $24               
L_C2FF:
  $C2FF: C6 23     DEC $23               
  $C301: A5 25     LDA $25               
  $C303: D0 02     BNE L_C307            
  $C305: C6 26     DEC $26               
L_C307:
  $C307: C6 25     DEC $25               
  $C309: 60        RTS                   
L_C30A:
  $C30A: C9 80     CMP #$80              
  $C30C: B0 06     BCS L_C314            
  $C30E: C9 60     CMP #$60               ; '`'
  $C310: 90 02     BCC L_C314            
  $C312: E9 60     SBC #$60               ; '`'
L_C314:
  $C314: A0 00     LDY #$00              
  $C316: 91 23     STA ($23),Y           
  $C318: A5 2B     LDA $2B               
  $C31A: 91 25     STA ($25),Y           
  $C31C: E6 23     INC $23               
  $C31E: D0 02     BNE L_C322            
  $C320: E6 24     INC $24               
L_C322:
  $C322: E6 25     INC $25               
  $C324: D0 02     BNE L_C328            
  $C326: E6 26     INC $26               
L_C328:
  $C328: 60        RTS                   
L_C329:
  $C329: A5 29     LDA $29               
  $C32B: 85 23     STA $23               
  $C32D: A9 00     LDA #$00              
  $C32F: 85 24     STA $24               
  $C331: 06 23     ASL $23               
  $C333: 06 23     ASL $23               
  $C335: A5 29     LDA $29               
  $C337: 65 23     ADC $23               
  $C339: 85 23     STA $23               
  $C33B: 06 23     ASL $23               
  $C33D: 06 23     ASL $23               
  $C33F: 26 24     ROL $24               
  $C341: 06 23     ASL $23               
  $C343: 26 24     ROL $24               
  $C345: A5 23     LDA $23               
  $C347: 65 2A     ADC $2A               
  $C349: 85 23     STA $23               
  $C34B: A5 24     LDA $24               
  $C34D: 69 3C     ADC #$3C               ; '<'
  $C34F: 85 24     STA $24               
  $C351: A5 23     LDA $23               
  $C353: 85 25     STA $25               
  $C355: A5 24     LDA $24               
  $C357: 29 03     AND #$03              
  $C359: 09 D8     ORA #$D8              
  $C35B: 85 26     STA $26               
  $C35D: 60        RTS                   
L_C35E:
  $C35E: A0 80     LDY #$80              
L_C360:
  $C360: 88        DEY                   
  $C361: D0 FD     BNE L_C360            
  $C363: 60        RTS                   
BOOT_INSTALL_IRQ:
  $C364: 78        SEI                   
  $C365: A2 7F     LDX #$7F              
  $C367: 8E 0D DC  STX CIA1_ICR          
  $C36A: AE 0D DC  LDX CIA1_ICR          
  $C36D: AE 14 03  LDX IRQ_VEC_LO        
  $C370: 86 50     STX $50               
  $C372: AE 15 03  LDX IRQ_VEC_HI        
  $C375: 86 51     STX $51               
  $C377: A9 B4     LDA #$B4              
  $C379: 8D 14 03  STA IRQ_VEC_LO        
  $C37C: A9 C3     LDA #$C3              
  $C37E: 8D 15 03  STA IRQ_VEC_HI        
  $C381: AD 11 D0  LDA VIC_CTRL1         
  $C384: 29 7F     AND #$7F              
  $C386: 8D 11 D0  STA VIC_CTRL1         
  $C389: A9 00     LDA #$00              
  $C38B: 8D 12 D0  STA VIC_RASTER        
  $C38E: A9 01     LDA #$01              
  $C390: 8D 1A D0  STA VIC_IMR           
  $C393: 58        CLI                   
  $C394: 60        RTS                   
L_C395:
  $C395: 78        SEI                   
  $C396: A5 50     LDA $50               
  $C398: 8D 14 03  STA IRQ_VEC_LO        
  $C39B: A5 51     LDA $51               
  $C39D: 8D 15 03  STA IRQ_VEC_HI        
  $C3A0: A9 81     LDA #$81              
  $C3A2: 8D 0D DC  STA CIA1_ICR          
  $C3A5: AD 0D DC  LDA CIA1_ICR          
  $C3A8: A9 00     LDA #$00              
  $C3AA: 8D 1A D0  STA VIC_IMR           
  $C3AD: A9 0F     LDA #$0F              
  $C3AF: 8D 19 D0  STA VIC_IRR           
  $C3B2: 58        CLI                   
  $C3B3: 60        RTS                   
BOOT_IRQ_HANDLER:
  $C3B4: CE E0 C3  DEC D_C3E0            
  $C3B7: AD E1 C3  LDA D_C3E1            
  $C3BA: F0 03     BEQ L_C3BF            
  $C3BC: 20 03 08  JSR SID_PLAY          
L_C3BF:
  $C3BF: 20 9F FF  JSR KERNAL_SCNKEY     
  $C3C2: A5 C6     LDA $C6               
  $C3C4: D0 12     BNE L_C3D8            
  $C3C6: AD 00 DC  LDA CIA1_PRA          
  $C3C9: 29 10     AND #$10              
  $C3CB: F0 0B     BEQ L_C3D8            
  $C3CD: A9 01     LDA #$01              
  $C3CF: 8D 19 D0  STA VIC_IRR           
  $C3D2: 68        PLA                   
  $C3D3: A8        TAY                   
  $C3D4: 68        PLA                   
  $C3D5: AA        TAX                   
  $C3D6: 68        PLA                   
  $C3D7: 40        RTI                   
L_C3D8:
  $C3D8: 78        SEI                   
  $C3D9: 20 95 C3  JSR L_C395            
  $C3DC: 58        CLI                   
  $C3DD: 4C F4 C0  JMP L_C0F4            
D_C3E0:
  $C3E0:  .byte $00                                    ; |.|
D_C3E1:
  $C3E1:  .byte $00, $AD, $12, $D0, $D0, $FB, $AD, $11 ; |........|
  $C3E9:  .byte $D0, $30, $F6, $60, $01, $0D, $0D, $0D ; |.0.`....|
  $C3F1:  .byte $0D, $0D, $0D, $0D, $20, $20           ; |....  |
  $C3F7:  .text "    PROJECT: STEALTH FIGHTER (TM)"
  $C418:  .byte $0D, $0D, $0D, $0D, $20, $20, $20, $20 ; |....    |
  $C420:  .text "         THE SIMULATION"
  $C437:  .byte $0D, $0D, $0D, $0D, $20, $20, $20      ; |....   |
  $C43E:  .text "    TECHNICAL ORDER NO. 135P08"
  $C45C:  .byte $0D, $0D, $0D, $0D, $0D, $0D, $0D, $02 ; |........|
  $C464:  .text "CLASSIFIED     CLASSIFIED     CLASSIFIED"
  $C48C:  .byte $0D, $0D, $00, $01, $0D, $0D, $0D      ; |.......|
  $C493:  .text "F-19 Stealth Fighter"
  $C4A7:  .byte $0D, $0D                               ; |..|
  $C4A9:  .text "ORIGIN: Lockheed 'Skunk Works', USA"
  $C4CC:  .byte $0D                                    ; |.|
  $C4CD:  .text "ROLE: Stealth Strike Fighter"
  $C4E9:  .byte $0D                                    ; |.|
  $C4EA:  .text "WING SPAN: 31 ft 8 in"
  $C4FF:  .byte $0D                                    ; |.|
  $C500:  .text "OVERALL LENGTH: 59 ft 0 in"
  $C51A:  .byte $0D                                    ; |.|
  $C51B:  .text "OVERALL HEIGHT: 13 ft 2 in"
  $C535:  .byte $0D                                    ; |.|
  $C536:  .text "MISSION WEIGHT AT TAKEOFF: 17 tons"
  $C558:  .byte $0D                                    ; |.|
  $C559:  .text "ENGINES: 2 General Electric F404-GE-100A"
  $C581:  .byte $0D                                    ; |.|
  $C582:  .text "TOTAL THRUST: 34,000 lbs"
  $C59A:  .byte $0D                                    ; |.|
  $C59B:  .text "RANGE: 520 miles"
  $C5AB:  .byte $0D                                    ; |.|
  $C5AC:  .text "CEILING: 64,000 ft"
  $C5BE:  .byte $0D                                    ; |.|
  $C5BF:  .text "MAXIMUM SPEED AT SEA LEVEL: 530 kts"
  $C5E2:  .byte $0D                                    ; |.|
  $C5E3:  .text "MAXIMUM SPEED AT 36,000 FT: 640 kts"
  $C606:  .byte $0D                                    ; |.|
  $C607:  .text "CANNON: 6-barrel 20mm"
  $C61C:  .byte $0D                                    ; |.|
  $C61D:  .text "ORDNANCE: 4 internal weapon bays with"
  $C642:  .byte $0D                                    ; |.|
  $C643:  .text "maximum combined load of 6,000 lbs"
  $C665:  .byte $0D, $0D, $0D, $02                     ; |....|
  $C669:  .text "CLASSIFIED     CLASSIFIED     CLASSIFIED"
  $C691:  .byte $0D, $0D, $00, $0D, $0D                ; |.....|
  $C696:  .text "DESIGN"
  $C69C:  .byte $0D                                    ; |.|
  $C69D:  .text "Jim Synoski and Arnold Hendrick"
  $C6BC:  .byte $0D, $0D                               ; |..|
  $C6BE:  .text "PROGRAMMING"
  $C6C9:  .byte $0D                                    ; |.|
  $C6CA:  .text "Jim Synoski with Dan Chang"
  $C6E4:  .byte $0D                                    ; |.|
  $C6E5:  .text "and Gregg Tavares"
  $C6F6:  .byte $0D, $0D                               ; |..|
  $C6F8:  .text "GRAPHICS"
  $C700:  .byte $0D                                    ; |.|
  $C701:  .text "Michael Haire"
  $C70E:  .byte $0D                                    ; |.|
  $C70F:  .text "and Michele Mahan"
  $C720:  .byte $0D, $0D, $53, $4F, $55, $4E, $44, $0D ; |..SOUND.|
  $C728:  .text "Ken Lagace"
  $C732:  .byte $0D, $0D, $0D, $0D                     ; |....|
  $C736:  .text "Program and Audio-visual Copyright"
  $C758:  .byte $0D, $28, $63, $29, $20, $31           ; |.(c) 1|
  $C75E:  .text "987 MicroProse Software, Inc."
  $C77B:  .byte $0D                                    ; |.|
  $C77C:  .text "Hunt Valley, Maryland"
  $C791:  .byte $0D                                    ; |.|
  $C792:  .text "All Rights Reserved"
  $C7A5:  .byte $0D, $0D, $31, $33, $35, $50, $30, $38 ; |..135P08|
  $C7AD:  .byte $00                                    ; |.|
TT_INLINE_LOAD:
  $C7AE: 68        PLA                   
  $C7AF: 85 FD     STA $FD               
  $C7B1: 68        PLA                   
  $C7B2: 85 FE     STA $FE               
  $C7B4: A0 01     LDY #$01              
  $C7B6: B1 FD     LDA ($FD),Y           
  $C7B8: 8D F0 C7  STA D_C7F0            
  $C7BB: C8        INY                   
  $C7BC: B1 FD     LDA ($FD),Y           
  $C7BE: 8D F1 C7  STA D_C7F1            
  $C7C1: A9 00     LDA #$00              
  $C7C3: A2 08     LDX #$08              
  $C7C5: A8        TAY                   
  $C7C6: 20 BA FF  JSR KERNAL_SETLFS     
  $C7C9: A2 F0     LDX #$F0              
  $C7CB: A0 C7     LDY #$C7              
  $C7CD: A9 02     LDA #$02              
  $C7CF: 20 BD FF  JSR KERNAL_SETNAM     
  $C7D2: A0 03     LDY #$03              
  $C7D4: B1 FD     LDA ($FD),Y           
  $C7D6: AA        TAX                   
  $C7D7: C8        INY                   
  $C7D8: B1 FD     LDA ($FD),Y           
  $C7DA: A8        TAY                   
  $C7DB: A9 00     LDA #$00              
  $C7DD: 20 D5 FF  JSR KERNAL_LOAD       
  $C7E0: 08        PHP                   
  $C7E1: 18        CLC                   
  $C7E2: A5 FD     LDA $FD               
  $C7E4: 69 05     ADC #$05              
  $C7E6: 85 FD     STA $FD               
  $C7E8: 90 02     BCC L_C7EC            
  $C7EA: E6 FE     INC $FE               
L_C7EC:
  $C7EC: 28        PLP                   
  $C7ED: 6C FD 00  JMP ($00FD)            ; indirect jump
D_C7F0:
  $C7F0:  .byte $44                                    ; |D|
D_C7F1:
  $C7F1:  .byte $43                                    ; |C|
BOOT_RLE_DECOMPRESS:
  $C7F2: 86 06     STX $06               
  $C7F4: 85 07     STA $07               
  $C7F6: A0 00     LDY #$00              
  $C7F8: B1 06     LDA ($06),Y           
  $C7FA: 8D CA C8  STA D_C8CA            
  $C7FD: C8        INY                   
  $C7FE: 18        CLC                   
  $C7FF: B1 06     LDA ($06),Y           
  $C801: 65 06     ADC $06               
  $C803: 85 04     STA $04               
  $C805: 8D CD C8  STA D_C8CD            
  $C808: C8        INY                   
  $C809: B1 06     LDA ($06),Y           
  $C80B: 65 07     ADC $07               
  $C80D: 85 05     STA $05               
  $C80F: 8D CE C8  STA D_C8CE            
  $C812: C8        INY                   
  $C813: 18        CLC                   
  $C814: B1 06     LDA ($06),Y           
  $C816: 65 06     ADC $06               
  $C818: 85 02     STA $02               
  $C81A: C8        INY                   
  $C81B: B1 06     LDA ($06),Y           
  $C81D: 65 07     ADC $07               
  $C81F: 85 03     STA $03               
  $C821: A0 00     LDY #$00              
L_C823:
  $C823: A5 02     LDA $02               
  $C825: D0 02     BNE L_C829            
  $C827: C6 03     DEC $03               
L_C829:
  $C829: C6 02     DEC $02               
  $C82B: A5 04     LDA $04               
  $C82D: D0 02     BNE L_C831            
  $C82F: C6 05     DEC $05               
L_C831:
  $C831: C6 04     DEC $04               
  $C833: B1 02     LDA ($02),Y           
  $C835: 91 04     STA ($04),Y           
  $C837: A5 03     LDA $03               
  $C839: C5 07     CMP $07               
  $C83B: D0 E6     BNE L_C823            
  $C83D: A5 02     LDA $02               
  $C83F: C5 06     CMP $06               
  $C841: D0 E0     BNE L_C823            
  $C843: 18        CLC                   
  $C844: A5 04     LDA $04               
  $C846: 69 05     ADC #$05              
  $C848: 85 02     STA $02               
  $C84A: A5 05     LDA $05               
  $C84C: 69 00     ADC #$00              
  $C84E: 85 03     STA $03               
  $C850: A5 06     LDA $06               
  $C852: 85 04     STA $04               
  $C854: A5 07     LDA $07               
  $C856: 85 05     STA $05               
L_C858:
  $C858: 20 A4 C8  JSR L_C8A4            
  $C85B: CD CA C8  CMP D_C8CA            
  $C85E: D0 3E     BNE L_C89E            
  $C860: 20 A4 C8  JSR L_C8A4            
  $C863: 8D CB C8  STA D_C8CB            
  $C866: 20 A4 C8  JSR L_C8A4            
  $C869: 8D CC C8  STA D_C8CC            
  $C86C: AA        TAX                   
  $C86D: AD CB C8  LDA D_C8CB            
  $C870: 20 AF C8  JSR L_C8AF            
  $C873: 20 AF C8  JSR L_C8AF            
  $C876: 20 AF C8  JSR L_C8AF            
  $C879: 20 AF C8  JSR L_C8AF            
  $C87C: 4C 86 C8  JMP L_C886            
L_C87F:
  $C87F: 20 A4 C8  JSR L_C8A4            
  $C882: 8D CC C8  STA D_C8CC            
  $C885: AA        TAX                   
L_C886:
  $C886: E0 00     CPX #$00              
  $C888: F0 0A     BEQ L_C894            
  $C88A: AD CB C8  LDA D_C8CB            
  $C88D: 20 AF C8  JSR L_C8AF            
  $C890: CA        DEX                   
  $C891: 4C 86 C8  JMP L_C886            
L_C894:
  $C894: AD CC C8  LDA D_C8CC            
  $C897: C9 FF     CMP #$FF              
  $C899: F0 E4     BEQ L_C87F            
  $C89B: 4C 58 C8  JMP L_C858            
L_C89E:
  $C89E: 20 AF C8  JSR L_C8AF            
  $C8A1: 4C 58 C8  JMP L_C858            
L_C8A4:
  $C8A4: A0 00     LDY #$00              
  $C8A6: B1 02     LDA ($02),Y           
  $C8A8: E6 02     INC $02               
  $C8AA: D0 02     BNE L_C8AE            
  $C8AC: E6 03     INC $03               
L_C8AE:
  $C8AE: 60        RTS                   
L_C8AF:
  $C8AF: A0 00     LDY #$00              
  $C8B1: 91 04     STA ($04),Y           
  $C8B3: E6 04     INC $04               
  $C8B5: D0 02     BNE L_C8B9            
  $C8B7: E6 05     INC $05               
L_C8B9:
  $C8B9: A4 05     LDY $05               
  $C8BB: CC CE C8  CPY D_C8CE            
  $C8BE: D0 09     BNE L_C8C9            
  $C8C0: A4 04     LDY $04               
  $C8C2: CC CD C8  CPY D_C8CD            
  $C8C5: D0 02     BNE L_C8C9            
  $C8C7: 68        PLA                   
  $C8C8: 68        PLA                   
L_C8C9:
  $C8C9: 60        RTS                   
D_C8CA:
  $C8CA:  .byte $00                                    ; |.|
D_C8CB:
  $C8CB:  .byte $00                                    ; |.|
D_C8CC:
  $C8CC:  .byte $00                                    ; |.|
D_C8CD:
  $C8CD:  .byte $00                                    ; |.|
D_C8CE:
  $C8CE:  .byte $00, $20, $D5, $FF, $08, $18, $A5, $FD ; |. ......|
  $C8D6:  .byte $69, $05, $85, $FD, $90, $02, $E6, $FE ; |i.......|
  $C8DE:  .byte $28, $6C, $FD, $00, $44, $43, $86, $06 ; |(l..DC..|
  $C8E6:  .byte $85, $07, $A0, $00, $B1, $06, $8D, $CA ; |........|
  $C8EE:  .byte $C8, $C8, $18, $B1, $06, $65, $06, $85 ; |.....e..|
  $C8F6:  .byte $04, $8D, $CD, $C8, $C8, $B1, $06, $65 ; |.......e|
  $C8FE:  .byte $07, $85, $05, $8D, $CE, $C8, $C8, $18 ; |........|
  $C906:  .byte $B1, $06, $65, $06, $85, $02, $C8, $B1 ; |..e.....|
  $C90E:  .byte $06, $65, $07, $85, $03, $A0, $00, $A5 ; |.e......|
  $C916:  .byte $02, $D0, $02, $C6, $03, $C6, $02, $A5 ; |........|
  $C91E:  .byte $04, $D0, $02, $C6, $05, $C6, $04, $B1 ; |........|
  $C926:  .byte $02, $91, $04, $A5, $03, $C5, $07, $D0 ; |........|
  $C92E:  .byte $E6, $A5, $02, $C5, $06, $D0, $E0, $18 ; |........|
  $C936:  .byte $A5, $04, $69, $05, $85, $02, $A5, $05 ; |..i.....|
  $C93E:  .byte $69, $00, $85, $03, $A5, $06, $85, $04 ; |i.......|
  $C946:  .byte $A5, $07, $85, $05, $20, $A4, $C8, $CD ; |.... ...|
  $C94E:  .byte $CA, $C8, $D0, $3E, $20, $A4, $C8, $8D ; |...> ...|
  $C956:  .byte $CB, $C8, $20, $A4, $C8, $8D, $CC, $C8 ; |.. .....|
  $C95E:  .byte $AA, $AD, $CB, $C8, $20, $AF, $C8, $20 ; |.... .. |
  $C966:  .byte $AF, $C8, $20, $AF, $C8, $20, $AF, $C8 ; |.. .. ..|
  $C96E:  .byte $4C, $86, $C8, $20, $A4, $C8, $8D, $CC ; |L.. ....|
  $C976:  .byte $C8, $AA, $E0, $00, $F0, $0A, $AD, $CB ; |........|
  $C97E:  .byte $C8, $20, $AF, $C8, $CA, $4C, $86, $C8 ; |. ...L..|
  $C986:  .byte $AD, $CC, $C8, $C9, $FF, $F0, $E4, $4C ; |.......L|
  $C98E:  .byte $58, $C8, $20, $AF, $C8, $4C, $58, $C8 ; |X. ..LX.|
  $C996:  .byte $A0, $00, $B1, $02, $E6, $02, $D0, $02 ; |........|
  $C99E:  .byte $E6, $03, $60, $A0, $00, $91, $04, $E6 ; |..`.....|
  $C9A6:  .byte $04, $D0, $02, $E6, $05, $A4, $05, $CC ; |........|
  $C9AE:  .byte $CE, $C8, $D0, $09, $A4, $04, $CC, $CD ; |........|
  $C9B6:  .byte $C8, $D0, $02, $68, $68, $60, $1C, $05 ; |...hh`..|
  $C9BE:  .byte $78, $A9, $7F, $8D, $0D, $DC, $A9, $01 ; |x.......|
  $C9C6:  .byte $85, $1B, $8D, $1A, $D0, $A9, $1B, $8D ; |........|
  $C9CE:  .byte $11, $D0, $A9, $52, $8D, $12, $D0, $A9 ; |...R....|
  $C9D6:  .byte $50, $8D, $14, $03, $A9, $C0, $8D, $15 ; |P.......|
  $C9DE:  .byte $03, $A9, $08, $20, $D2, $FF, $A9, $90 ; |... ....|
  $C9E6:  .byte $20, $D2, $FF, $A9, $93, $20, $D2, $FF ; | .... ..|
  $C9EE:  .byte $A9, $13, $8D, $18, $D0, $A9, $07, $85 ; |........|
  $C9F6:  .byte $07, $85, $08, $A9, $00, $A2, $CE, $A0 ; |........|
  $C9FE:  .byte $C2, $85, $03, $85, $05, $86, $04, $84 ; |........|
  $CA06:  .byte $06, $8D, $00, $DD, $58, $4C, $4D, $C0 ; |....XLM.|
  $CA0E:  .byte $AD, $12, $D0, $C9, $52, $F0, $03, $4C ; |....R..L|
  $CA16:  .byte $A9, $C0, $A2, $BF, $CA, $D0, $FD, $BD ; |........|
  $CA1E:  .byte $68, $CC, $BC, $00, $CD, $8D, $21, $D0 ; |h.....!.|
  $CA26:  .byte $2C, $EA, $EA, $88, $D0, $FD, $E8, $E0 ; |,.......|
  $CA2E:  .byte $60, $D0, $EC, $A9, $00, $8D, $21, $D0 ; |`.....!.|
  $CA36:  .byte $8D, $20, $D0, $A9, $01, $8D, $19, $D0 ; |. ......|
  $CA3E:  .byte $C6, $1B, $10, $13, $A9, $01, $85, $1B ; |........|
  $CA46:  .byte $AD, $60, $C0, $18, $69, $08, $C9, $80 ; |.`..i...|
  $CA4E:  .byte $D0, $02, $A9, $00, $8D, $60, $C0, $A9 ; |.....`..|
  $CA56:  .byte $D9, $8D, $12, $D0, $20, $E4, $FF, $D0 ; |.... ...|
  $CA5E:  .byte $03, $4C, $81, $EA, $78, $D8, $4C, $9C ; |.L..x.L.|
  $CA66:  .byte $C1, $C9, $D9, $F0, $03, $4C, $2F, $C1 ; |.....L/.|
  $CA6E:  .byte $A2, $0B, $CA, $D0, $FD, $A5, $07, $8D ; |........|
  $CA76:  .byte $16, $D0, $BD, $E0, $CC, $BC, $E0, $CD ; |........|
  $CA7E:  .byte $8D, $21, $D0, $8D, $20, $D0, $88, $D0 ; |.!.. ...|
  $CA86:  .byte $FD, $E8, $E0, $13, $D0, $EC, $A9, $00 ; |........|
  $CA8E:  .byte $8D, $21, $D0, $8D, $20, $D0, $A9, $C8 ; |.!.. ...|
  $CA96:  .byte $8D, $16, $D0, $A6, $07, $CA, $E0, $FF ; |........|
  $CA9E:  .byte $D0, $2B, $A2, $00, $BD, $71, $C7, $9D ; |.+...q..|
  $CAA6:  .byte $70, $C7, $E8, $E0, $27, $D0, $F5, $A0 ; |p...'...|
  $CAAE:  .byte $00, $B1, $03, $D0, $0B, $A9, $00, $A2 ; |........|
  $CAB6:  .byte $CE, $85, $03, $86, $04, $4C, $EF, $C0 ; |.....L..|
  $CABE:  .byte $09, $40, $8D, $97, $C7, $E6, $03, $D0 ; |.@......|
  $CAC6:  .byte $02, $E6, $04, $A2, $07, $86, $07, $A9 ; |........|
  $CACE:  .byte $31, $8D, $12, $D0, $A9, $35, $85, $01 ; |1....5..|
  $CAD6:  .byte $20, $02, $E0, $AD, $00, $E0, $D0, $03 ; | .......|
  $CADE:  .byte $EE, $00, $E0, $A9, $36, $85, $01, $A9 ; |....6...|
  $CAE6:  .byte $01, $8D, $19, $D0, $4C, $31, $EA, $A2 ; |....L1..|
  $CAEE:  .byte $0C, $CA, $D0, $FD, $A5, $08, $8D, $16 ; |........|
  $CAF6:  .byte $D0, $BD, $E0, $CC, $BC, $E0, $CD, $8D ; |........|
  $CAFE:  .byte $20, $D0                               ; | .|
D_CB00:
  $CB00:  .byte $8D, $21, $D0, $88, $D0, $FD, $E8, $E0 ; |.!......|
  $CB08:  .byte $13, $D0, $EC, $A9, $00, $8D, $21, $D0 ; |......!.|
  $CB10:  .byte $8D, $20, $D0, $A9, $C8, $8D, $16, $D0 ; |. ......|
  $CB18:  .byte $A6, $08, $CA, $CA, $E0, $FF, $D0, $2B ; |.......+|
  $CB20:  .byte $A2, $00, $BD, $29, $C4, $9D, $28, $C4 ; |...)..(.|
  $CB28:  .byte $E8, $E0, $27, $D0, $F5, $A0, $00, $B1 ; |..'.....|
  $CB30:  .byte $05, $D0, $0B, $A9, $00, $A2, $C2, $85 ; |........|
  $CB38:  .byte $05, $86, $06, $4C, $6F, $C1, $09, $40 ; |...Lo..@|
  $CB40:  .byte $8D, $4F, $C4, $E6, $05, $D0, $02, $E6 ; |.O......|
  $CB48:  .byte $06, $A2, $07, $86, $08, $A9, $52, $8D ; |......R.|
  $CB50:  .byte $12, $D0, $A9, $01, $8D, $19, $D0, $4C ; |.......L|
  $CB58:  .byte $81, $EA, $20, $81, $FF, $20, $84, $FF ; |.. .. ..|
  $CB60:  .byte $20, $8A, $FF, $58, $4C, $10, $08, $00 ; | ..XL...|
  $CB68:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $CB70:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $CB78:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $CB80:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $CB88:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $CB90:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $CB98:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $CBA0:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $CBA8:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $CBB0:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $CBB8:  .byte $00, $00, $00, $00, $00, $00, $04, $0F ; |........|
  $CBC0:  .byte $15, $02, $0C, $05, $20, $13, $09, $04 ; |.... ...|
  $CBC8:  .byte $05, $04, $20, $04, $05, $0C, $09, $0E ; |.. .....|
  $CBD0:  .byte $11, $15, $05, $0E, $03, $09, $05, $13 ; |........|
  $CBD8:  .byte $20, $10, $12, $05, $13, $05, $0E, $14 ; | .......|
  $CBE0:  .byte $13, $20, $2D, $3D, $3D, $3D, $2D, $20 ; |. -===- |
  $CBE8:  .byte $10, $12, $0F, $0A, $05, $03, $14, $3A ; |.......:|
  $CBF0:  .byte $20, $13, $14, $05, $01, $0C, $14, $08 ; | .......|
  $CBF8:  .byte $20, $06, $09, $07, $08, $14, $05, $12 ; | .......|
D_CC00:
  $CC00:  .byte $20, $2D, $3D, $3D, $3D, $2D, $20, $06 ; | -===- .|
  $CC08:  .byte $12, $0F, $0D, $20, $27, $0D, $09, $03 ; |... '...|
  $CC10:  .byte $12, $0F, $10, $12, $0F, $13, $05, $27 ; |.......'|
  $CC18:  .byte $20, $03, $12, $01, $03, $0B, $05, $04 ; | .......|
  $CC20:  .byte $2C, $20, $01, $13, $20, $01, $0C, $17 ; |, .. ...|
  $CC28:  .byte $01, $19, $13, $2C, $20, $14, $0F, $20 ; |..., .. |
  $CC30:  .byte $17, $0F, $12, $0B, $20, $0F, $0E, $20 ; |.... .. |
  $CC38:  .byte $31, $35, $38, $31, $2E, $2E, $2E, $20 ; |1581... |
  $CC40:  .byte $20, $20, $01, $0C, $13, $0F, $2C, $20 ; |  ...., |
  $CC48:  .byte $03, $01, $0A, $05, $27, $13, $20, $34 ; |....'. 4|
  $CC50:  .byte $31, $2D, $38, $31, $20, $06, $01, $13 ; |1-81 ...|
  $CC58:  .byte $14, $0C, $0F, $01, $04, $05, $12, $20 ; |....... |
  $CC60:  .byte $08, $01, $13, $20, $02, $05, $05, $0E ; |... ....|
  $CC68:  .byte $20, $09, $0E, $13, $14, $01, $0C, $0C ; | .......|
  $CC70:  .byte $05, $04, $20, $14, $0F, $20, $06, $15 ; |.. .. ..|
  $CC78:  .byte $12, $14, $08, $05, $12, $20, $10, $12 ; |..... ..|
  $CC80:  .byte $0F, $16, $05, $20, $0F, $15, $12, $20 ; |... ... |
  $CC88:  .byte $13, $15, $10, $05, $12, $09, $0F, $12 ; |........|
  $CC90:  .byte $09, $14, $19, $2E, $2E, $2E, $20, $20 ; |......  |
  $CC98:  .byte $20, $14, $0F, $20, $13, $08, $0F, $12 ; | .. ....|
  $CCA0:  .byte $14, $05, $0E, $20, $14, $08, $05, $20 ; |... ... |
  $CCA8:  .byte $12, $05, $0C, $05, $01, $13, $05, $20 ; |....... |
  $CCB0:  .byte $14, $09, $0D, $05, $20, $17, $05, $20 ; |.... .. |
  $CCB8:  .byte $04, $09, $04, $20, $0E, $0F, $14, $20 ; |... ... |
  $CCC0:  .byte $12, $05, $10, $12, $0F, $07, $12, $01 ; |........|
  $CCC8:  .byte $0D, $20, $09, $14, $20, $14, $0F, $20 ; |. .. .. |
  $CCD0:  .byte $17, $0F, $12, $0B, $20, $17, $09, $14 ; |.... ...|
  $CCD8:  .byte $08, $20, $01, $0C, $0C, $20, $04, $12 ; |. ... ..|
  $CCE0:  .byte $09, $16, $05, $20, $0E, $15, $0D, $02 ; |... ....|
  $CCE8:  .byte $05, $12, $13, $20, $13, $0F, $20, $19 ; |... .. .|
  $CCF0:  .byte $0F, $15, $20, $17, $09, $0C, $0C, $20 ; |.. .... |
  $CCF8:  .byte $08, $01, $16, $05, $20, $14, $0F, $20 ; |.... .. |
D_CD00:
  $CD00:  .byte $15, $13, $05, $20, $04, $12, $09, $16 ; |... ....|
  $CD08:  .byte $05, $20, $05, $09, $07, $08, $14, $2E ; |. ......|
  $CD10:  .byte $2E, $2E, $20, $20, $20, $2D, $0C, $01 ; |..   -..|
  $CD18:  .byte $14, $05, $12, $20, $20, $20, $20, $20 ; |...     |
  $CD20:  .byte $20, $20, $20, $20, $20, $20, $20, $20 ; |        |
  $CD28:  .byte $20, $20, $20, $20, $20, $20, $20, $20 ; |        |
  $CD30:  .byte $20, $20, $20, $20, $20, $20, $20, $20 ; |        |
  $CD38:  .byte $20, $20, $20, $00, $20, $20, $20, $20 ; |   .    |
  $CD40:  .byte $20, $20, $20, $20, $20, $20, $20, $20 ; |        |
  $CD48:  .byte $20, $20, $20, $20, $20, $20, $20, $20 ; |        |
  $CD50:  .byte $20, $20, $20, $20, $20, $20, $20, $20 ; |        |
  $CD58:  .byte $20, $20, $20, $20, $20, $20, $20, $20 ; |        |
  $CD60:  .byte $20, $20, $20, $20, $20, $20, $20, $20 ; |        |
  $CD68:  .byte $20, $20, $20, $20, $20, $20, $20, $20 ; |        |
  $CD70:  .byte $20, $20, $20, $20, $20, $20, $20, $20 ; |        |
  $CD78:  .byte $20, $20, $20, $20, $20, $20, $20, $20 ; |        |
  $CD80:  .byte $20, $20, $20, $20, $20, $20, $20, $20 ; |        |
  $CD88:  .byte $20, $20, $20, $20, $20, $20, $20, $20 ; |        |
  $CD90:  .byte $20, $20, $20, $20, $20, $20, $20, $20 ; |        |
  $CD98:  .byte $20, $20, $20, $20, $20, $20, $20, $20 ; |        |
  $CDA0:  .byte $20, $20, $20, $20, $20, $20, $20, $20 ; |        |
  $CDA8:  .byte $20, $20, $20, $20, $20, $20, $20, $20 ; |        |
  $CDB0:  .byte $20, $20, $20, $20, $20, $20, $20, $20 ; |        |
  $CDB8:  .byte $20, $20, $20, $20, $20, $20, $01, $01 ; |      ..|
  $CDC0:  .byte $01, $01, $01, $01, $01, $01, $01, $01 ; |........|
  $CDC8:  .byte $01, $01, $01, $01, $01, $01, $01, $01 ; |........|
  $CDD0:  .byte $01, $01, $01, $01, $01, $01, $01, $01 ; |........|
  $CDD8:  .byte $01, $01, $01, $01, $01, $01, $01, $01 ; |........|
  $CDE0:  .byte $01, $01, $01, $01, $01, $01, $01, $01 ; |........|
  $CDE8:  .byte $01, $01, $01, $01, $01, $01, $01, $01 ; |........|
  $CDF0:  .byte $01, $01, $01, $01, $01, $01, $01, $01 ; |........|
  $CDF8:  .byte $01, $01, $01, $01, $01, $01, $01, $01 ; |........|
D_CE00:
  $CE00:  .byte $01, $01, $01, $01, $01, $01, $01, $01 ; |........|
  $CE08:  .byte $01, $01, $01, $01, $01, $01, $01, $01 ; |........|
  $CE10:  .byte $01, $01, $01, $01, $01, $01, $01, $01 ; |........|
  $CE18:  .byte $01, $01, $01, $01, $01, $01, $01, $01 ; |........|
  $CE20:  .byte $01, $01, $01, $01, $01, $01, $01, $01 ; |........|
  $CE28:  .byte $01, $01, $01, $01, $01, $01, $01, $01 ; |........|
  $CE30:  .byte $01, $01, $01, $01, $01, $01, $01, $01 ; |........|
  $CE38:  .byte $01, $01, $01, $01, $01, $01, $01, $01 ; |........|
  $CE40:  .byte $01, $01, $01, $01, $01, $01, $01, $01 ; |........|
  $CE48:  .byte $01, $01, $01, $01, $01, $01, $01, $01 ; |........|
  $CE50:  .byte $01, $01, $01, $01, $01, $01, $01, $01 ; |........|
  $CE58:  .byte $01, $01, $01, $01, $01, $01, $01, $01 ; |........|
  $CE60:  .byte $01, $01, $01, $01, $01, $01, $01, $01 ; |........|
  $CE68:  .byte $01, $01, $01, $01, $01, $01, $01, $01 ; |........|
  $CE70:  .byte $01, $01, $01, $01, $01, $01, $01, $01 ; |........|
  $CE78:  .byte $01, $01, $01, $01, $01, $01, $01, $01 ; |........|
  $CE80:  .byte $01, $01, $01, $01, $01, $01, $20, $20 ; |......  |
  $CE88:  .byte $20, $20, $20, $20, $20, $20, $20, $20 ; |        |
  $CE90:  .byte $20, $20, $20, $20, $20, $20, $20, $20 ; |        |
  $CE98:  .byte $20, $20, $20, $20, $20, $20, $20, $20 ; |        |
  $CEA0:  .byte $20, $20, $20, $20, $20, $20, $20, $20 ; |        |
  $CEA8:  .byte $20, $20, $20, $20, $20, $20, $08, $07 ; |      ..|
  $CEB0:  .byte $08, $07, $08, $07, $08, $07, $08, $07 ; |........|
  $CEB8:  .byte $08, $07, $08, $07, $08, $07, $08, $07 ; |........|
  $CEC0:  .byte $08, $07, $08, $07, $08, $07, $08, $07 ; |........|
  $CEC8:  .byte $08, $07, $08, $07, $08, $07, $08, $07 ; |........|
  $CED0:  .byte $08, $07, $08, $07, $08, $07, $01, $01 ; |........|
  $CED8:  .byte $01, $01, $01, $01, $01, $01, $01, $01 ; |........|
  $CEE0:  .byte $01, $01, $01, $01, $01, $01, $01, $01 ; |........|
  $CEE8:  .byte $01, $01, $01, $01, $01, $01, $01, $01 ; |........|
  $CEF0:  .byte $01, $01, $01, $01, $01, $01, $01, $01 ; |........|
  $CEF8:  .byte $01, $01, $01, $01, $01, $01, $09, $06 ; |........|
D_CF00:
  $CF00:  .byte $09, $06, $09, $06, $09, $06, $09, $06 ; |........|
  $CF08:  .byte $09, $06, $09, $06, $09, $06, $09, $06 ; |........|
  $CF10:  .byte $09, $06, $09, $06, $09, $06, $09, $06 ; |........|
  $CF18:  .byte $09, $06, $09, $06, $09, $06, $09, $06 ; |........|
  $CF20:  .byte $09, $06, $09, $06, $09, $06, $20, $01 ; |...... .|
  $CF28:  .byte $01, $01, $01, $01, $01, $02, $20, $05 ; |...... .|
  $CF30:  .byte $01, $01, $01, $01, $01, $02, $20, $01 ; |...... .|
  $CF38:  .byte $01, $01, $01                          ; |...|
D_CF3B:
  $CF3B:  .byte $01, $01, $02, $20, $07, $01, $20, $05 ; |... .. .|
  $CF43:  .byte $01, $02, $20, $05, $01, $02, $20, $05 ; |.. ... .|
  $CF4B:  .byte $01, $02, $20, $20, $04, $01, $01, $01 ; |..  ....|
  $CF53:  .byte $01, $01, $01, $20, $01, $01, $01, $01 ; |... ....|
  $CF5B:  .byte $01, $01, $03, $20, $04, $01, $01, $01 ; |... ....|
  $CF63:  .byte $01, $01, $01, $20, $01, $01, $20, $01 ; |... .. .|
  $CF6B:  .byte $20, $01, $20, $01, $20, $01, $20, $01 ; | . . . .|
  $CF73:  .byte $20, $01, $20, $20, $20, $20, $20, $20 ; | .      |
  $CF7B:  .byte $06, $01, $01, $20, $04, $01, $01, $08 ; |... ....|
  $CF83:  .byte $20, $20, $20, $20, $20, $20, $20, $20 ; |        |
  $CF8B:  .byte $06, $01, $01, $20, $20, $01, $20, $04 ; |...  . .|
  $CF93:  .byte $01, $01, $20, $04, $01, $01, $20, $01 ; |.. ... .|
  $CF9B:  .byte $20, $01, $20, $20, $01, $01, $20, $20 ; | .  ..  |
  $CFA3:  .byte $07, $01, $01, $20, $20, $20, $20, $06 ; |...    .|
  $CFAB:  .byte $01, $01, $02, $20, $01, $01, $20, $20 ; |... ..  |
  $CFB3:  .byte $07, $01, $01, $20, $20, $01, $20, $20 ; |...  .  |
  $CFBB:  .byte $06, $01, $20, $20, $06, $01, $20, $01 ; |..  .. .|
  $CFC3:  .byte $20, $01, $20, $20, $01, $01, $01, $01 ; | .  ....|
  $CFCB:  .byte $01, $01, $01, $20, $05, $01, $01, $01 ; |... ....|
  $CFD3:  .byte $01, $01, $01, $20, $01, $01, $01, $01 ; |... ....|
  $CFDB:  .byte $01, $01, $01, $20, $07, $01, $08, $20 ; |... ... |
  $CFE3:  .byte $20, $01, $20, $20, $20, $01, $20, $01 ; | .   . .|
  $CFEB:  .byte $20, $01, $20, $20, $01, $01, $01, $01 ; | .  ....|
  $CFF3:  .byte $01, $01, $03, $20, $04, $01, $01, $01 ; |... ....|
  $CFFB:  .byte $01, $01, $03, $20, $01                ; |... .|
VIC_SP0X:
  $D000:  .byte $01                                    ; |.|
VIC_SP0Y:
  $D001:  .byte $01                                    ; |.|
VIC_SP1X:
  $D002:  .byte $01                                    ; |.|
VIC_SP1Y:
  $D003:  .byte $01                                    ; |.|
VIC_SP2X:
  $D004:  .byte $01                                    ; |.|
VIC_SP2Y:
  $D005:  .byte $03                                    ; |.|
VIC_SP3X:
  $D006:  .byte $20                                    ; | |
VIC_SP3Y:
  $D007:  .byte $01                                    ; |.|
VIC_SP4X:
  $D008:  .byte $01                                    ; |.|
VIC_SP4Y:
  $D009:  .byte $01                                    ; |.|
VIC_SP5X:
  $D00A:  .byte $20                                    ; | |
VIC_SP5Y:
  $D00B:  .byte $20                                    ; | |
VIC_SP6X:
  $D00C:  .byte $01                                    ; |.|
VIC_SP6Y:
  $D00D:  .byte $20                                    ; | |
VIC_SP7X:
  $D00E:  .byte $20                                    ; | |
VIC_SP7Y:
  $D00F:  .byte $20                                    ; | |
VIC_MSIGX:
  $D010:  .byte $01                                    ; |.|
VIC_CTRL1:
  $D011:  .byte $20                                    ; | |
VIC_RASTER:
  $D012:  .byte $04, $01, $03                          ; |...|
VIC_SPENA:
  $D015:  .byte $20                                    ; | |
VIC_CTRL2:
  $D016:  .byte $08                                    ; |.|
VIC_YXPAND:
  $D017:  .byte $07                                    ; |.|
VIC_MEMPTR:
  $D018:  .byte $08                                    ; |.|
VIC_IRR:
  $D019:  .byte $07                                    ; |.|
VIC_IMR:
  $D01A:  .byte $08                                    ; |.|
VIC_SPBGPR:
  $D01B:  .byte $07                                    ; |.|
VIC_SPMC:
  $D01C:  .byte $08                                    ; |.|
VIC_XXPAND:
  $D01D:  .byte $07                                    ; |.|
VIC_SPSPCL:
  $D01E:  .byte $08                                    ; |.|
VIC_SPBGCL:
  $D01F:  .byte $07                                    ; |.|
VIC_BORDER:
  $D020:  .byte $08                                    ; |.|
VIC_BG0:
  $D021:  .byte $07                                    ; |.|
VIC_BG1:
  $D022:  .byte $08                                    ; |.|
VIC_BG2:
  $D023:  .byte $07                                    ; |.|
VIC_BG3:
  $D024:  .byte $08                                    ; |.|
VIC_SPMC0:
  $D025:  .byte $07                                    ; |.|
VIC_SPMC1:
  $D026:  .byte $08                                    ; |.|
VIC_SP0COL:
  $D027:  .byte $07                                    ; |.|
VIC_SP1COL:
  $D028:  .byte $08                                    ; |.|
VIC_SP2COL:
  $D029:  .byte $07                                    ; |.|
VIC_SP3COL:
  $D02A:  .byte $08                                    ; |.|
VIC_SP4COL:
  $D02B:  .byte $07                                    ; |.|
VIC_SP5COL:
  $D02C:  .byte $08                                    ; |.|
VIC_SP6COL:
  $D02D:  .byte $07                                    ; |.|
VIC_SP7COL:
  $D02E:  .byte $08, $07, $08, $07, $08, $07, $08, $07 ; |........|
  $D036:  .byte $08, $07, $08, $07, $08, $07, $08, $07 ; |........|
  $D03E:  .byte $01, $01, $01, $01, $01, $01, $01, $01 ; |........|
  $D046:  .byte $01, $01, $01, $01, $01, $01, $01, $01 ; |........|
  $D04E:  .byte $01, $01, $01, $01, $01, $01, $01, $01 ; |........|
  $D056:  .byte $01, $01, $01, $01, $01, $01, $01, $01 ; |........|
  $D05E:  .byte $01, $01, $01, $01, $01, $01, $01, $01 ; |........|
  $D066:  .byte $09, $06, $09, $06, $09, $06, $09, $06 ; |........|
  $D06E:  .byte $09, $06, $09, $06, $09, $06, $09, $06 ; |........|
  $D076:  .byte $09, $06, $09, $06, $09, $06, $09, $06 ; |........|
  $D07E:  .byte $09, $06, $09, $06, $09, $06, $09, $06 ; |........|
  $D086:  .byte $09, $06, $09, $06, $09, $06, $09, $06 ; |........|
  $D08E:  .byte $20, $20, $20, $20, $20, $20, $20, $20 ; |        |
  $D096:  .byte $20, $20, $20, $20, $20, $20, $20, $20 ; |        |
  $D09E:  .byte $20, $20, $20, $20, $20, $20, $20, $20 ; |        |
  $D0A6:  .byte $20, $20, $20, $20, $20, $20, $20, $20 ; |        |
  $D0AE:  .byte $20, $20, $20, $20, $20, $20, $20, $20 ; |        |
  $D0B6:  .byte $01, $01, $01, $01, $01, $01, $01, $01 ; |........|
  $D0BE:  .byte $01, $01, $01, $01, $01, $01, $01, $01 ; |........|
  $D0C6:  .byte $01, $01, $01, $01, $01, $01, $01, $01 ; |........|
  $D0CE:  .byte $01, $01, $01, $01, $01, $01, $01, $01 ; |........|
  $D0D6:  .byte $01, $01, $01, $01, $01, $01, $01, $01 ; |........|
  $D0DE:  .byte $01, $01, $01, $01, $01, $01, $01, $01 ; |........|
  $D0E6:  .byte $01, $01, $01, $01, $01, $01, $01, $01 ; |........|
  $D0EE:  .byte $01, $01, $01, $01, $01, $01, $01, $01 ; |........|
  $D0F6:  .byte $01, $01, $01, $01, $01, $01, $01, $01 ; |........|
  $D0FE:  .byte $01, $01, $01, $01, $01, $01, $01, $01 ; |........|
  $D106:  .byte $01, $01, $01, $01, $01, $01, $01, $01 ; |........|
  $D10E:  .byte $01, $01, $01, $01, $01, $01, $01, $01 ; |........|
  $D116:  .byte $01, $01, $01, $01, $01, $01, $01, $01 ; |........|
  $D11E:  .byte $01, $01, $01, $01, $01, $01, $01, $01 ; |........|
  $D126:  .byte $01, $01, $01, $01, $01, $01, $01, $01 ; |........|
  $D12E:  .byte $01, $01, $01, $01, $01, $01, $01, $01 ; |........|
  $D136:  .byte $01, $01, $01, $01, $01, $01, $01, $01 ; |........|
  $D13E:  .byte $01, $01, $01, $01, $01, $01, $01, $01 ; |........|
  $D146:  .byte $01, $01, $01, $01, $01, $01, $01, $01 ; |........|
  $D14E:  .byte $01, $01, $01, $01, $01, $01, $01, $01 ; |........|
  $D156:  .byte $01, $01, $01, $01, $01, $01, $01, $01 ; |........|
  $D15E:  .byte $01, $01, $01, $01, $01, $01, $01, $01 ; |........|
  $D166:  .byte $01, $01, $01, $01, $01, $01, $01, $01 ; |........|
  $D16E:  .byte $01, $01, $01, $01, $01, $01, $01, $01 ; |........|
  $D176:  .byte $01, $01, $01, $01, $01, $01, $01, $01 ; |........|
  $D17E:  .byte $01, $01, $01, $01, $01, $01, $01, $01 ; |........|
  $D186:  .byte $01, $01, $01, $01, $01, $01, $01, $01 ; |........|
  $D18E:  .byte $01, $01, $01, $01, $01, $01, $01, $01 ; |........|
  $D196:  .byte $01, $01, $01, $01, $01, $01, $01, $01 ; |........|
  $D19E:  .byte $01, $01, $01, $01, $01, $01, $01, $01 ; |........|
  $D1A6:  .byte $01, $01, $01, $01, $01, $01, $01, $01 ; |........|
  $D1AE:  .byte $01, $01, $01, $01, $01, $01, $01, $01 ; |........|
  $D1B6:  .byte $01, $01, $01, $01, $01, $01, $01, $01 ; |........|
  $D1BE:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $D1C6:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $D1CE:  .byte $1F, $07, $03, $01, $01, $00, $00, $00 ; |........|
  $D1D6:  .byte $00, $00, $00, $01, $01, $03, $07, $1F ; |........|
  $D1DE:  .byte $00, $00, $00, $80, $80, $C0, $E0, $F8 ; |........|
  $D1E6:  .byte $F8, $E0, $C0, $80, $80, $00, $00, $00 ; |........|
  $D1EE:  .byte $E0, $F8, $FC, $FE, $FE, $FF, $FF, $FF ; |........|
  $D1F6:  .byte $FF, $FF, $FF, $FE, $FE, $FC, $F8, $E0 ; |........|
  $D1FE:  .byte $FF, $FF, $FF, $7F, $7F, $3F, $1F, $07 ; |.....?..|
  $D206:  .byte $07, $1F, $3F, $7F, $7F, $FF, $FF, $FF ; |..?.....|
  $D20E:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $D216:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $D21E:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $D226:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $D22E:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $D236:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $D23E:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $D246:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $D24E:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $D256:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $D25E:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $D266:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $D26E:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $D276:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $D27E:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $D286:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $D28E:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $D296:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $D29E:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $D2A6:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $D2AE:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $D2B6:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $D2BE:  .byte $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF ; |........|
  $D2C6:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $D2CE:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $D2D6:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $D2DE:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $D2E6:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $D2EE:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $D2F6:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $D2FE:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $D306:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $D30E:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $D316:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $D31E:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $D326:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $D32E:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $D336:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $D33E:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $D346:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $D34E:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $D356:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $D35E:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $D366:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $D36E:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $D376:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $D37E:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $D386:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $D38E:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $D396:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $D39E:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $D3A6:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $D3AE:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $D3B6:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $D3BE:  .byte $E7, $84, $E7, $00, $E6, $A8, $AB, $EE ; |........|
  $D3C6:  .byte $7C, $FE, $06, $FE, $FE, $C6, $C6, $C6 ; ||.......|
  $D3CE:  .byte $FC, $FE, $06, $FC, $FE, $C6, $FE, $FC ; |........|
  $D3D6:  .byte $7C, $FE, $06, $C0, $C0, $C6, $FE, $7C ; ||......||
  $D3DE:  .byte $FC, $FE, $06, $C6, $C6, $C6, $FE, $FC ; |........|
  $D3E6:  .byte $7E, $FE, $00, $F8, $F8, $C0, $FE, $7E ; |~......~|
  $D3EE:  .byte $7E, $FE, $00, $F8, $F8, $C0, $C0, $C0 ; |~.......|
  $D3F6:  .byte $7C, $FE, $06, $C0, $CE, $C6, $FE, $7C ; ||......||
  $D3FE:  .byte $C6, $C6                               ; |..|
SID_V1_FREQLO:
  $D400:  .byte $C6                                    ; |.|
SID_V1_FREQHI:
  $D401:  .byte $F6                                    ; |.|
SID_V1_PWLO:
  $D402:  .byte $F6                                    ; |.|
SID_V1_PWHI:
  $D403:  .byte $C6                                    ; |.|
SID_V1_CTRL:
  $D404:  .byte $C6                                    ; |.|
SID_V1_AD:
  $D405:  .byte $C6                                    ; |.|
SID_V1_SR:
  $D406:  .byte $FE                                    ; |.|
SID_V2_FREQLO:
  $D407:  .byte $FE                                    ; |.|
SID_V2_FREQHI:
  $D408:  .byte $00                                    ; |.|
SID_V2_PWLO:
  $D409:  .byte $38                                    ; |8|
SID_V2_PWHI:
  $D40A:  .byte $38                                    ; |8|
SID_V2_CTRL:
  $D40B:  .byte $38                                    ; |8|
SID_V2_AD:
  $D40C:  .byte $FE                                    ; |.|
SID_V2_SR:
  $D40D:  .byte $FE                                    ; |.|
SID_V3_FREQLO:
  $D40E:  .byte $FE                                    ; |.|
SID_V3_FREQHI:
  $D40F:  .byte $FE                                    ; |.|
SID_V3_PWLO:
  $D410:  .byte $00                                    ; |.|
SID_V3_PWHI:
  $D411:  .byte $0C                                    ; |.|
SID_V3_CTRL:
  $D412:  .byte $0C                                    ; |.|
SID_V3_AD:
  $D413:  .byte $CC                                    ; |.|
SID_V3_SR:
  $D414:  .byte $FC                                    ; |.|
SID_FC_LO:
  $D415:  .byte $78                                    ; |x|
SID_FC_HI:
  $D416:  .byte $C6                                    ; |.|
SID_RESFILT:
  $D417:  .byte $CC                                    ; |.|
SID_MODVOL:
  $D418:  .byte $D8, $F8, $F8                          ; |...|
SID_OSC3:
  $D41B:  .byte $D8                                    ; |.|
SID_ENV3:
  $D41C:  .byte $CC, $C6, $C0, $C0, $C0, $C0, $C0, $C0 ; |........|
  $D424:  .byte $FE, $7E, $7E, $FF, $03, $DB, $DB, $DB ; |.~~.....|
  $D42C:  .byte $DB, $DB, $7C, $FE, $06, $C6, $C6, $C6 ; |..|.....|
  $D434:  .byte $C6, $C6, $7C, $FE, $06, $C6, $C6, $C6 ; |..|.....|
  $D43C:  .byte $FE, $7C, $FC, $FE, $06, $FE, $FC, $C0 ; |.|......|
  $D444:  .byte $C0, $C0, $7C, $FE, $06, $C6, $C6, $FE ; |..|.....|
  $D44C:  .byte $7C, $0E, $FC, $FE, $06, $FE, $FC, $D8 ; ||.......|
  $D454:  .byte $CC, $C6, $7E, $FE, $00, $FC, $7E, $06 ; |..~...~.|
  $D45C:  .byte $FE, $FC, $FE, $FE, $00, $38, $38, $38 ; |.....888|
  $D464:  .byte $38, $38, $C6, $C6, $06, $C6, $C6, $C6 ; |88......|
  $D46C:  .byte $FE, $7C, $C6, $C6, $06, $C6, $C6, $EE ; |.|......|
  $D474:  .byte $7C, $38, $DB, $DB, $1B, $DB, $DB, $C3 ; ||8......|
  $D47C:  .byte $FF, $7E, $C6, $EE, $7C, $38, $38, $7C ; |.~..|88||
  $D484:  .byte $EE, $C6, $EE, $EE, $0E, $EE, $7C, $38 ; |......|8|
  $D48C:  .byte $38, $38, $FE, $FE, $00, $38, $70, $E0 ; |88...8p.|
  $D494:  .byte $FE, $FE, $7C, $7C, $60, $60, $60, $60 ; |..||````|
  $D49C:  .byte $7C, $7C, $C6, $A5, $A5, $C6, $38, $30 ; |||....80|
  $D4A4:  .byte $18, $38, $7C, $7C, $0C, $0C, $0C, $0C ; |.8||....|
  $D4AC:  .byte $7C, $7C, $18, $3C, $7E, $FF, $18, $18 ; |||.<~...|
  $D4B4:  .byte $18, $18, $10, $30, $70, $FF, $FF, $70 ; |...0p..p|
  $D4BC:  .byte $30, $10, $00, $00, $00, $00, $00, $00 ; |0.......|
  $D4C4:  .byte $00, $00, $38, $38, $38, $38, $38, $00 ; |..88888.|
  $D4CC:  .byte $38, $38, $E7, $E7, $E7, $00, $00, $00 ; |88......|
  $D4D4:  .byte $00, $00, $6C, $FE, $FE, $6C, $6C, $FE ; |..l..ll.|
  $D4DC:  .byte $FE, $6C, $38, $7E, $B9, $FC, $7E, $3B ; |.l8~..~;|
  $D4E4:  .byte $BB, $7E, $63, $F7, $6E, $1C, $38, $76 ; |.~c.n.8v|
  $D4EC:  .byte $EF, $C6, $30, $78, $EC, $78, $70, $CE ; |..0x.xp.|
  $D4F4:  .byte $CC, $7B, $1C, $38, $70, $00, $00, $00 ; |.{.8p...|
  $D4FC:  .byte $00, $00, $0E, $1C, $38, $38, $38, $38 ; |....8888|
  $D504:  .byte $1C, $0E, $38, $1C, $0E, $0E, $0E, $0E ; |..8.....|
  $D50C:  .byte $1C, $38, $5A, $FF, $3C, $7E, $3C, $FF ; |.8Z.<~<.|
  $D514:  .byte $5A, $00, $00, $18, $18, $7E, $7E, $18 ; |Z....~~.|
  $D51C:  .byte $18, $00, $00, $00, $00, $00, $00, $1C ; |........|
  $D524:  .byte $1C, $38, $00, $00, $00, $7E, $FC, $00 ; |.8...~..|
  $D52C:  .byte $00, $00, $00, $00, $00, $00, $00, $18 ; |........|
  $D534:  .byte $3C, $18, $03, $07, $0E, $1C, $38, $70 ; |<.....8p|
  $D53C:  .byte $E0, $C0, $7C, $FE, $CE, $CE, $E6, $E6 ; |..|.....|
  $D544:  .byte $FE, $7C, $38, $F8, $F8, $38, $38, $38 ; |.|8..888|
  $D54C:  .byte $FE, $FE, $7C, $FE, $CE, $1C, $38, $70 ; |..|...8p|
  $D554:  .byte $FE, $FE, $7C, $FE, $EE, $1C, $1C, $EE ; |..|.....|
  $D55C:  .byte $FE, $7C, $1E, $3E, $76, $EE, $FF, $FF ; |.|.>v...|
  $D564:  .byte $0E, $0E, $7E, $FE, $E0, $FC, $FE, $0E ; |..~.....|
  $D56C:  .byte $FE, $FC, $7E, $FE, $C0, $FC, $FE, $C6 ; |..~.....|
  $D574:  .byte $FE, $7C, $FE, $FE, $0E, $1C, $38, $38 ; |.|....88|
  $D57C:  .byte $38, $38, $7C, $FE, $C6, $7C, $FE, $C6 ; |88|..|..|
  $D584:  .byte $FE, $7C, $7C, $FE, $C6, $FE, $7E, $06 ; |.||...~.|
  $D58C:  .byte $FE, $FC, $18, $3C, $18, $00, $00, $18 ; |...<....|
  $D594:  .byte $3C, $18, $18, $3C, $18, $00, $00, $1C ; |<..<....|
  $D59C:  .byte $1C, $38, $1E, $38, $70, $E0, $70, $38 ; |.8.8p.p8|
  $D5A4:  .byte $1E, $00, $00, $7E, $FC, $00, $00, $7E ; |...~...~|
  $D5AC:  .byte $FC, $00, $F0, $38, $1C, $0E, $1C, $38 ; |...8...8|
  $D5B4:  .byte $F0, $00, $7C, $FE, $CE, $1C, $38, $00 ; |..|...8.|
  $D5BC:  .byte $38, $38, $06, $0E, $03, $01, $01, $03 ; |88......|
  $D5C4:  .byte $0E, $06, $09, $0E, $03, $01, $01, $03 ; |........|
  $D5CC:  .byte $0E, $09, $09, $02, $03, $01, $01, $03 ; |........|
  $D5D4:  .byte $02, $09, $09, $02, $0A, $01, $01, $0A ; |........|
  $D5DC:  .byte $02, $09, $09, $02, $0A, $07, $07, $0A ; |........|
  $D5E4:  .byte $02, $09, $0B, $02, $0A, $07, $07, $0A ; |........|
  $D5EC:  .byte $02, $0B, $0B, $0C, $0A, $07, $07, $0A ; |........|
  $D5F4:  .byte $0C, $0B, $0B, $0C, $0F, $07, $07, $0F ; |........|
  $D5FC:  .byte $0C, $0B, $0B, $0C, $0F, $01, $01, $0F ; |........|
  $D604:  .byte $0C, $0B, $00, $0C, $0F, $01, $01, $0F ; |........|
  $D60C:  .byte $0C, $00, $00, $00, $0F, $01, $01, $0F ; |........|
  $D614:  .byte $00, $00, $00, $00, $00, $01, $01, $00 ; |........|
  $D61C:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $D624:  .byte $00, $00, $06, $00, $00, $00, $00, $00 ; |........|
  $D62C:  .byte $00, $06, $06, $0E, $00, $00, $00, $00 ; |........|
  $D634:  .byte $0E, $06, $06, $0E, $03, $00, $00, $03 ; |........|
  $D63C:  .byte $0E, $06, $06, $0E, $03, $01, $01, $03 ; |........|
  $D644:  .byte $0E, $06, $09, $0E, $03, $01, $01, $03 ; |........|
  $D64C:  .byte $0E, $09, $09, $02, $03, $01, $01, $03 ; |........|
  $D654:  .byte $02, $09, $09, $02, $0A, $01, $01, $0A ; |........|
  $D65C:  .byte $02, $09, $09, $02, $0A, $07, $07, $0A ; |........|
  $D664:  .byte $02, $09, $0B, $02, $0A, $07, $07, $0A ; |........|
  $D66C:  .byte $02, $0B, $0B, $0C, $0A, $07, $07, $0A ; |........|
  $D674:  .byte $0C, $0B, $0B, $0C, $0F, $07, $07, $0F ; |........|
  $D67C:  .byte $0C, $0B, $0B, $0C, $0F, $01, $01, $0F ; |........|
  $D684:  .byte $0C, $0B, $00, $0C, $0F, $01, $01, $0F ; |........|
  $D68C:  .byte $0C, $00, $00, $00, $0F, $01, $01, $0F ; |........|
  $D694:  .byte $00, $00, $00, $00, $00, $01, $01, $00 ; |........|
  $D69C:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $D6A4:  .byte $03, $03, $0E, $0E, $0E, $0E, $0E, $0E ; |........|
  $D6AC:  .byte $0E, $0E, $06, $06, $00, $00, $00, $00 ; |........|
  $D6B4:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $D6BC:  .byte $00, $00, $01, $08, $09, $09, $09, $08 ; |........|
  $D6C4:  .byte $08, $09, $01, $08, $09, $09, $09, $09 ; |........|
  $D6CC:  .byte $07, $08, $01, $08, $09, $09, $09, $08 ; |........|
  $D6D4:  .byte $07, $08, $01, $08, $09, $09, $09, $09 ; |........|
  $D6DC:  .byte $07, $09, $01, $08, $09, $09, $09, $09 ; |........|
  $D6E4:  .byte $07, $08, $01, $08, $09, $09, $09, $09 ; |........|
  $D6EC:  .byte $07, $08, $01, $08, $09, $09, $09, $09 ; |........|
  $D6F4:  .byte $07, $09, $01, $08, $09, $09, $09, $09 ; |........|
  $D6FC:  .byte $07, $08, $01, $08, $09, $09, $09, $09 ; |........|
  $D704:  .byte $07, $08, $01, $08, $09, $09, $09, $09 ; |........|
  $D70C:  .byte $07, $09, $01, $08, $09, $09, $09, $09 ; |........|
  $D714:  .byte $07, $08, $01, $08, $09, $09, $09, $09 ; |........|
  $D71C:  .byte $07, $08, $01, $08, $09, $09, $09, $09 ; |........|
  $D724:  .byte $07, $09, $01, $08, $09, $09, $09, $09 ; |........|
  $D72C:  .byte $07, $08, $01, $08, $09, $09, $09, $09 ; |........|
  $D734:  .byte $07, $08, $01, $08, $09, $09, $09, $09 ; |........|
  $D73C:  .byte $07, $09, $01, $08, $09, $09, $09, $09 ; |........|
  $D744:  .byte $07, $08, $01, $08, $09, $09, $09, $09 ; |........|
  $D74C:  .byte $07, $08, $01, $08, $09, $09, $09, $09 ; |........|
  $D754:  .byte $07, $09, $01, $08, $09, $09, $09, $09 ; |........|
  $D75C:  .byte $07, $08, $01, $08, $09, $09, $09, $09 ; |........|
  $D764:  .byte $07, $08, $01, $08, $09, $09, $09, $09 ; |........|
  $D76C:  .byte $07, $09, $01, $08, $09, $09, $09, $09 ; |........|
  $D774:  .byte $07, $08, $01, $08, $09, $09, $09, $09 ; |........|
  $D77C:  .byte $07, $08, $01, $08, $09, $09, $09, $09 ; |........|
  $D784:  .byte $07, $09, $01, $08, $09, $09, $09, $09 ; |........|
  $D78C:  .byte $07, $08, $01, $08, $09, $09, $09, $09 ; |........|
  $D794:  .byte $07, $08, $01, $08, $09, $09, $09, $09 ; |........|
  $D79C:  .byte $07, $09, $01, $08, $09, $09, $08, $09 ; |........|
  $D7A4:  .byte $07, $08, $01, $08, $09, $09, $09, $09 ; |........|
  $D7AC:  .byte $08, $08, $01, $08, $09, $09           ; |......|
