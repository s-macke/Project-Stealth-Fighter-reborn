; Module: tt (Title sequence controller)
; File:   data/extract/tt (4155 bytes, PRG header=$2000)
; Base:   $2000-$3039 (4153 bytes)
; Symbols: disasm/symbols/title.json
; Mode:   flow-based recursive descent (group: tt, ms, d3)
; Stats:  1440 instructions, 3501 B code (84.3%), 652 B data/unreached

TITLE_MAIN:
  $2000: A9 00     LDA #$00              
  $2002: 8D 15 D0  STA VIC_SPENA         
  $2005: 20 90 FF  JSR KERNAL_SETMSG     
  $2008: 20 AE C7  JSR TT_INLINE_LOAD    
  $200B: 4C 47 00 A0  .inline "LG", $A000
  $200F: A9 36     LDA #$36               ; '6'
  $2011: 85 01     STA CPU_PORT          
  $2013: A2 00     LDX #$00              
  $2015: A9 A0     LDA #$A0              
  $2017: 20 F2 C7  JSR BOOT_RLE_DECOMPRESS
  $201A: A0 00     LDY #$00              
  $201C: A9 20     LDA #$20               ; ' '
L_201E:
  $201E: 99 00 80  STA $8000,Y           
  $2021: 99 00 81  STA BLUEPRINT_MAIN,Y  
  $2024: 99 00 82  STA $8200,Y           
  $2027: 99 00 83  STA $8300,Y           
  $202A: C8        INY                   
  $202B: D0 F1     BNE L_201E            
  $202D: A0 00     LDY #$00              
  $202F: 98        TYA                   
L_2030:
  $2030: 99 B4 82  STA $82B4,Y           
  $2033: C8        INY                   
  $2034: D0 FA     BNE L_2030            
  $2036: A9 00     LDA #$00              
  $2038: 8D 20 D0  STA VIC_BORDER        
  $203B: 8D 21 D0  STA VIC_BG0           
  $203E: A9 01     LDA #$01              
  $2040: 8D 00 DD  STA CIA2_PRA          
  $2043: A9 08     LDA #$08              
  $2045: 8D 18 D0  STA VIC_MEMPTR        
  $2048: A9 3B     LDA #$3B               ; ';'
  $204A: 8D 11 D0  STA VIC_CTRL1         
  $204D: A9 C8     LDA #$C8              
  $204F: 8D 16 D0  STA VIC_CTRL2         
  $2052: 20 AE C7  JSR TT_INLINE_LOAD    
  $2055: 4D 4D 00 40  .inline "MM", $4000
  $2059: A2 00     LDX #$00              
  $205B: A9 40     LDA #$40               ; '@'
  $205D: 20 F2 C7  JSR BOOT_RLE_DECOMPRESS
  $2060: A0 00     LDY #$00              
  $2062: A9 20     LDA #$20               ; ' '
L_2064:
  $2064: 99 B4 82  STA $82B4,Y           
  $2067: C8        INY                   
  $2068: D0 FA     BNE L_2064            
  $206A: 20 AE C7  JSR TT_INLINE_LOAD    
  $206D: 54 4E 00 78  .inline "TN", $7800
  $2071: A2 00     LDX #$00              
  $2073: A9 78     LDA #$78               ; 'x'
  $2075: 20 F2 C7  JSR BOOT_RLE_DECOMPRESS
  $2078: A0 00     LDY #$00              
L_207A:
  $207A: A9 08     LDA #$08              
  $207C: 99 00 D8  STA $D800,Y           
  $207F: 99 00 D9  STA $D900,Y           
  $2082: 99 00 DA  STA $DA00,Y           
  $2085: 99 00 DB  STA $DB00,Y           
  $2088: A9 B7     LDA #$B7              
  $208A: 99 00 71  STA $7100,Y           
  $208D: 99 00 72  STA $7200,Y           
  $2090: 99 00 74  STA $7400,Y           
  $2093: 99 00 75  STA $7500,Y           
  $2096: 99 00 76  STA $7600,Y           
  $2099: C8        INY                   
  $209A: D0 DE     BNE L_207A            
  $209C: 20 20 21  JSR TITLE_INIT_JET_BAND
  $209F: 20 D2 24  JSR TITLE_INIT_TERRAIN_BAND
  $20A2: 20 D5 26  JSR TITLE_INIT_STEALTH_SPR
  $20A5: 20 EC 28  JSR TITLE_INIT_FIGHTER_SPR
  $20A8: 20 F9 2A  JSR TITLE_INIT_SKY_SPR
  $20AB: 20 7C 2D  JSR TITLE_INIT_COLOR_CYCLE
  $20AE: A9 1B     LDA #$1B              
  $20B0: 8D 11 D0  STA VIC_CTRL1         
  $20B3: A9 D8     LDA #$D8              
  $20B5: 8D 16 D0  STA VIC_CTRL2         
  $20B8: A9 06     LDA #$06              
  $20BA: 8D 21 D0  STA VIC_BG0           
  $20BD: A9 0B     LDA #$0B              
  $20BF: 8D 22 D0  STA VIC_BG1           
  $20C2: A9 02     LDA #$02              
  $20C4: 8D 00 DD  STA CIA2_PRA          
  $20C7: 20 95 C3  JSR $C395             
  $20CA: 20 C7 2D  JSR TITLE_INSTALL_IRQ 
L_20CD:
  $20CD: A5 F2     LDA $F2               
  $20CF: D0 07     BNE L_20D8            
  $20D1: 20 42 21  JSR TITLE_UPDATE_JET_BAND
  $20D4: A9 01     LDA #$01              
  $20D6: 85 F2     STA $F2               
L_20D8:
  $20D8: A5 E2     LDA $E2               
  $20DA: D0 07     BNE L_20E3            
  $20DC: 20 E7 24  JSR TITLE_UPDATE_TERRAIN_BAND
  $20DF: A9 01     LDA #$01              
  $20E1: 85 E2     STA $E2               
L_20E3:
  $20E3: A5 E3     LDA $E3               
  $20E5: D0 07     BNE L_20EE            
  $20E7: 20 F5 26  JSR TITLE_UPDATE_STEALTH_SPR
  $20EA: A9 01     LDA #$01              
  $20EC: 85 E3     STA $E3               
L_20EE:
  $20EE: A5 E4     LDA $E4               
  $20F0: D0 07     BNE L_20F9            
  $20F2: 20 0C 29  JSR TITLE_UPDATE_FIGHTER_SPR
  $20F5: A9 01     LDA #$01              
  $20F7: 85 E4     STA $E4               
L_20F9:
  $20F9: A5 E5     LDA $E5               
  $20FB: D0 07     BNE L_2104            
  $20FD: 20 27 2B  JSR TITLE_UPDATE_SKY_SPR
  $2100: A9 01     LDA #$01              
  $2102: 85 E5     STA $E5               
L_2104:
  $2104: A5 E6     LDA $E6               
  $2106: D0 07     BNE L_210F            
  $2108: 20 8F 2D  JSR TITLE_UPDATE_COLOR_CYCLE
  $210B: A9 01     LDA #$01              
  $210D: 85 E6     STA $E6               
L_210F:
  $210F: A5 EB     LDA $EB               
  $2111: C9 03     CMP #$03              
  $2113: D0 B8     BNE L_20CD            
  $2115: A9 0B     LDA #$0B              
  $2117: 8D 11 D0  STA VIC_CTRL1         
  $211A: 20 E2 C3  JSR $C3E2             
  $211D: 4C 95 C3  JMP $C395             
TITLE_INIT_JET_BAND:
  $2120: A9 01     LDA #$01              
  $2122: 85 F2     STA $F2               
  $2124: A9 00     LDA #$00              
  $2126: 8D 74 23  STA D_2374            
  $2129: 8D 77 24  STA D_2477            
  $212C: 8D 76 24  STA D_2476            
  $212F: 8D F5 21  STA D_21F5            
  $2132: 85 EB     STA $EB               
  $2134: A9 1D     LDA #$1D              
  $2136: 8D 73 23  STA D_2373            
  $2139: A9 D0     LDA #$D0              
  $213B: 85 F1     STA $F1               
  $213D: A9 C0     LDA #$C0              
  $213F: 85 F0     STA $F0               
  $2141: 60        RTS                   
TITLE_UPDATE_JET_BAND:
  $2142: A5 EB     LDA $EB               
  $2144: 30 07     BMI L_214D            
  $2146: AD 76 24  LDA D_2476            
  $2149: F0 4A     BEQ L_2195            
  $214B: D0 7D     BNE L_21CA            
L_214D:
  $214D: EE 78 24  INC D_2478            
  $2150: D0 03     BNE L_2155            
  $2152: EE 79 24  INC D_2479            
L_2155:
  $2155: AD 79 24  LDA D_2479            
  $2158: C9 2A     CMP #$2A               ; '*'
  $215A: B0 29     BCS L_2185            
  $215C: A2 00     LDX #$00              
  $215E: 8E 03 DC  STX CIA1_DDRB         
  $2161: AD 00 DC  LDA CIA1_PRA          
  $2164: 29 10     AND #$10              
  $2166: F0 1D     BEQ L_2185            
  $2168: AD 00 DC  LDA CIA1_PRA          
  $216B: 29 0F     AND #$0F              
  $216D: 49 0F     EOR #$0F              
  $216F: D0 6F     BNE L_21E0            
  $2171: A2 FF     LDX #$FF              
  $2173: 8E 03 DC  STX CIA1_DDRB         
  $2176: E8        INX                   
  $2177: 8E 02 DC  STX CIA1_DDRA         
  $217A: 8E 01 DC  STX CIA1_PRB          
  $217D: AE 00 DC  LDX CIA1_PRA          
  $2180: E8        INX                   
  $2181: D0 02     BNE L_2185            
  $2183: F0 5B     BEQ L_21E0            
L_2185:
  $2185: A2 00     LDX #$00              
  $2187: 8E 03 DC  STX CIA1_DDRB         
  $218A: CA        DEX                   
  $218B: 8E 02 DC  STX CIA1_DDRA         
  $218E: A9 02     LDA #$02              
  $2190: 85 EB     STA $EB               
  $2192: 20 09 08  JSR SID_PLAY_SONG_B   
L_2195:
  $2195: AE 77 24  LDX D_2477            
  $2198: BD 7A 24  LDA D_247A,X          
  $219B: D0 1E     BNE L_21BB            
  $219D: BD 7B 24  LDA D_247B,X          
  $21A0: 85 EB     STA $EB               
  $21A2: C9 01     CMP #$01              
  $21A4: F0 09     BEQ L_21AF            
  $21A6: EE 77 24  INC D_2477            
  $21A9: EE 77 24  INC D_2477            
  $21AC: 4C E0 21  JMP L_21E0            
L_21AF:
  $21AF: 20 06 08  JSR SID_PLAY_SONG_A   
  $21B2: EE 77 24  INC D_2477            
  $21B5: EE 77 24  INC D_2477            
  $21B8: 4C 95 21  JMP L_2195            
L_21BB:
  $21BB: 8D 76 24  STA D_2476            
  $21BE: BD 7B 24  LDA D_247B,X          
  $21C1: 8D 75 24  STA D_2475            
  $21C4: EE 77 24  INC D_2477            
  $21C7: EE 77 24  INC D_2477            
L_21CA:
  $21CA: EE F5 21  INC D_21F5            
  $21CD: AD F5 21  LDA D_21F5            
  $21D0: CD 75 24  CMP D_2475            
  $21D3: 90 0B     BCC L_21E0            
  $21D5: A9 00     LDA #$00              
  $21D7: 8D F5 21  STA D_21F5            
  $21DA: 20 F7 21  JSR L_21F7            
  $21DD: CE 76 24  DEC D_2476            
L_21E0:
  $21E0: A5 F0     LDA $F0               
  $21E2: 29 F0     AND #$F0              
  $21E4: 85 F0     STA $F0               
  $21E6: AE F6 21  LDX D_21F6            
  $21E9: BD 75 23  LDA D_2375,X          
  $21EC: 0A        ASL A                 
  $21ED: 05 F0     ORA $F0               
  $21EF: 85 F0     STA $F0               
  $21F1: EE F6 21  INC D_21F6            
  $21F4: 60        RTS                   
D_21F5:
  $21F5:  .byte $00                                    ; |.|
D_21F6:
  $21F6:  .byte $00                                    ; |.|
L_21F7:
  $21F7: AD 74 23  LDA D_2374            
  $21FA: 29 07     AND #$07              
  $21FC: 09 D0     ORA #$D0              
  $21FE: 85 F1     STA $F1               
  $2200: AD 74 23  LDA D_2374            
  $2203: EE 74 23  INC D_2374            
  $2206: EE 74 23  INC D_2374            
  $2209: 29 0F     AND #$0F              
  $220B: F0 08     BEQ L_2215            
  $220D: C9 08     CMP #$08              
  $220F: D0 03     BNE L_2214            
  $2211: 4C A5 22  JMP L_22A5            
L_2214:
  $2214: 60        RTS                   
L_2215:
  $2215: A9 D0     LDA #$D0              
  $2217: 85 F0     STA $F0               
  $2219: A0 26     LDY #$26               ; '&'
L_221B:
  $221B: B9 F0 70  LDA $70F0,Y           
  $221E: 99 F1 74  STA $74F1,Y           
  $2221: B9 18 71  LDA $7118,Y           
  $2224: 99 19 75  STA $7519,Y           
  $2227: B9 40 71  LDA $7140,Y           
  $222A: 99 41 75  STA $7541,Y           
  $222D: B9 68 71  LDA $7168,Y           
  $2230: 99 69 75  STA $7569,Y           
  $2233: B9 90 71  LDA $7190,Y           
  $2236: 99 91 75  STA $7591,Y           
  $2239: B9 B8 71  LDA $71B8,Y           
  $223C: 99 B9 75  STA $75B9,Y           
  $223F: B9 E0 71  LDA $71E0,Y           
  $2242: 99 E1 75  STA $75E1,Y           
  $2245: B9 08 72  LDA $7208,Y           
  $2248: 99 09 76  STA $7609,Y           
  $224B: B9 30 72  LDA $7230,Y           
  $224E: 99 31 76  STA $7631,Y           
  $2251: 88        DEY                   
  $2252: 10 C7     BPL L_221B            
  $2254: AC 73 23  LDY D_2373            
  $2257: B9 35 23  LDA TITLE_JET_COL_PTR_LO,Y
  $225A: 85 FE     STA $FE               
  $225C: B9 54 23  LDA TITLE_JET_COL_PTR_HI,Y
  $225F: 85 FF     STA $FF               
  $2261: C0 1E     CPY #$1E              
  $2263: F0 05     BEQ L_226A            
  $2265: 88        DEY                   
  $2266: 10 02     BPL L_226A            
  $2268: A0 1E     LDY #$1E              
L_226A:
  $226A: 8C 73 23  STY D_2373            
  $226D: A0 00     LDY #$00              
  $226F: B1 FE     LDA ($FE),Y           
  $2271: 8D F0 74  STA $74F0             
  $2274: C8        INY                   
  $2275: B1 FE     LDA ($FE),Y           
  $2277: 8D 18 75  STA $7518             
  $227A: C8        INY                   
  $227B: B1 FE     LDA ($FE),Y           
  $227D: 8D 40 75  STA $7540             
  $2280: C8        INY                   
  $2281: B1 FE     LDA ($FE),Y           
  $2283: 8D 68 75  STA $7568             
  $2286: C8        INY                   
  $2287: B1 FE     LDA ($FE),Y           
  $2289: 8D 90 75  STA $7590             
  $228C: C8        INY                   
  $228D: B1 FE     LDA ($FE),Y           
  $228F: 8D B8 75  STA $75B8             
  $2292: C8        INY                   
  $2293: B1 FE     LDA ($FE),Y           
  $2295: 8D E0 75  STA $75E0             
  $2298: C8        INY                   
  $2299: B1 FE     LDA ($FE),Y           
  $229B: 8D 08 76  STA $7608             
  $229E: C8        INY                   
  $229F: B1 FE     LDA ($FE),Y           
  $22A1: 8D 30 76  STA $7630             
  $22A4: 60        RTS                   
L_22A5:
  $22A5: A9 C0     LDA #$C0              
  $22A7: 85 F0     STA $F0               
  $22A9: A0 26     LDY #$26               ; '&'
L_22AB:
  $22AB: B9 F0 74  LDA $74F0,Y           
  $22AE: 99 F1 70  STA $70F1,Y           
  $22B1: B9 18 75  LDA $7518,Y           
  $22B4: 99 19 71  STA $7119,Y           
  $22B7: B9 40 75  LDA $7540,Y           
  $22BA: 99 41 71  STA $7141,Y           
  $22BD: B9 68 75  LDA $7568,Y           
  $22C0: 99 69 71  STA $7169,Y           
  $22C3: B9 90 75  LDA $7590,Y           
  $22C6: 99 91 71  STA $7191,Y           
  $22C9: B9 B8 75  LDA $75B8,Y           
  $22CC: 99 B9 71  STA $71B9,Y           
  $22CF: B9 E0 75  LDA $75E0,Y           
  $22D2: 99 E1 71  STA $71E1,Y           
  $22D5: B9 08 76  LDA $7608,Y           
  $22D8: 99 09 72  STA $7209,Y           
  $22DB: B9 30 76  LDA $7630,Y           
  $22DE: 99 31 72  STA $7231,Y           
  $22E1: 88        DEY                   
  $22E2: 10 C7     BPL L_22AB            
  $22E4: AC 73 23  LDY D_2373            
  $22E7: B9 35 23  LDA TITLE_JET_COL_PTR_LO,Y
  $22EA: 85 FE     STA $FE               
  $22EC: B9 54 23  LDA TITLE_JET_COL_PTR_HI,Y
  $22EF: 85 FF     STA $FF               
  $22F1: C0 1E     CPY #$1E              
  $22F3: F0 05     BEQ L_22FA            
  $22F5: 88        DEY                   
  $22F6: 10 02     BPL L_22FA            
  $22F8: A0 1E     LDY #$1E              
L_22FA:
  $22FA: 8C 73 23  STY D_2373            
  $22FD: A0 00     LDY #$00              
  $22FF: B1 FE     LDA ($FE),Y           
  $2301: 8D F0 70  STA $70F0             
  $2304: C8        INY                   
  $2305: B1 FE     LDA ($FE),Y           
  $2307: 8D 18 71  STA $7118             
  $230A: C8        INY                   
  $230B: B1 FE     LDA ($FE),Y           
  $230D: 8D 40 71  STA $7140             
  $2310: C8        INY                   
  $2311: B1 FE     LDA ($FE),Y           
  $2313: 8D 68 71  STA $7168             
  $2316: C8        INY                   
  $2317: B1 FE     LDA ($FE),Y           
  $2319: 8D 90 71  STA $7190             
  $231C: C8        INY                   
  $231D: B1 FE     LDA ($FE),Y           
  $231F: 8D B8 71  STA $71B8             
  $2322: C8        INY                   
  $2323: B1 FE     LDA ($FE),Y           
  $2325: 8D E0 71  STA $71E0             
  $2328: C8        INY                   
  $2329: B1 FE     LDA ($FE),Y           
  $232B: 8D 08 72  STA $7208             
  $232E: C8        INY                   
  $232F: B1 FE     LDA ($FE),Y           
  $2331: 8D 30 72  STA $7230             
  $2334: 60        RTS                   
TITLE_JET_COL_PTR_LO:
  $2335:  .byte $00, $09, $12, $1B                     ; |....|
  $2339:  .text "$-6?HQZclu~"
  $2344:  .byte $87, $90, $99, $A2, $AB, $B4, $BD, $C6 ; |........|
  $234C:  .byte $CF, $D8, $E1, $EA, $F3, $FC, $05, $0E ; |........|
TITLE_JET_COL_PTR_HI:
  $2354:  .text "`````````````````````````````aa"
D_2373:
  $2373:  .byte $00                                    ; |.|
D_2374:
  $2374:  .byte $00                                    ; |.|
D_2375:
  $2375:  .byte $03, $03, $03, $03, $03, $03, $03, $03 ; |........|
  $237D:  .byte $03, $03, $03, $03, $03, $03, $03, $03 ; |........|
  $2385:  .byte $03, $03, $03, $03, $03, $03, $03, $03 ; |........|
  $238D:  .byte $03, $03, $03, $03, $03, $03, $03, $03 ; |........|
  $2395:  .byte $03, $03, $03, $03, $03, $03, $03, $03 ; |........|
  $239D:  .byte $03, $03, $03, $03, $03, $03, $03, $03 ; |........|
  $23A5:  .byte $02, $02, $02, $02, $02, $02, $02, $02 ; |........|
  $23AD:  .byte $02, $02, $02, $02, $02, $02, $02, $02 ; |........|
  $23B5:  .byte $02, $02, $02, $02, $02, $02, $02, $02 ; |........|
  $23BD:  .byte $02, $02, $02, $02, $02, $02, $02, $02 ; |........|
  $23C5:  .byte $02, $02, $02, $02, $02, $02, $02, $02 ; |........|
  $23CD:  .byte $02, $02, $02, $02, $02, $02, $02, $02 ; |........|
  $23D5:  .byte $01, $01, $01, $01, $01, $01, $01, $01 ; |........|
  $23DD:  .byte $01, $01, $01, $01, $01, $01, $01, $01 ; |........|
  $23E5:  .byte $01, $01, $01, $01, $01, $01, $01, $01 ; |........|
  $23ED:  .byte $01, $01, $01, $01, $01, $01, $01, $01 ; |........|
  $23F5:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $23FD:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $2405:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $240D:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $2415:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $241D:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $2425:  .byte $01, $01, $01, $01, $01, $01, $01, $01 ; |........|
  $242D:  .byte $01, $01, $01, $01, $01, $01, $01, $01 ; |........|
  $2435:  .byte $01, $01, $01, $01, $01, $01, $01, $01 ; |........|
  $243D:  .byte $01, $01, $01, $01, $01, $01, $01, $01 ; |........|
  $2445:  .byte $02, $02, $02, $02, $02, $02, $02, $02 ; |........|
  $244D:  .byte $02, $02, $02, $02, $02, $02, $02, $02 ; |........|
  $2455:  .byte $02, $02, $02, $02, $02, $02, $02, $02 ; |........|
  $245D:  .byte $02, $02, $02, $02, $02, $02, $02, $02 ; |........|
  $2465:  .byte $02, $02, $02, $02, $02, $02, $02, $02 ; |........|
  $246D:  .byte $02, $02, $02, $02, $02, $02, $02, $02 ; |........|
D_2475:
  $2475:  .byte $00                                    ; |.|
D_2476:
  $2476:  .byte $00                                    ; |.|
D_2477:
  $2477:  .byte $00                                    ; |.|
D_2478:
  $2478:  .byte $00                                    ; |.|
D_2479:
  $2479:  .byte $00                                    ; |.|
D_247A:
  $247A:  .byte $00                                    ; |.|
D_247B:
  $247B:  .byte $01, $01, $F0, $78, $03, $05, $04, $04 ; |...x....|
  $2483:  .byte $05, $03, $06, $02, $07, $01, $08, $01 ; |........|
  $248B:  .byte $09, $01, $0A, $01, $0B, $00, $80, $01 ; |........|
  $2493:  .byte $0B, $01, $0A, $01, $09, $01, $08, $02 ; |........|
  $249B:  .byte $07, $03, $06, $03, $05, $01, $04, $01 ; |........|
  $24A3:  .byte $05, $04, $04, $01, $03, $02, $04, $02 ; |........|
  $24AB:  .byte $03, $01, $04, $03, $03, $01, $02, $02 ; |........|
  $24B3:  .byte $03, $02, $02, $01, $03, $07, $02, $01 ; |........|
  $24BB:  .byte $01, $05, $02, $01, $01, $03, $02, $02 ; |........|
  $24C3:  .byte $01, $02, $02, $03, $01, $01, $02, $64 ; |.......d|
  $24CB:  .byte $01, $00, $03, $FF, $01, $FF, $FF      ; |.......|
TITLE_INIT_TERRAIN_BAND:
  $24D2: A9 01     LDA #$01              
  $24D4: 85 E2     STA $E2               
  $24D6: A2 00     LDX #$00              
  $24D8: 8E D4 26  STX D_26D4            
L_24DB:
  $24DB: 20 F3 24  JSR L_24F3            
  $24DE: 20 93 25  JSR L_2593            
  $24E1: E8        INX                   
  $24E2: E0 28     CPX #$28               ; '('
  $24E4: 90 F5     BCC L_24DB            
  $24E6: 60        RTS                   
TITLE_UPDATE_TERRAIN_BAND:
  $24E7: AD D4 26  LDA D_26D4            
  $24EA: EE D4 26  INC D_26D4            
  $24ED: 6A        ROR A                 
  $24EE: 90 03     BCC L_24F3            
  $24F0: 4C 93 25  JMP L_2593            
L_24F3:
  $24F3: A9 DE     LDA #$DE              
  $24F5: 85 E0     STA $E0               
  $24F7: A9 D0     LDA #$D0              
  $24F9: 85 E1     STA $E1               
  $24FB: A0 00     LDY #$00              
L_24FD:
  $24FD: B9 59 72  LDA $7259,Y           
  $2500: 99 58 76  STA $7658,Y           
  $2503: B9 81 72  LDA $7281,Y           
  $2506: 99 80 76  STA $7680,Y           
  $2509: B9 A9 72  LDA $72A9,Y           
  $250C: 99 A8 76  STA $76A8,Y           
  $250F: B9 D1 72  LDA $72D1,Y           
  $2512: 99 D0 76  STA $76D0,Y           
  $2515: B9 F9 72  LDA $72F9,Y           
  $2518: 99 F8 76  STA $76F8,Y           
  $251B: B9 21 73  LDA $7321,Y           
  $251E: 99 20 77  STA $7720,Y           
  $2521: B9 49 73  LDA $7349,Y           
  $2524: 99 48 77  STA $7748,Y           
  $2527: B9 71 73  LDA $7371,Y           
  $252A: 99 70 77  STA $7770,Y           
  $252D: B9 99 73  LDA $7399,Y           
  $2530: 99 98 77  STA $7798,Y           
  $2533: B9 C1 73  LDA $73C1,Y           
  $2536: 99 C0 77  STA $77C0,Y           
  $2539: C8        INY                   
  $253A: C0 27     CPY #$27               ; '''
  $253C: 90 BF     BCC L_24FD            
  $253E: AC D3 26  LDY D_26D3            
  $2541: B9 33 26  LDA TITLE_TERRAIN_COL_PTR_LO,Y
  $2544: 85 FE     STA $FE               
  $2546: B9 83 26  LDA TITLE_TERRAIN_COL_PTR_HI,Y
  $2549: 85 FF     STA $FF               
  $254B: C8        INY                   
  $254C: C0 50     CPY #$50               ; 'P'
  $254E: D0 02     BNE L_2552            
  $2550: A0 00     LDY #$00              
L_2552:
  $2552: 8C D3 26  STY D_26D3            
  $2555: A0 00     LDY #$00              
  $2557: B1 FE     LDA ($FE),Y           
  $2559: 8D 7F 76  STA $767F             
  $255C: C8        INY                   
  $255D: B1 FE     LDA ($FE),Y           
  $255F: 8D A7 76  STA $76A7             
  $2562: C8        INY                   
  $2563: B1 FE     LDA ($FE),Y           
  $2565: 8D CF 76  STA $76CF             
  $2568: C8        INY                   
  $2569: B1 FE     LDA ($FE),Y           
  $256B: 8D F7 76  STA $76F7             
  $256E: C8        INY                   
  $256F: B1 FE     LDA ($FE),Y           
  $2571: 8D 1F 77  STA $771F             
  $2574: C8        INY                   
  $2575: B1 FE     LDA ($FE),Y           
  $2577: 8D 47 77  STA $7747             
  $257A: C8        INY                   
  $257B: B1 FE     LDA ($FE),Y           
  $257D: 8D 6F 77  STA $776F             
  $2580: C8        INY                   
  $2581: B1 FE     LDA ($FE),Y           
  $2583: 8D 97 77  STA $7797             
  $2586: C8        INY                   
  $2587: B1 FE     LDA ($FE),Y           
  $2589: 8D BF 77  STA $77BF             
  $258C: C8        INY                   
  $258D: B1 FE     LDA ($FE),Y           
  $258F: 8D E7 77  STA $77E7             
  $2592: 60        RTS                   
L_2593:
  $2593: A9 CE     LDA #$CE              
  $2595: 85 E0     STA $E0               
  $2597: A9 D0     LDA #$D0              
  $2599: 85 E1     STA $E1               
  $259B: A0 00     LDY #$00              
L_259D:
  $259D: B9 59 76  LDA $7659,Y           
  $25A0: 99 58 72  STA $7258,Y           
  $25A3: B9 81 76  LDA $7681,Y           
  $25A6: 99 80 72  STA $7280,Y           
  $25A9: B9 A9 76  LDA $76A9,Y           
  $25AC: 99 A8 72  STA $72A8,Y           
  $25AF: B9 D1 76  LDA $76D1,Y           
  $25B2: 99 D0 72  STA $72D0,Y           
  $25B5: B9 F9 76  LDA $76F9,Y           
  $25B8: 99 F8 72  STA $72F8,Y           
  $25BB: B9 21 77  LDA $7721,Y           
  $25BE: 99 20 73  STA $7320,Y           
  $25C1: B9 49 77  LDA $7749,Y           
  $25C4: 99 48 73  STA $7348,Y           
  $25C7: B9 71 77  LDA $7771,Y           
  $25CA: 99 70 73  STA $7370,Y           
  $25CD: B9 99 77  LDA $7799,Y           
  $25D0: 99 98 73  STA $7398,Y           
  $25D3: B9 C1 77  LDA $77C1,Y           
  $25D6: 99 C0 73  STA $73C0,Y           
  $25D9: C8        INY                   
  $25DA: C0 27     CPY #$27               ; '''
  $25DC: 90 BF     BCC L_259D            
  $25DE: AC D3 26  LDY D_26D3            
  $25E1: B9 33 26  LDA TITLE_TERRAIN_COL_PTR_LO,Y
  $25E4: 85 FE     STA $FE               
  $25E6: B9 83 26  LDA TITLE_TERRAIN_COL_PTR_HI,Y
  $25E9: 85 FF     STA $FF               
  $25EB: C8        INY                   
  $25EC: C0 50     CPY #$50               ; 'P'
  $25EE: D0 02     BNE L_25F2            
  $25F0: A0 00     LDY #$00              
L_25F2:
  $25F2: 8C D3 26  STY D_26D3            
  $25F5: A0 00     LDY #$00              
  $25F7: B1 FE     LDA ($FE),Y           
  $25F9: 8D 7F 72  STA $727F             
  $25FC: C8        INY                   
  $25FD: B1 FE     LDA ($FE),Y           
  $25FF: 8D A7 72  STA $72A7             
  $2602: C8        INY                   
  $2603: B1 FE     LDA ($FE),Y           
  $2605: 8D CF 72  STA $72CF             
  $2608: C8        INY                   
  $2609: B1 FE     LDA ($FE),Y           
  $260B: 8D F7 72  STA $72F7             
  $260E: C8        INY                   
  $260F: B1 FE     LDA ($FE),Y           
  $2611: 8D 1F 73  STA $731F             
  $2614: C8        INY                   
  $2615: B1 FE     LDA ($FE),Y           
  $2617: 8D 47 73  STA $7347             
  $261A: C8        INY                   
  $261B: B1 FE     LDA ($FE),Y           
  $261D: 8D 6F 73  STA $736F             
  $2620: C8        INY                   
  $2621: B1 FE     LDA ($FE),Y           
  $2623: 8D 97 73  STA $7397             
  $2626: C8        INY                   
  $2627: B1 FE     LDA ($FE),Y           
  $2629: 8D BF 73  STA $73BF             
  $262C: C8        INY                   
  $262D: B1 FE     LDA ($FE),Y           
  $262F: 8D E7 73  STA $73E7             
  $2632: 60        RTS                   
TITLE_TERRAIN_COL_PTR_LO:
  $2633:  .byte $00, $0A, $14, $1E                     ; |....|
  $2637:  .text "(2<FPZdnx"
  $2640:  .byte $82, $8C, $96, $A0, $AA, $B4, $BE, $C8 ; |........|
  $2648:  .byte $D2, $DC, $E6, $F0, $FA, $04, $0E, $18 ; |........|
  $2650:  .text "\",6@JT^hr|"
  $265A:  .byte $86, $90, $9A, $A4, $AE, $B8, $C2, $CC ; |........|
  $2662:  .byte $D6, $E0, $EA, $F4, $FE, $08, $12, $1C ; |........|
  $266A:  .text "&0:DNXblv"
  $2673:  .byte $80, $8A, $94, $9E, $A8, $B2, $BC, $C6 ; |........|
  $267B:  .byte $D0, $DA, $E4, $EE, $9E, $02, $0C, $16 ; |........|
TITLE_TERRAIN_COL_PTR_HI:
  $2683:  .text "ddddddddddddddddddddddddddeeeeeeeeeeeeee"
  $26AB:  .text "eeeeeeeeeeeefffffffffffffffffffffffffggg"
D_26D3:
  $26D3:  .byte $00                                    ; |.|
D_26D4:
  $26D4:  .byte $00                                    ; |.|
TITLE_INIT_STEALTH_SPR:
  $26D5: A9 01     LDA #$01              
  $26D7: 85 E3     STA $E3               
  $26D9: A9 68     LDA #$68               ; 'h'
  $26DB: 8D D6 28  STA D_28D6            
  $26DE: A9 01     LDA #$01              
  $26E0: 8D D7 28  STA D_28D7            
  $26E3: A9 94     LDA #$94              
  $26E5: 8D D4 28  STA D_28D4            
  $26E8: A9 02     LDA #$02              
  $26EA: 8D D5 28  STA D_28D5            
  $26ED: A9 00     LDA #$00              
  $26EF: 8D D2 28  STA D_28D2            
  $26F2: 8D D3 28  STA D_28D3            
TITLE_UPDATE_STEALTH_SPR:
  $26F5: AD D4 28  LDA D_28D4            
  $26F8: 0D D5 28  ORA D_28D5            
  $26FB: F0 0C     BEQ L_2709            
  $26FD: AD D4 28  LDA D_28D4            
  $2700: D0 03     BNE L_2705            
  $2702: CE D5 28  DEC D_28D5            
L_2705:
  $2705: CE D4 28  DEC D_28D4            
  $2708: 60        RTS                   
L_2709:
  $2709: AD D2 28  LDA D_28D2            
  $270C: 0D D3 28  ORA D_28D3            
  $270F: F0 12     BEQ L_2723            
  $2711: A5 EB     LDA $EB               
  $2713: C9 02     CMP #$02              
  $2715: D0 0B     BNE L_2722            
  $2717: AD D2 28  LDA D_28D2            
  $271A: D0 03     BNE L_271F            
  $271C: CE D3 28  DEC D_28D3            
L_271F:
  $271F: CE D2 28  DEC D_28D2            
L_2722:
  $2722: 60        RTS                   
L_2723:
  $2723: A9 00     LDA #$00              
  $2725: 8D E0 28  STA D_28E0            
  $2728: A9 3F     LDA #$3F               ; '?'
  $272A: 8D EB 28  STA D_28EB            
  $272D: AD D6 28  LDA D_28D6            
  $2730: C9 D4     CMP #$D4              
  $2732: AD D7 28  LDA D_28D7            
  $2735: E9 FE     SBC #$FE              
  $2737: 70 08     BVS L_2741            
  $2739: 10 0E     BPL L_2749            
  $273B: A9 00     LDA #$00              
  $273D: 8D EB 28  STA D_28EB            
  $2740: 60        RTS                   
L_2741:
  $2741: 30 06     BMI L_2749            
  $2743: A9 00     LDA #$00              
  $2745: 8D EB 28  STA D_28EB            
  $2748: 60        RTS                   
L_2749:
  $2749: 38        SEC                   
  $274A: AD D6 28  LDA D_28D6            
  $274D: E9 10     SBC #$10              
  $274F: 8D D6 28  STA D_28D6            
  $2752: 8D DA 28  STA D_28DA            
  $2755: AD D7 28  LDA D_28D7            
  $2758: E9 00     SBC #$00              
  $275A: 8D D7 28  STA D_28D7            
  $275D: D0 14     BNE L_2773            
  $275F: AD D6 28  LDA D_28D6            
  $2762: C9 28     CMP #$28               ; '('
  $2764: D0 35     BNE L_279B            
  $2766: A9 78     LDA #$78               ; 'x'
  $2768: 8D D2 28  STA D_28D2            
  $276B: A9 00     LDA #$00              
  $276D: 8D D3 28  STA D_28D3            
  $2770: 4C 9B 27  JMP L_279B            
L_2773:
  $2773: AD D6 28  LDA D_28D6            
  $2776: C9 E8     CMP #$E8              
  $2778: AD D7 28  LDA D_28D7            
  $277B: E9 FF     SBC #$FF              
  $277D: B0 14     BCS L_2793            
  $277F: AD D6 28  LDA D_28D6            
  $2782: C9 58     CMP #$58               ; 'X'
  $2784: AD D7 28  LDA D_28D7            
  $2787: E9 01     SBC #$01              
  $2789: 90 08     BCC L_2793            
  $278B: AD EB 28  LDA D_28EB            
  $278E: 29 FE     AND #$FE              
  $2790: 8D EB 28  STA D_28EB            
L_2793:
  $2793: AD E0 28  LDA D_28E0            
  $2796: 09 01     ORA #$01              
  $2798: 8D E0 28  STA D_28E0            
L_279B:
  $279B: 18        CLC                   
  $279C: AD D6 28  LDA D_28D6            
  $279F: 69 30     ADC #$30               ; '0'
  $27A1: 8D D8 28  STA D_28D8            
  $27A4: 8D DB 28  STA D_28DB            
  $27A7: AD D7 28  LDA D_28D7            
  $27AA: 69 00     ADC #$00              
  $27AC: 8D D9 28  STA D_28D9            
  $27AF: F0 28     BEQ L_27D9            
  $27B1: AD D8 28  LDA D_28D8            
  $27B4: C9 E8     CMP #$E8              
  $27B6: AD D9 28  LDA D_28D9            
  $27B9: E9 FF     SBC #$FF              
  $27BB: B0 14     BCS L_27D1            
  $27BD: AD D8 28  LDA D_28D8            
  $27C0: C9 58     CMP #$58               ; 'X'
  $27C2: AD D7 28  LDA D_28D7            
  $27C5: E9 01     SBC #$01              
  $27C7: 90 08     BCC L_27D1            
  $27C9: AD EB 28  LDA D_28EB            
  $27CC: 29 FD     AND #$FD              
  $27CE: 8D EB 28  STA D_28EB            
L_27D1:
  $27D1: AD E0 28  LDA D_28E0            
  $27D4: 09 02     ORA #$02              
  $27D6: 8D E0 28  STA D_28E0            
L_27D9:
  $27D9: 18        CLC                   
  $27DA: AD D8 28  LDA D_28D8            
  $27DD: 69 30     ADC #$30               ; '0'
  $27DF: 8D D8 28  STA D_28D8            
  $27E2: 8D DC 28  STA D_28DC            
  $27E5: AD D9 28  LDA D_28D9            
  $27E8: 69 00     ADC #$00              
  $27EA: 8D D9 28  STA D_28D9            
  $27ED: F0 28     BEQ L_2817            
  $27EF: AD D8 28  LDA D_28D8            
  $27F2: C9 E8     CMP #$E8              
  $27F4: AD D9 28  LDA D_28D9            
  $27F7: E9 FF     SBC #$FF              
  $27F9: B0 14     BCS L_280F            
  $27FB: AD D8 28  LDA D_28D8            
  $27FE: C9 58     CMP #$58               ; 'X'
  $2800: AD D7 28  LDA D_28D7            
  $2803: E9 01     SBC #$01              
  $2805: 90 08     BCC L_280F            
  $2807: AD EB 28  LDA D_28EB            
  $280A: 29 FB     AND #$FB              
  $280C: 8D EB 28  STA D_28EB            
L_280F:
  $280F: AD E0 28  LDA D_28E0            
  $2812: 09 04     ORA #$04              
  $2814: 8D E0 28  STA D_28E0            
L_2817:
  $2817: 18        CLC                   
  $2818: AD D8 28  LDA D_28D8            
  $281B: 69 30     ADC #$30               ; '0'
  $281D: 8D D8 28  STA D_28D8            
  $2820: 8D DD 28  STA D_28DD            
  $2823: AD D9 28  LDA D_28D9            
  $2826: 69 00     ADC #$00              
  $2828: 8D D9 28  STA D_28D9            
  $282B: F0 28     BEQ L_2855            
  $282D: AD D8 28  LDA D_28D8            
  $2830: C9 E8     CMP #$E8              
  $2832: AD D9 28  LDA D_28D9            
  $2835: E9 FF     SBC #$FF              
  $2837: B0 14     BCS L_284D            
  $2839: AD D8 28  LDA D_28D8            
  $283C: C9 58     CMP #$58               ; 'X'
  $283E: AD D7 28  LDA D_28D7            
  $2841: E9 01     SBC #$01              
  $2843: 90 08     BCC L_284D            
  $2845: AD EB 28  LDA D_28EB            
  $2848: 29 F7     AND #$F7              
  $284A: 8D EB 28  STA D_28EB            
L_284D:
  $284D: AD E0 28  LDA D_28E0            
  $2850: 09 08     ORA #$08              
  $2852: 8D E0 28  STA D_28E0            
L_2855:
  $2855: 18        CLC                   
  $2856: AD D8 28  LDA D_28D8            
  $2859: 69 30     ADC #$30               ; '0'
  $285B: 8D D8 28  STA D_28D8            
  $285E: 8D DE 28  STA D_28DE            
  $2861: AD D9 28  LDA D_28D9            
  $2864: 69 00     ADC #$00              
  $2866: 8D D9 28  STA D_28D9            
  $2869: F0 28     BEQ L_2893            
  $286B: AD D8 28  LDA D_28D8            
  $286E: C9 E8     CMP #$E8              
  $2870: AD D9 28  LDA D_28D9            
  $2873: E9 FF     SBC #$FF              
  $2875: B0 14     BCS L_288B            
  $2877: AD D8 28  LDA D_28D8            
  $287A: C9 58     CMP #$58               ; 'X'
  $287C: AD D7 28  LDA D_28D7            
  $287F: E9 01     SBC #$01              
  $2881: 90 08     BCC L_288B            
  $2883: AD EB 28  LDA D_28EB            
  $2886: 29 EF     AND #$EF              
  $2888: 8D EB 28  STA D_28EB            
L_288B:
  $288B: AD E0 28  LDA D_28E0            
  $288E: 09 10     ORA #$10              
  $2890: 8D E0 28  STA D_28E0            
L_2893:
  $2893: 18        CLC                   
  $2894: AD D8 28  LDA D_28D8            
  $2897: 69 30     ADC #$30               ; '0'
  $2899: 8D D8 28  STA D_28D8            
  $289C: 8D DF 28  STA D_28DF            
  $289F: AD D9 28  LDA D_28D9            
  $28A2: 69 00     ADC #$00              
  $28A4: 8D D9 28  STA D_28D9            
  $28A7: F0 28     BEQ L_28D1            
  $28A9: AD D8 28  LDA D_28D8            
  $28AC: C9 E8     CMP #$E8              
  $28AE: AD D9 28  LDA D_28D9            
  $28B1: E9 FF     SBC #$FF              
  $28B3: B0 14     BCS L_28C9            
  $28B5: AD D8 28  LDA D_28D8            
  $28B8: C9 58     CMP #$58               ; 'X'
  $28BA: AD D7 28  LDA D_28D7            
  $28BD: E9 01     SBC #$01              
  $28BF: 90 08     BCC L_28C9            
  $28C1: AD EB 28  LDA D_28EB            
  $28C4: 29 DF     AND #$DF              
  $28C6: 8D EB 28  STA D_28EB            
L_28C9:
  $28C9: AD E0 28  LDA D_28E0            
  $28CC: 09 20     ORA #$20               ; ' '
  $28CE: 8D E0 28  STA D_28E0            
L_28D1:
  $28D1: 60        RTS                   
D_28D2:
  $28D2:  .byte $00                                    ; |.|
D_28D3:
  $28D3:  .byte $00                                    ; |.|
D_28D4:
  $28D4:  .byte $00                                    ; |.|
D_28D5:
  $28D5:  .byte $00                                    ; |.|
D_28D6:
  $28D6:  .byte $00                                    ; |.|
D_28D7:
  $28D7:  .byte $00                                    ; |.|
D_28D8:
  $28D8:  .byte $00                                    ; |.|
D_28D9:
  $28D9:  .byte $00                                    ; |.|
D_28DA:
  $28DA:  .byte $00                                    ; |.|
D_28DB:
  $28DB:  .byte $00                                    ; |.|
D_28DC:
  $28DC:  .byte $00                                    ; |.|
D_28DD:
  $28DD:  .byte $00                                    ; |.|
D_28DE:
  $28DE:  .byte $00                                    ; |.|
D_28DF:
  $28DF:  .byte $00                                    ; |.|
D_28E0:
  $28E0:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $28E8:  .byte $00, $00, $00                          ; |...|
D_28EB:
  $28EB:  .byte $00                                    ; |.|
TITLE_INIT_FIGHTER_SPR:
  $28EC: A9 01     LDA #$01              
  $28EE: 85 E4     STA $E4               
  $28F0: A9 73     LDA #$73               ; 's'
  $28F2: 8D ED 2A  STA D_2AED            
  $28F5: A9 01     LDA #$01              
  $28F7: 8D EE 2A  STA D_2AEE            
  $28FA: A9 B2     LDA #$B2              
  $28FC: 8D EB 2A  STA D_2AEB            
  $28FF: A9 02     LDA #$02              
  $2901: 8D EC 2A  STA D_2AEC            
  $2904: A9 00     LDA #$00              
  $2906: 8D E9 2A  STA D_2AE9            
  $2909: 8D EA 2A  STA D_2AEA            
TITLE_UPDATE_FIGHTER_SPR:
  $290C: AD EB 2A  LDA D_2AEB            
  $290F: 0D EC 2A  ORA D_2AEC            
  $2912: F0 0C     BEQ L_2920            
  $2914: AD EB 2A  LDA D_2AEB            
  $2917: D0 03     BNE L_291C            
  $2919: CE EC 2A  DEC D_2AEC            
L_291C:
  $291C: CE EB 2A  DEC D_2AEB            
  $291F: 60        RTS                   
L_2920:
  $2920: AD E9 2A  LDA D_2AE9            
  $2923: 0D EA 2A  ORA D_2AEA            
  $2926: F0 12     BEQ L_293A            
  $2928: A5 EB     LDA $EB               
  $292A: C9 02     CMP #$02              
  $292C: D0 0B     BNE L_2939            
  $292E: AD E9 2A  LDA D_2AE9            
  $2931: D0 03     BNE L_2936            
  $2933: CE EA 2A  DEC D_2AEA            
L_2936:
  $2936: CE E9 2A  DEC D_2AE9            
L_2939:
  $2939: 60        RTS                   
L_293A:
  $293A: A9 00     LDA #$00              
  $293C: 8D F7 2A  STA D_2AF7            
  $293F: A9 3F     LDA #$3F               ; '?'
  $2941: 8D F8 2A  STA D_2AF8            
  $2944: AD ED 2A  LDA D_2AED            
  $2947: C9 D4     CMP #$D4              
  $2949: AD EE 2A  LDA D_2AEE            
  $294C: E9 FE     SBC #$FE              
  $294E: 70 08     BVS L_2958            
  $2950: 10 0E     BPL L_2960            
  $2952: A9 00     LDA #$00              
  $2954: 8D F8 2A  STA D_2AF8            
  $2957: 60        RTS                   
L_2958:
  $2958: 30 06     BMI L_2960            
  $295A: A9 00     LDA #$00              
  $295C: 8D F8 2A  STA D_2AF8            
  $295F: 60        RTS                   
L_2960:
  $2960: 38        SEC                   
  $2961: AD ED 2A  LDA D_2AED            
  $2964: E9 10     SBC #$10              
  $2966: 8D ED 2A  STA D_2AED            
  $2969: 8D F1 2A  STA D_2AF1            
  $296C: AD EE 2A  LDA D_2AEE            
  $296F: E9 00     SBC #$00              
  $2971: 8D EE 2A  STA D_2AEE            
  $2974: D0 14     BNE L_298A            
  $2976: AD ED 2A  LDA D_2AED            
  $2979: C9 33     CMP #$33               ; '3'
  $297B: D0 35     BNE L_29B2            
  $297D: A9 96     LDA #$96              
  $297F: 8D E9 2A  STA D_2AE9            
  $2982: A9 00     LDA #$00              
  $2984: 8D EA 2A  STA D_2AEA            
  $2987: 4C B2 29  JMP L_29B2            
L_298A:
  $298A: AD ED 2A  LDA D_2AED            
  $298D: C9 E8     CMP #$E8              
  $298F: AD EE 2A  LDA D_2AEE            
  $2992: E9 FF     SBC #$FF              
  $2994: B0 14     BCS L_29AA            
  $2996: AD ED 2A  LDA D_2AED            
  $2999: C9 58     CMP #$58               ; 'X'
  $299B: AD EE 2A  LDA D_2AEE            
  $299E: E9 01     SBC #$01              
  $29A0: 90 08     BCC L_29AA            
  $29A2: AD F8 2A  LDA D_2AF8            
  $29A5: 29 FE     AND #$FE              
  $29A7: 8D F8 2A  STA D_2AF8            
L_29AA:
  $29AA: AD F7 2A  LDA D_2AF7            
  $29AD: 09 01     ORA #$01              
  $29AF: 8D F7 2A  STA D_2AF7            
L_29B2:
  $29B2: 18        CLC                   
  $29B3: AD ED 2A  LDA D_2AED            
  $29B6: 69 30     ADC #$30               ; '0'
  $29B8: 8D EF 2A  STA D_2AEF            
  $29BB: 8D F2 2A  STA D_2AF2            
  $29BE: AD EE 2A  LDA D_2AEE            
  $29C1: 69 00     ADC #$00              
  $29C3: 8D F0 2A  STA D_2AF0            
  $29C6: F0 28     BEQ L_29F0            
  $29C8: AD EF 2A  LDA D_2AEF            
  $29CB: C9 E8     CMP #$E8              
  $29CD: AD F0 2A  LDA D_2AF0            
  $29D0: E9 FF     SBC #$FF              
  $29D2: B0 14     BCS L_29E8            
  $29D4: AD EF 2A  LDA D_2AEF            
  $29D7: C9 58     CMP #$58               ; 'X'
  $29D9: AD EE 2A  LDA D_2AEE            
  $29DC: E9 01     SBC #$01              
  $29DE: 90 08     BCC L_29E8            
  $29E0: AD F8 2A  LDA D_2AF8            
  $29E3: 29 FD     AND #$FD              
  $29E5: 8D F8 2A  STA D_2AF8            
L_29E8:
  $29E8: AD F7 2A  LDA D_2AF7            
  $29EB: 09 02     ORA #$02              
  $29ED: 8D F7 2A  STA D_2AF7            
L_29F0:
  $29F0: 18        CLC                   
  $29F1: AD EF 2A  LDA D_2AEF            
  $29F4: 69 30     ADC #$30               ; '0'
  $29F6: 8D EF 2A  STA D_2AEF            
  $29F9: 8D F3 2A  STA D_2AF3            
  $29FC: AD F0 2A  LDA D_2AF0            
  $29FF: 69 00     ADC #$00              
  $2A01: 8D F0 2A  STA D_2AF0            
  $2A04: F0 28     BEQ L_2A2E            
  $2A06: AD EF 2A  LDA D_2AEF            
  $2A09: C9 E8     CMP #$E8              
  $2A0B: AD F0 2A  LDA D_2AF0            
  $2A0E: E9 FF     SBC #$FF              
  $2A10: B0 14     BCS L_2A26            
  $2A12: AD EF 2A  LDA D_2AEF            
  $2A15: C9 58     CMP #$58               ; 'X'
  $2A17: AD EE 2A  LDA D_2AEE            
  $2A1A: E9 01     SBC #$01              
  $2A1C: 90 08     BCC L_2A26            
  $2A1E: AD F8 2A  LDA D_2AF8            
  $2A21: 29 FB     AND #$FB              
  $2A23: 8D F8 2A  STA D_2AF8            
L_2A26:
  $2A26: AD F7 2A  LDA D_2AF7            
  $2A29: 09 04     ORA #$04              
  $2A2B: 8D F7 2A  STA D_2AF7            
L_2A2E:
  $2A2E: 18        CLC                   
  $2A2F: AD EF 2A  LDA D_2AEF            
  $2A32: 69 30     ADC #$30               ; '0'
  $2A34: 8D EF 2A  STA D_2AEF            
  $2A37: 8D F4 2A  STA D_2AF4            
  $2A3A: AD F0 2A  LDA D_2AF0            
  $2A3D: 69 00     ADC #$00              
  $2A3F: 8D F0 2A  STA D_2AF0            
  $2A42: F0 28     BEQ L_2A6C            
  $2A44: AD EF 2A  LDA D_2AEF            
  $2A47: C9 E8     CMP #$E8              
  $2A49: AD F0 2A  LDA D_2AF0            
  $2A4C: E9 FF     SBC #$FF              
  $2A4E: B0 14     BCS L_2A64            
  $2A50: AD EF 2A  LDA D_2AEF            
  $2A53: C9 58     CMP #$58               ; 'X'
  $2A55: AD EE 2A  LDA D_2AEE            
  $2A58: E9 01     SBC #$01              
  $2A5A: 90 08     BCC L_2A64            
  $2A5C: AD F8 2A  LDA D_2AF8            
  $2A5F: 29 F7     AND #$F7              
  $2A61: 8D F8 2A  STA D_2AF8            
L_2A64:
  $2A64: AD F7 2A  LDA D_2AF7            
  $2A67: 09 08     ORA #$08              
  $2A69: 8D F7 2A  STA D_2AF7            
L_2A6C:
  $2A6C: 18        CLC                   
  $2A6D: AD EF 2A  LDA D_2AEF            
  $2A70: 69 30     ADC #$30               ; '0'
  $2A72: 8D EF 2A  STA D_2AEF            
  $2A75: 8D F5 2A  STA D_2AF5            
  $2A78: AD F0 2A  LDA D_2AF0            
  $2A7B: 69 00     ADC #$00              
  $2A7D: 8D F0 2A  STA D_2AF0            
  $2A80: F0 28     BEQ L_2AAA            
  $2A82: AD EF 2A  LDA D_2AEF            
  $2A85: C9 E8     CMP #$E8              
  $2A87: AD F0 2A  LDA D_2AF0            
  $2A8A: E9 FF     SBC #$FF              
  $2A8C: B0 14     BCS L_2AA2            
  $2A8E: AD EF 2A  LDA D_2AEF            
  $2A91: C9 58     CMP #$58               ; 'X'
  $2A93: AD EE 2A  LDA D_2AEE            
  $2A96: E9 01     SBC #$01              
  $2A98: 90 08     BCC L_2AA2            
  $2A9A: AD F8 2A  LDA D_2AF8            
  $2A9D: 29 EF     AND #$EF              
  $2A9F: 8D F8 2A  STA D_2AF8            
L_2AA2:
  $2AA2: AD F7 2A  LDA D_2AF7            
  $2AA5: 09 10     ORA #$10              
  $2AA7: 8D F7 2A  STA D_2AF7            
L_2AAA:
  $2AAA: 18        CLC                   
  $2AAB: AD EF 2A  LDA D_2AEF            
  $2AAE: 69 30     ADC #$30               ; '0'
  $2AB0: 8D EF 2A  STA D_2AEF            
  $2AB3: 8D F6 2A  STA D_2AF6            
  $2AB6: AD F0 2A  LDA D_2AF0            
  $2AB9: 69 00     ADC #$00              
  $2ABB: 8D F0 2A  STA D_2AF0            
  $2ABE: F0 28     BEQ L_2AE8            
  $2AC0: AD EF 2A  LDA D_2AEF            
  $2AC3: C9 E8     CMP #$E8              
  $2AC5: AD F0 2A  LDA D_2AF0            
  $2AC8: E9 FF     SBC #$FF              
  $2ACA: B0 14     BCS L_2AE0            
  $2ACC: AD EF 2A  LDA D_2AEF            
  $2ACF: C9 58     CMP #$58               ; 'X'
  $2AD1: AD EE 2A  LDA D_2AEE            
  $2AD4: E9 01     SBC #$01              
  $2AD6: 90 08     BCC L_2AE0            
  $2AD8: AD F8 2A  LDA D_2AF8            
  $2ADB: 29 DF     AND #$DF              
  $2ADD: 8D F8 2A  STA D_2AF8            
L_2AE0:
  $2AE0: AD F7 2A  LDA D_2AF7            
  $2AE3: 09 20     ORA #$20               ; ' '
  $2AE5: 8D F7 2A  STA D_2AF7            
L_2AE8:
  $2AE8: 60        RTS                   
D_2AE9:
  $2AE9:  .byte $00                                    ; |.|
D_2AEA:
  $2AEA:  .byte $00                                    ; |.|
D_2AEB:
  $2AEB:  .byte $00                                    ; |.|
D_2AEC:
  $2AEC:  .byte $00                                    ; |.|
D_2AED:
  $2AED:  .byte $00                                    ; |.|
D_2AEE:
  $2AEE:  .byte $00                                    ; |.|
D_2AEF:
  $2AEF:  .byte $00                                    ; |.|
D_2AF0:
  $2AF0:  .byte $00                                    ; |.|
D_2AF1:
  $2AF1:  .byte $00                                    ; |.|
D_2AF2:
  $2AF2:  .byte $00                                    ; |.|
D_2AF3:
  $2AF3:  .byte $00                                    ; |.|
D_2AF4:
  $2AF4:  .byte $00                                    ; |.|
D_2AF5:
  $2AF5:  .byte $00                                    ; |.|
D_2AF6:
  $2AF6:  .byte $00                                    ; |.|
D_2AF7:
  $2AF7:  .byte $00                                    ; |.|
D_2AF8:
  $2AF8:  .byte $00                                    ; |.|
TITLE_INIT_SKY_SPR:
  $2AF9: A9 01     LDA #$01              
  $2AFB: 85 E5     STA $E5               
  $2AFD: A9 A0     LDA #$A0              
  $2AFF: 8D 60 2D  STA D_2D60            
  $2B02: A9 00     LDA #$00              
  $2B04: 8D 61 2D  STA D_2D61            
  $2B07: A9 F4     LDA #$F4              
  $2B09: 8D 62 2D  STA D_2D62            
  $2B0C: A9 01     LDA #$01              
  $2B0E: 8D 63 2D  STA D_2D63            
  $2B11: A9 18     LDA #$18              
  $2B13: 8D 64 2D  STA D_2D64            
  $2B16: A9 01     LDA #$01              
  $2B18: 8D 65 2D  STA D_2D65            
  $2B1B: A9 01     LDA #$01              
  $2B1D: 8D 5D 2D  STA D_2D5D            
  $2B20: 8D 5E 2D  STA D_2D5E            
  $2B23: 8D 5F 2D  STA D_2D5F            
  $2B26: 60        RTS                   
TITLE_UPDATE_SKY_SPR:
  $2B27: CE 5D 2D  DEC D_2D5D            
  $2B2A: F0 03     BEQ L_2B2F            
  $2B2C: 4C 25 2C  JMP L_2C25            
L_2B2F:
  $2B2F: A9 03     LDA #$03              
  $2B31: 8D 5D 2D  STA D_2D5D            
  $2B34: AD 7A 2D  LDA D_2D7A            
  $2B37: 29 E3     AND #$E3              
  $2B39: 8D 7A 2D  STA D_2D7A            
  $2B3C: AD 7B 2D  LDA D_2D7B            
  $2B3F: 09 1C     ORA #$1C              
  $2B41: 8D 7B 2D  STA D_2D7B            
  $2B44: AD 60 2D  LDA D_2D60            
  $2B47: C9 8F     CMP #$8F              
  $2B49: AD 61 2D  LDA D_2D61            
  $2B4C: E9 FF     SBC #$FF              
  $2B4E: 70 04     BVS L_2B54            
  $2B50: 10 0E     BPL L_2B60            
  $2B52: 30 02     BMI L_2B56            
L_2B54:
  $2B54: 30 0A     BMI L_2B60            
L_2B56:
  $2B56: A9 58     LDA #$58               ; 'X'
  $2B58: 8D 60 2D  STA D_2D60            
  $2B5B: A9 01     LDA #$01              
  $2B5D: 8D 61 2D  STA D_2D61            
L_2B60:
  $2B60: 38        SEC                   
  $2B61: AD 60 2D  LDA D_2D60            
  $2B64: E9 01     SBC #$01              
  $2B66: 8D 60 2D  STA D_2D60            
  $2B69: 8D 6E 2D  STA D_2D6E            
  $2B6C: AD 61 2D  LDA D_2D61            
  $2B6F: E9 00     SBC #$00              
  $2B71: 8D 61 2D  STA D_2D61            
  $2B74: F0 28     BEQ L_2B9E            
  $2B76: AD 60 2D  LDA D_2D60            
  $2B79: C9 E8     CMP #$E8              
  $2B7B: AD 61 2D  LDA D_2D61            
  $2B7E: E9 FF     SBC #$FF              
  $2B80: B0 14     BCS L_2B96            
  $2B82: AD 60 2D  LDA D_2D60            
  $2B85: C9 58     CMP #$58               ; 'X'
  $2B87: AD 61 2D  LDA D_2D61            
  $2B8A: E9 01     SBC #$01              
  $2B8C: 90 08     BCC L_2B96            
  $2B8E: AD 7B 2D  LDA D_2D7B            
  $2B91: 29 FB     AND #$FB              
  $2B93: 8D 7B 2D  STA D_2D7B            
L_2B96:
  $2B96: AD 7A 2D  LDA D_2D7A            
  $2B99: 09 04     ORA #$04              
  $2B9B: 8D 7A 2D  STA D_2D7A            
L_2B9E:
  $2B9E: 18        CLC                   
  $2B9F: AD 60 2D  LDA D_2D60            
  $2BA2: 69 30     ADC #$30               ; '0'
  $2BA4: 8D 66 2D  STA D_2D66            
  $2BA7: 8D 70 2D  STA D_2D70            
  $2BAA: AD 61 2D  LDA D_2D61            
  $2BAD: 69 00     ADC #$00              
  $2BAF: 8D 67 2D  STA D_2D67            
  $2BB2: F0 28     BEQ L_2BDC            
  $2BB4: AD 66 2D  LDA D_2D66            
  $2BB7: C9 E8     CMP #$E8              
  $2BB9: AD 67 2D  LDA D_2D67            
  $2BBC: E9 FF     SBC #$FF              
  $2BBE: B0 14     BCS L_2BD4            
  $2BC0: AD 66 2D  LDA D_2D66            
  $2BC3: C9 58     CMP #$58               ; 'X'
  $2BC5: AD 67 2D  LDA D_2D67            
  $2BC8: E9 01     SBC #$01              
  $2BCA: 90 08     BCC L_2BD4            
  $2BCC: AD 7B 2D  LDA D_2D7B            
  $2BCF: 29 F7     AND #$F7              
  $2BD1: 8D 7B 2D  STA D_2D7B            
L_2BD4:
  $2BD4: AD 7A 2D  LDA D_2D7A            
  $2BD7: 09 08     ORA #$08              
  $2BD9: 8D 7A 2D  STA D_2D7A            
L_2BDC:
  $2BDC: 18        CLC                   
  $2BDD: AD 66 2D  LDA D_2D66            
  $2BE0: 69 30     ADC #$30               ; '0'
  $2BE2: 8D 66 2D  STA D_2D66            
  $2BE5: 8D 72 2D  STA D_2D72            
  $2BE8: AD 67 2D  LDA D_2D67            
  $2BEB: 69 00     ADC #$00              
  $2BED: 8D 67 2D  STA D_2D67            
  $2BF0: F0 28     BEQ L_2C1A            
  $2BF2: AD 66 2D  LDA D_2D66            
  $2BF5: C9 E8     CMP #$E8              
  $2BF7: AD 67 2D  LDA D_2D67            
  $2BFA: E9 FF     SBC #$FF              
  $2BFC: B0 14     BCS L_2C12            
  $2BFE: AD 66 2D  LDA D_2D66            
  $2C01: C9 58     CMP #$58               ; 'X'
  $2C03: AD 67 2D  LDA D_2D67            
  $2C06: E9 01     SBC #$01              
  $2C08: 90 08     BCC L_2C12            
  $2C0A: AD 7B 2D  LDA D_2D7B            
  $2C0D: 29 EF     AND #$EF              
  $2C0F: 8D 7B 2D  STA D_2D7B            
L_2C12:
  $2C12: AD 7A 2D  LDA D_2D7A            
  $2C15: 09 10     ORA #$10              
  $2C17: 8D 7A 2D  STA D_2D7A            
L_2C1A:
  $2C1A: A9 46     LDA #$46               ; 'F'
  $2C1C: 8D 6F 2D  STA D_2D6F            
  $2C1F: 8D 71 2D  STA D_2D71            
  $2C22: 8D 73 2D  STA D_2D73            
L_2C25:
  $2C25: CE 5E 2D  DEC D_2D5E            
  $2C28: F0 03     BEQ L_2C2D            
  $2C2A: 4C E2 2C  JMP L_2CE2            
L_2C2D:
  $2C2D: A9 02     LDA #$02              
  $2C2F: 8D 5E 2D  STA D_2D5E            
  $2C32: AD 7A 2D  LDA D_2D7A            
  $2C35: 29 FC     AND #$FC              
  $2C37: 8D 7A 2D  STA D_2D7A            
  $2C3A: AD 7B 2D  LDA D_2D7B            
  $2C3D: 09 03     ORA #$03              
  $2C3F: 8D 7B 2D  STA D_2D7B            
  $2C42: AD 62 2D  LDA D_2D62            
  $2C45: C9 BF     CMP #$BF              
  $2C47: AD 63 2D  LDA D_2D63            
  $2C4A: E9 FF     SBC #$FF              
  $2C4C: 70 04     BVS L_2C52            
  $2C4E: 10 0E     BPL L_2C5E            
  $2C50: 30 02     BMI L_2C54            
L_2C52:
  $2C52: 30 0A     BMI L_2C5E            
L_2C54:
  $2C54: A9 73     LDA #$73               ; 's'
  $2C56: 8D 62 2D  STA D_2D62            
  $2C59: A9 01     LDA #$01              
  $2C5B: 8D 63 2D  STA D_2D63            
L_2C5E:
  $2C5E: 38        SEC                   
  $2C5F: AD 62 2D  LDA D_2D62            
  $2C62: E9 01     SBC #$01              
  $2C64: 8D 62 2D  STA D_2D62            
  $2C67: 8D 6A 2D  STA D_2D6A            
  $2C6A: AD 63 2D  LDA D_2D63            
  $2C6D: E9 00     SBC #$00              
  $2C6F: 8D 63 2D  STA D_2D63            
  $2C72: F0 28     BEQ L_2C9C            
  $2C74: AD 62 2D  LDA D_2D62            
  $2C77: C9 E8     CMP #$E8              
  $2C79: AD 63 2D  LDA D_2D63            
  $2C7C: E9 FF     SBC #$FF              
  $2C7E: B0 14     BCS L_2C94            
  $2C80: AD 62 2D  LDA D_2D62            
  $2C83: C9 58     CMP #$58               ; 'X'
  $2C85: AD 63 2D  LDA D_2D63            
  $2C88: E9 01     SBC #$01              
  $2C8A: 90 08     BCC L_2C94            
  $2C8C: AD 7B 2D  LDA D_2D7B            
  $2C8F: 29 FE     AND #$FE              
  $2C91: 8D 7B 2D  STA D_2D7B            
L_2C94:
  $2C94: AD 7A 2D  LDA D_2D7A            
  $2C97: 09 01     ORA #$01              
  $2C99: 8D 7A 2D  STA D_2D7A            
L_2C9C:
  $2C9C: 18        CLC                   
  $2C9D: AD 62 2D  LDA D_2D62            
  $2CA0: 69 30     ADC #$30               ; '0'
  $2CA2: 8D 68 2D  STA D_2D68            
  $2CA5: 8D 6C 2D  STA D_2D6C            
  $2CA8: AD 63 2D  LDA D_2D63            
  $2CAB: 69 00     ADC #$00              
  $2CAD: 8D 69 2D  STA D_2D69            
  $2CB0: F0 28     BEQ L_2CDA            
  $2CB2: AD 68 2D  LDA D_2D68            
  $2CB5: C9 E8     CMP #$E8              
  $2CB7: AD 69 2D  LDA D_2D69            
  $2CBA: E9 FF     SBC #$FF              
  $2CBC: B0 14     BCS L_2CD2            
  $2CBE: AD 68 2D  LDA D_2D68            
  $2CC1: C9 58     CMP #$58               ; 'X'
  $2CC3: AD 69 2D  LDA D_2D69            
  $2CC6: E9 01     SBC #$01              
  $2CC8: 90 08     BCC L_2CD2            
  $2CCA: AD 7B 2D  LDA D_2D7B            
  $2CCD: 29 FD     AND #$FD              
  $2CCF: 8D 7B 2D  STA D_2D7B            
L_2CD2:
  $2CD2: AD 7A 2D  LDA D_2D7A            
  $2CD5: 09 02     ORA #$02              
  $2CD7: 8D 7A 2D  STA D_2D7A            
L_2CDA:
  $2CDA: A9 50     LDA #$50               ; 'P'
  $2CDC: 8D 6B 2D  STA D_2D6B            
  $2CDF: 8D 6D 2D  STA D_2D6D            
L_2CE2:
  $2CE2: CE 5F 2D  DEC D_2D5F            
  $2CE5: F0 01     BEQ L_2CE8            
  $2CE7: 60        RTS                   
L_2CE8:
  $2CE8: A9 33     LDA #$33               ; '3'
  $2CEA: 8D 5F 2D  STA D_2D5F            
  $2CED: AD 7A 2D  LDA D_2D7A            
  $2CF0: 29 DF     AND #$DF              
  $2CF2: 8D 7A 2D  STA D_2D7A            
  $2CF5: AD 7B 2D  LDA D_2D7B            
  $2CF8: 09 20     ORA #$20               ; ' '
  $2CFA: 8D 7B 2D  STA D_2D7B            
  $2CFD: AD 64 2D  LDA D_2D64            
  $2D00: C9 0C     CMP #$0C              
  $2D02: AD 65 2D  LDA D_2D65            
  $2D05: E9 00     SBC #$00              
  $2D07: 70 04     BVS L_2D0D            
  $2D09: 10 0E     BPL L_2D19            
  $2D0B: 30 02     BMI L_2D0F            
L_2D0D:
  $2D0D: 30 0A     BMI L_2D19            
L_2D0F:
  $2D0F: A9 58     LDA #$58               ; 'X'
  $2D11: 8D 64 2D  STA D_2D64            
  $2D14: A9 01     LDA #$01              
  $2D16: 8D 65 2D  STA D_2D65            
L_2D19:
  $2D19: 38        SEC                   
  $2D1A: AD 64 2D  LDA D_2D64            
  $2D1D: E9 01     SBC #$01              
  $2D1F: 8D 64 2D  STA D_2D64            
  $2D22: 8D 74 2D  STA D_2D74            
  $2D25: AD 65 2D  LDA D_2D65            
  $2D28: E9 00     SBC #$00              
  $2D2A: 8D 65 2D  STA D_2D65            
  $2D2D: F0 28     BEQ L_2D57            
  $2D2F: AD 64 2D  LDA D_2D64            
  $2D32: C9 E8     CMP #$E8              
  $2D34: AD 65 2D  LDA D_2D65            
  $2D37: E9 FF     SBC #$FF              
  $2D39: B0 14     BCS L_2D4F            
  $2D3B: AD 64 2D  LDA D_2D64            
  $2D3E: C9 58     CMP #$58               ; 'X'
  $2D40: AD 65 2D  LDA D_2D65            
  $2D43: E9 01     SBC #$01              
  $2D45: 90 08     BCC L_2D4F            
  $2D47: AD 7B 2D  LDA D_2D7B            
  $2D4A: 29 DF     AND #$DF              
  $2D4C: 8D 7B 2D  STA D_2D7B            
L_2D4F:
  $2D4F: AD 7A 2D  LDA D_2D7A            
  $2D52: 09 20     ORA #$20               ; ' '
  $2D54: 8D 7A 2D  STA D_2D7A            
L_2D57:
  $2D57: A9 4D     LDA #$4D               ; 'M'
  $2D59: 8D 75 2D  STA D_2D75            
  $2D5C: 60        RTS                   
D_2D5D:
  $2D5D:  .byte $00                                    ; |.|
D_2D5E:
  $2D5E:  .byte $00                                    ; |.|
D_2D5F:
  $2D5F:  .byte $00                                    ; |.|
D_2D60:
  $2D60:  .byte $00                                    ; |.|
D_2D61:
  $2D61:  .byte $00                                    ; |.|
D_2D62:
  $2D62:  .byte $00                                    ; |.|
D_2D63:
  $2D63:  .byte $00                                    ; |.|
D_2D64:
  $2D64:  .byte $00                                    ; |.|
D_2D65:
  $2D65:  .byte $00                                    ; |.|
D_2D66:
  $2D66:  .byte $00                                    ; |.|
D_2D67:
  $2D67:  .byte $00                                    ; |.|
D_2D68:
  $2D68:  .byte $00                                    ; |.|
D_2D69:
  $2D69:  .byte $00                                    ; |.|
D_2D6A:
  $2D6A:  .byte $00                                    ; |.|
D_2D6B:
  $2D6B:  .byte $00                                    ; |.|
D_2D6C:
  $2D6C:  .byte $00                                    ; |.|
D_2D6D:
  $2D6D:  .byte $00                                    ; |.|
D_2D6E:
  $2D6E:  .byte $00                                    ; |.|
D_2D6F:
  $2D6F:  .byte $00                                    ; |.|
D_2D70:
  $2D70:  .byte $00                                    ; |.|
D_2D71:
  $2D71:  .byte $00                                    ; |.|
D_2D72:
  $2D72:  .byte $00                                    ; |.|
D_2D73:
  $2D73:  .byte $00                                    ; |.|
D_2D74:
  $2D74:  .byte $00                                    ; |.|
D_2D75:
  $2D75:  .byte $00, $00, $00, $00, $00                ; |.....|
D_2D7A:
  $2D7A:  .byte $00                                    ; |.|
D_2D7B:
  $2D7B:  .byte $00                                    ; |.|
TITLE_INIT_COLOR_CYCLE:
  $2D7C: A9 01     LDA #$01              
  $2D7E: 85 E6     STA $E6               
  $2D80: A9 00     LDA #$00              
  $2D82: 85 E8     STA $E8               
  $2D84: 85 E9     STA $E9               
  $2D86: A9 06     LDA #$06              
  $2D88: 85 E7     STA $E7               
  $2D8A: A9 03     LDA #$03              
  $2D8C: 85 EA     STA $EA               
  $2D8E: 60        RTS                   
TITLE_UPDATE_COLOR_CYCLE:
  $2D8F: A5 E8     LDA $E8               
  $2D91: C9 58     CMP #$58               ; 'X'
  $2D93: A5 E9     LDA $E9               
  $2D95: E9 02     SBC #$02              
  $2D97: B0 0F     BCS L_2DA8            
  $2D99: E6 E8     INC $E8               
  $2D9B: D0 02     BNE L_2D9F            
  $2D9D: E6 E9     INC $E9               
L_2D9F:
  $2D9F: A9 06     LDA #$06              
  $2DA1: 85 E7     STA $E7               
  $2DA3: A9 03     LDA #$03              
  $2DA5: 85 EA     STA $EA               
  $2DA7: 60        RTS                   
L_2DA8:
  $2DA8: A5 E8     LDA $E8               
  $2DAA: C9 B2     CMP #$B2              
  $2DAC: A5 E9     LDA $E9               
  $2DAE: E9 02     SBC #$02              
  $2DB0: B0 ED     BCS L_2D9F            
  $2DB2: A9 07     LDA #$07              
  $2DB4: 85 E7     STA $E7               
  $2DB6: A9 3F     LDA #$3F               ; '?'
  $2DB8: 85 EA     STA $EA               
  $2DBA: A5 EB     LDA $EB               
  $2DBC: C9 02     CMP #$02              
  $2DBE: D0 06     BNE L_2DC6            
  $2DC0: E6 E8     INC $E8               
  $2DC2: D0 02     BNE L_2DC6            
  $2DC4: E6 E9     INC $E9               
L_2DC6:
  $2DC6: 60        RTS                   
TITLE_INSTALL_IRQ:
  $2DC7: 78        SEI                   
  $2DC8: A2 7F     LDX #$7F              
  $2DCA: 8E 0D DC  STX CIA1_ICR          
  $2DCD: AE 0D DC  LDX CIA1_ICR          
  $2DD0: AE 14 03  LDX IRQ_VEC_LO        
  $2DD3: 86 50     STX $50               
  $2DD5: AE 15 03  LDX IRQ_VEC_HI        
  $2DD8: 86 51     STX $51               
  $2DDA: A9 F8     LDA #$F8              
  $2DDC: 8D 14 03  STA IRQ_VEC_LO        
  $2DDF: A9 2D     LDA #$2D               ; '-'
  $2DE1: 8D 15 03  STA IRQ_VEC_HI        
  $2DE4: AD 11 D0  LDA VIC_CTRL1         
  $2DE7: 29 7F     AND #$7F              
  $2DE9: 8D 11 D0  STA VIC_CTRL1         
  $2DEC: A9 01     LDA #$01              
  $2DEE: 8D 12 D0  STA VIC_RASTER        
  $2DF1: A9 01     LDA #$01              
  $2DF3: 8D 1A D0  STA VIC_IMR           
  $2DF6: 58        CLI                   
  $2DF7: 60        RTS                   
TITLE_RASTER_IRQ:
  $2DF8: AD 12 D0  LDA VIC_RASTER        
  $2DFB: C9 D4     CMP #$D4              
  $2DFD: B0 03     BCS L_2E02            
  $2DFF: 4C B0 2E  JMP L_2EB0            
L_2E02:
  $2E02: A9 01     LDA #$01              
  $2E04: 8D 12 D0  STA VIC_RASTER        
  $2E07: AD F1 2A  LDA D_2AF1            
  $2E0A: 8D 00 D0  STA VIC_SP0X          
  $2E0D: AD F2 2A  LDA D_2AF2            
  $2E10: 8D 02 D0  STA VIC_SP1X          
  $2E13: AD F3 2A  LDA D_2AF3            
  $2E16: 8D 04 D0  STA VIC_SP2X          
  $2E19: AD F4 2A  LDA D_2AF4            
  $2E1C: 8D 06 D0  STA VIC_SP3X          
  $2E1F: AD F5 2A  LDA D_2AF5            
  $2E22: 8D 08 D0  STA VIC_SP4X          
  $2E25: AD F6 2A  LDA D_2AF6            
  $2E28: 8D 0A D0  STA VIC_SP5X          
  $2E2B: AD F7 2A  LDA D_2AF7            
  $2E2E: 8D 10 D0  STA VIC_MSIGX         
  $2E31: A9 D8     LDA #$D8              
  $2E33: 8D 01 D0  STA VIC_SP0Y          
  $2E36: A9 D8     LDA #$D8              
  $2E38: 8D 03 D0  STA VIC_SP1Y          
  $2E3B: A9 D8     LDA #$D8              
  $2E3D: 8D 05 D0  STA VIC_SP2Y          
  $2E40: A9 D8     LDA #$D8              
  $2E42: 8D 07 D0  STA VIC_SP3Y          
  $2E45: A9 D8     LDA #$D8              
  $2E47: 8D 09 D0  STA VIC_SP4Y          
  $2E4A: A9 D8     LDA #$D8              
  $2E4C: 8D 0B D0  STA VIC_SP5Y          
  $2E4F: A9 5A     LDA #$5A               ; 'Z'
  $2E51: 8D F8 73  STA $73F8             
  $2E54: 8D F8 77  STA $77F8             
  $2E57: A9 5B     LDA #$5B               ; '['
  $2E59: 8D F9 73  STA $73F9             
  $2E5C: 8D F9 77  STA $77F9             
  $2E5F: A9 5C     LDA #$5C               ; '\'
  $2E61: 8D FA 73  STA $73FA             
  $2E64: 8D FA 77  STA $77FA             
  $2E67: A9 5D     LDA #$5D               ; ']'
  $2E69: 8D FB 73  STA $73FB             
  $2E6C: 8D FB 77  STA $77FB             
  $2E6F: A9 5E     LDA #$5E               ; '^'
  $2E71: 8D FC 73  STA $73FC             
  $2E74: 8D FC 77  STA $77FC             
  $2E77: A9 5F     LDA #$5F               ; '_'
  $2E79: 8D FD 73  STA $73FD             
  $2E7C: 8D FD 77  STA $77FD             
  $2E7F: A9 00     LDA #$00              
  $2E81: 8D 1C D0  STA VIC_SPMC          
  $2E84: 8D 1B D0  STA VIC_SPBGPR        
  $2E87: A9 3F     LDA #$3F               ; '?'
  $2E89: 8D 1D D0  STA VIC_XXPAND        
  $2E8C: 8D 17 D0  STA VIC_YXPAND        
  $2E8F: AD F8 2A  LDA D_2AF8            
  $2E92: 8D 15 D0  STA VIC_SPENA         
  $2E95: A9 02     LDA #$02              
  $2E97: 8D 27 D0  STA VIC_SP0COL        
  $2E9A: 8D 28 D0  STA VIC_SP1COL        
  $2E9D: 8D 29 D0  STA VIC_SP2COL        
  $2EA0: 8D 2A D0  STA VIC_SP3COL        
  $2EA3: 8D 2B D0  STA VIC_SP4COL        
  $2EA6: 8D 2C D0  STA VIC_SP5COL        
  $2EA9: A9 00     LDA #$00              
  $2EAB: 85 E4     STA $E4               
  $2EAD: 4C 2C 30  JMP L_302C            
L_2EB0:
  $2EB0: C9 AA     CMP #$AA              
  $2EB2: 90 1B     BCC L_2ECF            
  $2EB4: A9 D4     LDA #$D4              
  $2EB6: 8D 12 D0  STA VIC_RASTER        
  $2EB9: A5 E0     LDA $E0               
  $2EBB: 8D 18 D0  STA VIC_MEMPTR        
  $2EBE: A5 E1     LDA $E1               
  $2EC0: 8D 16 D0  STA VIC_CTRL2         
  $2EC3: A9 00     LDA #$00              
  $2EC5: 85 E2     STA $E2               
  $2EC7: A9 09     LDA #$09              
  $2EC9: 8D 23 D0  STA VIC_BG2           
  $2ECC: 4C 2C 30  JMP L_302C            
L_2ECF:
  $2ECF: C9 96     CMP #$96              
  $2ED1: B0 03     BCS L_2ED6            
  $2ED3: 4C 84 2F  JMP L_2F84            
L_2ED6:
  $2ED6: A9 AA     LDA #$AA              
  $2ED8: 8D 12 D0  STA VIC_RASTER        
  $2EDB: AD DA 28  LDA D_28DA            
  $2EDE: 8D 00 D0  STA VIC_SP0X          
  $2EE1: AD DB 28  LDA D_28DB            
  $2EE4: 8D 02 D0  STA VIC_SP1X          
  $2EE7: AD DC 28  LDA D_28DC            
  $2EEA: 8D 04 D0  STA VIC_SP2X          
  $2EED: AD DD 28  LDA D_28DD            
  $2EF0: 8D 06 D0  STA VIC_SP3X          
  $2EF3: AD DE 28  LDA D_28DE            
  $2EF6: 8D 08 D0  STA VIC_SP4X          
  $2EF9: AD DF 28  LDA D_28DF            
  $2EFC: 8D 0A D0  STA VIC_SP5X          
  $2EFF: AD E0 28  LDA D_28E0            
  $2F02: 8D 10 D0  STA VIC_MSIGX         
  $2F05: A9 AE     LDA #$AE              
  $2F07: 8D 01 D0  STA VIC_SP0Y          
  $2F0A: A9 AE     LDA #$AE              
  $2F0C: 8D 03 D0  STA VIC_SP1Y          
  $2F0F: A9 AE     LDA #$AE              
  $2F11: 8D 05 D0  STA VIC_SP2Y          
  $2F14: A9 AE     LDA #$AE              
  $2F16: 8D 07 D0  STA VIC_SP3Y          
  $2F19: A9 AE     LDA #$AE              
  $2F1B: 8D 09 D0  STA VIC_SP4Y          
  $2F1E: A9 AE     LDA #$AE              
  $2F20: 8D 0B D0  STA VIC_SP5Y          
  $2F23: A9 3C     LDA #$3C               ; '<'
  $2F25: 8D F8 73  STA $73F8             
  $2F28: 8D F8 77  STA $77F8             
  $2F2B: A9 3D     LDA #$3D               ; '='
  $2F2D: 8D F9 73  STA $73F9             
  $2F30: 8D F9 77  STA $77F9             
  $2F33: A9 3E     LDA #$3E               ; '>'
  $2F35: 8D FA 73  STA $73FA             
  $2F38: 8D FA 77  STA $77FA             
  $2F3B: A9 3F     LDA #$3F               ; '?'
  $2F3D: 8D FB 73  STA $73FB             
  $2F40: 8D FB 77  STA $77FB             
  $2F43: A9 58     LDA #$58               ; 'X'
  $2F45: 8D FC 73  STA $73FC             
  $2F48: 8D FC 77  STA $77FC             
  $2F4B: A9 59     LDA #$59               ; 'Y'
  $2F4D: 8D FD 73  STA $73FD             
  $2F50: 8D FD 77  STA $77FD             
  $2F53: A9 00     LDA #$00              
  $2F55: 8D 1C D0  STA VIC_SPMC          
  $2F58: 8D 1B D0  STA VIC_SPBGPR        
  $2F5B: A9 3F     LDA #$3F               ; '?'
  $2F5D: 8D 1D D0  STA VIC_XXPAND        
  $2F60: 8D 17 D0  STA VIC_YXPAND        
  $2F63: AD EB 28  LDA D_28EB            
  $2F66: 8D 15 D0  STA VIC_SPENA         
  $2F69: A9 02     LDA #$02              
  $2F6B: 8D 27 D0  STA VIC_SP0COL        
  $2F6E: 8D 28 D0  STA VIC_SP1COL        
  $2F71: 8D 29 D0  STA VIC_SP2COL        
  $2F74: 8D 2A D0  STA VIC_SP3COL        
  $2F77: 8D 2B D0  STA VIC_SP4COL        
  $2F7A: 8D 2C D0  STA VIC_SP5COL        
  $2F7D: A9 00     LDA #$00              
  $2F7F: 85 E3     STA $E3               
  $2F81: 4C 2C 30  JMP L_302C            
L_2F84:
  $2F84: C9 5E     CMP #$5E               ; '^'
  $2F86: 90 1B     BCC L_2FA3            
  $2F88: A9 96     LDA #$96              
  $2F8A: 8D 12 D0  STA VIC_RASTER        
  $2F8D: A5 F0     LDA $F0               
  $2F8F: 8D 18 D0  STA VIC_MEMPTR        
  $2F92: A5 F1     LDA $F1               
  $2F94: 8D 16 D0  STA VIC_CTRL2         
  $2F97: A9 00     LDA #$00              
  $2F99: 85 F2     STA $F2               
  $2F9B: A9 0C     LDA #$0C              
  $2F9D: 8D 23 D0  STA VIC_BG2           
  $2FA0: 4C 2C 30  JMP L_302C            
L_2FA3:
  $2FA3: A9 5E     LDA #$5E               ; '^'
  $2FA5: 8D 12 D0  STA VIC_RASTER        
  $2FA8: A9 CA     LDA #$CA              
  $2FAA: 8D 18 D0  STA VIC_MEMPTR        
  $2FAD: A5 E7     LDA $E7               
  $2FAF: 8D 23 D0  STA VIC_BG2           
  $2FB2: A0 10     LDY #$10              
L_2FB4:
  $2FB4: B9 6A 2D  LDA D_2D6A,Y          
  $2FB7: 99 00 D0  STA VIC_SP0X,Y        
  $2FBA: 88        DEY                   
  $2FBB: 10 F7     BPL L_2FB4            
  $2FBD: A9 39     LDA #$39               ; '9'
  $2FBF: 8D F8 73  STA $73F8             
  $2FC2: 8D F8 77  STA $77F8             
  $2FC5: A9 3A     LDA #$3A               ; ':'
  $2FC7: 8D F9 73  STA $73F9             
  $2FCA: 8D F9 77  STA $77F9             
  $2FCD: A9 1E     LDA #$1E              
  $2FCF: 8D FA 73  STA $73FA             
  $2FD2: 8D FA 77  STA $77FA             
  $2FD5: A9 1F     LDA #$1F              
  $2FD7: 8D FB 73  STA $73FB             
  $2FDA: 8D FB 77  STA $77FB             
  $2FDD: A9 38     LDA #$38               ; '8'
  $2FDF: 8D FC 73  STA $73FC             
  $2FE2: 8D FC 77  STA $77FC             
  $2FE5: A9 3B     LDA #$3B               ; ';'
  $2FE7: 8D FD 73  STA $73FD             
  $2FEA: 8D FD 77  STA $77FD             
  $2FED: A9 00     LDA #$00              
  $2FEF: 8D 1C D0  STA VIC_SPMC          
  $2FF2: A9 1F     LDA #$1F              
  $2FF4: 8D 1D D0  STA VIC_XXPAND        
  $2FF7: A5 EA     LDA $EA               
  $2FF9: 8D 1B D0  STA VIC_SPBGPR        
  $2FFC: A9 00     LDA #$00              
  $2FFE: 8D 17 D0  STA VIC_YXPAND        
  $3001: AD 7B 2D  LDA D_2D7B            
  $3004: 8D 15 D0  STA VIC_SPENA         
  $3007: A9 00     LDA #$00              
  $3009: 8D 27 D0  STA VIC_SP0COL        
  $300C: 8D 28 D0  STA VIC_SP1COL        
  $300F: A9 00     LDA #$00              
  $3011: 8D 29 D0  STA VIC_SP2COL        
  $3014: 8D 2A D0  STA VIC_SP3COL        
  $3017: 8D 2B D0  STA VIC_SP4COL        
  $301A: A9 0F     LDA #$0F              
  $301C: 8D 2C D0  STA VIC_SP5COL        
  $301F: A9 00     LDA #$00              
  $3021: 85 E6     STA $E6               
  $3023: 85 E5     STA $E5               
  $3025: A5 EB     LDA $EB               
  $3027: F0 03     BEQ L_302C            
  $3029: 20 03 08  JSR SID_PLAY          
L_302C:
  $302C: A9 01     LDA #$01              
  $302E: 8D 19 D0  STA VIC_IRR           
  $3031: 68        PLA                   
  $3032: A8        TAY                   
  $3033: 68        PLA                   
  $3034: AA        TAX                   
  $3035: 68        PLA                   
  $3036: 40        RTI                   
  $3037:  .byte $00, $00                               ; |..|
