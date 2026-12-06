; Module: mr (Mission results, weapon hits & ejection handler)
; File:   data/extract/mr (3634 bytes, PRG header=$2000)
; Base:   $F1C8-$FFF8 (3632 bytes)
; Symbols: disasm/symbols/side2.json
; Mode:   flow-based recursive descent (group: mr, s, m, i, n, sb)
; Stats:  1552 instructions, 3417 B code (94.1%), 215 B data/unreached

STR_TARGET:
  $F1C8:  .byte $09                                    ; |.|
  $F1C9:  .text "   TARGET"
STR_TARGET_MISSED:
  $F1D2:  .byte $0D                                    ; |.|
  $F1D3:  .text "TARGET MISSED"
STR_INEFFECTIVE:
  $F1E0:  .byte $0C                                    ; |.|
  $F1E1:  .text " INEFFECTIVE"
STR_HIT_ON_TARGET:
  $F1ED:  .byte $0D                                    ; |.|
  $F1EE:  .text "HIT ON TARGET"
D_F1FB:
  $F1FB:  .byte $61, $6E, $C8, $6E, $D2, $FE, $E0, $ED ; |an.n....|
D_F203:
  $F203:  .byte $5A, $5A, $F1, $5A, $F1, $5A, $F1, $F1 ; |ZZ.Z.Z..|
D_F20B:
  $F20B:  .byte $00                                    ; |.|
D_F20C:
  $F20C:  .byte $00                                    ; |.|
D_F20D:
  $F20D:  .byte $00, $00                               ; |..|
D_F20F:
  $F20F:  .byte $FF                                    ; |.|
D_F210:
  $F210:  .byte $00                                    ; |.|
D_F211:
  $F211:  .byte $00                                    ; |.|
D_F212:
  $F212:  .byte $00                                    ; |.|
D_F213:
  $F213:  .byte $00                                    ; |.|
D_F214:
  $F214:  .byte $00                                    ; |.|
D_F215:
  $F215:  .byte $00                                    ; |.|
D_F216:
  $F216:  .byte $00                                    ; |.|
D_F217:
  $F217:  .byte $00                                    ; |.|
D_F218:
  $F218:  .byte $00                                    ; |.|
D_F219:
  $F219:  .byte $00                                    ; |.|
D_F21A:
  $F21A:  .byte $00                                    ; |.|
STR_CANOPY_BLOWN:
  $F21B:  .byte $0C                                    ; |.|
  $F21C:  .text "CANOPY BLOWN"
STR_HOLD_ON:
  $F228:  .byte $0A                                    ; |.|
  $F229:  .text "  HOLD ON!"
D_F233:
  $F233:  .byte $00                                    ; |.|
D_F234:
  $F234:  .byte $00                                    ; |.|
D_F235:
  $F235:  .byte $01, $02                               ; |..|
  $F237:  .text " !\"@AB"
D_F23D:
  $F23D:  .byte $00, $40, $80                          ; |.@.|
D_F240:
  $F240:  .byte $EC, $EC, $EC                          ; |...|
D_F243:
  $F243:  .byte $AA, $AA, $AA, $AA, $AA, $C6, $C6      ; |.......|
D_F24A:
  $F24A:  .text "ZZZZZZZ"
MR_RECORD_HIT:
  $F251: EE 93 F1  INC $F193             
  $F254: A9 00     LDA #$00              
  $F256: 85 A8     STA $A8               
  $F258: 85 A9     STA $A9               
  $F25A: A9 03     LDA #$03              
  $F25C: 85 A7     STA $A7               
  $F25E: 20 91 F3  JSR L_F391            
  $F261: A9 01     LDA #$01              
  $F263: 85 F7     STA $F7               
  $F265: A9 02     LDA #$02              
  $F267: 9D C0 01  STA $01C0,X           
  $F26A: A9 05     LDA #$05              
  $F26C: 9D D2 01  STA $01D2,X           
  $F26F: A5 A5     LDA $A5               
  $F271: 9D B0 01  STA $01B0,X           
  $F274: A5 3D     LDA $3D               
  $F276: 9D CE 01  STA $01CE,X           
  $F279: A9 2C     LDA #$2C               ; ','
  $F27B: 20 5E F3  JSR L_F35E            
  $F27E: 60        RTS                   
CHECK_MISSILE_RELEASE_READY:
  $F27F: A5 A1     LDA $A1               
  $F281: 30 01     BMI L_F284            
  $F283: 60        RTS                   
L_F284:
  $F284: AD 30 BA  LDA $BA30             
  $F287: F0 01     BEQ L_F28A            
  $F289: 60        RTS                   
L_F28A:
  $F28A: AD 0B F2  LDA D_F20B            
  $F28D: C9 02     CMP #$02              
  $F28F: 90 01     BCC L_F292            
  $F291: 60        RTS                   
L_F292:
  $F292: A5 88     LDA TARGET_MODE_STATE 
  $F294: C9 01     CMP #$01              
  $F296: F0 36     BEQ L_F2CE            
  $F298: C9 02     CMP #$02              
  $F29A: F0 35     BEQ L_F2D1            
  $F29C: C9 05     CMP #$05              
  $F29E: F0 05     BEQ L_F2A5            
  $F2A0: C9 06     CMP #$06              
  $F2A2: F0 04     BEQ L_F2A8            
  $F2A4: 60        RTS                   
L_F2A5:
  $F2A5: A9 80     LDA #$80              
  $F2A7: 2C        .byte $2C              ; BIT-skip next instruction
L_F2A8:
  $F2A8: A9 00     LDA #$00              
  $F2AA: 85 A9     STA $A9               
  $F2AC: AE 14 83  LDX NUM_TARGETS_MINUS1
L_F2AF:
  $F2AF: A5 CE     LDA $CE               
  $F2B1: DD 65 83  CMP TARGET_MASK_BIT_IDX,X
  $F2B4: D0 15     BNE L_F2CB            
  $F2B6: A5 C9     LDA $C9               
  $F2B8: DD 15 83  CMP TARGET_TILE_PTR_LO,X
  $F2BB: D0 0E     BNE L_F2CB            
  $F2BD: A5 78     LDA $78               
  $F2BF: DD 3D 83  CMP TARGET_TILE_PTR_HI,X
  $F2C2: D0 07     BNE L_F2CB            
  $F2C4: 18        CLC                   
  $F2C5: 8A        TXA                   
  $F2C6: 69 04     ADC #$04              
  $F2C8: 4C D7 F2  JMP L_F2D7            
L_F2CB:
  $F2CB: CA        DEX                   
  $F2CC: 10 E1     BPL L_F2AF            
L_F2CE:
  $F2CE: A9 80     LDA #$80              
  $F2D0: 2C        .byte $2C              ; BIT-skip next instruction
L_F2D1:
  $F2D1: A9 00     LDA #$00              
  $F2D3: 85 A9     STA $A9               
  $F2D5: A5 87     LDA $87               
L_F2D7:
  $F2D7: 85 A7     STA $A7               
  $F2D9: AD 9B 85  LDA $859B             
  $F2DC: 29 02     AND #$02              
  $F2DE: F0 03     BEQ L_F2E3            
  $F2E0: A9 00     LDA #$00              
  $F2E2: 2C        .byte $2C              ; BIT-skip next instruction
L_F2E3:
  $F2E3: A9 80     LDA #$80              
  $F2E5: 85 A8     STA $A8               
  $F2E7: 20 71 F3  JSR MR_UPDATE_WEAPON_COUNT
  $F2EA: 20 91 F3  JSR L_F391            
  $F2ED: A9 01     LDA #$01              
  $F2EF: 85 F7     STA $F7               
  $F2F1: A9 02     LDA #$02              
  $F2F3: 9D C0 01  STA $01C0,X           
  $F2F6: A9 03     LDA #$03              
  $F2F8: 9D B0 01  STA $01B0,X           
  $F2FB: A5 88     LDA TARGET_MODE_STATE 
  $F2FD: 9D D2 01  STA $01D2,X           
  $F300: 86 A1     STX $A1               
  $F302: EE 0B F2  INC D_F20B            
  $F305: A9 06     LDA #$06              
  $F307: 85 C7     STA $C7               
  $F309: BD 8C 01  LDA $018C,X           
  $F30C: 29 02     AND #$02              
  $F30E: F0 12     BEQ L_F322            
  $F310: A9 01     LDA #$01              
  $F312: 8D 41 5B  STA $5B41             
  $F315: A9 05     LDA #$05              
  $F317: 8D 30 BA  STA $BA30             
  $F31A: 20 2A C7  JSR SFX_PLAY_BOMB_DROP
  $F31D: A9 2C     LDA #$2C               ; ','
  $F31F: 4C 2D F3  JMP L_F32D            
L_F322:
  $F322: A5 71     LDA VSYNC_WAIT_FLAG   
  $F324: D0 FC     BNE L_F322            
  $F326: A9 F0     LDA #$F0              
  $F328: 8D 42 5B  STA $5B42             
  $F32B: A9 6D     LDA #$6D               ; 'm'
L_F32D:
  $F32D: 20 5E F3  JSR L_F35E            
MR_CHECK_BAY_AMMO:
  $F330: AC 04 98  LDY $9804             
  $F333: B9 01 F0  LDA $F001,Y           
  $F336: 29 1C     AND #$1C              
  $F338: D0 23     BNE L_F35D            
  $F33A: A9 FF     LDA #$FF              
  $F33C: 8D EC 83  STA ACTIVE_WEAPON     
  $F33F: 8D 7B 5B  STA $5B7B             
  $F342: 20 5F FD  JSR RESET_TARGET_MODE_PHASE
  $F345: AC 04 98  LDY $9804             
  $F348: BE FF 97  LDX $97FF,Y           
  $F34B: 20 85 C4  JSR SET_COCKPIT_LAMP_OFF
  $F34E: A2 07     LDX #$07              
  $F350: 20 85 C4  JSR SET_COCKPIT_LAMP_OFF
  $F353: A2 06     LDX #$06              
  $F355: 20 85 C4  JSR SET_COCKPIT_LAMP_OFF
  $F358: A2 05     LDX #$05              
  $F35A: 20 85 C4  JSR SET_COCKPIT_LAMP_OFF
L_F35D:
  $F35D: 60        RTS                   
L_F35E:
  $F35E: 8D 3B F6  STA $F63B             
  $F361: 8D 44 F6  STA $F644             
  $F364: 8D 4E F6  STA $F64E             
  $F367: 8D 57 F6  STA $F657             
  $F36A: 8D 61 F6  STA $F661             
  $F36D: 8D 6A F6  STA $F66A             
  $F370: 60        RTS                   
MR_UPDATE_WEAPON_COUNT:
  $F371: AC 04 98  LDY $9804             
  $F374: 88        DEY                   
  $F375: B9 35 F0  LDA $F035,Y           
  $F378: 85 A6     STA $A6               
  $F37A: C8        INY                   
  $F37B: 38        SEC                   
  $F37C: B9 01 F0  LDA $F001,Y           
  $F37F: E9 04     SBC #$04              
  $F381: 99 01 F0  STA $F001,Y           
CHECK_HUD_REFRESH_BIT:
  $F384: AD E6 83  LDA $83E6             
  $F387: 29 08     AND #$08              
  $F389: F0 05     BEQ L_F390            
  $F38B: A9 01     LDA #$01              
  $F38D: 8D ED 83  STA HUD_REDRAW_FLAG   
L_F390:
  $F390: 60        RTS                   
L_F391:
  $F391: A2 03     LDX #$03              
L_F393:
  $F393: A5 9F     LDA $9F               
  $F395: 3D 96 E9  AND $E996,X           
  $F398: F0 04     BEQ L_F39E            
  $F39A: CA        DEX                   
  $F39B: 10 F6     BPL L_F393            
  $F39D: 60        RTS                   
L_F39E:
  $F39E: A5 9F     LDA $9F               
  $F3A0: 1D 96 E9  ORA $E996,X           
  $F3A3: 85 9F     STA $9F               
  $F3A5: AD 04 98  LDA $9804             
  $F3A8: 9D CA 01  STA $01CA,X           
  $F3AB: A4 A6     LDY $A6               
  $F3AD: B9 43 F0  LDA $F043,Y           
  $F3B0: 9D 7C 01  STA $017C,X           
  $F3B3: B9 4D F0  LDA $F04D,Y           
  $F3B6: 9D 88 01  STA $0188,X           
  $F3B9: B9 39 F0  LDA $F039,Y           
  $F3BC: 9D 84 01  STA $0184,X           
  $F3BF: B9 57 F0  LDA $F057,Y           
  $F3C2: 05 A8     ORA $A8               
  $F3C4: 9D 8C 01  STA $018C,X           
  $F3C7: AD 09 82  LDA PLAYER_Z_LO       
  $F3CA: 9D B4 01  STA $01B4,X           
  $F3CD: AD 35 82  LDA PLAYER_Z_HI       
  $F3D0: 9D B8 01  STA $01B8,X           
  $F3D3: A5 A7     LDA $A7               
  $F3D5: 9D 80 01  STA $0180,X           
  $F3D8: A9 00     LDA #$00              
  $F3DA: 9D F0 03  STA $03F0,X           
  $F3DD: AD FF 07  LDA $07FF             
  $F3E0: C9 01     CMP #$01              
  $F3E2: F0 0C     BEQ L_F3F0            
  $F3E4: A5 7F     LDA $7F               
  $F3E6: C9 0A     CMP #$0A              
  $F3E8: 90 03     BCC L_F3ED            
  $F3EA: A9 02     LDA #$02              
  $F3EC: 2C        .byte $2C              ; BIT-skip next instruction
L_F3ED:
  $F3ED: A9 01     LDA #$01              
  $F3EF: 2C        .byte $2C              ; BIT-skip next instruction
L_F3F0:
  $F3F0: A5 A9     LDA $A9               
  $F3F2: 9D 34 5B  STA $5B34,X           
  $F3F5: 60        RTS                   
L_F3F6:
  $F3F6: 84 F8     STY ECM_STATE         
  $F3F8: 84 F9     STY IR_JAMMER_STATE   
  $F3FA: 84 5F     STY $5F               
  $F3FC: 84 5D     STY $5D               
  $F3FE: 60        RTS                   
MR_FLIGHT_SYSTEMS_TICK:
  $F3FF: 20 63 7B  JSR $7B63             
  $F402: 20 3E CE  JSR UPDATE_INFLIGHT_WEAPONS
  $F405: AD F1 83  LDA LANDING_GEAR_STATE
  $F408: F0 0F     BEQ L_F419            
  $F40A: AD 55 81  LDA AIRSPEED          
  $F40D: C9 1C     CMP #$1C              
  $F40F: 90 03     BCC L_F414            
  $F411: A9 08     LDA #$08              
  $F413: 2C        .byte $2C              ; BIT-skip next instruction
L_F414:
  $F414: A9 04     LDA #$04              
  $F416: 8D F1 83  STA LANDING_GEAR_STATE
L_F419:
  $F419: AD EC 83  LDA ACTIVE_WEAPON     
  $F41C: 29 E0     AND #$E0              
  $F41E: F0 0A     BEQ L_F42A            
  $F420: A9 FF     LDA #$FF              
  $F422: 85 80     STA $80               
  $F424: A5 99     LDA $99               
  $F426: 29 FB     AND #$FB              
  $F428: 85 99     STA $99               
L_F42A:
  $F42A: AD FA 83  LDA $83FA             
  $F42D: 29 0C     AND #$0C              
  $F42F: F0 26     BEQ L_F457            
  $F431: C9 0C     CMP #$0C              
  $F433: F0 05     BEQ L_F43A            
  $F435: AD F0 83  LDA BAY_DOOR_STATE    
  $F438: D0 1D     BNE L_F457            
L_F43A:
  $F43A: AD EC 83  LDA ACTIVE_WEAPON     
  $F43D: 29 E0     AND #$E0              
  $F43F: F0 16     BEQ L_F457            
  $F441: A9 FF     LDA #$FF              
  $F443: 8D EC 83  STA ACTIVE_WEAPON     
  $F446: 8D 7B 5B  STA $5B7B             
  $F449: AC 04 98  LDY $9804             
  $F44C: BE FF 97  LDX $97FF,Y           
  $F44F: 20 85 C4  JSR SET_COCKPIT_LAMP_OFF
  $F452: A2 07     LDX #$07              
  $F454: 20 85 C4  JSR SET_COCKPIT_LAMP_OFF
L_F457:
  $F457: A0 00     LDY #$00              
  $F459: AD FA 83  LDA $83FA             
  $F45C: 29 C0     AND #$C0              
  $F45E: F0 14     BEQ L_F474            
  $F460: C9 C0     CMP #$C0              
  $F462: F0 06     BEQ L_F46A            
  $F464: 20 F6 F3  JSR L_F3F6            
  $F467: 4C A8 F4  JMP L_F4A8            
L_F46A:
  $F46A: 84 FA     STY DECOY_TRIGGER     
  $F46C: 84 5E     STY $5E               
  $F46E: 20 F6 F3  JSR L_F3F6            
  $F471: 4C DA F4  JMP L_F4DA            
L_F474:
  $F474: A5 F8     LDA ECM_STATE         
  $F476: F0 16     BEQ L_F48E            
  $F478: C9 04     CMP #$04              
  $F47A: F0 04     BEQ L_F480            
  $F47C: E6 5F     INC $5F               
  $F47E: D0 0E     BNE L_F48E            
L_F480:
  $F480: A5 AD     LDA $AD               
  $F482: 30 0A     BMI L_F48E            
  $F484: C6 AD     DEC $AD               
  $F486: C6 AD     DEC $AD               
  $F488: 10 04     BPL L_F48E            
  $F48A: A9 00     LDA #$00              
  $F48C: 85 F8     STA ECM_STATE         
L_F48E:
  $F48E: A5 F9     LDA IR_JAMMER_STATE   
  $F490: F0 16     BEQ L_F4A8            
  $F492: C9 04     CMP #$04              
  $F494: F0 04     BEQ L_F49A            
  $F496: E6 5D     INC $5D               
  $F498: D0 0E     BNE L_F4A8            
L_F49A:
  $F49A: A5 AE     LDA $AE               
  $F49C: 30 0A     BMI L_F4A8            
  $F49E: C6 AE     DEC $AE               
  $F4A0: C6 AE     DEC $AE               
  $F4A2: 10 04     BPL L_F4A8            
  $F4A4: A9 00     LDA #$00              
  $F4A6: 85 F9     STA IR_JAMMER_STATE   
L_F4A8:
  $F4A8: A5 FA     LDA DECOY_TRIGGER     
  $F4AA: F0 02     BEQ L_F4AE            
  $F4AC: E6 5E     INC $5E               
L_F4AE:
  $F4AE: A5 5D     LDA $5D               
  $F4B0: C9 21     CMP #$21               ; '!'
  $F4B2: D0 0A     BNE L_F4BE            
  $F4B4: 85 AE     STA $AE               
  $F4B6: A9 04     LDA #$04              
  $F4B8: 85 F9     STA IR_JAMMER_STATE   
  $F4BA: A9 00     LDA #$00              
  $F4BC: 85 5D     STA $5D               
L_F4BE:
  $F4BE: A5 5F     LDA $5F               
  $F4C0: C9 28     CMP #$28               ; '('
  $F4C2: D0 0A     BNE L_F4CE            
  $F4C4: 85 AD     STA $AD               
  $F4C6: A9 04     LDA #$04              
  $F4C8: 85 F8     STA ECM_STATE         
  $F4CA: A9 00     LDA #$00              
  $F4CC: 85 5F     STA $5F               
L_F4CE:
  $F4CE: A5 5E     LDA $5E               
  $F4D0: C9 14     CMP #$14              
  $F4D2: D0 06     BNE L_F4DA            
  $F4D4: A9 00     LDA #$00              
  $F4D6: 85 FA     STA DECOY_TRIGGER     
  $F4D8: 85 5E     STA $5E               
L_F4DA:
  $F4DA: A5 9F     LDA $9F               
  $F4DC: D0 03     BNE L_F4E1            
  $F4DE: 4C C3 F9  JMP L_F9C3            
L_F4E1:
  $F4E1: 0A        ASL A                 
  $F4E2: 0A        ASL A                 
  $F4E3: 0A        ASL A                 
  $F4E4: 0A        ASL A                 
  $F4E5: 85 1B     STA $1B               
  $F4E7: A9 4C     LDA #$4C               ; 'L'
  $F4E9: 8D F7 FB  STA $FBF7             
  $F4EC: A9 03     LDA #$03              
  $F4EE: 85 1C     STA $1C               
L_F4F0:
  $F4F0: 06 1B     ASL $1B               
  $F4F2: B0 03     BCS L_F4F7            
  $F4F4: 4C BC F9  JMP L_F9BC            
L_F4F7:
  $F4F7: A6 1C     LDX $1C               
  $F4F9: A9 00     LDA #$00              
  $F4FB: 85 04     STA $04               
  $F4FD: BD F0 03  LDA $03F0,X           
  $F500: D0 03     BNE L_F505            
  $F502: 4C 9A F9  JMP L_F99A            
L_F505:
  $F505: A6 1C     LDX $1C               
  $F507: A9 01     LDA #$01              
  $F509: 85 09     STA $09               
  $F50B: BD C0 01  LDA $01C0,X           
  $F50E: 85 39     STA $39               
  $F510: 30 03     BMI L_F515            
  $F512: DE C0 01  DEC $01C0,X           
L_F515:
  $F515: BD 8C 01  LDA $018C,X           
  $F518: 85 20     STA $20               
  $F51A: A9 00     LDA #$00              
  $F51C: 85 65     STA $65               
  $F51E: A5 20     LDA $20               
  $F520: 10 02     BPL L_F524            
  $F522: E6 65     INC $65               
L_F524:
  $F524: BD F0 03  LDA $03F0,X           
  $F527: C9 02     CMP #$02              
  $F529: 90 03     BCC L_F52E            
  $F52B: 4C 87 F6  JMP L_F687            
L_F52E:
  $F52E: BC B0 01  LDY $01B0,X           
  $F531: C0 04     CPY #$04              
  $F533: 90 06     BCC L_F53B            
  $F535: AD FE 03  LDA $03FE             
  $F538: 4C 4B F5  JMP L_F54B            
L_F53B:
  $F53B: B9 5E 82  LDA $825E,Y           
  $F53E: 85 4E     STA $4E               
  $F540: B9 62 82  LDA $8262,Y           
  $F543: 4A        LSR A                 
  $F544: 66 4E     ROR $4E               
  $F546: 4A        LSR A                 
  $F547: 66 4E     ROR $4E               
  $F549: A5 4E     LDA $4E               
L_F54B:
  $F54B: 9D 78 01  STA $0178,X           
  $F54E: A9 60     LDA #$60               ; '`'
  $F550: 8D FA F7  STA $F7FA             
  $F553: 8D 39 F8  STA $F839             
  $F556: 20 CC F7  JSR L_F7CC            
  $F559: A5 0B     LDA $0B               
  $F55B: 85 0B     STA $0B               
  $F55D: A6 1C     LDX $1C               
  $F55F: 20 0D F8  JSR L_F80D            
  $F562: A5 0D     LDA $0D               
  $F564: 85 0D     STA $0D               
  $F566: A9 A9     LDA #$A9              
  $F568: 8D FA F7  STA $F7FA             
  $F56B: 8D 39 F8  STA $F839             
  $F56E: A6 1C     LDX $1C               
  $F570: BC B0 01  LDY $01B0,X           
  $F573: C0 04     CPY #$04              
  $F575: B0 04     BCS L_F57B            
  $F577: B9 66 82  LDA $8266,Y           
  $F57A: 2C        .byte $2C              ; BIT-skip next instruction
L_F57B:
  $F57B: A9 14     LDA #$14              
  $F57D: 8D FB F5  STA D_F5FB            
  $F580: 18        CLC                   
  $F581: 69 40     ADC #$40               ; '@'
  $F583: 85 50     STA $50               
  $F585: A8        TAY                   
  $F586: B9 88 76  LDA ABS_SIN_TABLE,Y   
  $F589: 85 4E     STA $4E               
  $F58B: F0 13     BEQ L_F5A0            
  $F58D: A4 0B     LDY $0B               
  $F58F: F0 0F     BEQ L_F5A0            
  $F591: AA        TAX                   
  $F592: 18        CLC                   
  $F593: BD 00 09  LDA LOG2_TABLE,X      
  $F596: 79 00 09  ADC LOG2_TABLE,Y      
  $F599: A8        TAY                   
  $F59A: 90 04     BCC L_F5A0            
  $F59C: B9 00 0B  LDA EXP2_TABLE_HI,Y   
  $F59F: 2C        .byte $2C              ; BIT-skip next instruction
L_F5A0:
  $F5A0: A9 00     LDA #$00              
  $F5A2: 8D C4 01  STA $01C4             
  $F5A5: A9 00     LDA #$00              
  $F5A7: 8D C5 01  STA $01C5             
  $F5AA: 8D C7 01  STA $01C7             
  $F5AD: 8D C9 01  STA $01C9             
  $F5B0: A5 50     LDA $50               
  $F5B2: 4D FB F7  EOR D_F7FB            
  $F5B5: 10 10     BPL L_F5C7            
  $F5B7: 38        SEC                   
  $F5B8: A9 00     LDA #$00              
  $F5BA: ED C4 01  SBC $01C4             
  $F5BD: 8D C4 01  STA $01C4             
  $F5C0: A9 00     LDA #$00              
  $F5C2: E9 00     SBC #$00              
  $F5C4: 8D C5 01  STA $01C5             
L_F5C7:
  $F5C7: A5 4E     LDA $4E               
  $F5C9: F0 13     BEQ L_F5DE            
  $F5CB: A4 0D     LDY $0D               
  $F5CD: F0 0F     BEQ L_F5DE            
  $F5CF: AA        TAX                   
  $F5D0: 18        CLC                   
  $F5D1: BD 00 09  LDA LOG2_TABLE,X      
  $F5D4: 79 00 09  ADC LOG2_TABLE,Y      
  $F5D7: A8        TAY                   
  $F5D8: 90 04     BCC L_F5DE            
  $F5DA: B9 00 0B  LDA EXP2_TABLE_HI,Y   
  $F5DD: 2C        .byte $2C              ; BIT-skip next instruction
L_F5DE:
  $F5DE: A9 00     LDA #$00              
  $F5E0: 8D C6 01  STA $01C6             
  $F5E3: A5 50     LDA $50               
  $F5E5: 4D 3A F8  EOR D_F83A            
  $F5E8: 10 10     BPL L_F5FA            
  $F5EA: 38        SEC                   
  $F5EB: A9 00     LDA #$00              
  $F5ED: ED C6 01  SBC $01C6             
  $F5F0: 8D C6 01  STA $01C6             
  $F5F3: A9 00     LDA #$00              
  $F5F5: E9 00     SBC #$00              
  $F5F7: 8D C7 01  STA $01C7             
L_F5FA:
  $F5FA: A0 00     LDY #$00              
  $F5FC: B9 88 76  LDA ABS_SIN_TABLE,Y   
  $F5FF: F0 17     BEQ L_F618            
  $F601: A6 1C     LDX $1C               
  $F603: BC 84 01  LDY $0184,X           
  $F606: AA        TAX                   
  $F607: 98        TYA                   
  $F608: 0A        ASL A                 
  $F609: A8        TAY                   
  $F60A: 18        CLC                   
  $F60B: BD 00 09  LDA LOG2_TABLE,X      
  $F60E: 79 00 09  ADC LOG2_TABLE,Y      
  $F611: A8        TAY                   
  $F612: 90 04     BCC L_F618            
  $F614: B9 00 0B  LDA EXP2_TABLE_HI,Y   
  $F617: 2C        .byte $2C              ; BIT-skip next instruction
L_F618:
  $F618: A9 00     LDA #$00              
  $F61A: 8D C8 01  STA $01C8             
  $F61D: AD FB F5  LDA D_F5FB            
  $F620: 10 10     BPL L_F632            
  $F622: 38        SEC                   
  $F623: A9 00     LDA #$00              
  $F625: ED C8 01  SBC $01C8             
  $F628: 8D C8 01  STA $01C8             
  $F62B: A9 00     LDA #$00              
  $F62D: E9 00     SBC #$00              
  $F62F: 8D C9 01  STA $01C9             
L_F632:
  $F632: A6 1C     LDX $1C               
  $F634: BC B0 01  LDY $01B0,X           
  $F637: 18        CLC                   
  $F638: B9 56 81  LDA $8156,Y           
  $F63B: 6D C4 01  ADC $01C4             
  $F63E: 9D 94 01  STA $0194,X           
  $F641: B9 82 81  LDA $8182,Y           
  $F644: 6D C5 01  ADC $01C5             
  $F647: 9D 98 01  STA $0198,X           
  $F64A: 18        CLC                   
  $F64B: B9 AE 81  LDA $81AE,Y           
  $F64E: 6D C6 01  ADC $01C6             
  $F651: 9D 9C 01  STA $019C,X           
  $F654: B9 DA 81  LDA $81DA,Y           
  $F657: 6D C7 01  ADC $01C7             
  $F65A: 9D A0 01  STA $01A0,X           
  $F65D: 18        CLC                   
  $F65E: B9 06 82  LDA $8206,Y           
  $F661: 6D C8 01  ADC $01C8             
  $F664: 9D A4 01  STA $01A4,X           
  $F667: B9 32 82  LDA $8232,Y           
  $F66A: 6D C9 01  ADC $01C9             
  $F66D: 9D A8 01  STA $01A8,X           
  $F670: A5 20     LDA $20               
  $F672: 10 0C     BPL L_F680            
  $F674: 29 02     AND #$02              
  $F676: F0 03     BEQ L_F67B            
  $F678: A9 04     LDA #$04              
  $F67A: 2C        .byte $2C              ; BIT-skip next instruction
L_F67B:
  $F67B: A9 03     LDA #$03              
  $F67D: 9D 80 01  STA $0180,X           
L_F680:
  $F680: C6 F7     DEC $F7               
  $F682: A0 00     LDY #$00              
  $F684: 4C 08 F9  JMP L_F908            
L_F687:
  $F687: A6 1C     LDX $1C               
  $F689: BC 80 01  LDY $0180,X           
  $F68C: B9 56 81  LDA $8156,Y           
  $F68F: 38        SEC                   
  $F690: FD 94 01  SBC $0194,X           
  $F693: 85 A9     STA $A9               
  $F695: 85 EE     STA $EE               
  $F697: B9 82 81  LDA $8182,Y           
  $F69A: FD 98 01  SBC $0198,X           
  $F69D: 85 AA     STA $AA               
  $F69F: 85 EF     STA $EF               
  $F6A1: 8D 94 F8  STA D_F894            
  $F6A4: B9 AE 81  LDA $81AE,Y           
  $F6A7: 38        SEC                   
  $F6A8: FD 9C 01  SBC $019C,X           
  $F6AB: 85 A5     STA $A5               
  $F6AD: 85 F0     STA $F0               
  $F6AF: B9 DA 81  LDA $81DA,Y           
  $F6B2: FD A0 01  SBC $01A0,X           
  $F6B5: 85 4D     STA $4D               
  $F6B7: 85 F1     STA $F1               
  $F6B9: 8D B2 F8  STA D_F8B2            
  $F6BC: 38        SEC                   
  $F6BD: B9 06 82  LDA $8206,Y           
  $F6C0: FD A4 01  SBC $01A4,X           
  $F6C3: 85 07     STA $07               
  $F6C5: 85 F2     STA $F2               
  $F6C7: B9 32 82  LDA $8232,Y           
  $F6CA: FD A8 01  SBC $01A8,X           
  $F6CD: 85 08     STA $08               
  $F6CF: 85 F3     STA $F3               
  $F6D1: 85 03     STA $03               
  $F6D3: 10 0D     BPL L_F6E2            
  $F6D5: 38        SEC                   
  $F6D6: A9 00     LDA #$00              
  $F6D8: E5 07     SBC $07               
  $F6DA: 85 07     STA $07               
  $F6DC: A9 00     LDA #$00              
  $F6DE: E5 08     SBC $08               
  $F6E0: 85 08     STA $08               
L_F6E2:
  $F6E2: 20 AA FB  JSR MATH_NORM_ABS16_VEC
  $F6E5: A5 20     LDA $20               
  $F6E7: 4A        LSR A                 
  $F6E8: A5 08     LDA $08               
  $F6EA: A4 F5     LDY $F5               
  $F6EC: 90 06     BCC L_F6F4            
  $F6EE: 88        DEY                   
  $F6EF: 88        DEY                   
  $F6F0: 10 02     BPL L_F6F4            
  $F6F2: A0 00     LDY #$00              
L_F6F4:
  $F6F4: C0 06     CPY #$06              
  $F6F6: B0 0E     BCS L_F706            
  $F6F8: C0 04     CPY #$04              
  $F6FA: B0 0D     BCS L_F709            
  $F6FC: C0 03     CPY #$03              
  $F6FE: B0 0C     BCS L_F70C            
  $F700: C0 02     CPY #$02              
  $F702: B0 0B     BCS L_F70F            
  $F704: 90 0C     BCC L_F712            
L_F706:
  $F706: 4A        LSR A                 
  $F707: 66 07     ROR $07               
L_F709:
  $F709: 4A        LSR A                 
  $F70A: 66 07     ROR $07               
L_F70C:
  $F70C: 4A        LSR A                 
  $F70D: 66 07     ROR $07               
L_F70F:
  $F70F: 4A        LSR A                 
  $F710: 66 07     ROR $07               
L_F712:
  $F712: 4A        LSR A                 
  $F713: 66 07     ROR $07               
  $F715: 85 08     STA $08               
  $F717: C9 00     CMP #$00              
  $F719: D0 08     BNE L_F723            
  $F71B: A5 07     LDA $07               
  $F71D: D0 04     BNE L_F723            
  $F71F: A9 01     LDA #$01              
  $F721: 85 07     STA $07               
L_F723:
  $F723: A5 20     LDA $20               
  $F725: 29 02     AND #$02              
  $F727: D0 2C     BNE L_F755            
  $F729: A6 1C     LDX $1C               
  $F72B: BD D2 01  LDA $01D2,X           
  $F72E: C9 05     CMP #$05              
  $F730: 90 03     BCC L_F735            
  $F732: A9 07     LDA #$07              
  $F734: 2C        .byte $2C              ; BIT-skip next instruction
L_F735:
  $F735: A9 01     LDA #$01              
  $F737: DD F0 03  CMP $03F0,X           
  $F73A: 90 19     BCC L_F755            
  $F73C: A5 08     LDA $08               
  $F73E: D0 13     BNE L_F753            
  $F740: AD 69 82  LDA PLAYER_PITCH      
  $F743: 10 0C     BPL L_F751            
  $F745: 38        SEC                   
  $F746: A9 00     LDA #$00              
  $F748: ED 69 82  SBC PLAYER_PITCH      
  $F74B: C5 07     CMP $07               
  $F74D: B0 06     BCS L_F755            
  $F74F: 90 02     BCC L_F753            
L_F751:
  $F751: A9 00     LDA #$00              
L_F753:
  $F753: 85 07     STA $07               
L_F755:
  $F755: A5 03     LDA $03               
  $F757: 10 0D     BPL L_F766            
  $F759: 38        SEC                   
  $F75A: A9 00     LDA #$00              
  $F75C: E5 07     SBC $07               
  $F75E: 85 07     STA $07               
  $F760: A9 00     LDA #$00              
  $F762: E5 08     SBC $08               
  $F764: 85 08     STA $08               
L_F766:
  $F766: A5 20     LDA $20               
  $F768: 4A        LSR A                 
  $F769: 90 29     BCC L_F794            
  $F76B: 29 20     AND #$20               ; ' '
  $F76D: F0 0A     BEQ L_F779            
  $F76F: A5 F8     LDA ECM_STATE         
  $F771: D0 19     BNE L_F78C            
L_F773:
  $F773: A5 FA     LDA DECOY_TRIGGER     
  $F775: D0 15     BNE L_F78C            
  $F777: F0 06     BEQ L_F77F            
L_F779:
  $F779: A5 F9     LDA IR_JAMMER_STATE   
  $F77B: D0 0F     BNE L_F78C            
  $F77D: F0 F4     BEQ L_F773            
L_F77F:
  $F77F: A5 20     LDA $20               
  $F781: 4A        LSR A                 
  $F782: 90 10     BCC L_F794            
  $F784: BC CE 01  LDY $01CE,X           
  $F787: B9 EA E8  LDA $E8EA,Y           
  $F78A: D0 08     BNE L_F794            
L_F78C:
  $F78C: A9 10     LDA #$10              
  $F78E: 05 20     ORA $20               
  $F790: 85 20     STA $20               
  $F792: D0 38     BNE L_F7CC            
L_F794:
  $F794: 20 EB 3A  JSR MATH_ATAN2_16     
  $F797: A6 1C     LDX $1C               
  $F799: 38        SEC                   
  $F79A: A5 3E     LDA $3E               
  $F79C: FD 78 01  SBC $0178,X           
  $F79F: 85 03     STA $03               
  $F7A1: 10 05     BPL L_F7A8            
  $F7A3: 38        SEC                   
  $F7A4: A9 00     LDA #$00              
  $F7A6: E5 03     SBC $03               
L_F7A8:
  $F7A8: DD 7C 01  CMP $017C,X           
  $F7AB: 90 05     BCC L_F7B2            
  $F7AD: BD 7C 01  LDA $017C,X           
  $F7B0: 85 04     STA $04               
L_F7B2:
  $F7B2: A4 03     LDY $03               
  $F7B4: 85 03     STA $03               
  $F7B6: 10 07     BPL L_F7BF            
  $F7B8: 38        SEC                   
  $F7B9: A9 00     LDA #$00              
  $F7BB: E5 03     SBC $03               
  $F7BD: 85 03     STA $03               
L_F7BF:
  $F7BF: A5 65     LDA $65               
  $F7C1: D0 09     BNE L_F7CC            
  $F7C3: 18        CLC                   
  $F7C4: BD 78 01  LDA $0178,X           
  $F7C7: 65 03     ADC $03               
  $F7C9: 9D 78 01  STA $0178,X           
L_F7CC:
  $F7CC: A9 00     LDA #$00              
  $F7CE: 85 0C     STA $0C               
  $F7D0: 85 0E     STA $0E               
  $F7D2: BC 78 01  LDY $0178,X           
  $F7D5: 8C FB F7  STY D_F7FB            
  $F7D8: B9 88 76  LDA ABS_SIN_TABLE,Y   
  $F7DB: F0 19     BEQ L_F7F6            
  $F7DD: BC 84 01  LDY $0184,X           
  $F7E0: AA        TAX                   
  $F7E1: A5 09     LDA $09               
  $F7E3: D0 03     BNE L_F7E8            
  $F7E5: 98        TYA                   
  $F7E6: 4A        LSR A                 
  $F7E7: A8        TAY                   
L_F7E8:
  $F7E8: 18        CLC                   
  $F7E9: BD 00 09  LDA LOG2_TABLE,X      
  $F7EC: 79 00 09  ADC LOG2_TABLE,Y      
  $F7EF: A8        TAY                   
  $F7F0: 90 04     BCC L_F7F6            
  $F7F2: B9 00 0B  LDA EXP2_TABLE_HI,Y   
  $F7F5: 2C        .byte $2C              ; BIT-skip next instruction
L_F7F6:
  $F7F6: A9 00     LDA #$00              
  $F7F8: 85 0B     STA $0B               
  $F7FA: A9 00     LDA #$00              
  $F7FC: 10 0D     BPL L_F80B            
  $F7FE: 38        SEC                   
  $F7FF: A9 00     LDA #$00              
  $F801: E5 0B     SBC $0B               
  $F803: 85 0B     STA $0B               
  $F805: A9 00     LDA #$00              
  $F807: E9 00     SBC #$00              
  $F809: 85 0C     STA $0C               
L_F80B:
  $F80B: A6 1C     LDX $1C               
L_F80D:
  $F80D: 18        CLC                   
  $F80E: BD 78 01  LDA $0178,X           
  $F811: 69 40     ADC #$40               ; '@'
  $F813: 8D 3A F8  STA D_F83A            
  $F816: A8        TAY                   
  $F817: B9 88 76  LDA ABS_SIN_TABLE,Y   
  $F81A: F0 19     BEQ L_F835            
  $F81C: BC 84 01  LDY $0184,X           
  $F81F: AA        TAX                   
  $F820: A5 09     LDA $09               
  $F822: D0 03     BNE L_F827            
  $F824: 98        TYA                   
  $F825: 4A        LSR A                 
  $F826: A8        TAY                   
L_F827:
  $F827: 18        CLC                   
  $F828: BD 00 09  LDA LOG2_TABLE,X      
  $F82B: 79 00 09  ADC LOG2_TABLE,Y      
  $F82E: A8        TAY                   
  $F82F: 90 04     BCC L_F835            
  $F831: B9 00 0B  LDA EXP2_TABLE_HI,Y   
  $F834: 2C        .byte $2C              ; BIT-skip next instruction
L_F835:
  $F835: A9 00     LDA #$00              
  $F837: 85 0D     STA $0D               
  $F839: A9 00     LDA #$00              
  $F83B: 10 0D     BPL L_F84A            
  $F83D: 38        SEC                   
  $F83E: A9 00     LDA #$00              
  $F840: E5 0D     SBC $0D               
  $F842: 85 0D     STA $0D               
  $F844: A9 00     LDA #$00              
  $F846: E9 00     SBC #$00              
  $F848: 85 0E     STA $0E               
L_F84A:
  $F84A: A6 1C     LDX $1C               
  $F84C: 18        CLC                   
  $F84D: BD 94 01  LDA $0194,X           
  $F850: 65 0B     ADC $0B               
  $F852: 9D 94 01  STA $0194,X           
  $F855: BD 98 01  LDA $0198,X           
  $F858: 65 0C     ADC $0C               
  $F85A: 9D 98 01  STA $0198,X           
  $F85D: 18        CLC                   
  $F85E: BD 9C 01  LDA $019C,X           
  $F861: 65 0D     ADC $0D               
  $F863: 9D 9C 01  STA $019C,X           
  $F866: BD A0 01  LDA $01A0,X           
  $F869: 65 0E     ADC $0E               
  $F86B: 9D A0 01  STA $01A0,X           
  $F86E: 18        CLC                   
  $F86F: BD A4 01  LDA $01A4,X           
  $F872: 65 07     ADC $07               
  $F874: 9D A4 01  STA $01A4,X           
  $F877: BD A8 01  LDA $01A8,X           
  $F87A: 65 08     ADC $08               
  $F87C: 9D A8 01  STA $01A8,X           
  $F87F: BC 80 01  LDY $0180,X           
  $F882: 38        SEC                   
  $F883: B9 56 81  LDA $8156,Y           
  $F886: FD 94 01  SBC $0194,X           
  $F889: 85 4E     STA $4E               
  $F88B: B9 82 81  LDA $8182,Y           
  $F88E: FD 98 01  SBC $0198,X           
  $F891: 85 50     STA $50               
  $F893: 49 00     EOR #$00              
  $F895: 10 03     BPL L_F89A            
  $F897: 4C A0 F8  JMP L_F8A0            
L_F89A:
  $F89A: A5 4E     LDA $4E               
  $F89C: 05 50     ORA $50               
  $F89E: D0 21     BNE L_F8C1            
L_F8A0:
  $F8A0: 38        SEC                   
  $F8A1: B9 AE 81  LDA $81AE,Y           
  $F8A4: FD 9C 01  SBC $019C,X           
  $F8A7: 85 4E     STA $4E               
  $F8A9: B9 DA 81  LDA $81DA,Y           
  $F8AC: FD A0 01  SBC $01A0,X           
  $F8AF: 85 50     STA $50               
  $F8B1: 49 00     EOR #$00              
  $F8B3: 10 03     BPL L_F8B8            
  $F8B5: 4C 05 FA  JMP L_FA05            
L_F8B8:
  $F8B8: A5 4E     LDA $4E               
  $F8BA: 05 50     ORA $50               
  $F8BC: D0 03     BNE L_F8C1            
  $F8BE: 4C 05 FA  JMP L_FA05            
L_F8C1:
  $F8C1: BD C0 01  LDA $01C0,X           
  $F8C4: 10 42     BPL L_F908            
  $F8C6: A5 04     LDA $04               
  $F8C8: F0 3E     BEQ L_F908            
  $F8CA: A5 39     LDA $39               
  $F8CC: D0 10     BNE L_F8DE            
  $F8CE: A5 20     LDA $20               
  $F8D0: 29 10     AND #$10              
  $F8D2: D0 07     BNE L_F8DB            
  $F8D4: A9 80     LDA #$80              
  $F8D6: 05 20     ORA $20               
  $F8D8: 9D 8C 01  STA $018C,X           
L_F8DB:
  $F8DB: 4C 08 F9  JMP L_F908            
L_F8DE:
  $F8DE: 4C 05 FA  JMP L_FA05            
L_F8E1:
  $F8E1: 20 66 FB  JSR L_FB66            
  $F8E4: A5 20     LDA $20               
  $F8E6: 29 01     AND #$01              
  $F8E8: D0 15     BNE L_F8FF            
  $F8EA: CE 0B F2  DEC D_F20B            
  $F8ED: BD 80 01  LDA $0180,X           
  $F8F0: C9 03     CMP #$03              
  $F8F2: F0 11     BEQ L_F905            
  $F8F4: C9 04     CMP #$04              
  $F8F6: F0 0D     BEQ L_F905            
  $F8F8: A9 03     LDA #$03              
  $F8FA: 8D F9 83  STA $83F9             
  $F8FD: 10 06     BPL L_F905            
L_F8FF:
  $F8FF: CE 0C F2  DEC D_F20C            
  $F902: 20 7E FB  JSR L_FB7E            
L_F905:
  $F905: 4C 9A F9  JMP L_F99A            
L_F908:
  $F908: DE 88 01  DEC $0188,X           
  $F90B: BD 88 01  LDA $0188,X           
  $F90E: C9 FF     CMP #$FF              
  $F910: F0 CF     BEQ L_F8E1            
  $F912: A5 04     LDA $04               
  $F914: 9D BC 01  STA $01BC,X           
  $F917: A5 20     LDA $20               
  $F919: 29 10     AND #$10              
  $F91B: F0 03     BEQ L_F920            
  $F91D: 9D BC 01  STA $01BC,X           
L_F920:
  $F920: 38        SEC                   
  $F921: AD 59 81  LDA PLAYER_X_LO       
  $F924: FD 94 01  SBC $0194,X           
  $F927: 85 EE     STA $EE               
  $F929: AD 85 81  LDA PLAYER_X_HI       
  $F92C: FD 98 01  SBC $0198,X           
  $F92F: 85 EF     STA $EF               
  $F931: 38        SEC                   
  $F932: AD B1 81  LDA PLAYER_Y_LO       
  $F935: FD 9C 01  SBC $019C,X           
  $F938: 85 F0     STA $F0               
  $F93A: AD DD 81  LDA PLAYER_Y_HI       
  $F93D: FD A0 01  SBC $01A0,X           
  $F940: 85 F1     STA $F1               
  $F942: 38        SEC                   
  $F943: AD 09 82  LDA PLAYER_Z_LO       
  $F946: FD A4 01  SBC $01A4,X           
  $F949: 85 F2     STA $F2               
  $F94B: AD 35 82  LDA PLAYER_Z_HI       
  $F94E: FD A8 01  SBC $01A8,X           
  $F951: 85 F3     STA $F3               
  $F953: 20 AA FB  JSR MATH_NORM_ABS16_VEC
  $F956: A0 03     LDY #$03              
L_F958:
  $F958: A5 F5     LDA $F5               
  $F95A: D9 3D 5B  CMP $5B3D,Y           
  $F95D: B0 03     BCS L_F962            
  $F95F: 88        DEY                   
  $F960: 10 F6     BPL L_F958            
L_F962:
  $F962: A6 1C     LDX $1C               
  $F964: A5 20     LDA $20               
  $F966: 29 01     AND #$01              
  $F968: F0 03     BEQ L_F96D            
  $F96A: A9 1B     LDA #$1B              
  $F96C: 2C        .byte $2C              ; BIT-skip next instruction
L_F96D:
  $F96D: A9 00     LDA #$00              
  $F96F: 18        CLC                   
  $F970: 79 46 5B  ADC $5B46,Y           
  $F973: 9D 90 01  STA $0190,X           
  $F976: BD 94 01  LDA $0194,X           
  $F979: 9D FD 1A  STA $1AFD,X           
  $F97C: BD 98 01  LDA $0198,X           
  $F97F: 9D 56 1B  STA $1B56,X           
  $F982: BD 9C 01  LDA $019C,X           
  $F985: 9D AF 1B  STA $1BAF,X           
  $F988: BD A0 01  LDA $01A0,X           
  $F98B: 9D 0B 1C  STA $1C0B,X           
  $F98E: BD A4 01  LDA $01A4,X           
  $F991: 9D 65 1C  STA $1C65,X           
  $F994: BD A8 01  LDA $01A8,X           
  $F997: 9D AC 1C  STA $1CAC,X           
L_F99A:
  $F99A: A6 1C     LDX $1C               
  $F99C: FE F0 03  INC $03F0,X           
  $F99F: A5 04     LDA $04               
  $F9A1: F0 19     BEQ L_F9BC            
  $F9A3: A5 39     LDA $39               
  $F9A5: 10 15     BPL L_F9BC            
  $F9A7: A5 20     LDA $20               
  $F9A9: 4A        LSR A                 
  $F9AA: 90 10     BCC L_F9BC            
  $F9AC: BC CE 01  LDY $01CE,X           
  $F9AF: B9 EA E8  LDA $E8EA,Y           
  $F9B2: F0 08     BEQ L_F9BC            
  $F9B4: A9 80     LDA #$80              
  $F9B6: 1D 8C 01  ORA $018C,X           
  $F9B9: 9D 8C 01  STA $018C,X           
L_F9BC:
  $F9BC: C6 1C     DEC $1C               
  $F9BE: 30 03     BMI L_F9C3            
  $F9C0: 4C F0 F4  JMP L_F4F0            
L_F9C3:
  $F9C3: AD EC 83  LDA ACTIVE_WEAPON     
  $F9C6: C9 FF     CMP #$FF              
  $F9C8: F0 11     BEQ L_F9DB            
  $F9CA: 29 20     AND #$20               ; ' '
  $F9CC: F0 03     BEQ L_F9D1            
  $F9CE: 20 7E FC  JSR L_FC7E            
L_F9D1:
  $F9D1: AD EC 83  LDA ACTIVE_WEAPON     
  $F9D4: 29 E0     AND #$E0              
  $F9D6: D0 03     BNE L_F9DB            
  $F9D8: 20 64 CD  JSR COMPUTE_MISSILE_LEAD_ANGLES
L_F9DB:
  $F9DB: A9 00     LDA #$00              
  $F9DD: 8D FF 05  STA IN_RECON_AREA     
  $F9E0: AD 85 81  LDA PLAYER_X_HI       
  $F9E3: CD 86 F1  CMP $F186             
  $F9E6: 90 17     BCC L_F9FF            
  $F9E8: CD 87 F1  CMP $F187             
  $F9EB: B0 12     BCS L_F9FF            
  $F9ED: AD DD 81  LDA PLAYER_Y_HI       
  $F9F0: CD 88 F1  CMP $F188             
  $F9F3: 90 0A     BCC L_F9FF            
  $F9F5: CD 89 F1  CMP $F189             
  $F9F8: B0 05     BCS L_F9FF            
  $F9FA: A9 01     LDA #$01              
  $F9FC: 8D FF 05  STA IN_RECON_AREA     
L_F9FF:
  $F9FF: 4C 95 C8  JMP $C895             
L_FA02:
  $FA02: 4C 08 F9  JMP L_F908            
L_FA05:
  $FA05: BD BC 01  LDA $01BC,X           
  $FA08: F0 03     BEQ L_FA0D            
  $FA0A: 4C 02 FA  JMP L_FA02            
L_FA0D:
  $FA0D: BC 80 01  LDY $0180,X           
  $FA10: A5 20     LDA $20               
  $FA12: 30 EE     BMI L_FA02            
  $FA14: 29 10     AND #$10              
  $FA16: D0 EA     BNE L_FA02            
  $FA18: 38        SEC                   
  $FA19: B9 06 82  LDA $8206,Y           
  $FA1C: FD A4 01  SBC $01A4,X           
  $FA1F: 85 4E     STA $4E               
  $FA21: B9 32 82  LDA $8232,Y           
  $FA24: FD A8 01  SBC $01A8,X           
  $FA27: 85 50     STA $50               
  $FA29: 10 0D     BPL L_FA38            
  $FA2B: C9 FF     CMP #$FF              
  $FA2D: D0 D3     BNE L_FA02            
  $FA2F: A5 4E     LDA $4E               
  $FA31: C9 F0     CMP #$F0              
  $FA33: 90 CD     BCC L_FA02            
  $FA35: 4C 40 FA  JMP L_FA40            
L_FA38:
  $FA38: D0 C8     BNE L_FA02            
  $FA3A: A5 4E     LDA $4E               
  $FA3C: C9 10     CMP #$10              
  $FA3E: B0 C2     BCS L_FA02            
L_FA40:
  $FA40: 20 66 FB  JSR L_FB66            
  $FA43: BD 80 01  LDA $0180,X           
  $FA46: C9 03     CMP #$03              
  $FA48: F0 03     BEQ L_FA4D            
  $FA4A: 4C EE FA  JMP L_FAEE            
L_FA4D:
  $FA4D: AD 6D 82  LDA PLAYER_ROLL       
  $FA50: 10 06     BPL L_FA58            
  $FA52: 38        SEC                   
  $FA53: A9 00     LDA #$00              
  $FA55: ED 6D 82  SBC PLAYER_ROLL       
L_FA58:
  $FA58: 38        SEC                   
  $FA59: E9 40     SBC #$40               ; '@'
  $FA5B: 10 08     BPL L_FA65            
  $FA5D: 8D 64 FA  STA D_FA64            
  $FA60: 38        SEC                   
  $FA61: A9 00     LDA #$00              
  $FA63: E9 00     SBC #$00              
L_FA65:
  $FA65: C9 16     CMP #$16              
  $FA67: B0 0B     BCS L_FA74            
  $FA69: AD 04 DD  LDA CIA2_TALO         
  $FA6C: CD 4D 5B  CMP $5B4D             
  $FA6F: B0 03     BCS L_FA74            
  $FA71: 4C E2 FA  JMP L_FAE2            
L_FA74:
  $FA74: A5 5E     LDA $5E               
  $FA76: C9 06     CMP #$06              
  $FA78: B0 68     BCS L_FAE2            
  $FA7A: A5 20     LDA $20               
  $FA7C: 29 40     AND #$40               ; '@'
  $FA7E: F0 03     BEQ L_FA83            
  $FA80: A5 5F     LDA $5F               
  $FA82: 2C        .byte $2C              ; BIT-skip next instruction
L_FA83:
  $FA83: A5 5D     LDA $5D               
  $FA85: C9 06     CMP #$06              
  $FA87: B0 59     BCS L_FAE2            
  $FA89: C5 5E     CMP $5E               
  $FA8B: B0 02     BCS L_FA8F            
  $FA8D: A5 5E     LDA $5E               
L_FA8F:
  $FA8F: A8        TAY                   
  $FA90: B9 E5 FA  LDA D_FAE5,Y          
  $FA93: 8D 45 5B  STA $5B45             
  $FA96: B9 71 F1  LDA $F171,Y           
  $FA99: F0 47     BEQ L_FAE2            
  $FA9B: 85 3D     STA $3D               
  $FA9D: C6 3D     DEC $3D               
  $FA9F: CE BB F1  DEC $F1BB             
  $FAA2: 30 07     BMI L_FAAB            
  $FAA4: AD FA 83  LDA $83FA             
L_FAA7:
  $FAA7: C9 FF     CMP #$FF              
  $FAA9: D0 10     BNE L_FABB            
L_FAAB:
  $FAAB: A9 01     LDA #$01              
  $FAAD: 8D 3A F1  STA $F13A             
  $FAB0: A9 FF     LDA #$FF              
  $FAB2: 8D FA 83  STA $83FA             
  $FAB5: A9 00     LDA #$00              
  $FAB7: 85 63     STA FUEL_LO           
  $FAB9: 85 64     STA FUEL_HI           
L_FABB:
  $FABB: AD 04 DD  LDA CIA2_TALO         
  $FABE: 29 07     AND #$07              
  $FAC0: A8        TAY                   
  $FAC1: A9 00     LDA #$00              
  $FAC3: F0 09     BEQ L_FACE            
  $FAC5: C0 02     CPY #$02              
  $FAC7: F0 F2     BEQ L_FABB            
  $FAC9: EA        NOP                   
  $FACA: C0 03     CPY #$03              
  $FACC: F0 ED     BEQ L_FABB            
L_FACE:
  $FACE: AD FA 83  LDA $83FA             
  $FAD1: 19 96 E9  ORA $E996,Y           
  $FAD4: 8D FA 83  STA $83FA             
  $FAD7: EA        NOP                   
  $FAD8: EA        NOP                   
  $FAD9: C6 3D     DEC $3D               
  $FADB: 10 CA     BPL L_FAA7            
  $FADD: A9 00     LDA #$00              
  $FADF: 8D C2 FA  STA D_FAC2            
L_FAE2:
  $FAE2: 4C 52 FB  JMP L_FB52            
D_FAE5:
  $FAE5:  .byte $5A, $3C, $1E, $1E, $1E, $1E, $14, $14 ; |Z<......|
  $FAED:  .byte $00                                    ; |.|
L_FAEE:
  $FAEE: BC CA 01  LDY $01CA,X           
  $FAF1: BD B8 01  LDA $01B8,X           
  $FAF4: D9 5F F1  CMP $F15F,Y           
  $FAF7: 90 40     BCC L_FB39            
  $FAF9: D0 08     BNE L_FB03            
  $FAFB: BD B4 01  LDA $01B4,X           
  $FAFE: D9 5B F1  CMP $F15B,Y           
  $FB01: 90 36     BCC L_FB39            
L_FB03:
  $FB03: BD B8 01  LDA $01B8,X           
  $FB06: D9 67 F1  CMP $F167,Y           
  $FB09: 90 0A     BCC L_FB15            
  $FB0B: D0 2C     BNE L_FB39            
  $FB0D: BD B4 01  LDA $01B4,X           
  $FB10: D9 63 F1  CMP $F163,Y           
  $FB13: B0 24     BCS L_FB39            
L_FB15:
  $FB15: BD 34 5B  LDA $5B34,X           
  $FB18: 30 11     BMI L_FB2B            
  $FB1A: F0 0A     BEQ L_FB26            
  $FB1C: AC BC F1  LDY $F1BC             
  $FB1F: C9 02     CMP #$02              
  $FB21: D0 0B     BNE L_FB2E            
  $FB23: C8        INY                   
  $FB24: D0 08     BNE L_FB2E            
L_FB26:
  $FB26: AC B8 F1  LDY $F1B8             
  $FB29: D0 03     BNE L_FB2E            
L_FB2B:
  $FB2B: AC 5B F1  LDY $F15B             
L_FB2E:
  $FB2E: AD 04 DD  LDA CIA2_TALO         
  $FB31: 29 0F     AND #$0F              
  $FB33: 85 4E     STA $4E               
  $FB35: C4 4E     CPY $4E               
  $FB37: B0 07     BCS L_FB40            
L_FB39:
  $FB39: A9 03     LDA #$03              
  $FB3B: 8D F9 83  STA $83F9             
  $FB3E: D0 12     BNE L_FB52            
L_FB40:
  $FB40: A5 71     LDA VSYNC_WAIT_FLAG   
  $FB42: D0 FC     BNE L_FB40            
  $FB44: A9 F0     LDA #$F0              
  $FB46: 85 A2     STA $A2               
  $FB48: BD 90 01  LDA $0190,X           
  $FB4B: 85 7B     STA $7B               
  $FB4D: BD 80 01  LDA $0180,X           
  $FB50: 85 A3     STA $A3               
L_FB52:
  $FB52: A5 20     LDA $20               
  $FB54: 29 01     AND #$01              
  $FB56: D0 05     BNE L_FB5D            
  $FB58: CE 0B F2  DEC D_F20B            
  $FB5B: 10 06     BPL L_FB63            
L_FB5D:
  $FB5D: CE 0C F2  DEC D_F20C            
  $FB60: 20 7E FB  JSR L_FB7E            
L_FB63:
  $FB63: 4C 9A F9  JMP L_F99A            
L_FB66:
  $FB66: BD F7 04  LDA $04F7,X           
  $FB69: 25 9F     AND $9F               
  $FB6B: 85 9F     STA $9F               
  $FB6D: BC AC 01  LDY $01AC,X           
  $FB70: C0 08     CPY #$08              
  $FB72: B0 09     BCS L_FB7D            
  $FB74: B9 96 E9  LDA $E996,Y           
  $FB77: 49 FF     EOR #$FF              
  $FB79: 25 99     AND $99               
  $FB7B: 85 99     STA $99               
L_FB7D:
  $FB7D: 60        RTS                   
L_FB7E:
  $FB7E: A5 20     LDA $20               
  $FB80: 29 20     AND #$20               ; ' '
  $FB82: D0 10     BNE L_FB94            
  $FB84: CE 33 F2  DEC D_F233            
  $FB87: D0 20     BNE L_FBA9            
  $FB89: A9 FD     LDA #$FD              
  $FB8B: 2D 7D 5B  AND $5B7D             
  $FB8E: 8D 7D 5B  STA $5B7D             
  $FB91: 4C 9E FB  JMP L_FB9E            
L_FB94:
  $FB94: CE 34 F2  DEC D_F234            
  $FB97: D0 10     BNE L_FBA9            
  $FB99: A9 00     LDA #$00              
  $FB9B: 8D 7E 5B  STA $5B7E             
L_FB9E:
  $FB9E: AD 34 F2  LDA D_F234            
  $FBA1: 0D 33 F2  ORA D_F233            
  $FBA4: D0 03     BNE L_FBA9            
  $FBA6: 20 7A FC  JSR L_FC7A            
L_FBA9:
  $FBA9: 60        RTS                   
MATH_NORM_ABS16_VEC:
  $FBAA: A5 EF     LDA $EF               
  $FBAC: 10 0C     BPL L_FBBA            
  $FBAE: A9 00     LDA #$00              
  $FBB0: E5 EE     SBC $EE               
  $FBB2: 85 EE     STA $EE               
  $FBB4: A9 00     LDA #$00              
  $FBB6: E5 EF     SBC $EF               
  $FBB8: 85 EF     STA $EF               
L_FBBA:
  $FBBA: A5 EE     LDA $EE               
  $FBBC: 10 02     BPL L_FBC0            
  $FBBE: E6 EF     INC $EF               
L_FBC0:
  $FBC0: A5 F1     LDA $F1               
  $FBC2: 10 0C     BPL L_FBD0            
  $FBC4: A9 00     LDA #$00              
  $FBC6: E5 F0     SBC $F0               
  $FBC8: 85 F0     STA $F0               
  $FBCA: A9 00     LDA #$00              
  $FBCC: E5 F1     SBC $F1               
  $FBCE: 85 F1     STA $F1               
L_FBD0:
  $FBD0: A5 F0     LDA $F0               
  $FBD2: 10 02     BPL L_FBD6            
  $FBD4: E6 F1     INC $F1               
L_FBD6:
  $FBD6: A5 F3     LDA $F3               
  $FBD8: 10 0C     BPL L_FBE6            
  $FBDA: A9 00     LDA #$00              
  $FBDC: E5 F2     SBC $F2               
  $FBDE: 85 F2     STA $F2               
  $FBE0: A9 00     LDA #$00              
  $FBE2: E5 F3     SBC $F3               
  $FBE4: 85 F3     STA $F3               
L_FBE6:
  $FBE6: A5 EF     LDA $EF               
  $FBE8: 85 4E     STA $4E               
  $FBEA: A5 F1     LDA $F1               
  $FBEC: 85 50     STA $50               
  $FBEE: 20 12 FC  JSR L_FC12            
  $FBF1: A5 F5     LDA $F5               
  $FBF3: 85 4E     STA $4E               
  $FBF5: A5 F3     LDA $F3               
  $FBF7: 4C 00 FC  JMP L_FC00            
  $FBFA:  .byte $4A, $66, $F2, $4A, $66, $F2           ; |Jf.Jf.|
L_FC00:
  $FC00: 4A        LSR A                 
  $FC01: 66 F2     ROR $F2               
  $FC03: 4A        LSR A                 
  $FC04: 66 F2     ROR $F2               
  $FC06: 85 50     STA $50               
  $FC08: A5 F2     LDA $F2               
  $FC0A: 10 02     BPL L_FC0E            
  $FC0C: E6 50     INC $50               
L_FC0E:
  $FC0E: 20 12 FC  JSR L_FC12            
  $FC11: 60        RTS                   
L_FC12:
  $FC12: A4 4E     LDY $4E               
  $FC14: B9 00 09  LDA LOG2_TABLE,Y      
  $FC17: 0A        ASL A                 
  $FC18: A8        TAY                   
  $FC19: B0 07     BCS L_FC22            
  $FC1B: B9 00 0B  LDA EXP2_TABLE_HI,Y   
  $FC1E: A2 00     LDX #$00              
  $FC20: F0 06     BEQ L_FC28            
L_FC22:
  $FC22: B9 00 0A  LDA EXP2_TABLE_LO,Y   
  $FC25: BE 00 0B  LDX EXP2_TABLE_HI,Y   
L_FC28:
  $FC28: 8D 46 FC  STA D_FC46            
  $FC2B: 8E 4B FC  STX D_FC4B            
  $FC2E: A4 50     LDY $50               
  $FC30: B9 00 09  LDA LOG2_TABLE,Y      
  $FC33: 0A        ASL A                 
  $FC34: A8        TAY                   
  $FC35: B0 07     BCS L_FC3E            
  $FC37: B9 00 0B  LDA EXP2_TABLE_HI,Y   
  $FC3A: A2 00     LDX #$00              
  $FC3C: F0 06     BEQ L_FC44            
L_FC3E:
  $FC3E: B9 00 0A  LDA EXP2_TABLE_LO,Y   
  $FC41: BE 00 0B  LDX EXP2_TABLE_HI,Y   
L_FC44:
  $FC44: 18        CLC                   
  $FC45: 69 00     ADC #$00              
  $FC47: 85 F4     STA $F4               
  $FC49: 8A        TXA                   
  $FC4A: 69 00     ADC #$00              
  $FC4C: 85 F5     STA $F5               
  $FC4E: A2 00     LDX #$00              
L_FC50:
  $FC50: A5 F5     LDA $F5               
  $FC52: F0 07     BEQ L_FC5B            
  $FC54: 46 F5     LSR $F5               
  $FC56: 66 F4     ROR $F4               
  $FC58: E8        INX                   
  $FC59: D0 F5     BNE L_FC50            
L_FC5B:
  $FC5B: A4 F4     LDY $F4               
  $FC5D: B9 00 09  LDA LOG2_TABLE,Y      
  $FC60: 18        CLC                   
  $FC61: 7D 73 FC  ADC D_FC73,X          
L_FC64:
  $FC64: 6A        ROR A                 
  $FC65: A8        TAY                   
  $FC66: B9 00 0B  LDA EXP2_TABLE_HI,Y   
  $FC69: 85 F5     STA $F5               
  $FC6B: B9 00 0A  LDA EXP2_TABLE_LO,Y   
  $FC6E: 10 02     BPL L_FC72            
  $FC70: E6 F5     INC $F5               
L_FC72:
  $FC72: 60        RTS                   
D_FC73:
  $FC73:  .byte $00, $20, $40, $60, $80, $A0, $C0      ; |. @`...|
L_FC7A:
  $FC7A: 20 66 C7  JSR SFX_SILENCE_VOICE3
  $FC7D: 60        RTS                   
L_FC7E:
  $FC7E: AD 35 82  LDA PLAYER_Z_HI       
  $FC81: C9 02     CMP #$02              
  $FC83: 90 01     BCC L_FC86            
  $FC85: 60        RTS                   
L_FC86:
  $FC86: AC 09 82  LDY PLAYER_Z_LO       
  $FC89: 84 4E     STY $4E               
  $FC8B: 4A        LSR A                 
  $FC8C: 66 4E     ROR $4E               
  $FC8E: A4 4E     LDY $4E               
  $FC90: B9 00 09  LDA LOG2_TABLE,Y      
  $FC93: 18        CLC                   
  $FC94: 20 64 FC  JSR L_FC64            
  $FC97: A9 00     LDA #$00              
  $FC99: 85 4E     STA $4E               
  $FC9B: A9 00     LDA #$00              
  $FC9D: 4A        LSR A                 
  $FC9E: 66 4E     ROR $4E               
  $FCA0: 4A        LSR A                 
  $FCA1: 66 4E     ROR $4E               
  $FCA3: A5 4E     LDA $4E               
  $FCA5: 85 AA     STA $AA               
  $FCA7: A9 00     LDA #$00              
  $FCA9: 85 A9     STA $A9               
  $FCAB: 85 A8     STA $A8               
  $FCAD: A5 F5     LDA $F5               
  $FCAF: 8D C8 A8  STA $A8C8             
  $FCB2: 20 DE 38  JSR MATH_MUL16X8_SIGNED
  $FCB5: 20 2A FD  JSR MATH_MUL_COS_PITCH
  $FCB8: 20 2A FD  JSR MATH_MUL_COS_PITCH
  $FCBB: 20 2A FD  JSR MATH_MUL_COS_PITCH
  $FCBE: 20 2A FD  JSR MATH_MUL_COS_PITCH
  $FCC1: 20 2A FD  JSR MATH_MUL_COS_PITCH
  $FCC4: A5 A6     LDA $A6               
  $FCC6: 85 4E     STA $4E               
  $FCC8: A5 A7     LDA $A7               
  $FCCA: 85 50     STA $50               
  $FCCC: AD 6D 82  LDA PLAYER_ROLL       
  $FCCF: C9 80     CMP #$80              
  $FCD1: 6A        ROR A                 
  $FCD2: C9 80     CMP #$80              
  $FCD4: 6A        ROR A                 
  $FCD5: 8D DC FC  STA D_FCDC            
  $FCD8: 38        SEC                   
  $FCD9: A5 A0     LDA $A0               
  $FCDB: E9 00     SBC #$00              
  $FCDD: 85 AC     STA $AC               
  $FCDF: 85 A8     STA $A8               
  $FCE1: A5 4E     LDA $4E               
  $FCE3: 85 A9     STA $A9               
  $FCE5: A5 50     LDA $50               
  $FCE7: 85 AA     STA $AA               
  $FCE9: 20 CB 38  JSR MATH_SIN_MUL16    
  $FCEC: 18        CLC                   
  $FCED: AD 59 81  LDA PLAYER_X_LO       
  $FCF0: 65 A6     ADC $A6               
  $FCF2: 8D 01 1B  STA $1B01             
  $FCF5: 8D 13 F2  STA D_F213            
  $FCF8: AD 85 81  LDA PLAYER_X_HI       
  $FCFB: 65 A7     ADC $A7               
  $FCFD: 8D 5A 1B  STA $1B5A             
  $FD00: 8D 14 F2  STA D_F214            
  $FD03: A5 AC     LDA $AC               
  $FD05: 85 A8     STA $A8               
  $FD07: A5 4E     LDA $4E               
  $FD09: 85 A9     STA $A9               
  $FD0B: A5 50     LDA $50               
  $FD0D: 85 AA     STA $AA               
  $FD0F: 20 C2 38  JSR MATH_COS_MUL16    
  $FD12: 18        CLC                   
  $FD13: AD B1 81  LDA PLAYER_Y_LO       
  $FD16: 65 A6     ADC $A6               
  $FD18: 8D B3 1B  STA $1BB3             
  $FD1B: 8D 15 F2  STA D_F215            
  $FD1E: AD DD 81  LDA PLAYER_Y_HI       
  $FD21: 65 A7     ADC $A7               
  $FD23: 8D 0F 1C  STA $1C0F             
  $FD26: 8D 16 F2  STA D_F216            
  $FD29: 60        RTS                   
MATH_MUL_COS_PITCH:
  $FD2A: A5 A6     LDA $A6               
  $FD2C: 85 A9     STA $A9               
  $FD2E: A5 A7     LDA $A7               
  $FD30: 85 AA     STA $AA               
  $FD32: AD 69 82  LDA PLAYER_PITCH      
  $FD35: 85 A8     STA $A8               
  $FD37: 4C C2 38  JMP MATH_COS_MUL16    
KEY_TOGGLE_BAY_DOORS:
  $FD3A: AD FA 83  LDA $83FA             
  $FD3D: 29 0C     AND #$0C              
  $FD3F: D0 1D     BNE L_FD5E            
  $FD41: AD F0 83  LDA BAY_DOOR_STATE    
  $FD44: D0 08     BNE L_FD4E            
  $FD46: A9 06     LDA #$06              
  $FD48: 8D F0 83  STA BAY_DOOR_STATE    
  $FD4B: 4C 5E FD  JMP L_FD5E            
L_FD4E:
  $FD4E: A9 00     LDA #$00              
  $FD50: 8D F0 83  STA BAY_DOOR_STATE    
  $FD53: 20 5F FD  JSR RESET_TARGET_MODE_PHASE
  $FD56: AC 04 98  LDY $9804             
  $FD59: F0 03     BEQ L_FD5E            
  $FD5B: 4C 96 29  JMP $2996             
L_FD5E:
  $FD5E: 60        RTS                   
RESET_TARGET_MODE_PHASE:
  $FD5F: A5 88     LDA TARGET_MODE_STATE 
  $FD61: C9 05     CMP #$05              
  $FD63: B0 03     BCS L_FD68            
  $FD65: A9 00     LDA #$00              
  $FD67: 2C        .byte $2C              ; BIT-skip next instruction
L_FD68:
  $FD68: A9 05     LDA #$05              
  $FD6A: 85 88     STA TARGET_MODE_STATE 
  $FD6C: 60        RTS                   
UPDATE_MFD_TACTICAL_MAP:
  $FD6D: 20 E0 FF  JSR L_FFE0            
  $FD70: AD F4 83  LDA $83F4             
  $FD73: F0 19     BEQ L_FD8E            
  $FD75: A9 00     LDA #$00              
  $FD77: 8D F4 83  STA $83F4             
L_FD7A:
  $FD7A: AD 12 D0  LDA VIC_RASTER        
  $FD7D: C9 F2     CMP #$F2              
  $FD7F: 90 F9     BCC L_FD7A            
  $FD81: AD 33 88  LDA $8833             
  $FD84: 09 08     ORA #$08              
  $FD86: 29 8F     AND #$8F              
  $FD88: 8D 33 88  STA $8833             
  $FD8B: 4C 9B FD  JMP L_FD9B            
L_FD8E:
  $FD8E: EC AD FE  CPX D_FEAD            
  $FD91: D0 08     BNE L_FD9B            
  $FD93: CC AF FE  CPY D_FEAF            
  $FD96: D0 03     BNE L_FD9B            
  $FD98: 4C 6B FE  JMP L_FE6B            
L_FD9B:
  $FD9B: A9 30     LDA #$30               ; '0'
  $FD9D: 85 01     STA CPU_PORT          
  $FD9F: 8E AD FE  STX D_FEAD            
  $FDA2: 8C AF FE  STY D_FEAF            
  $FDA5: 98        TYA                   
  $FDA6: 18        CLC                   
  $FDA7: 69 12     ADC #$12              
  $FDA9: A8        TAY                   
  $FDAA: A9 D4     LDA #$D4              
  $FDAC: 8D 6F 88  STA $886F             
  $FDAF: 98        TYA                   
  $FDB0: 8D AB FE  STA D_FEAB            
  $FDB3: 8A        TXA                   
  $FDB4: 38        SEC                   
  $FDB5: E9 11     SBC #$11              
  $FDB7: A8        TAY                   
  $FDB8: A9 5D     LDA #$5D               ; ']'
  $FDBA: 8D 47 88  STA $8847             
  $FDBD: 98        TYA                   
  $FDBE: 8D AA FE  STA D_FEAA            
  $FDC1: A9 00     LDA #$00              
  $FDC3: 8D F3 FE  STA D_FEF3            
  $FDC6: AD AB FE  LDA D_FEAB            
  $FDC9: 29 F8     AND #$F8              
  $FDCB: 0A        ASL A                 
  $FDCC: 2E F3 FE  ROL D_FEF3            
  $FDCF: 0A        ASL A                 
  $FDD0: 2E F3 FE  ROL D_FEF3            
  $FDD3: 85 0C     STA $0C               
  $FDD5: A9 16     LDA #$16              
  $FDD7: 18        CLC                   
  $FDD8: 6D F3 FE  ADC D_FEF3            
  $FDDB: 8D F3 FE  STA D_FEF3            
  $FDDE: AD AA FE  LDA D_FEAA            
  $FDE1: 4A        LSR A                 
  $FDE2: 4A        LSR A                 
  $FDE3: 4A        LSR A                 
  $FDE4: 18        CLC                   
  $FDE5: 65 0C     ADC $0C               
  $FDE7: 85 0C     STA $0C               
  $FDE9: AD AB FE  LDA D_FEAB            
  $FDEC: 29 04     AND #$04              
  $FDEE: 49 04     EOR #$04              
  $FDF0: 4A        LSR A                 
  $FDF1: 85 0D     STA $0D               
  $FDF3: AD AA FE  LDA D_FEAA            
  $FDF6: 29 04     AND #$04              
  $FDF8: 4A        LSR A                 
  $FDF9: 4A        LSR A                 
  $FDFA: 85 0E     STA $0E               
  $FDFC: A9 58     LDA #$58               ; 'X'
  $FDFE: 8D A8 FE  STA D_FEA8            
  $FE01: A9 D5     LDA #$D5              
  $FE03: 8D A9 FE  STA D_FEA9            
  $FE06: AD AB FE  LDA D_FEAB            
  $FE09: 29 03     AND #$03              
  $FE0B: 0A        ASL A                 
  $FE0C: 8D A7 FE  STA D_FEA7            
  $FE0F: A9 07     LDA #$07              
  $FE11: 38        SEC                   
  $FE12: ED A7 FE  SBC D_FEA7            
  $FE15: 8D A7 FE  STA D_FEA7            
  $FE18: AD AA FE  LDA D_FEAA            
  $FE1B: 29 03     AND #$03              
  $FE1D: 85 03     STA $03               
  $FE1F: A9 00     LDA #$00              
  $FE21: 85 04     STA $04               
L_FE23:
  $FE23: AD A7 FE  LDA D_FEA7            
  $FE26: 85 09     STA $09               
  $FE28: A9 08     LDA #$08              
  $FE2A: 85 0B     STA $0B               
  $FE2C: A9 00     LDA #$00              
  $FE2E: 85 08     STA $08               
  $FE30: 20 B1 FE  JSR L_FEB1            
  $FE33: E6 0D     INC $0D               
  $FE35: E6 0D     INC $0D               
  $FE37: A5 0D     LDA $0D               
  $FE39: C9 04     CMP #$04              
  $FE3B: 90 10     BCC L_FE4D            
  $FE3D: A9 00     LDA #$00              
  $FE3F: 85 0D     STA $0D               
  $FE41: A5 0C     LDA $0C               
  $FE43: 38        SEC                   
  $FE44: E9 20     SBC #$20               ; ' '
  $FE46: 85 0C     STA $0C               
  $FE48: B0 03     BCS L_FE4D            
  $FE4A: CE F3 FE  DEC D_FEF3            
L_FE4D:
  $FE4D: AD A7 FE  LDA D_FEA7            
  $FE50: F0 11     BEQ L_FE63            
  $FE52: 85 0B     STA $0B               
  $FE54: 38        SEC                   
  $FE55: A9 08     LDA #$08              
  $FE57: ED A7 FE  SBC D_FEA7            
  $FE5A: 85 08     STA $08               
  $FE5C: A9 00     LDA #$00              
  $FE5E: 85 09     STA $09               
  $FE60: 20 B1 FE  JSR L_FEB1            
L_FE63:
  $FE63: E6 04     INC $04               
  $FE65: A5 04     LDA $04               
  $FE67: C9 07     CMP #$07              
  $FE69: 90 B8     BCC L_FE23            
L_FE6B:
  $FE6B: 18        CLC                   
  $FE6C: A5 A0     LDA $A0               
  $FE6E: 69 10     ADC #$10              
  $FE70: 29 E0     AND #$E0              
  $FE72: 4A        LSR A                 
  $FE73: 4A        LSR A                 
  $FE74: A8        TAY                   
  $FE75: A2 00     LDX #$00              
  $FE77: A9 07     LDA #$07              
  $FE79: 8D A6 FE  STA D_FEA6            
L_FE7C:
  $FE7C: B9 A0 FF  LDA D_FFA0,Y          
  $FE7F: 9D C0 EC  STA $ECC0,X           
  $FE82: C8        INY                   
  $FE83: E8        INX                   
  $FE84: E8        INX                   
  $FE85: E8        INX                   
  $FE86: CE A6 FE  DEC D_FEA6            
  $FE89: 10 F1     BPL L_FE7C            
  $FE8B: A9 35     LDA #$35               ; '5'
  $FE8D: 85 01     STA CPU_PORT          
  $FE8F: 60        RTS                   
D_FE90:
  $FE90:  .byte $00, $03, $0F, $3F                     ; |...?|
D_FE94:
  $FE94:  .byte $FF, $FC, $F0, $C0                     ; |....|
D_FE98:
  $FE98:  .byte $00, $40, $80, $C0, $00, $40, $80      ; |.@...@.|
D_FE9F:
  $FE9F:  .byte $00, $01, $02, $03, $05, $06, $07      ; |.......|
D_FEA6:
  $FEA6:  .byte $00                                    ; |.|
D_FEA7:
  $FEA7:  .byte $00                                    ; |.|
D_FEA8:
  $FEA8:  .byte $00                                    ; |.|
D_FEA9:
  $FEA9:  .byte $00                                    ; |.|
D_FEAA:
  $FEAA:  .byte $00                                    ; |.|
D_FEAB:
  $FEAB:  .byte $00                                    ; |.|
D_FEAC:
  $FEAC:  .byte $00                                    ; |.|
D_FEAD:
  $FEAD:  .byte $00, $00                               ; |..|
D_FEAF:
  $FEAF:  .byte $00, $00                               ; |..|
L_FEB1:
  $FEB1: A5 0C     LDA $0C               
  $FEB3: 85 05     STA $05               
  $FEB5: A5 0D     LDA $0D               
  $FEB7: 85 06     STA $06               
  $FEB9: A5 0E     LDA $0E               
  $FEBB: 85 07     STA $07               
  $FEBD: A9 00     LDA #$00              
  $FEBF: 85 02     STA $02               
  $FEC1: 8D 3A FF  STA D_FF3A            
  $FEC4: A4 03     LDY $03               
  $FEC6: B9 94 FE  LDA D_FE94,Y          
  $FEC9: 8D 30 FF  STA D_FF30            
  $FECC: A6 04     LDX $04               
  $FECE: 18        CLC                   
  $FECF: BD 98 FE  LDA D_FE98,X          
  $FED2: 69 58     ADC #$58               ; 'X'
  $FED4: 85 A5     STA $A5               
  $FED6: BD 9F FE  LDA D_FE9F,X          
  $FED9: 69 D5     ADC #$D5              
  $FEDB: 85 A6     STA $A6               
  $FEDD: 85 A8     STA $A8               
L_FEDF:
  $FEDF: A5 A5     LDA $A5               
  $FEE1: 18        CLC                   
  $FEE2: 69 08     ADC #$08              
  $FEE4: 85 A7     STA $A7               
  $FEE6: 90 02     BCC L_FEEA            
  $FEE8: E6 A8     INC $A8               
L_FEEA:
  $FEEA: A9 00     LDA #$00              
  $FEEC: 8D 1D FF  STA D_FF1D            
  $FEEF: A6 05     LDX $05               
  $FEF1: BD 00 16  LDA WORLD_TILEMAP,X   
  $FEF4: 0A        ASL A                 
  $FEF5: 0A        ASL A                 
  $FEF6: 18        CLC                   
  $FEF7: 65 06     ADC $06               
  $FEF9: 65 07     ADC $07               
  $FEFB: 0A        ASL A                 
  $FEFC: 2E 1D FF  ROL D_FF1D            
  $FEFF: 0A        ASL A                 
  $FF00: 2E 1D FF  ROL D_FF1D            
  $FF03: 0A        ASL A                 
  $FF04: 2E 1D FF  ROL D_FF1D            
  $FF07: 18        CLC                   
  $FF08: 69 80     ADC #$80              
  $FF0A: 8D 1C FF  STA D_FF1C            
  $FF0D: AD 1D FF  LDA D_FF1D            
  $FF10: 69 5B     ADC #$5B               ; '['
  $FF12: 8D 1D FF  STA D_FF1D            
  $FF15: A4 08     LDY $08               
  $FF17: 84 A9     STY $A9               
  $FF19: A6 09     LDX $09               
L_FF1B:
  $FF1B: BD FF FF  LDA HW_IRQ_HI,X       
  $FF1E: A4 03     LDY $03               
  $FF20: F0 09     BEQ L_FF2B            
L_FF22:
  $FF22: 0A        ASL A                 
  $FF23: 26 0A     ROL $0A               
  $FF25: 0A        ASL A                 
  $FF26: 26 0A     ROL $0A               
  $FF28: 88        DEY                   
  $FF29: D0 F7     BNE L_FF22            
L_FF2B:
  $FF2B: A4 A9     LDY $A9               
  $FF2D: 51 A7     EOR ($A7),Y           
  $FF2F: 29 00     AND #$00              
  $FF31: 51 A7     EOR ($A7),Y           
  $FF33: 91 A7     STA ($A7),Y           
  $FF35: A5 0A     LDA $0A               
  $FF37: 51 A5     EOR ($A5),Y           
  $FF39: 29 00     AND #$00              
  $FF3B: 51 A5     EOR ($A5),Y           
  $FF3D: 91 A5     STA ($A5),Y           
  $FF3F: E6 A9     INC $A9               
  $FF41: E8        INX                   
  $FF42: E4 0B     CPX $0B               
  $FF44: 90 D5     BCC L_FF1B            
  $FF46: A5 A7     LDA $A7               
  $FF48: 85 A5     STA $A5               
  $FF4A: A5 A8     LDA $A8               
  $FF4C: 85 A6     STA $A6               
  $FF4E: E6 02     INC $02               
  $FF50: A6 02     LDX $02               
  $FF52: A4 03     LDY $03               
  $FF54: B9 90 FE  LDA D_FE90,Y          
  $FF57: 8D 3A FF  STA D_FF3A            
  $FF5A: E0 0A     CPX #$0A              
  $FF5C: D0 05     BNE L_FF63            
  $FF5E: A9 00     LDA #$00              
  $FF60: 8D 30 FF  STA D_FF30            
L_FF63:
  $FF63: E6 07     INC $07               
  $FF65: A5 07     LDA $07               
  $FF67: C9 02     CMP #$02              
  $FF69: 90 06     BCC L_FF71            
  $FF6B: A9 00     LDA #$00              
  $FF6D: 85 07     STA $07               
  $FF6F: E6 05     INC $05               
L_FF71:
  $FF71: E0 0B     CPX #$0B              
  $FF73: B0 03     BCS L_FF78            
  $FF75: 4C DF FE  JMP L_FEDF            
L_FF78:
  $FF78: 60        RTS                   
  $FF79:  .byte $A0, $00                               ; |..|
L_FF7B:
  $FF7B: B1 A5     LDA ($A5),Y           
  $FF7D: 91 A7     STA ($A7),Y           
  $FF7F: 38        SEC                   
  $FF80: A5 A9     LDA $A9               
  $FF82: E9 01     SBC #$01              
KERNAL_IOINIT:
  $FF84: 85 A9     STA $A9               
  $FF86: B0 02     BCS KERNAL_RESTOR     
  $FF88: C6 AA     DEC $AA               
KERNAL_RESTOR:
  $FF8A: A5 A9     LDA $A9               
  $FF8C: 05 AA     ORA $AA               
  $FF8E: F0 0F     BEQ KERNAL_SCNKEY     
KERNAL_SETMSG:
  $FF90: E6 A5     INC $A5               
  $FF92: D0 02     BNE KERNAL_TKSA       
  $FF94: E6 A6     INC $A6               
KERNAL_TKSA:
  $FF96: E6 A7     INC $A7               
  $FF98: D0 E1     BNE L_FF7B            
  $FF9A: E6 A8     INC $A8               
KERNAL_MEMBOT:
  $FF9C: 4C 7B FF  JMP L_FF7B            
KERNAL_SCNKEY:
  $FF9F: 60        RTS                   
D_FFA0:
  $FFA0:  .byte $10, $38                               ; |.8|
KERNAL_SETTMO:
  $FFA2:  .byte $38, $38, $7C                          ; |88||
KERNAL_ACPTR:
  $FFA5:  .byte $FE, $FE, $7C                          ; |..||
KERNAL_CIOUT:
  $FFA8:  .byte $03                                    ; |.|
D_FFA9:
  $FFA9:  .byte $0F, $7E                               ; |.~|
KERNAL_UNTLK:
  $FFAB:  .byte $FC, $FC, $7C                          ; |..||
KERNAL_UNLSN:
  $FFAE:  .byte $38, $00, $60                          ; |8.`|
KERNAL_LISTEN:
  $FFB1:  .byte $F0, $FF, $FF                          ; |...|
KERNAL_TALK:
  $FFB4:  .byte $F0, $60, $00                          ; |.`.|
KERNAL_READST:
  $FFB7:  .byte $00, $38, $7C                          ; |.8||
KERNAL_SETLFS:
  $FFBA:  .byte $FC, $FC, $7E                          ; |..~|
KERNAL_SETNAM:
  $FFBD:  .byte $0F, $03, $00                          ; |...|
KERNAL_OPEN:
  $FFC0:  .byte $7C, $FE, $FE                          ; ||..|
KERNAL_CLOSE:
  $FFC3:  .byte $7C, $38, $38                          ; ||88|
KERNAL_CHKIN:
  $FFC6:  .byte $38, $10, $1C                          ; |8..|
KERNAL_CHKOUT:
  $FFC9:  .byte $3E, $3F, $3F                          ; |>??|
KERNAL_CLRCHN:
  $FFCC:  .byte $7E, $F0, $C0                          ; |~..|
KERNAL_CHRIN:
  $FFCF:  .byte $00, $06, $0F                          ; |...|
KERNAL_CHROUT:
  $FFD2:  .byte $FF, $FF, $0F                          ; |...|
KERNAL_LOAD:
  $FFD5: 06 00     ASL CPU_DDR           
  $FFD7: 00        BRK                   
KERNAL_SAVE:
  $FFD8:  .byte $C0, $F0, $7E                          ; |..~|
KERNAL_SETTIM:
  $FFDB:  .byte $3F, $3F, $3E                          ; |??>|
KERNAL_RDTIM:
  $FFDE:  .byte $1C, $00                               ; |..|
L_FFE0:
  $FFE0: AE 85 81  LDX PLAYER_X_HI       
  $FFE3: E8        INX                   
KERNAL_GETIN:
  $FFE4: AD DD 81  LDA PLAYER_Y_HI       
KERNAL_CLALL:
  $FFE7: A8        TAY                   
  $FFE8: A9 00     LDA #$00              
KERNAL_UDTIM:
  $FFEA: 8D AC FE  STA D_FEAC            
KERNAL_SCREEN:
  $FFED: AD B1 81  LDA PLAYER_Y_LO       
KERNAL_PLOT:
  $FFF0: 0A        ASL A                 
  $FFF1: 2E AC FE  ROL D_FEAC            
  $FFF4: 90 01     BCC L_FFF7            
  $FFF6: 88        DEY                   
L_FFF7:
  $FFF7: 60        RTS                   
