; Module: in (Weapons bay loadout ('Inventory') & Side 2 launch)
; File:   data/extract/in (8659 bytes, PRG header=$2000)
; Base:   $3900-$5AD1 (8657 bytes)
; Symbols: disasm/symbols/side1.json
; Mode:   flow-based recursive descent (group: in, st, br)
; Stats:  605 instructions, 1367 B code (15.8%), 7290 B data/unreached

IN_LOADOUT_MAIN:
  $3900: A9 A0     LDA #$A0              
  $3902: A2 12     LDX #$12              
  $3904: A0 14     LDY #$14              
  $3906: 20 1E 8F  JSR BR_MEMCPY_PAGES   
  $3909: AD 3C 8E  LDA $8E3C             
  $390C: 09 30     ORA #$30               ; '0'
  $390E: 8D B8 5A  STA D_5AB8            
  $3911: AD 60 8E  LDA $8E60             
  $3914: C9 05     CMP #$05              
  $3916: B0 03     BCS L_391B            
  $3918: EE B8 5A  INC D_5AB8            
L_391B:
  $391B: 20 A4 37  JSR $37A4             
  $391E: A2 03     LDX #$03              
  $3920: 20 81 5A  JSR IN_LOAD_FILE_BY_IDX
  $3923: 90 13     BCC L_3938            
  $3925: A9 1B     LDA #$1B              
  $3927: 8D 11 D0  STA VIC_CTRL1         
L_392A:
  $392A: AD 00 DC  LDA CIA1_PRA          
  $392D: 29 10     AND #$10              
  $392F: D0 F9     BNE L_392A            
  $3931: A9 0B     LDA #$0B              
  $3933: 8D 11 D0  STA VIC_CTRL1         
  $3936: D0 E3     BNE L_391B            
L_3938:
  $3938: 20 03 04  JSR $0403             
  $393B: A2 01     LDX #$01              
  $393D: 20 81 5A  JSR IN_LOAD_FILE_BY_IDX
  $3940: AD 39 8E  LDA $8E39             
  $3943: 8D 57 CF  STA MISSION_REGION    
  $3946: AD 3A 8E  LDA $8E3A             
  $3949: 8D 58 CF  STA $CF58             
  $394C: AD 3B 8E  LDA $8E3B             
  $394F: 8D 59 CF  STA $CF59             
  $3952: AD 3C 8E  LDA $8E3C             
  $3955: 8D A8 CE  STA $CEA8             
  $3958: AD 3D 8E  LDA $8E3D             
  $395B: 8D 5A CF  STA $CF5A             
  $395E: AC 3D 8E  LDY $8E3D             
  $3961: B9 75 3D  LDA D_3D75,Y          
  $3964: 8D BB CF  STA $CFBB             
  $3967: AE 39 8E  LDX $8E39             
  $396A: D0 0C     BNE L_3978            
  $396C: A0 08     LDY #$08              
  $396E: A9 00     LDA #$00              
L_3970:
  $3970: 99 71 CF  STA $CF71,Y           
  $3973: 88        DEY                   
  $3974: 10 FA     BPL L_3970            
  $3976: 30 12     BMI L_398A            
L_3978:
  $3978: A2 00     LDX #$00              
  $397A: AC 3D 8E  LDY $8E3D             
  $397D: 20 C8 3D  JSR L_3DC8            
  $3980: A0 08     LDY #$08              
L_3982:
  $3982: B1 F0     LDA ($F0),Y           
  $3984: 99 71 CF  STA $CF71,Y           
  $3987: 88        DEY                   
  $3988: 10 F8     BPL L_3982            
L_398A:
  $398A: 18        CLC                   
  $398B: AD 3C 8E  LDA $8E3C             
  $398E: 6D 3A 8E  ADC $8E3A             
  $3991: A8        TAY                   
  $3992: A2 00     LDX #$00              
  $3994: 20 D5 3D  JSR L_3DD5            
  $3997: 8E B2 CE  STX $CEB2             
  $399A: 8D A9 CE  STA $CEA9             
  $399D: B1 F0     LDA ($F0),Y           
  $399F: 8D AE CE  STA $CEAE             
  $39A2: C8        INY                   
  $39A3: B1 F0     LDA ($F0),Y           
  $39A5: 8D AF CE  STA $CEAF             
  $39A8: C8        INY                   
  $39A9: B1 F0     LDA ($F0),Y           
  $39AB: 8D AD CE  STA $CEAD             
  $39AE: C8        INY                   
  $39AF: B1 F0     LDA ($F0),Y           
  $39B1: 8D AC CE  STA $CEAC             
  $39B4: C8        INY                   
  $39B5: B1 F0     LDA ($F0),Y           
  $39B7: 8D B1 CE  STA $CEB1             
  $39BA: C8        INY                   
  $39BB: B1 F0     LDA ($F0),Y           
  $39BD: 8D B0 CE  STA $CEB0             
  $39C0: C8        INY                   
  $39C1: B1 F0     LDA ($F0),Y           
  $39C3: 8D 7B CF  STA $CF7B             
  $39C6: C8        INY                   
  $39C7: B1 F0     LDA ($F0),Y           
  $39C9: 8D BC CF  STA $CFBC             
  $39CC: AD 6C 8E  LDA $8E6C             
  $39CF: CD 62 8E  CMP $8E62             
  $39D2: F0 10     BEQ L_39E4            
  $39D4: AE 63 8E  LDX $8E63             
  $39D7: F0 07     BEQ L_39E0            
  $39D9: AC B2 CE  LDY $CEB2             
  $39DC: 88        DEY                   
  $39DD: 4C F7 39  JMP L_39F7            
L_39E0:
  $39E0: A0 00     LDY #$00              
  $39E2: F0 13     BEQ L_39F7            
L_39E4:
  $39E4: AE 63 8E  LDX $8E63             
  $39E7: F0 0C     BEQ L_39F5            
  $39E9: AC B2 CE  LDY $CEB2             
  $39EC: 88        DEY                   
  $39ED: C0 01     CPY #$01              
  $39EF: 90 06     BCC L_39F7            
  $39F1: A0 01     LDY #$01              
  $39F3: D0 02     BNE L_39F7            
L_39F5:
  $39F5: A0 FF     LDY #$FF              
L_39F7:
  $39F7: 8C 00 CE  STY $CE00             
  $39FA: A2 00     LDX #$00              
  $39FC: AC 39 8E  LDY $8E39             
  $39FF: 20 A7 3F  JSR L_3FA7            
  $3A02: 8E D5 CE  STX $CED5             
  $3A05: A0 56     LDY #$56               ; 'V'
L_3A07:
  $3A07: B1 F0     LDA ($F0),Y           
  $3A09: 99 D5 CE  STA $CED5,Y           
  $3A0C: 88        DEY                   
  $3A0D: D0 F8     BNE L_3A07            
  $3A0F: AE 60 8E  LDX $8E60             
  $3A12: E0 02     CPX #$02              
  $3A14: D0 14     BNE L_3A2A            
  $3A16: A2 00     LDX #$00              
  $3A18: A0 05     LDY #$05              
  $3A1A: 20 A7 3F  JSR L_3FA7            
  $3A1D: 8E D5 CE  STX $CED5             
  $3A20: A0 10     LDY #$10              
L_3A22:
  $3A22: B1 F0     LDA ($F0),Y           
  $3A24: 99 D5 CE  STA $CED5,Y           
  $3A27: 88        DEY                   
  $3A28: D0 F8     BNE L_3A22            
L_3A2A:
  $3A2A: AE 39 8E  LDX $8E39             
  $3A2D: AC 6D 8E  LDY $8E6D             
  $3A30: 20 05 40  JSR L_4005            
  $3A33: 8E 2C CF  STX $CF2C             
  $3A36: 8D 2D CF  STA $CF2D             
  $3A39: B1 F0     LDA ($F0),Y           
  $3A3B: 8D 2E CF  STA $CF2E             
  $3A3E: C8        INY                   
  $3A3F: B1 F0     LDA ($F0),Y           
  $3A41: 8D 2F CF  STA $CF2F             
  $3A44: C8        INY                   
  $3A45: B1 F0     LDA ($F0),Y           
  $3A47: 8D 30 CF  STA $CF30             
  $3A4A: C8        INY                   
  $3A4B: B1 F0     LDA ($F0),Y           
  $3A4D: 8D 31 CF  STA $CF31             
  $3A50: C8        INY                   
  $3A51: B1 F0     LDA ($F0),Y           
  $3A53: 8D BA CF  STA $CFBA             
  $3A56: C8        INY                   
  $3A57: B1 F0     LDA ($F0),Y           
  $3A59: 8D D4 CE  STA $CED4             
  $3A5C: A2 00     LDX #$00              
  $3A5E: AC 39 8E  LDY $8E39             
  $3A61: 20 3B 40  JSR L_403B            
  $3A64: A0 00     LDY #$00              
L_3A66:
  $3A66: B1 F0     LDA ($F0),Y           
  $3A68: 99 BE CF  STA $CFBE,Y           
  $3A6B: C8        INY                   
  $3A6C: C0 08     CPY #$08              
  $3A6E: 90 F6     BCC L_3A66            
  $3A70: A9 00     LDA #$00              
  $3A72: 8D 61 CE  STA $CE61             
  $3A75: A9 01     LDA #$01              
  $3A77: 8D 66 CE  STA $CE66             
  $3A7A: A2 FF     LDX #$FF              
  $3A7C: 8E 6C CF  STX $CF6C             
  $3A7F: A2 00     LDX #$00              
  $3A81: 8E 78 3D  STX D_3D78            
  $3A84: 8E 01 CE  STX $CE01             
L_3A87:
  $3A87: BD 5C 8E  LDA $8E5C,X           
  $3A8A: A8        TAY                   
  $3A8B: A2 00     LDX #$00              
  $3A8D: C9 10     CMP #$10              
  $3A8F: D0 08     BNE L_3A99            
  $3A91: AD 85 CF  LDA $CF85             
  $3A94: 09 80     ORA #$80              
  $3A96: 8D 85 CF  STA $CF85             
L_3A99:
  $3A99: 20 0B 42  JSR L_420B            
  $3A9C: AE 78 3D  LDX D_3D78            
  $3A9F: BD 6D 3D  LDA D_3D6D,X          
  $3AA2: 85 F2     STA $F2               
  $3AA4: BD 71 3D  LDA D_3D71,X          
  $3AA7: 85 F3     STA $F3               
  $3AA9: A0 00     LDY #$00              
L_3AAB:
  $3AAB: B1 F0     LDA ($F0),Y           
  $3AAD: 91 F2     STA ($F2),Y           
  $3AAF: C8        INY                   
  $3AB0: C0 0B     CPY #$0B              
  $3AB2: 90 F7     BCC L_3AAB            
  $3AB4: 8A        TXA                   
  $3AB5: 11 F0     ORA ($F0),Y           
  $3AB7: 9D 02 CE  STA $CE02,X           
  $3ABA: C8        INY                   
  $3ABB: B1 F0     LDA ($F0),Y           
  $3ABD: 9D 62 CE  STA $CE62,X           
  $3AC0: C8        INY                   
  $3AC1: B1 F0     LDA ($F0),Y           
  $3AC3: 9D 67 CE  STA $CE67,X           
  $3AC6: C8        INY                   
  $3AC7: B1 F0     LDA ($F0),Y           
  $3AC9: 9D 39 CE  STA $CE39,X           
  $3ACC: C8        INY                   
  $3ACD: B1 F0     LDA ($F0),Y           
  $3ACF: 9D 43 CE  STA $CE43,X           
  $3AD2: C8        INY                   
  $3AD3: B1 F0     LDA ($F0),Y           
  $3AD5: 9D 4D CE  STA $CE4D,X           
  $3AD8: C8        INY                   
  $3AD9: B1 F0     LDA ($F0),Y           
  $3ADB: 9D 57 CE  STA $CE57,X           
  $3ADE: C8        INY                   
  $3ADF: B1 F0     LDA ($F0),Y           
  $3AE1: 9D 6D CF  STA $CF6D,X           
  $3AE4: C8        INY                   
  $3AE5: B1 F0     LDA ($F0),Y           
  $3AE7: 9D 5C CF  STA $CF5C,X           
  $3AEA: C8        INY                   
  $3AEB: B1 F0     LDA ($F0),Y           
  $3AED: 9D 60 CF  STA $CF60,X           
  $3AF0: C8        INY                   
  $3AF1: B1 F0     LDA ($F0),Y           
  $3AF3: 9D 64 CF  STA $CF64,X           
  $3AF6: C8        INY                   
  $3AF7: B1 F0     LDA ($F0),Y           
  $3AF9: 9D 68 CF  STA $CF68,X           
  $3AFC: C8        INY                   
  $3AFD: B1 F0     LDA ($F0),Y           
  $3AFF: 9D 94 CF  STA $CF94,X           
  $3B02: C8        INY                   
  $3B03: B1 F0     LDA ($F0),Y           
  $3B05: 9D 98 CF  STA $CF98,X           
  $3B08: E8        INX                   
  $3B09: 8E 78 3D  STX D_3D78            
  $3B0C: E0 04     CPX #$04              
  $3B0E: B0 03     BCS L_3B13            
  $3B10: 4C 87 3A  JMP L_3A87            
L_3B13:
  $3B13: A2 00     LDX #$00              
  $3B15: AC 39 8E  LDY $8E39             
  $3B18: 20 5E 43  JSR L_435E            
  $3B1B: 8E 6B CE  STX $CE6B             
  $3B1E: A0 1E     LDY #$1E              
L_3B20:
  $3B20: B1 F0     LDA ($F0),Y           
  $3B22: 99 6B CE  STA $CE6B,Y           
  $3B25: 88        DEY                   
  $3B26: D0 F8     BNE L_3B20            
  $3B28: 8C 78 3D  STY D_3D78            
L_3B2B:
  $3B2B: A2 00     LDX #$00              
  $3B2D: B9 6A 8E  LDA $8E6A,Y           
  $3B30: A8        TAY                   
  $3B31: 20 6B 43  JSR L_436B            
  $3B34: 8A        TXA                   
  $3B35: AC 78 3D  LDY D_3D78            
  $3B38: 99 8A CE  STA $CE8A,Y           
  $3B3B: C8        INY                   
  $3B3C: 8C 78 3D  STY D_3D78            
  $3B3F: C0 03     CPY #$03              
  $3B41: 90 E8     BCC L_3B2B            
  $3B43: A0 00     LDY #$00              
  $3B45: 8C 78 3D  STY D_3D78            
L_3B48:
  $3B48: AE 39 8E  LDX $8E39             
  $3B4B: 20 78 43  JSR L_4378            
  $3B4E: AC 78 3D  LDY D_3D78            
  $3B51: 8A        TXA                   
  $3B52: 99 8D CE  STA $CE8D,Y           
  $3B55: 29 07     AND #$07              
  $3B57: F0 15     BEQ L_3B6E            
  $3B59: A2 00     LDX #$00              
  $3B5B: A8        TAY                   
  $3B5C: 88        DEY                   
  $3B5D: B9 66 8E  LDA $8E66,Y           
  $3B60: A8        TAY                   
  $3B61: 20 85 43  JSR L_4385            
  $3B64: 8A        TXA                   
  $3B65: AC 78 3D  LDY D_3D78            
  $3B68: 19 8D CE  ORA $CE8D,Y           
  $3B6B: 99 8D CE  STA $CE8D,Y           
L_3B6E:
  $3B6E: C8        INY                   
  $3B6F: 8C 78 3D  STY D_3D78            
  $3B72: C0 1B     CPY #$1B              
  $3B74: 90 D2     BCC L_3B48            
  $3B76: A2 00     LDX #$00              
  $3B78: AC 62 8E  LDY $8E62             
  $3B7B: 20 ED 43  JSR L_43ED            
  $3B7E: 8E B9 CE  STX $CEB9             
  $3B81: 8D C9 CE  STA $CEC9             
  $3B84: B1 F0     LDA ($F0),Y           
  $3B86: 8D 06 CE  STA $CE06             
  $3B89: C8        INY                   
  $3B8A: B1 F0     LDA ($F0),Y           
  $3B8C: 8D 07 CE  STA $CE07             
  $3B8F: C8        INY                   
  $3B90: B1 F0     LDA ($F0),Y           
  $3B92: 8D 08 CE  STA $CE08             
  $3B95: C8        INY                   
  $3B96: B1 F0     LDA ($F0),Y           
  $3B98: 8D AB CE  STA $CEAB             
  $3B9B: A2 00     LDX #$00              
  $3B9D: AC 6C 8E  LDY $8E6C             
  $3BA0: 20 ED 43  JSR L_43ED            
  $3BA3: 8E BA CE  STX $CEBA             
  $3BA6: 8D CA CE  STA $CECA             
  $3BA9: A2 00     LDX #$00              
  $3BAB: AC 64 8E  LDY $8E64             
  $3BAE: 20 28 44  JSR L_4428            
  $3BB1: 8E 41 CE  STX $CE41             
  $3BB4: 8D 4B CE  STA $CE4B             
  $3BB7: B1 F0     LDA ($F0),Y           
  $3BB9: 8D 55 CE  STA $CE55             
  $3BBC: C8        INY                   
  $3BBD: B1 F0     LDA ($F0),Y           
  $3BBF: 8D 5F CE  STA $CE5F             
  $3BC2: A2 00     LDX #$00              
  $3BC4: 8E CB CE  STX $CECB             
  $3BC7: 8E D2 CE  STX $CED2             
  $3BCA: AC 65 8E  LDY $8E65             
  $3BCD: 20 28 44  JSR L_4428            
  $3BD0: 8E 42 CE  STX $CE42             
  $3BD3: 8D 4C CE  STA $CE4C             
  $3BD6: B1 F0     LDA ($F0),Y           
  $3BD8: 8D 56 CE  STA $CE56             
  $3BDB: C8        INY                   
  $3BDC: B1 F0     LDA ($F0),Y           
  $3BDE: 8D 60 CE  STA $CE60             
  $3BE1: C8        INY                   
  $3BE2: B1 F0     LDA ($F0),Y           
  $3BE4: 8D D0 CE  STA $CED0             
  $3BE7: 8D D1 CE  STA $CED1             
  $3BEA: A9 06     LDA #$06              
  $3BEC: 8D B3 CE  STA $CEB3             
  $3BEF: A2 00     LDX #$00              
  $3BF1: 8E C3 CE  STX $CEC3             
  $3BF4: 8E C8 CE  STX $CEC8             
  $3BF7: 8E B8 CE  STX $CEB8             
  $3BFA: 8E 78 3D  STX D_3D78            
L_3BFD:
  $3BFD: BD 66 8E  LDA $8E66,X           
  $3C00: A8        TAY                   
  $3C01: A2 00     LDX #$00              
  $3C03: 20 AD 44  JSR L_44AD            
  $3C06: A0 00     LDY #$00              
  $3C08: AE 78 3D  LDX D_3D78            
  $3C0B: B1 F0     LDA ($F0),Y           
  $3C0D: 9D B4 CE  STA $CEB4,X           
  $3C10: C8        INY                   
  $3C11: B1 F0     LDA ($F0),Y           
  $3C13: 9D C4 CE  STA $CEC4,X           
  $3C16: C8        INY                   
  $3C17: B1 F0     LDA ($F0),Y           
  $3C19: 9D 3D CE  STA $CE3D,X           
  $3C1C: C8        INY                   
  $3C1D: B1 F0     LDA ($F0),Y           
  $3C1F: 9D 47 CE  STA $CE47,X           
  $3C22: C8        INY                   
  $3C23: B1 F0     LDA ($F0),Y           
  $3C25: 9D 51 CE  STA $CE51,X           
  $3C28: C8        INY                   
  $3C29: B1 F0     LDA ($F0),Y           
  $3C2B: 9D 5B CE  STA $CE5B,X           
  $3C2E: C8        INY                   
  $3C2F: B1 F0     LDA ($F0),Y           
  $3C31: 9D CC CE  STA $CECC,X           
  $3C34: E8        INX                   
  $3C35: 8E 78 3D  STX D_3D78            
  $3C38: E0 04     CPX #$04              
  $3C3A: 90 C1     BCC L_3BFD            
  $3C3C: A0 00     LDY #$00              
  $3C3E: 8C 78 3D  STY D_3D78            
L_3C41:
  $3C41: AC 78 3D  LDY D_3D78            
  $3C44: A9 23     LDA #$23               ; '#'
  $3C46: 99 52 81  STA $8152,Y           
  $3C49: A9 00     LDA #$00              
  $3C4B: 99 56 81  STA $8156,Y           
  $3C4E: 99 AE 81  STA $81AE,Y           
  $3C51: 99 9E 82  STA $829E,Y           
  $3C54: 99 A4 82  STA $82A4,Y           
  $3C57: C0 02     CPY #$02              
  $3C59: D0 10     BNE L_3C6B            
  $3C5B: AD 6C 8E  LDA $8E6C             
  $3C5E: CD 62 8E  CMP $8E62             
  $3C61: F0 08     BEQ L_3C6B            
  $3C63: A9 01     LDA #$01              
  $3C65: 99 9A 82  STA $829A,Y           
  $3C68: C8        INY                   
  $3C69: D0 05     BNE L_3C70            
L_3C6B:
  $3C6B: A9 00     LDA #$00              
  $3C6D: 99 9A 82  STA $829A,Y           
L_3C70:
  $3C70: AE 6E 8E  LDX $8E6E             
  $3C73: 20 73 5A  JSR L_5A73            
  $3C76: A0 00     LDY #$00              
  $3C78: AE 78 3D  LDX D_3D78            
  $3C7B: B1 F0     LDA ($F0),Y           
  $3C7D: 0A        ASL A                 
  $3C7E: 0A        ASL A                 
  $3C7F: 0A        ASL A                 
  $3C80: 9D 82 81  STA $8182,X           
  $3C83: C8        INY                   
  $3C84: B1 F0     LDA ($F0),Y           
  $3C86: 0A        ASL A                 
  $3C87: 0A        ASL A                 
  $3C88: 0A        ASL A                 
  $3C89: 9D DA 81  STA $81DA,X           
  $3C8C: C8        INY                   
  $3C8D: B1 F0     LDA ($F0),Y           
  $3C8F: 9D 3A 81  STA $813A,X           
  $3C92: C8        INY                   
  $3C93: B1 F0     LDA ($F0),Y           
  $3C95: 1E 3A 81  ASL $813A,X           
  $3C98: 2A        ROL A                 
  $3C99: 1E 3A 81  ASL $813A,X           
  $3C9C: 2A        ROL A                 
  $3C9D: 9D 3E 81  STA $813E,X           
  $3CA0: C8        INY                   
  $3CA1: B1 F0     LDA ($F0),Y           
  $3CA3: 9D 6E 82  STA $826E,X           
  $3CA6: C8        INY                   
  $3CA7: B1 F0     LDA ($F0),Y           
  $3CA9: 9D E8 82  STA $82E8,X           
  $3CAC: C8        INY                   
  $3CAD: B1 F0     LDA ($F0),Y           
  $3CAF: 0A        ASL A                 
  $3CB0: 0A        ASL A                 
  $3CB1: 0A        ASL A                 
  $3CB2: 9D A1 82  STA $82A1,X           
  $3CB5: C8        INY                   
  $3CB6: B1 F0     LDA ($F0),Y           
  $3CB8: 0A        ASL A                 
  $3CB9: 0A        ASL A                 
  $3CBA: 0A        ASL A                 
  $3CBB: 9D A7 82  STA $82A7,X           
  $3CBE: C8        INY                   
  $3CBF: B1 F0     LDA ($F0),Y           
  $3CC1: 9D AA 82  STA $82AA,X           
  $3CC4: C8        INY                   
  $3CC5: B1 F0     LDA ($F0),Y           
  $3CC7: 9D AD 82  STA $82AD,X           
  $3CCA: E0 02     CPX #$02              
  $3CCC: F0 06     BEQ L_3CD4            
  $3CCE: EE 78 3D  INC D_3D78            
  $3CD1: 4C 41 3C  JMP L_3C41            
L_3CD4:
  $3CD4: A9 00     LDA #$00              
  $3CD6: 8D 82 CF  STA $CF82             
  $3CD9: A9 96     LDA #$96              
  $3CDB: 8D 83 CF  STA $CF83             
  $3CDE: A9 00     LDA #$00              
  $3CE0: 8D BB CE  STA $CEBB             
  $3CE3: A9 21     LDA #$21               ; '!'
  $3CE5: 8D BC CE  STA $CEBC             
  $3CE8: A9 2A     LDA #$2A               ; '*'
  $3CEA: 8D BD CE  STA $CEBD             
  $3CED: A9 33     LDA #$33               ; '3'
  $3CEF: 8D BE CE  STA $CEBE             
  $3CF2: A9 3C     LDA #$3C               ; '<'
  $3CF4: 8D BF CE  STA $CEBF             
  $3CF7: A9 45     LDA #$45               ; 'E'
  $3CF9: 8D C0 CE  STA $CEC0             
  $3CFC: A9 4E     LDA #$4E               ; 'N'
  $3CFE: 8D C1 CE  STA $CEC1             
  $3D01: A9 00     LDA #$00              
  $3D03: 8D C2 CE  STA $CEC2             
  $3D06: A9 93     LDA #$93              
  $3D08: 8D 7C CF  STA $CF7C             
  $3D0B: A9 04     LDA #$04              
  $3D0D: 8D 5B CF  STA $CF5B             
  $3D10: A9 0C     LDA #$0C              
  $3D12: 8D B8 CF  STA $CFB8             
  $3D15: A9 0A     LDA #$0A              
  $3D17: 8D 7A CF  STA $CF7A             
  $3D1A: A2 00     LDX #$00              
  $3D1C: 8E 8C CF  STX $CF8C             
  $3D1F: 8E 33 CF  STX $CF33             
  $3D22: 8E 34 CF  STX $CF34             
  $3D25: 8E 35 CF  STX $CF35             
  $3D28: 8E 36 CF  STX $CF36             
  $3D2B: 8E 37 CF  STX $CF37             
  $3D2E: 8E 38 CF  STX $CF38             
  $3D31: 8E 39 CF  STX $CF39             
  $3D34: 8E 53 CF  STX $CF53             
  $3D37: 8E 54 CF  STX $CF54             
  $3D3A: 8E 8A CF  STX $CF8A             
  $3D3D: 8E 8B CF  STX $CF8B             
  $3D40: 8E 35 CE  STX $CE35             
  $3D43: E8        INX                   
  $3D44: 8E 36 CE  STX $CE36             
  $3D47: E8        INX                   
  $3D48: 8E 37 CE  STX $CE37             
  $3D4B: E8        INX                   
  $3D4C: 8E 38 CE  STX $CE38             
  $3D4F: A2 00     LDX #$00              
  $3D51: 20 81 5A  JSR IN_LOAD_FILE_BY_IDX
  $3D54: A2 02     LDX #$02              
  $3D56: 20 81 5A  JSR IN_LOAD_FILE_BY_IDX
  $3D59: A0 00     LDY #$00              
L_3D5B:
  $3D5B: B9 00 CE  LDA $CE00,Y           
  $3D5E: 99 00 F0  STA $F000,Y           
  $3D61: B9 00 CF  LDA $CF00,Y           
  $3D64: 99 00 F1  STA $F100,Y           
  $3D67: C8        INY                   
  $3D68: D0 F1     BNE L_3D5B            
  $3D6A: 4C 00 09  JMP ST_MAIN           
D_3D6D:
  $3D6D:  .byte $09, $14, $1F, $2A                     ; |...*|
D_3D71:
  $3D71:  .byte $CE, $CE, $CE, $CE                     ; |....|
D_3D75:
  $3D75:  .byte $05, $03, $02                          ; |...|
D_3D78:
  $3D78:  .byte $00, $00, $01, $01, $01, $00, $00, $00 ; |........|
  $3D80:  .byte $00, $00, $00, $03, $02, $01, $01, $00 ; |........|
  $3D88:  .byte $00, $00, $00, $00, $04, $03, $02, $01 ; |........|
  $3D90:  .byte $01, $00, $00, $00, $00, $00, $02, $01 ; |........|
  $3D98:  .byte $03, $0A, $0D, $0A, $05, $19, $01, $10 ; |........|
  $3DA0:  .byte $02, $01, $02, $07, $0A, $07, $07, $16 ; |........|
  $3DA8:  .byte $01, $10, $03, $01, $02, $06, $08, $06 ; |........|
  $3DB0:  .byte $0A, $14, $01, $0E, $03, $02, $02, $04 ; |........|
  $3DB8:  .byte $06, $05, $0B, $13, $01, $0E, $03, $02 ; |........|
  $3DC0:  .byte $02, $03, $05, $04, $0C, $12, $01, $0E ; |........|
L_3DC8:
  $3DC8: A9 79     LDA #$79               ; 'y'
  $3DCA: 85 F0     STA $F0               
  $3DCC: A9 3D     LDA #$3D               ; '='
  $3DCE: 85 F1     STA $F1               
  $3DD0: A9 09     LDA #$09              
  $3DD2: 4C F2 95  JMP BR_DRAW_WEAPON_ICON
L_3DD5:
  $3DD5: A9 95     LDA #$95              
  $3DD7: 85 F0     STA $F0               
  $3DD9: A9 3D     LDA #$3D               ; '='
  $3DDB: 85 F1     STA $F1               
  $3DDD: A9 0A     LDA #$0A              
  $3DDF: 4C F2 95  JMP BR_DRAW_WEAPON_ICON
  $3DE2:  .byte $00, $01, $80, $50, $00, $00, $90, $60 ; |...P...`|
  $3DEA:  .byte $00, $00, $94, $B4, $00, $00, $AC, $F0 ; |........|
  $3DF2:  .byte $00, $00, $FF, $FF, $FF, $FF, $FF, $FF ; |........|
  $3DFA:  .byte $00, $00, $00, $FF, $FF, $FF, $FF, $FF ; |........|
  $3E02:  .byte $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF ; |........|
  $3E0A:  .byte $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF ; |........|
  $3E12:  .byte $8C, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $3E1A:  .byte $A8, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $3E22:  .byte $5C, $00, $00, $00, $00, $00, $00, $00 ; |\.......|
  $3E2A:  .byte $94, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $3E32:  .byte $01, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $3E3A:  .byte $01, $80, $50, $00, $00, $90, $60, $00 ; |..P...`.|
  $3E42:  .byte $00, $94, $B4, $00, $00, $AC, $F0, $00 ; |........|
  $3E4A:  .byte $00, $FF, $FF, $FF, $FF, $FF, $FF, $00 ; |........|
  $3E52:  .byte $00, $00, $FF, $FF, $FF, $FF, $FF, $FF ; |........|
  $3E5A:  .byte $FF, $FF, $FF, $FF, $FF, $FF, $FF, $FF ; |........|
  $3E62:  .byte $FF, $FF, $FF, $FF, $FF, $FF, $FF, $8C ; |........|
  $3E6A:  .byte $00, $00, $00, $00, $00, $00, $00, $A8 ; |........|
  $3E72:  .byte $00, $00, $00, $00, $00, $00, $00, $5C ; |.......\|
  $3E7A:  .byte $00, $00, $00, $00, $00, $00, $00, $94 ; |........|
  $3E82:  .byte $00, $00, $00, $00, $00, $00, $00, $01 ; |........|
  $3E8A:  .byte $00, $00, $00, $00, $00, $00, $00, $03 ; |........|
  $3E92:  .byte $28, $28, $98, $28, $47, $69, $B5, $D8 ; |((.(Gi..|
  $3E9A:  .byte $28, $28, $28, $28, $96, $62, $53, $43 ; |((((.bSC|
  $3EA2:  .byte $FF, $FF, $FF, $06, $FF, $FF, $FF, $00 ; |........|
  $3EAA:  .byte $00, $00, $FF, $FF, $FF, $FF, $05, $05 ; |........|
  $3EB2:  .byte $05, $04, $04, $03, $03, $03, $02, $02 ; |........|
  $3EBA:  .byte $01, $01, $01, $FF, $FF, $FF, $68, $90 ; |......h.|
  $3EC2:  .byte $AC, $98, $90, $2C, $2C, $00, $9C, $AC ; |...,,...|
  $3ECA:  .byte $BC, $C8, $C4, $7A, $5C, $00, $BD, $AC ; |...z\...|
  $3ED2:  .byte $9C, $4C, $48, $2C, $2C, $00, $DD, $CC ; |.LH,,...|
  $3EDA:  .byte $AC, $8B, $7C, $9E, $5C, $00, $03, $02 ; |..|.\...|
  $3EE2:  .byte $03, $03, $03, $04, $03, $00, $01, $FC ; |........|
  $3EEA:  .byte $5C, $FC, $00, $5C, $8C, $3C, $00, $3C ; |\..\.<.<|
  $3EF2:  .byte $7C, $FC, $00, $AC, $AC, $34, $00, $FF ; ||....4..|
  $3EFA:  .byte $FF, $FF, $00, $00, $FF, $01, $01, $FF ; |........|
  $3F02:  .byte $01, $FF, $02, $02, $FF, $02, $FF, $02 ; |........|
  $3F0A:  .byte $FF, $02, $02, $02, $FF, $02, $02, $02 ; |........|
  $3F12:  .byte $02, $02, $02, $01, $02, $6C, $64, $74 ; |.....ldt|
  $3F1A:  .byte $00, $00, $00, $00, $00, $F4, $D4, $FC ; |........|
  $3F22:  .byte $00, $00, $00, $00, $00, $FC, $2C, $6C ; |......,l|
  $3F2A:  .byte $00, $00, $00, $00, $00, $64, $AC, $FC ; |.....d..|
  $3F32:  .byte $00, $00, $00, $00, $00, $01, $01, $01 ; |........|
  $3F3A:  .byte $00, $00, $00, $00, $00, $01, $1C, $24 ; |.......$|
  $3F42:  .byte $48, $00, $50, $60, $84, $00, $24, $24 ; |H.P`..$$|
  $3F4A:  .byte $B4, $00, $EC, $4C, $F0, $00, $FF, $FF ; |...L....|
  $3F52:  .byte $FF, $FF, $FF, $FF, $FF, $00, $FF, $00 ; |........|
  $3F5A:  .byte $FF, $FF, $FF, $FF, $FF, $FF, $01, $01 ; |........|
  $3F62:  .byte $FF, $FF, $FF, $02, $03, $04, $FF, $05 ; |........|
  $3F6A:  .byte $FF, $06, $FF, $FF, $5C, $2C, $A4, $64 ; |....\,.d|
  $3F72:  .byte $74, $74, $8C, $00, $CC, $E4, $BC, $E4 ; |tt......|
  $3F7A:  .byte $9C, $CC, $E4, $00, $94, $64, $4C, $44 ; |.....dLD|
  $3F82:  .byte $24, $1C, $4C, $00, $DC, $DC, $7C, $64 ; |$.L...|d|
  $3F8A:  .byte $5C, $44, $B4, $00, $01, $01, $01, $01 ; |\D......|
  $3F92:  .byte $01, $01, $01, $00, $00, $08, $00, $00 ; |........|
  $3F9A:  .byte $00, $08, $00, $00, $00, $08, $00, $00 ; |........|
  $3FA2:  .byte $00, $08, $00, $00, $00                ; |.....|
L_3FA7:
  $3FA7: A9 E2     LDA #$E2              
  $3FA9: 85 F0     STA $F0               
  $3FAB: A9 3D     LDA #$3D               ; '='
  $3FAD: 85 F1     STA $F1               
  $3FAF: A9 57     LDA #$57               ; 'W'
  $3FB1: 4C F2 95  JMP BR_DRAW_WEAPON_ICON
  $3FB4:  .byte $10, $01, $50, $60, $E0, $0E, $02, $00 ; |..P`....|
  $3FBC:  .byte $68, $0F, $0C, $0C, $BC, $0B, $03, $02 ; |h.......|
  $3FC4:  .byte $68, $01, $50, $60, $E0, $0E, $02, $00 ; |h.P`....|
  $3FCC:  .byte $68, $0F, $0C, $0C, $BC, $0B, $03, $02 ; |h.......|
  $3FD4:  .byte $68, $01, $50, $60, $E0, $0E, $02, $00 ; |h.P`....|
  $3FDC:  .byte $68, $0F, $0C, $0C, $BC, $0B, $03, $02 ; |h.......|
  $3FE4:  .byte $68, $01, $F0, $60, $E0, $0E, $02, $00 ; |h..`....|
  $3FEC:  .byte $6F, $0F, $0C, $0C, $BC, $0B, $03, $02 ; |o.......|
  $3FF4:  .byte $6F, $01, $50, $60, $E0, $0E, $02, $00 ; |o.P`....|
  $3FFC:  .byte $65, $0F, $0C, $0C, $BC, $0B, $03, $02 ; |e.......|
  $4004:  .byte $65                                    ; |e|
L_4005:
  $4005: A9 B4     LDA #$B4              
  $4007: 85 F0     STA $F0               
  $4009: A9 3F     LDA #$3F               ; '?'
  $400B: 85 F1     STA $F1               
  $400D: A9 08     LDA #$08              
  $400F: 4C F2 95  JMP BR_DRAW_WEAPON_ICON
  $4012:  .byte $08, $23, $25, $11, $57, $5E, $07, $28 ; |.#%.W^.(|
  $401A:  .byte $90, $23, $25, $11, $57, $5E, $07, $28 ; |.#%.W^.(|
  $4022:  .byte $90, $22, $27, $10, $4D, $54, $07, $2F ; |."'.MT./|
  $402A:  .byte $8D, $24, $26, $11, $5B, $62, $07, $28 ; |.$&.[b.(|
  $4032:  .byte $94, $22, $26, $12, $49, $50, $07, $24 ; |."&.IP.$|
  $403A:  .byte $7E                                    ; |~|
L_403B:
  $403B: A9 12     LDA #$12              
  $403D: 85 F0     STA $F0               
  $403F: A9 40     LDA #$40               ; '@'
  $4041: 85 F1     STA $F1               
  $4043: A9 08     LDA #$08              
  $4045: 4C F2 95  JMP BR_DRAW_WEAPON_ICON
  $4048:  .byte $00, $0A                               ; |..|
  $404A:  .text "SIDEWINDER"
  $4054:  .byte $90, $51, $04, $41, $17, $11, $20, $00 ; |.Q.A.. .|
  $405C:  .byte $10, $00, $00, $10, $3D, $03, $0A      ; |....=..|
  $4063:  .text "AMRAAM    "
  $406D:  .byte $8C, $1C, $07, $46, $14, $1A, $40, $00 ; |...F..@.|
  $4075:  .byte $10, $00, $00, $10, $55, $05, $0A      ; |....U..|
  $407C:  .text "HARM      Dj"
  $4088:  .byte $04, $2A, $10, $1B, $40, $A2, $50, $00 ; |.*..@.P.|
  $4090:  .byte $00, $10, $50, $03, $0A                ; |..P..|
  $4095:  .text "PENGUIN   H}"
  $40A1:  .byte $06, $0F, $10, $6F, $20, $02, $18, $00 ; |...o ...|
  $40A9:  .byte $80, $07, $DE, $04, $0A                ; |.....|
  $40AE:  .text "HARPOON   D"
  $40B9:  .byte $80, $0B, $10, $10, $B8, $40, $02, $18 ; |.....@..|
  $40C1:  .byte $00, $80, $07, $A0, $08, $0A           ; |......|
  $40C7:  .text "MAVERICK  H}"
  $40D3:  .byte $06, $19, $10, $42, $20, $3A, $18, $00 ; |...B :..|
  $40DB:  .byte $80, $07, $DE, $04, $0A                ; |.....|
  $40E0:  .text "PAVEWAY   H"
  $40EB:  .byte $C2, $01, $0F, $10, $1E, $02, $F0, $24 ; |.......$|
  $40F3:  .byte $00, $E0, $00, $52, $01, $0A           ; |...R..|
  $40F9:  .text "ROCKEYE   ("
  $4104:  .byte $FF, $FF, $FF, $FF, $FF, $00, $CA, $24 ; |.......$|
  $410C:  .byte $00, $84, $00, $FF, $FF, $0A           ; |......|
  $4112:  .text "DURANDAL  ("
  $411D:  .byte $FF, $FF, $FF, $FF, $FF, $00, $04, $24 ; |.......$|
  $4125:  .byte $00, $84, $00, $FF, $FF, $0A           ; |......|
  $412B:  .text "SLICK     ,"
  $4136:  .byte $FF, $FF, $FF, $FF, $FF, $00, $EA, $9C ; |........|
  $413E:  .byte $00, $00, $02, $FF, $FF, $0A           ; |......|
  $4144:  .text "SNAKEYE   ,"
  $414F:  .byte $FF, $FF, $FF, $FF, $FF, $00, $C0, $24 ; |.......$|
  $4157:  .byte $00, $84, $00, $FF, $FF, $0A           ; |......|
  $415D:  .text "ROCKEYE IIH"
  $4168:  .byte $C2, $01, $0F, $10, $1E, $02, $E8, $24 ; |.......$|
  $4170:  .byte $00, $E0, $00, $52, $01, $0A           ; |...R..|
  $4176:  .text "FIREYE    ("
  $4181:  .byte $FF, $FF, $FF, $FF, $FF, $00, $FA, $9C ; |........|
  $4189:  .byte $00, $00, $02, $FF, $FF, $0A           ; |......|
  $418F:  .text "FAE       ("
  $419A:  .byte $FF, $FF, $FF, $FF, $FF, $00, $31, $24 ; |......1$|
  $41A2:  .byte $00, $84, $00, $FF, $FF, $0A           ; |......|
  $41A8:  .text "IN CLUSTER("
  $41B3:  .byte $FF, $FF, $FF, $FF, $FF, $00, $E8, $24 ; |.......$|
  $41BB:  .byte $00, $84, $00, $FF, $FF, $0A           ; |......|
  $41C1:  .text "MINELETS  $"
  $41CC:  .byte $FF, $FF, $FF, $FF, $FF, $00, $4C, $24 ; |......L$|
  $41D4:  .byte $00, $84, $00, $FF, $FF, $0A           ; |......|
  $41DA:  .text "135MM CAMS$"
  $41E5:  .byte $FF, $FF, $FF, $FF, $FF, $04, $00, $00 ; |........|
  $41ED:  .byte $05, $00, $06, $FF, $FF, $0A           ; |......|
  $41F3:  .text "EXTRA FUEL$"
  $41FE:  .byte $FF, $FF, $FF, $FF, $FF, $08, $00, $00 ; |........|
  $4206:  .byte $00, $A0, $0F, $FF, $FF                ; |.....|
L_420B:
  $420B: A9 48     LDA #$48               ; 'H'
  $420D: 85 F0     STA $F0               
  $420F: A9 40     LDA #$40               ; '@'
  $4211: 85 F1     STA $F1               
  $4213: A9 19     LDA #$19              
  $4215: 4C F2 95  JMP BR_DRAW_WEAPON_ICON
  $4218:  .byte $00, $10, $00, $01, $02, $0B, $0C, $0D ; |........|
  $4220:  .byte $12, $15, $16, $1A, $1F, $20, $28, $29 ; |..... ()|
  $4228:  .byte $2A, $2B, $00, $00, $00, $00, $00, $00 ; |*+......|
  $4230:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $4238:  .byte $10, $00, $01, $02, $0B, $0C, $0D, $12 ; |........|
  $4240:  .byte $15, $16, $1A, $1F, $20, $28, $29, $2A ; |.... ()*|
  $4248:  .byte $2B, $00, $00, $00, $00, $00, $00, $00 ; |+.......|
  $4250:  .byte $00, $00, $00, $00, $00, $00, $00, $1E ; |........|
  $4258:  .byte $00, $01, $02, $05, $06, $07, $08, $09 ; |........|
  $4260:  .byte $0B, $0C, $0D, $0F, $10, $11, $12, $13 ; |........|
  $4268:  .byte $14, $19, $1C, $1D, $1F, $20, $21, $22 ; |..... !"|
  $4270:  .byte $23, $24, $25, $27, $2A, $2B, $1E, $00 ; |#$%'*+..|
  $4278:  .byte $01, $02, $04, $07, $08, $09, $0D, $0E ; |........|
  $4280:  .byte $0F, $10, $12, $15, $16, $17, $18, $19 ; |........|
  $4288:  .byte $1A, $1C, $1E, $20, $21, $22, $23, $24 ; |... !"#$|
  $4290:  .byte $25, $26, $29, $2A, $2B, $1C, $00, $01 ; |%&)*+...|
  $4298:  .byte $02, $04, $05, $07, $08, $09, $0A, $0C ; |........|
  $42A0:  .byte $0D, $10, $11, $12, $14, $15, $16, $19 ; |........|
  $42A8:  .byte $1D, $1E, $1F, $21, $22, $25, $26, $27 ; |...!"%&'|
  $42B0:  .byte $28, $29, $00, $00, $1B, $90, $80, $01 ; |()......|
  $42B8:  .byte $00, $90, $80, $00, $90, $80, $90, $80 ; |........|
  $42C0:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $42C8:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $42D0:  .byte $90, $80, $01, $02, $90, $80, $03, $90 ; |........|
  $42D8:  .byte $80, $90, $80, $04, $04, $00, $00, $00 ; |........|
  $42E0:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $42E8:  .byte $00, $00, $00, $90, $02, $80, $90, $03 ; |........|
  $42F0:  .byte $80, $90, $03, $80, $90, $01, $02, $80 ; |........|
  $42F8:  .byte $98, $01, $90, $03, $80, $90, $80, $98 ; |........|
  $4300:  .byte $01, $80, $90, $03, $04, $04, $01, $90 ; |........|
  $4308:  .byte $80, $01, $90, $80, $90, $80, $01, $90 ; |........|
  $4310:  .byte $80, $90, $80, $90, $80, $82, $82, $90 ; |........|
  $4318:  .byte $80, $04, $03, $04, $04, $01, $82, $82 ; |........|
  $4320:  .byte $82, $90, $80, $84, $83, $90, $80, $84 ; |........|
  $4328:  .byte $02, $90, $80, $80, $83, $80, $01, $02 ; |........|
  $4330:  .byte $84, $80, $80, $83, $02, $90, $80, $90 ; |........|
  $4338:  .byte $80, $01, $00, $00, $00, $00, $9F, $9F ; |........|
  $4340:  .byte $27, $97, $9F, $97, $96, $96, $1E, $1E ; |'.......|
  $4348:  .byte $1E, $96, $9E, $96, $00, $00, $90, $90 ; |........|
  $4350:  .byte $20, $20, $98, $20, $90, $90, $18, $18 ; |  . ....|
  $4358:  .byte $90, $10, $20, $10, $10, $18           ; |.. ...|
L_435E:
  $435E: A9 18     LDA #$18              
  $4360: 85 F0     STA $F0               
  $4362: A9 42     LDA #$42               ; 'B'
  $4364: 85 F1     STA $F1               
  $4366: A9 1F     LDA #$1F              
  $4368: 4C F2 95  JMP BR_DRAW_WEAPON_ICON
L_436B:
  $436B: A9 3C     LDA #$3C               ; '<'
  $436D: 85 F0     STA $F0               
  $436F: A9 43     LDA #$43               ; 'C'
  $4371: 85 F1     STA $F1               
  $4373: A9 01     LDA #$01              
  $4375: 4C F2 95  JMP BR_DRAW_WEAPON_ICON
L_4378:
  $4378: A9 B4     LDA #$B4              
  $437A: 85 F0     STA $F0               
  $437C: A9 42     LDA #$42               ; 'B'
  $437E: 85 F1     STA $F1               
  $4380: A9 01     LDA #$01              
  $4382: 4C F2 95  JMP BR_DRAW_WEAPON_ICON
L_4385:
  $4385: A9 4C     LDA #$4C               ; 'L'
  $4387: 85 F0     STA $F0               
  $4389: A9 43     LDA #$43               ; 'C'
  $438B: 85 F1     STA $F1               
  $438D: A9 01     LDA #$01              
  $438F: 4C F2 95  JMP BR_DRAW_WEAPON_ICON
  $4392:  .byte $00, $00, $00, $00, $00, $00, $00, $08 ; |........|
  $439A:  .byte $08, $00, $00, $00, $00, $08, $08, $00 ; |........|
  $43A2:  .byte $00, $00, $00, $0B, $0B, $00, $00, $00 ; |........|
  $43AA:  .byte $00, $01, $00, $00, $00, $00, $00, $08 ; |........|
  $43B2:  .byte $08, $00, $00, $00, $00, $01, $00, $00 ; |........|
  $43BA:  .byte $00, $00, $00, $02, $02, $1D, $21, $27 ; |......!'|
  $43C2:  .byte $01, $03, $03, $1D, $21, $29, $01, $04 ; |....!)..|
  $43CA:  .byte $03, $1D, $1E, $26, $01, $06, $04, $1D ; |...&....|
  $43D2:  .byte $20, $28, $01, $05, $03, $1D, $1F, $27 ; | (.....'|
  $43DA:  .byte $01, $02, $02, $1D, $1E, $22, $01, $03 ; |....."..|
  $43E2:  .byte $03, $1D, $20, $27, $01, $02, $02, $1D ; |.. '....|
  $43EA:  .byte $1E, $24, $01                          ; |.$.|
L_43ED:
  $43ED: A9 92     LDA #$92              
  $43EF: 85 F0     STA $F0               
  $43F1: A9 43     LDA #$43               ; 'C'
  $43F3: 85 F1     STA $F1               
  $43F5: A9 06     LDA #$06              
  $43F7: 4C F2 95  JMP BR_DRAW_WEAPON_ICON
  $43FA:  .byte $00, $00, $00, $00, $00, $00, $2A, $0D ; |......*.|
  $4402:  .byte $17, $21, $10, $30, $0E, $13, $21, $10 ; |.!.0..!.|
  $440A:  .byte $34, $0E, $16, $21, $10, $46, $0A, $24 ; |4..!.F.$|
  $4412:  .byte $41, $10, $3C, $0B, $1C, $41, $10, $41 ; |A.<..A.A|
  $441A:  .byte $0C, $50, $41, $10, $41, $0D, $3D, $41 ; |.PA.A.=A|
  $4422:  .byte $10, $46, $0D, $3A, $41, $10           ; |.F.:A.|
L_4428:
  $4428: A9 FA     LDA #$FA              
  $442A: 85 F0     STA $F0               
  $442C: A9 43     LDA #$43               ; 'C'
  $442E: 85 F1     STA $F1               
  $4430: A9 05     LDA #$05              
  $4432: 4C F2 95  JMP BR_DRAW_WEAPON_ICON
  $4435:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $443D:  .byte $06, $04, $41, $08, $7E, $41, $0E, $0B ; |..A.~A..|
  $4445:  .byte $06, $3C, $09, $CD, $41, $10, $0B, $04 ; |.<..A...|
  $444D:  .byte $37, $0B, $94, $41, $10, $09, $05, $41 ; |7..A...A|
  $4455:  .byte $0B, $9D, $41, $0D, $04, $02, $28, $0C ; |..A...(.|
  $445D:  .byte $66, $41, $06, $06, $03, $32, $0C, $7A ; |fA...2.z|
  $4465:  .byte $41, $0B, $02, $01, $1E, $0D, $44, $21 ; |A.....D!|
  $446D:  .byte $05, $04, $02, $23, $0D, $75, $21, $05 ; |...#.u!.|
  $4475:  .byte $06, $04, $23, $0C, $EA, $41, $0D, $04 ; |..#..A..|
  $447D:  .byte $02, $2D, $0D, $5B, $41, $06, $02, $01 ; |.-.[A...|
  $4485:  .byte $1E, $0C, $44, $21, $03, $06, $01, $1E ; |..D!....|
  $448D:  .byte $0C, $44, $21, $03, $0B, $05, $37, $0B ; |.D!...7.|
  $4495:  .byte $94, $41, $10, $04, $03, $32, $0C, $7A ; |.A...2.z|
  $449D:  .byte $41, $0B, $06, $01, $28, $0C, $66, $41 ; |A...(.fA|
  $44A5:  .byte $06, $04, $01, $1E, $0D, $44, $21, $05 ; |.....D!.|
L_44AD:
  $44AD: A9 35     LDA #$35               ; '5'
  $44AF: 85 F0     STA $F0               
  $44B1: A9 44     LDA #$44               ; 'D'
  $44B3: 85 F1     STA $F1               
  $44B5: A9 07     LDA #$07              
  $44B7: 4C F2 95  JMP BR_DRAW_WEAPON_ICON
  $44BA:  .byte $28, $10, $0E, $08, $07, $B0, $01, $10 ; |(.......|
  $44C2:  .byte $0E, $08, $07, $0C, $10, $D0, $07, $B0 ; |........|
  $44CA:  .byte $01, $0C, $10, $D0, $07, $03, $03, $F8 ; |........|
  $44D2:  .byte $07, $B0, $01, $03, $03, $F8, $07, $10 ; |........|
  $44DA:  .byte $0E, $DC, $05, $A0, $05, $10, $0E, $DC ; |........|
  $44E2:  .byte $05, $15, $0F, $FC, $08, $B0, $01, $15 ; |........|
  $44EA:  .byte $0F, $FC, $08, $15, $0F, $B0, $04, $B0 ; |........|
  $44F2:  .byte $01, $15, $0F, $B0, $04, $15, $0F, $D0 ; |........|
  $44FA:  .byte $07, $B0, $01, $15, $0F, $D0, $07, $15 ; |........|
  $4502:  .byte $0F, $20, $00, $B0, $01, $15, $0F, $34 ; |. .....4|
  $450A:  .byte $08, $19, $19, $30, $00, $B0, $01, $19 ; |...0....|
  $4512:  .byte $19, $30, $00, $19, $19, $20, $00, $B0 ; |.0... ..|
  $451A:  .byte $01, $19, $19, $20, $00, $19, $19, $10 ; |... ....|
  $4522:  .byte $00, $B0, $01, $19, $19, $10, $00, $07 ; |........|
  $452A:  .byte $07, $DC, $05, $A0, $05, $07, $07, $DC ; |........|
  $4532:  .byte $05, $08, $11, $20, $00, $B0, $01, $08 ; |... ....|
  $453A:  .byte $11, $20, $00, $09, $11, $B0, $04, $B0 ; |. ......|
  $4542:  .byte $01, $09, $11, $B0, $04, $0A, $13, $FC ; |........|
  $454A:  .byte $08, $B0, $01, $0A, $13, $FC, $08, $07 ; |........|
  $4552:  .byte $07, $DC, $05, $A0, $05, $07, $07, $DC ; |........|
  $455A:  .byte $05, $0C, $10, $D0, $07, $B0, $01, $0C ; |........|
  $4562:  .byte $10, $D0, $07, $0E, $10, $08, $07, $B0 ; |........|
  $456A:  .byte $01, $0E, $10, $08, $07, $03, $03, $F8 ; |........|
  $4572:  .byte $07, $B0, $01, $03, $03, $F8, $07, $0E ; |........|
  $457A:  .byte $10, $DC, $05, $A0, $05, $0E, $10, $DC ; |........|
  $4582:  .byte $05, $14, $0C, $2C, $01, $B0, $01, $19 ; |...,....|
  $458A:  .byte $16, $2C, $01, $14, $0D, $C8, $00, $B0 ; |.,......|
  $4592:  .byte $01, $19, $16, $C8, $00, $03, $03, $F8 ; |........|
  $459A:  .byte $07, $B0, $01, $03, $03, $F8, $07, $14 ; |........|
  $45A2:  .byte $0C, $A0, $00, $A0, $03, $19, $16, $A0 ; |........|
  $45AA:  .byte $00, $07, $11, $00, $02, $B0, $01, $15 ; |........|
  $45B2:  .byte $0F, $00, $02, $07, $11, $20, $03, $B0 ; |..... ..|
  $45BA:  .byte $01, $15, $0F, $20, $03, $03, $03, $F8 ; |... ....|
  $45C2:  .byte $07, $B0, $01, $03, $03, $F8, $07, $08 ; |........|
  $45CA:  .byte $11, $00, $02, $A8, $03, $15, $0F, $00 ; |........|
  $45D2:  .byte $02, $0D, $10, $00, $08, $B0, $01, $0D ; |........|
  $45DA:  .byte $10, $00, $08, $13, $0F, $34, $08, $B0 ; |.....4..|
  $45E2:  .byte $01, $13, $0F, $34, $08, $13, $0F, $00 ; |...4....|
  $45EA:  .byte $08, $B0, $01, $13, $0F, $00, $08, $03 ; |........|
  $45F2:  .byte $03, $F8, $07, $B0, $01, $03, $03, $F8 ; |........|
  $45FA:  .byte $07, $0B, $10, $FC, $08, $B0, $01, $0B ; |........|
  $4602:  .byte $10, $FC, $08, $09, $12, $F8, $07, $B0 ; |........|
  $460A:  .byte $01, $09, $12, $F8, $07, $08, $11, $F8 ; |........|
  $4612:  .byte $07, $B0, $01, $08, $11, $F8, $07, $03 ; |........|
  $461A:  .byte $03, $F8, $07, $B0, $01, $03, $03, $F8 ; |........|
  $4622:  .byte $07, $0A, $11, $FC, $08, $B0, $01, $0A ; |........|
  $462A:  .byte $11, $FC, $08, $09, $12, $F8, $07, $B0 ; |........|
  $4632:  .byte $01, $09, $12, $F8, $07, $08, $11, $20 ; |....... |
  $463A:  .byte $00, $B0, $01, $08, $11, $20, $00, $03 ; |..... ..|
  $4642:  .byte $03, $F8, $07, $B0, $01, $03, $03, $F8 ; |........|
  $464A:  .byte $07, $0A, $11, $FC, $08, $B0, $01, $0A ; |........|
  $4652:  .byte $11, $FC, $08, $09, $12, $F8, $07, $B0 ; |........|
  $465A:  .byte $01, $09, $12, $F8, $07, $08, $11, $20 ; |....... |
  $4662:  .byte $00, $B0, $01, $08, $11, $20, $00, $03 ; |..... ..|
  $466A:  .byte $03, $F8, $07, $B0, $01, $03, $03, $F8 ; |........|
  $4672:  .byte $07, $14, $0C, $20, $00, $B0, $01, $14 ; |... ....|
  $467A:  .byte $0C, $20, $00, $12, $0E, $F8, $07, $B0 ; |. ......|
  $4682:  .byte $01, $12, $0E, $F8, $07, $15, $0F, $F8 ; |........|
  $468A:  .byte $07, $B0, $01, $15, $0F, $F8, $07, $03 ; |........|
  $4692:  .byte $03, $F8, $07, $B0, $01, $03, $03, $F8 ; |........|
  $469A:  .byte $07, $15, $0F, $FC, $08, $B0, $01, $15 ; |........|
  $46A2:  .byte $0F, $FC, $08, $13, $11, $F8, $07, $B0 ; |........|
  $46AA:  .byte $01, $13, $11, $F8, $07, $15, $0F, $40 ; |.......@|
  $46B2:  .byte $06, $B0, $01, $15, $0F, $40, $06, $03 ; |.....@..|
  $46BA:  .byte $03, $F8, $07, $B0, $01, $03, $03, $F8 ; |........|
  $46C2:  .byte $07, $08, $10, $34, $08, $B0, $01, $08 ; |...4....|
  $46CA:  .byte $10, $34, $08, $0A, $12, $F8, $07, $B0 ; |.4......|
  $46D2:  .byte $01, $0A, $12, $F8, $07, $07, $13, $98 ; |........|
  $46DA:  .byte $08, $B0, $01, $07, $13, $98, $08, $03 ; |........|
  $46E2:  .byte $03, $F8, $07, $B0, $01, $03, $03, $F8 ; |........|
  $46EA:  .byte $07, $14, $0C, $FC, $08, $B0, $01, $14 ; |........|
  $46F2:  .byte $0C, $FC, $08, $12, $0F, $FC, $08, $B0 ; |........|
  $46FA:  .byte $01, $12, $0F, $FC, $08, $15, $0F, $F8 ; |........|
  $4702:  .byte $07, $B0, $01, $15, $0F, $F8, $07, $03 ; |........|
  $470A:  .byte $03, $F8, $07, $B0, $01, $03, $03, $F8 ; |........|
  $4712:  .byte $07, $15, $11, $FC, $08, $B0, $01, $15 ; |........|
  $471A:  .byte $11, $FC, $08, $14, $0F, $F8, $07, $B0 ; |........|
  $4722:  .byte $01, $14, $0F, $F8, $07, $15, $0F, $20 ; |....... |
  $472A:  .byte $00, $B0, $01, $15, $0F, $20, $00, $03 ; |..... ..|
  $4732:  .byte $03, $F8, $07, $B0, $01, $03, $03, $F8 ; |........|
  $473A:  .byte $07, $0C, $0E, $FC, $08, $B0, $01, $0A ; |........|
  $4742:  .byte $0B, $DC, $05, $0A, $0B, $DC, $05, $B0 ; |........|
  $474A:  .byte $01, $0A, $0B, $DC, $05, $0A, $08, $F8 ; |........|
  $4752:  .byte $07, $B0, $01, $0A, $08, $FC, $08, $03 ; |........|
  $475A:  .byte $03, $F8, $07, $B0, $01, $03, $03, $F8 ; |........|
  $4762:  .byte $07, $15, $0F, $64, $00, $B0, $01, $11 ; |...d....|
  $476A:  .byte $0D, $FC, $08, $0E, $0F, $F8, $07, $B0 ; |........|
  $4772:  .byte $01, $0E, $0F, $F8, $07, $08, $11, $40 ; |.......@|
  $477A:  .byte $06, $B0, $01, $10, $0E, $40, $06, $03 ; |.....@..|
  $4782:  .byte $03, $F8, $07, $B0, $01, $03, $03, $F8 ; |........|
  $478A:  .byte $07, $15, $0F, $FC, $08, $B0, $01, $15 ; |........|
  $4792:  .byte $0F, $FC, $08, $11, $0E, $F8, $07, $B0 ; |........|
  $479A:  .byte $01, $11, $0E, $F8, $07, $0F, $0F, $FC ; |........|
  $47A2:  .byte $08, $B0, $01, $0F, $0F, $FC, $08, $03 ; |........|
  $47AA:  .byte $03, $F8, $07, $B0, $01, $03, $03, $F8 ; |........|
  $47B2:  .byte $07, $0B, $10, $FC, $08, $B0, $01, $0B ; |........|
  $47BA:  .byte $10, $FC, $08, $09, $12, $40, $06, $B0 ; |.....@..|
  $47C2:  .byte $01, $09, $12, $40, $06, $08, $11, $20 ; |...@... |
  $47CA:  .byte $00, $B0, $01, $08, $11, $20, $00, $03 ; |..... ..|
  $47D2:  .byte $03, $F8, $07, $B0, $01, $03, $03, $F8 ; |........|
  $47DA:  .byte $07, $0A, $11, $F8, $07, $B0, $01, $0A ; |........|
  $47E2:  .byte $11, $98, $08, $09, $12, $F8, $07, $B0 ; |........|
  $47EA:  .byte $01, $09, $12, $FC, $08, $08, $11, $64 ; |.......d|
  $47F2:  .byte $00, $B0, $01, $0B, $14, $FC, $08, $03 ; |........|
  $47FA:  .byte $03, $F8, $07, $B0, $01, $03, $03, $F8 ; |........|
  $4802:  .byte $07, $14, $0C, $20, $00, $B0, $01, $14 ; |... ....|
  $480A:  .byte $0C, $20, $00, $12, $0E, $F8, $07, $B0 ; |. ......|
  $4812:  .byte $01, $12, $0E, $F8, $07, $09, $11, $40 ; |.......@|
  $481A:  .byte $06, $B0, $01, $15, $10, $40, $06, $03 ; |.....@..|
  $4822:  .byte $03, $F8, $07, $B0, $01, $03, $03, $F8 ; |........|
  $482A:  .byte $07, $15, $0F, $20, $00, $B0, $01, $15 ; |... ....|
  $4832:  .byte $0F, $20, $00, $14, $11, $F8, $07, $B0 ; |. ......|
  $483A:  .byte $01, $14, $11, $F8, $07, $15, $0F, $30 ; |.......0|
  $4842:  .byte $00, $B0, $01, $15, $0F, $30, $00, $03 ; |.....0..|
  $484A:  .byte $03, $F8, $07, $B0, $01, $03, $03, $F8 ; |........|
  $4852:  .byte $07, $08, $11, $20, $00, $B0, $01, $08 ; |... ....|
  $485A:  .byte $11, $20, $00, $0B, $11, $60, $09, $B0 ; |. ...`..|
  $4862:  .byte $01, $0B, $11, $60, $09, $0D, $10, $98 ; |...`....|
  $486A:  .byte $08, $B0, $01, $08, $11, $98, $08, $03 ; |........|
  $4872:  .byte $03, $F8, $07, $B0, $01, $03, $03, $F8 ; |........|
  $487A:  .byte $07, $14, $0C, $20, $00, $B0, $01, $14 ; |... ....|
  $4882:  .byte $0C, $20, $00, $12, $0F, $D0, $07, $B0 ; |. ......|
  $488A:  .byte $01, $12, $10, $D0, $07, $16, $0F, $20 ; |....... |
  $4892:  .byte $00, $B0, $01, $11, $0F, $FC, $08, $03 ; |........|
  $489A:  .byte $03, $F8, $07, $B0, $01, $03, $03, $F8 ; |........|
  $48A2:  .byte $07, $15, $0F, $20, $00, $B0, $01, $15 ; |... ....|
  $48AA:  .byte $0F, $20, $00, $14, $0F, $40, $06, $B0 ; |. ...@..|
  $48B2:  .byte $01, $14, $11, $40, $06, $16, $12, $FC ; |...@....|
  $48BA:  .byte $08, $B0, $01, $16, $12, $FC, $08, $03 ; |........|
  $48C2:  .byte $03, $F8, $07, $B0, $01, $03, $03, $F8 ; |........|
  $48CA:  .byte $07, $0B, $0D, $E8, $08, $B0, $01, $0B ; |........|
  $48D2:  .byte $0D, $E8, $08, $0B, $0D, $FC, $08, $B0 ; |........|
  $48DA:  .byte $01, $0B, $0D, $FC, $08, $0B, $10, $FC ; |........|
  $48E2:  .byte $08, $B0, $01, $0B, $10, $FC, $08, $03 ; |........|
  $48EA:  .byte $03, $F8, $07, $B0, $01, $03, $03, $F8 ; |........|
  $48F2:  .byte $07, $10, $0F, $54, $06, $B0, $01, $10 ; |...T....|
  $48FA:  .byte $0D, $54, $06, $0E, $0F, $4A, $06, $B0 ; |.T...J..|
  $4902:  .byte $01, $0E, $0F, $4A, $06, $08, $11, $5E ; |...J...^|
  $490A:  .byte $06, $B0, $01, $10, $11, $5E, $06, $03 ; |.....^..|
  $4912:  .byte $03, $F8, $07, $B0, $01, $03, $03, $F8 ; |........|
  $491A:  .byte $07, $10, $0F, $90, $01, $B0, $01, $10 ; |........|
  $4922:  .byte $0F, $90, $01, $12, $0F, $40, $06, $B0 ; |.....@..|
  $492A:  .byte $01, $12, $0F, $40, $06, $16, $0F, $FC ; |...@....|
  $4932:  .byte $08, $B0, $01, $0F, $0F, $FC, $08, $03 ; |........|
  $493A:  .byte $03, $F8, $07, $B0, $01, $03, $03, $F8 ; |........|
  $4942:  .byte $07, $13, $0C, $58, $02, $B0, $01, $13 ; |...X....|
  $494A:  .byte $0C, $58, $02, $12, $0E, $FC, $08, $B0 ; |.X......|
  $4952:  .byte $01, $12, $0E, $FC, $08, $16, $11, $F8 ; |........|
  $495A:  .byte $07, $B0, $01, $11, $0F, $F8, $07, $03 ; |........|
  $4962:  .byte $03, $F8, $07, $B0, $01, $03, $03, $F8 ; |........|
  $496A:  .byte $07, $14, $0C, $20, $00, $B0, $01, $14 ; |... ....|
  $4972:  .byte $0C, $B0, $04, $13, $0E, $FC, $08, $B0 ; |........|
  $497A:  .byte $01, $13, $0E, $FC, $08, $0D, $0F, $F8 ; |........|
  $4982:  .byte $07, $B0, $01, $15, $0F, $F8, $07, $03 ; |........|
  $498A:  .byte $03, $F8, $07, $B0, $01, $03, $03, $F8 ; |........|
  $4992:  .byte $07, $08, $12, $40, $06, $B0, $01, $08 ; |...@....|
  $499A:  .byte $12, $40, $06, $0A, $13, $FC, $08, $B0 ; |.@......|
  $49A2:  .byte $01, $0A, $13, $FC, $08, $0D, $10, $20 ; |....... |
  $49AA:  .byte $00, $B0, $01, $08, $11, $98, $08, $03 ; |........|
  $49B2:  .byte $03, $F8, $07, $B0, $01, $03, $03, $F8 ; |........|
  $49BA:  .byte $07, $15, $0F, $40, $06, $B0, $01, $13 ; |...@....|
  $49C2:  .byte $0A, $40, $06, $13, $0E, $FC, $08, $B0 ; |.@......|
  $49CA:  .byte $01, $13, $0E, $FC, $08, $14, $0C, $20 ; |....... |
  $49D2:  .byte $00, $B0, $01, $14, $0C, $20, $00, $03 ; |..... ..|
  $49DA:  .byte $03, $F8, $07, $B0, $01, $03, $03, $F8 ; |........|
  $49E2:  .byte $07, $15, $0F, $40, $06, $B0, $01, $15 ; |...@....|
  $49EA:  .byte $08, $40, $06, $13, $0E, $FC, $08, $B0 ; |.@......|
  $49F2:  .byte $01, $13, $0E, $FC, $08, $14, $0C, $20 ; |....... |
  $49FA:  .byte $00, $B0, $01, $14, $0C, $20, $00, $03 ; |..... ..|
  $4A02:  .byte $03, $F8, $07, $B0, $01, $03, $03, $F8 ; |........|
  $4A0A:  .byte $07, $15, $0F, $40, $06, $B0, $01, $16 ; |...@....|
  $4A12:  .byte $0A, $40, $06, $13, $0E, $FC, $08, $B0 ; |.@......|
  $4A1A:  .byte $01, $13, $0E, $FC, $08, $14, $0C, $20 ; |....... |
  $4A22:  .byte $00, $B0, $01, $14, $0C, $20, $00, $03 ; |..... ..|
  $4A2A:  .byte $03, $F8, $07, $B0, $01, $03, $03, $F8 ; |........|
  $4A32:  .byte $07, $15, $0F, $40, $06, $B0, $01, $17 ; |...@....|
  $4A3A:  .byte $09, $40, $06, $13, $0E, $FC, $08, $B0 ; |.@......|
  $4A42:  .byte $01, $13, $0E, $FC, $08, $14, $0C, $20 ; |....... |
  $4A4A:  .byte $00, $B0, $01, $14, $0C, $20, $00, $03 ; |..... ..|
  $4A52:  .byte $03, $F8, $07, $B0, $01, $03, $03, $F8 ; |........|
  $4A5A:  .byte $07, $13, $0C, $90, $01, $B0, $01, $13 ; |........|
  $4A62:  .byte $0C, $90, $01, $12, $0E, $FC, $08, $B0 ; |........|
  $4A6A:  .byte $01, $12, $0E, $FC, $08, $16, $11, $F8 ; |........|
  $4A72:  .byte $07, $B0, $01, $11, $0F, $F8, $07, $03 ; |........|
  $4A7A:  .byte $03, $F8, $07, $B0, $01, $03, $03, $F8 ; |........|
  $4A82:  .byte $07, $13, $0C, $90, $01, $B0, $01, $13 ; |........|
  $4A8A:  .byte $0C, $90, $01, $12, $0E, $FC, $08, $B0 ; |........|
  $4A92:  .byte $01, $12, $0E, $FC, $08, $16, $11, $F8 ; |........|
  $4A9A:  .byte $07, $B0, $01, $11, $0F, $F8, $07, $03 ; |........|
  $4AA2:  .byte $03, $F8, $07, $B0, $01, $03, $03, $F8 ; |........|
  $4AAA:  .byte $07, $14, $0C, $20, $00, $B0, $01, $14 ; |... ....|
  $4AB2:  .byte $0C, $90, $01, $13, $0E, $FC, $08, $B0 ; |........|
  $4ABA:  .byte $01, $13, $0E, $FC, $08, $0D, $0F, $F8 ; |........|
  $4AC2:  .byte $07, $B0, $01, $15, $0F, $F8, $07, $03 ; |........|
  $4ACA:  .byte $03, $F8, $07, $B0, $01, $03, $03, $F8 ; |........|
  $4AD2:  .byte $07, $08, $12, $90, $01, $B0, $01, $08 ; |........|
  $4ADA:  .byte $12, $90, $01, $09, $12, $FC, $08, $B0 ; |........|
  $4AE2:  .byte $01, $09, $12, $FC, $08, $0D, $10, $20 ; |....... |
  $4AEA:  .byte $00, $B0, $01, $08, $11, $98, $08, $03 ; |........|
  $4AF2:  .byte $03, $F8, $07, $B0, $01, $03, $03, $F8 ; |........|
  $4AFA:  .byte $07, $15, $0F, $40, $06, $B0, $01, $13 ; |...@....|
  $4B02:  .byte $0A, $40, $06, $13, $0E, $FC, $08, $B0 ; |.@......|
  $4B0A:  .byte $01, $13, $0E, $FC, $08, $14, $0C, $20 ; |....... |
  $4B12:  .byte $00, $B0, $01, $14, $0C, $20, $00, $03 ; |..... ..|
  $4B1A:  .byte $03, $F8, $07, $B0, $01, $03, $03, $F8 ; |........|
  $4B22:  .byte $07, $15, $0F, $40, $06, $B0, $01, $15 ; |...@....|
  $4B2A:  .byte $08, $40, $06, $13, $0E, $FC, $08, $B0 ; |.@......|
  $4B32:  .byte $01, $13, $0E, $FC, $08, $14, $0C, $20 ; |....... |
  $4B3A:  .byte $00, $B0, $01, $14, $0C, $20, $00, $03 ; |..... ..|
  $4B42:  .byte $03, $F8, $07, $B0, $01, $03, $03, $F8 ; |........|
  $4B4A:  .byte $07, $15, $0F, $40, $06, $B0, $01, $17 ; |...@....|
  $4B52:  .byte $0A, $40, $06, $13, $0E, $FC, $08, $B0 ; |.@......|
  $4B5A:  .byte $01, $13, $0E, $FC, $08, $14, $0C, $20 ; |....... |
  $4B62:  .byte $00, $B0, $01, $14, $0C, $20, $00, $03 ; |..... ..|
  $4B6A:  .byte $03, $F8, $07, $B0, $01, $03, $03, $F8 ; |........|
  $4B72:  .byte $07, $15, $0F, $40, $06, $B0, $01, $17 ; |...@....|
  $4B7A:  .byte $09, $40, $06, $13, $0E, $FC, $08, $B0 ; |.@......|
  $4B82:  .byte $01, $13, $0E, $FC, $08, $14, $0C, $20 ; |....... |
  $4B8A:  .byte $00, $B0, $01, $14, $0C, $20, $00, $03 ; |..... ..|
  $4B92:  .byte $03, $F8, $07, $B0, $01, $03, $03, $F8 ; |........|
  $4B9A:  .byte $07, $14, $0D, $FC, $08, $B0, $01, $11 ; |........|
  $4BA2:  .byte $0D, $FC, $08, $14, $0D, $4C, $04, $B0 ; |.....L..|
  $4BAA:  .byte $01, $11, $0D, $4C, $04, $03, $03, $F8 ; |...L....|
  $4BB2:  .byte $07, $B0, $01, $03, $03, $F8, $07, $11 ; |........|
  $4BBA:  .byte $0D, $00, $04, $B0, $01, $11, $0D, $00 ; |........|
  $4BC2:  .byte $04, $0F, $13, $84, $00, $B0, $01, $0E ; |........|
  $4BCA:  .byte $09, $84, $00, $0E, $0D, $64, $00, $B0 ; |.....d..|
  $4BD2:  .byte $01, $0E, $0D, $64, $00, $03, $03, $F8 ; |...d....|
  $4BDA:  .byte $07, $B0, $01, $03, $03, $F8, $07, $0F ; |........|
  $4BE2:  .byte $13, $40, $00, $B0, $01, $0E, $09, $40 ; |.@.....@|
  $4BEA:  .byte $00, $0A, $14, $4C, $04, $B0, $01, $16 ; |...L....|
  $4BF2:  .byte $0E, $4C, $04, $0A, $14, $1A, $04, $B0 ; |.L......|
  $4BFA:  .byte $01, $16, $0E, $1A, $04, $03, $03, $F8 ; |........|
  $4C02:  .byte $07, $B0, $01, $03, $03, $F8, $07, $0A ; |........|
  $4C0A:  .byte $14, $00, $04, $B0, $01, $16, $0E, $00 ; |........|
  $4C12:  .byte $04, $11, $09, $FC, $08, $B0, $01, $0D ; |........|
  $4C1A:  .byte $10, $FC, $08, $0F, $0F, $00, $06, $B0 ; |........|
  $4C22:  .byte $01, $0F, $0F, $00, $06, $0F, $0F, $08 ; |........|
  $4C2A:  .byte $07, $B0, $01, $0F, $0F, $08, $07, $03 ; |........|
  $4C32:  .byte $03, $DC, $05, $A8, $03, $03, $03, $DC ; |........|
  $4C3A:  .byte $05, $11, $08, $FC, $08, $B0, $01, $0F ; |........|
  $4C42:  .byte $12, $FC, $08, $0D, $10, $F8, $07, $B0 ; |........|
  $4C4A:  .byte $01, $0D, $10, $F8, $07, $0F, $13, $90 ; |........|
  $4C52:  .byte $01, $B0, $01, $0F, $13, $90, $01, $03 ; |........|
  $4C5A:  .byte $03, $DC, $05, $A8, $03, $03, $03, $DC ; |........|
  $4C62:  .byte $05, $19, $19, $FC, $08, $B0, $01, $0E ; |........|
  $4C6A:  .byte $0E, $FC, $08, $0A, $14, $F8, $07, $B0 ; |........|
  $4C72:  .byte $01, $12, $16, $F8, $07, $13, $17, $F4 ; |........|
  $4C7A:  .byte $01, $B0, $01, $13, $17, $F4, $01, $03 ; |........|
  $4C82:  .byte $03, $DC, $05, $A8, $03, $03, $03, $DC ; |........|
  $4C8A:  .byte $05, $0E, $0E, $FC, $08, $B0, $01, $16 ; |........|
  $4C92:  .byte $0E, $FC, $08, $12, $0C, $F8, $07, $B0 ; |........|
  $4C9A:  .byte $01, $12, $0C, $F8, $07, $16, $0E, $08 ; |........|
  $4CA2:  .byte $07, $B0, $01, $16, $0E, $08, $07, $03 ; |........|
  $4CAA:  .byte $03, $DC, $05, $A8, $03, $03, $03, $DC ; |........|
  $4CB2:  .byte $05, $0A, $15, $FC, $08, $B0, $01, $0A ; |........|
  $4CBA:  .byte $15, $FC, $08, $0B, $12, $F8, $07, $B0 ; |........|
  $4CC2:  .byte $01, $0B, $12, $F8, $07, $08, $15, $F8 ; |........|
  $4CCA:  .byte $07, $B0, $01, $08, $15, $F8, $07, $03 ; |........|
  $4CD2:  .byte $03, $DC, $05, $A8, $03, $03, $03, $DC ; |........|
  $4CDA:  .byte $05, $0E, $19, $FC, $08, $B0, $01, $0B ; |........|
  $4CE2:  .byte $12, $FC, $08, $0D, $17, $F8, $07, $B0 ; |........|
  $4CEA:  .byte $01, $0D, $17, $F8, $07, $0E, $19, $F8 ; |........|
  $4CF2:  .byte $07, $B0, $01, $0E, $19, $F8, $07, $03 ; |........|
  $4CFA:  .byte $03, $DC, $05, $A8, $03, $03, $03, $DC ; |........|
  $4D02:  .byte $05, $19, $0E, $F8, $07, $B0, $01, $0F ; |........|
  $4D0A:  .byte $11, $F8, $07, $10, $12, $FC, $08, $B0 ; |........|
  $4D12:  .byte $01, $10, $12, $FC, $08, $0F, $0F, $FC ; |........|
  $4D1A:  .byte $08, $B0, $01, $0F, $0F, $FC, $08, $03 ; |........|
  $4D22:  .byte $03, $DC, $05, $A8, $03, $03, $03, $DC ; |........|
  $4D2A:  .byte $05, $0F, $08, $20, $00, $B0, $01, $16 ; |... ....|
  $4D32:  .byte $0E, $FC, $08, $16, $0D, $F8, $07, $B0 ; |........|
  $4D3A:  .byte $01, $16, $0D, $F8, $07, $16, $0D, $34 ; |.......4|
  $4D42:  .byte $08, $B0, $01, $16, $0D, $34, $08, $03 ; |.....4..|
  $4D4A:  .byte $03, $DC, $05, $A8, $03, $03, $03, $DC ; |........|
  $4D52:  .byte $05, $12, $10, $FC, $08, $B0, $01, $12 ; |........|
  $4D5A:  .byte $10, $FC, $08, $15, $12, $F8, $07, $B0 ; |........|
  $4D62:  .byte $01, $15, $12, $F8, $07, $17, $14, $34 ; |.......4|
  $4D6A:  .byte $08, $B0, $01, $17, $14, $34, $08, $03 ; |.....4..|
  $4D72:  .byte $03, $DC, $05, $A8, $03, $03, $03, $DC ; |........|
  $4D7A:  .byte $05, $0E, $0D, $FC, $08, $B0, $01, $0E ; |........|
  $4D82:  .byte $0D, $FC, $08, $0C, $0E, $60, $09, $B0 ; |.....`..|
  $4D8A:  .byte $01, $0C, $0E, $60, $09, $0C, $0F, $98 ; |...`....|
  $4D92:  .byte $08, $B0, $01, $0C, $0F, $98, $08, $03 ; |........|
  $4D9A:  .byte $03, $DC, $05, $A8, $03, $03, $03, $DC ; |........|
  $4DA2:  .byte $05, $18, $08, $40, $06, $B0, $01, $18 ; |...@....|
  $4DAA:  .byte $08, $40, $06, $15, $0C, $60, $09, $B0 ; |.@...`..|
  $4DB2:  .byte $01, $15, $0C, $60, $09, $14, $0B, $FC ; |...`....|
  $4DBA:  .byte $08, $B0, $01, $14, $0B, $FC, $08, $03 ; |........|
  $4DC2:  .byte $03, $DC, $05, $A8, $03, $03, $03, $DC ; |........|
  $4DCA:  .byte $05, $0C, $13, $FC, $08, $B0, $01, $0C ; |........|
  $4DD2:  .byte $13, $FC, $08, $0E, $10, $F8, $07, $B0 ; |........|
  $4DDA:  .byte $01, $0E, $10, $F8, $07, $0F, $13, $90 ; |........|
  $4DE2:  .byte $01, $B0, $01, $0F, $13, $90, $01, $03 ; |........|
  $4DEA:  .byte $03, $DC, $05, $A8, $03, $03, $03, $DC ; |........|
  $4DF2:  .byte $05, $15, $0B, $FC, $08, $B0, $01, $13 ; |........|
  $4DFA:  .byte $17, $FC, $08, $11, $15, $B0, $04, $B0 ; |........|
  $4E02:  .byte $01, $11, $15, $B0, $04, $13, $17, $64 ; |.......d|
  $4E0A:  .byte $00, $B0, $01, $13, $17, $64, $00, $03 ; |.....d..|
  $4E12:  .byte $03, $DC, $05, $A8, $03, $03, $03, $DC ; |........|
  $4E1A:  .byte $05, $19, $09, $FC, $08, $B0, $01, $13 ; |........|
  $4E22:  .byte $0C, $90, $01, $15, $0C, $F8, $07, $B0 ; |........|
  $4E2A:  .byte $01, $15, $0C, $F8, $07, $10, $0C, $F8 ; |........|
  $4E32:  .byte $07, $B0, $01, $10, $0C, $F8, $07, $03 ; |........|
  $4E3A:  .byte $03, $DC, $05, $A8, $03, $03, $03, $DC ; |........|
  $4E42:  .byte $05, $0A, $15, $B0, $04, $B0, $01, $0A ; |........|
  $4E4A:  .byte $15, $B0, $04, $08, $14, $FC, $08, $B0 ; |........|
  $4E52:  .byte $01, $08, $14, $FC, $08, $08, $17, $F8 ; |........|
  $4E5A:  .byte $07, $B0, $01, $08, $17, $F8, $07, $03 ; |........|
  $4E62:  .byte $03, $DC, $05, $A8, $03, $03, $03, $DC ; |........|
  $4E6A:  .byte $05, $0D, $10, $FC, $08, $B0, $01, $0D ; |........|
  $4E72:  .byte $10, $FC, $08, $0C, $0E, $F8, $07, $B0 ; |........|
  $4E7A:  .byte $01, $0C, $0E, $F8, $07, $0B, $12, $50 ; |.......P|
  $4E82:  .byte $00, $B0, $01, $0B, $12, $50, $00, $03 ; |.....P..|
  $4E8A:  .byte $03, $DC, $05, $A8, $03, $03, $03, $DC ; |........|
  $4E92:  .byte $05, $0F, $12, $FC, $08, $B0, $01, $0F ; |........|
  $4E9A:  .byte $12, $FC, $08, $0E, $0F, $F8, $07, $B0 ; |........|
  $4EA2:  .byte $01, $0E, $0F, $F8, $07, $0F, $13, $20 ; |....... |
  $4EAA:  .byte $00, $B0, $01, $0F, $13, $20, $00, $03 ; |..... ..|
  $4EB2:  .byte $03, $DC, $05, $A8, $03, $03, $03, $DC ; |........|
  $4EBA:  .byte $05, $0E, $19, $FC, $08, $B0, $01, $0B ; |........|
  $4EC2:  .byte $12, $FC, $08, $0D, $17, $F8, $07, $B0 ; |........|
  $4ECA:  .byte $01, $0D, $17, $F8, $07, $0E, $19, $20 ; |....... |
  $4ED2:  .byte $00, $B0, $01, $0E, $19, $20, $00, $03 ; |..... ..|
  $4EDA:  .byte $03, $DC, $05, $A8, $03, $03, $03, $DC ; |........|
  $4EE2:  .byte $05, $0F, $12, $90, $01, $B0, $01, $0F ; |........|
  $4EEA:  .byte $12, $90, $01, $0E, $0D, $F8, $07, $B0 ; |........|
  $4EF2:  .byte $01, $0E, $14, $F8, $07, $0C, $13, $40 ; |.......@|
  $4EFA:  .byte $06, $B0, $01, $0C, $13, $40, $06, $03 ; |.....@..|
  $4F02:  .byte $03, $DC, $05, $A8, $03, $03, $03, $DC ; |........|
  $4F0A:  .byte $05, $15, $0C, $90, $01, $B0, $01, $15 ; |........|
  $4F12:  .byte $0C, $90, $01, $12, $0C, $F8, $07, $B0 ; |........|
  $4F1A:  .byte $01, $12, $0C, $F8, $07, $16, $0E, $08 ; |........|
  $4F22:  .byte $07, $B0, $01, $16, $0E, $08, $07, $03 ; |........|
  $4F2A:  .byte $03, $DC, $05, $A8, $03, $03, $03, $DC ; |........|
  $4F32:  .byte $05, $09, $16, $FC, $08, $B0, $01, $09 ; |........|
  $4F3A:  .byte $16, $FC, $08, $08, $14, $E8, $03, $B0 ; |........|
  $4F42:  .byte $01, $08, $14, $E8, $03, $0D, $11, $FC ; |........|
  $4F4A:  .byte $08, $B0, $01, $09, $13, $F8, $07, $03 ; |........|
  $4F52:  .byte $03, $DC, $05, $A8, $03, $03, $03, $DC ; |........|
  $4F5A:  .byte $05, $0C, $10, $40, $06, $B0, $01, $0C ; |...@....|
  $4F62:  .byte $10, $40, $06, $0B, $0E, $FC, $08, $B0 ; |.@......|
  $4F6A:  .byte $01, $0B, $0E, $FC, $08, $0C, $10, $90 ; |........|
  $4F72:  .byte $01, $B0, $01, $0C, $10, $90, $01, $03 ; |........|
  $4F7A:  .byte $03, $DC, $05, $A8, $03, $03, $03, $DC ; |........|
  $4F82:  .byte $05, $17, $13, $FC, $08, $B0, $01, $17 ; |........|
  $4F8A:  .byte $13, $FC, $08, $16, $11, $F8, $07, $B0 ; |........|
  $4F92:  .byte $01, $15, $0C, $F8, $07, $16, $0C, $58 ; |.......X|
  $4F9A:  .byte $02, $B0, $01, $16, $0C, $58, $02, $03 ; |.....X..|
  $4FA2:  .byte $03, $DC, $05, $A8, $03, $03, $03, $DC ; |........|
  $4FAA:  .byte $05, $0C, $0F, $90, $01, $B0, $01, $0C ; |........|
  $4FB2:  .byte $0F, $90, $01, $0D, $0E, $F8, $07, $B0 ; |........|
  $4FBA:  .byte $01, $0D, $0E, $F8, $07, $0B, $11, $FC ; |........|
  $4FC2:  .byte $08, $B0, $01, $0B, $11, $FC, $08, $03 ; |........|
  $4FCA:  .byte $03, $DC, $05, $A8, $03, $03, $03, $DC ; |........|
  $4FD2:  .byte $05, $18, $08, $B0, $04, $B0, $01, $18 ; |........|
  $4FDA:  .byte $08, $B0, $04, $15, $0C, $F8, $07, $B0 ; |........|
  $4FE2:  .byte $01, $15, $0C, $F8, $07, $14, $0B, $F8 ; |........|
  $4FEA:  .byte $07, $B0, $01, $14, $0B, $F8, $07, $03 ; |........|
  $4FF2:  .byte $03, $DC, $05, $A8, $03, $03, $03, $DC ; |........|
  $4FFA:  .byte $05, $0C, $11, $98, $08, $B0, $01, $0C ; |........|
  $5002:  .byte $11, $98, $08, $0C, $0F, $FC, $08, $B0 ; |........|
  $500A:  .byte $01, $0C, $0F, $FC, $08, $0C, $11, $F8 ; |........|
  $5012:  .byte $07, $B0, $01, $0C, $11, $F8, $07, $03 ; |........|
  $501A:  .byte $03, $DC, $05, $A8, $03, $03, $03, $DC ; |........|
  $5022:  .byte $05, $0C, $11, $98, $08, $B0, $01, $0C ; |........|
  $502A:  .byte $11, $98, $08, $0C, $0F, $FC, $08, $B0 ; |........|
  $5032:  .byte $01, $0C, $0F, $FC, $08, $0C, $0D, $F8 ; |........|
  $503A:  .byte $07, $B0, $01, $0C, $0D, $F8, $07, $03 ; |........|
  $5042:  .byte $03, $DC, $05, $A8, $03, $03, $03, $DC ; |........|
  $504A:  .byte $05, $0D, $0D, $F8, $07, $B0, $01, $0D ; |........|
  $5052:  .byte $0D, $F8, $07, $0D, $12, $FC, $08, $B0 ; |........|
  $505A:  .byte $01, $0D, $12, $FC, $08, $0C, $11, $F8 ; |........|
  $5062:  .byte $07, $B0, $01, $0C, $11, $F8, $07, $03 ; |........|
  $506A:  .byte $03, $DC, $05, $A8, $03, $03, $03, $DC ; |........|
  $5072:  .byte $05, $0C, $11, $B0, $04, $B0, $01, $0C ; |........|
  $507A:  .byte $11, $B0, $04, $0B, $0F, $F8, $07, $B0 ; |........|
  $5082:  .byte $01, $0B, $0F, $F8, $07, $0A, $0F, $F8 ; |........|
  $508A:  .byte $07, $B0, $01, $0A, $0F, $F8, $07, $03 ; |........|
  $5092:  .byte $03, $DC, $05, $A8, $03, $03, $03, $DC ; |........|
  $509A:  .byte $05, $0A, $13, $FC, $08, $B0, $01, $0B ; |........|
  $50A2:  .byte $13, $FC, $08, $0C, $0F, $F8, $07, $B0 ; |........|
  $50AA:  .byte $01, $0C, $0F, $F8, $07, $0B, $0D, $F8 ; |........|
  $50B2:  .byte $07, $B0, $01, $0B, $0D, $F8, $07, $03 ; |........|
  $50BA:  .byte $03, $DC, $05, $A8, $03, $03, $03, $DC ; |........|
  $50C2:  .byte $05, $0F, $0F, $F8, $07, $B0, $01, $0F ; |........|
  $50CA:  .byte $0F, $F8, $07, $0D, $12, $14, $05, $B0 ; |........|
  $50D2:  .byte $01, $0D, $12, $14, $05, $0C, $0F, $D0 ; |........|
  $50DA:  .byte $07, $B0, $01, $0C, $0F, $D0, $07, $03 ; |........|
  $50E2:  .byte $03, $DC, $05, $A8, $03, $03, $03, $DC ; |........|
  $50EA:  .byte $05, $17, $13, $FC, $08, $B0, $01, $17 ; |........|
  $50F2:  .byte $16, $D0, $07, $18, $12, $08, $07, $B0 ; |........|
  $50FA:  .byte $01, $18, $16, $08, $07, $03, $03, $F8 ; |........|
  $5102:  .byte $07, $B0, $01, $03, $03, $F8, $07, $18 ; |........|
  $510A:  .byte $12, $F8, $07, $A8, $05, $16, $12, $F8 ; |........|
  $5112:  .byte $07, $06, $16, $FC, $08, $B0, $01, $19 ; |........|
  $511A:  .byte $16, $D0, $07, $06, $17, $B8, $0B, $B0 ; |........|
  $5122:  .byte $01, $19, $16, $B8, $0B, $03, $03, $F8 ; |........|
  $512A:  .byte $07, $B0, $01, $03, $03, $F8, $07, $06 ; |........|
  $5132:  .byte $17, $B8, $0B, $A0, $05, $19, $16, $B8 ; |........|
  $513A:  .byte $0B, $16, $0D, $D0, $07, $B0, $01, $06 ; |........|
  $5142:  .byte $0F, $D0, $07, $16, $0D, $96, $00, $B0 ; |........|
  $514A:  .byte $01, $06, $0F, $96, $00, $03, $03, $F8 ; |........|
  $5152:  .byte $07, $B0, $01, $03, $03, $F8, $07, $16 ; |........|
  $515A:  .byte $0D, $1C, $00, $A0, $05, $06, $0F, $80 ; |........|
  $5162:  .byte $00, $19, $06, $F8, $03, $B0, $01, $16 ; |........|
  $516A:  .byte $10, $F8, $03, $1A, $06, $2C, $01, $B0 ; |.....,..|
  $5172:  .byte $01, $16, $10, $2C, $01, $03, $03, $F8 ; |...,....|
  $517A:  .byte $07, $B0, $01, $03, $03, $F8, $07, $19 ; |........|
  $5182:  .byte $06, $A4, $00, $A0, $05, $16, $10, $A4 ; |........|
  $518A:  .byte $00, $15, $16, $C4, $09, $B0, $01, $15 ; |........|
  $5192:  .byte $16, $C4, $09, $14, $16, $08, $07, $B0 ; |........|
  $519A:  .byte $01, $14, $16, $08, $07, $15, $16, $98 ; |........|
  $51A2:  .byte $08, $B0, $01, $15, $16, $98, $08, $16 ; |........|
  $51AA:  .byte $14, $E8, $03, $A8, $05, $16, $14, $E8 ; |........|
  $51B2:  .byte $03, $14, $14, $D0, $07, $B0, $01, $14 ; |........|
  $51BA:  .byte $14, $D0, $07, $13, $0E, $08, $07, $B0 ; |........|
  $51C2:  .byte $01, $13, $0E, $08, $07, $03, $03, $F8 ; |........|
  $51CA:  .byte $07, $B0, $01, $03, $03, $F8, $07, $13 ; |........|
  $51D2:  .byte $10, $E8, $03, $A8, $05, $13, $10, $E8 ; |........|
  $51DA:  .byte $03, $13, $0E, $D0, $07, $B0, $01, $13 ; |........|
  $51E2:  .byte $0E, $D0, $07, $13, $0E, $FC, $08, $B0 ; |........|
  $51EA:  .byte $01, $13, $0E, $FC, $08, $03, $03, $F8 ; |........|
  $51F2:  .byte $07, $B0, $01, $03, $03, $F8, $07, $15 ; |........|
  $51FA:  .byte $0F, $DC, $05, $A8, $05, $15, $0F, $DC ; |........|
  $5202:  .byte $05, $13, $11, $B8, $0B, $B0, $01, $13 ; |........|
  $520A:  .byte $11, $B8, $0B, $14, $11, $08, $07, $B0 ; |........|
  $5212:  .byte $01, $14, $11, $08, $07, $03, $03, $F8 ; |........|
  $521A:  .byte $07, $B0, $01, $03, $03, $F8, $07, $14 ; |........|
  $5222:  .byte $0F, $DC, $05, $A8, $05, $14, $0F, $DC ; |........|
  $522A:  .byte $05, $13, $0D, $C4, $09, $B0, $01, $0C ; |........|
  $5232:  .byte $11, $C4, $09, $13, $0D, $08, $07, $B0 ; |........|
  $523A:  .byte $01, $0C, $11, $08, $07, $03, $03, $F8 ; |........|
  $5242:  .byte $07, $B0, $01, $03, $03, $F8, $07, $16 ; |........|
  $524A:  .byte $13, $DC, $05, $A8, $05, $16, $13, $DC ; |........|
  $5252:  .byte $05, $17, $11, $54, $0B, $B0, $01, $17 ; |...T....|
  $525A:  .byte $13, $54, $0B, $13, $12, $08, $07, $B0 ; |.T......|
  $5262:  .byte $01, $13, $12, $08, $07, $03, $03, $F8 ; |........|
  $526A:  .byte $07, $B0, $01, $03, $03, $F8, $07, $17 ; |........|
  $5272:  .byte $10, $DC, $05, $A8, $05, $17, $10, $DC ; |........|
  $527A:  .byte $05, $13, $0B, $FC, $08, $B0, $01, $13 ; |........|
  $5282:  .byte $0B, $FC, $08, $15, $0C, $FC, $08, $B0 ; |........|
  $528A:  .byte $01, $15, $0C, $FC, $08, $03, $03, $F8 ; |........|
  $5292:  .byte $07, $B0, $01, $03, $03, $F8, $07, $15 ; |........|
  $529A:  .byte $0E, $DC, $05, $A8, $05, $15, $0E, $DC ; |........|
  $52A2:  .byte $05, $13, $11, $0A, $00, $B0, $01, $13 ; |........|
  $52AA:  .byte $11, $0A, $00, $15, $11, $FC, $08, $B0 ; |........|
  $52B2:  .byte $01, $15, $11, $FC, $08, $03, $03, $F8 ; |........|
  $52BA:  .byte $07, $B0, $01, $03, $03, $F8, $07, $17 ; |........|
  $52C2:  .byte $10, $DC, $05, $A8, $05, $17, $10, $DC ; |........|
  $52CA:  .byte $05, $16, $10, $D0, $07, $B0, $01, $16 ; |........|
  $52D2:  .byte $10, $D0, $07, $16, $10, $08, $07, $B0 ; |........|
  $52DA:  .byte $01, $16, $10, $08, $07, $03, $03, $F8 ; |........|
  $52E2:  .byte $07, $B0, $01, $03, $03, $F8, $07, $18 ; |........|
  $52EA:  .byte $10, $DC, $05, $A8, $05, $18, $10, $DC ; |........|
  $52F2:  .byte $05, $16, $0D, $B0, $04, $B0, $01, $13 ; |........|
  $52FA:  .byte $0E, $B0, $04, $16, $0D, $F0, $0A, $B0 ; |........|
  $5302:  .byte $01, $16, $0D, $F0, $0A, $03, $03, $F8 ; |........|
  $530A:  .byte $07, $B0, $01, $03, $03, $F8, $07, $15 ; |........|
  $5312:  .byte $0C, $DC, $05, $A8, $05, $15, $0C, $DC ; |........|
  $531A:  .byte $05, $13, $0C, $08, $07, $B0, $01, $13 ; |........|
  $5322:  .byte $0C, $08, $07, $13, $0C, $08, $07, $B0 ; |........|
  $532A:  .byte $01, $13, $0C, $08, $07, $03, $03, $F8 ; |........|
  $5332:  .byte $07, $B0, $01, $03, $03, $F8, $07, $16 ; |........|
  $533A:  .byte $0A, $AC, $0D, $A8, $05, $16, $0A, $AC ; |........|
  $5342:  .byte $0D, $15, $16, $32, $00, $B0, $01, $15 ; |...2....|
  $534A:  .byte $16, $32, $00, $15, $16, $C4, $09, $B0 ; |.2......|
  $5352:  .byte $01, $15, $16, $C4, $09, $03, $03, $F8 ; |........|
  $535A:  .byte $07, $B0, $01, $03, $03, $F8, $07, $16 ; |........|
  $5362:  .byte $18, $AC, $0D, $A8, $05, $16, $18, $AC ; |........|
  $536A:  .byte $0D, $15, $16, $F0, $0A, $B0, $01, $15 ; |........|
  $5372:  .byte $16, $08, $07, $15, $16, $F0, $0A, $B0 ; |........|
  $537A:  .byte $01, $15, $16, $08, $07, $03, $03, $F8 ; |........|
  $5382:  .byte $07, $B0, $01, $03, $03, $F8, $07, $18 ; |........|
  $538A:  .byte $12, $AC, $0D, $A8, $05, $18, $12, $AC ; |........|
  $5392:  .byte $0D, $17, $11, $D0, $07, $B0, $01, $17 ; |........|
  $539A:  .byte $11, $D0, $07, $13, $11, $08, $07, $B0 ; |........|
  $53A2:  .byte $01, $13, $11, $08, $07, $03, $03, $F8 ; |........|
  $53AA:  .byte $07, $B0, $01, $03, $03, $F8, $07, $15 ; |........|
  $53B2:  .byte $0F, $E8, $03, $A8, $05, $15, $0F, $E8 ; |........|
  $53BA:  .byte $03, $15, $0C, $D0, $07, $B0, $01, $15 ; |........|
  $53C2:  .byte $0C, $D0, $07, $15, $0C, $FC, $08, $B0 ; |........|
  $53CA:  .byte $01, $0C, $11, $FC, $08, $03, $03, $F8 ; |........|
  $53D2:  .byte $07, $B0, $01, $03, $03, $F8, $07, $14 ; |........|
  $53DA:  .byte $10, $DC, $05, $A8, $05, $14, $10, $DC ; |........|
  $53E2:  .byte $05, $13, $11, $B8, $0B, $B0, $01, $13 ; |........|
  $53EA:  .byte $11, $B8, $0B, $14, $11, $08, $07, $B0 ; |........|
  $53F2:  .byte $01, $14, $11, $08, $07, $03, $03, $F8 ; |........|
  $53FA:  .byte $07, $B0, $01, $03, $03, $F8, $07, $17 ; |........|
  $5402:  .byte $10, $DC, $05, $A8, $05, $17, $10, $DC ; |........|
  $540A:  .byte $05, $14, $15, $08, $07, $B0, $01, $14 ; |........|
  $5412:  .byte $15, $08, $07, $14, $15, $08, $07, $B0 ; |........|
  $541A:  .byte $01, $14, $15, $08, $07, $03, $03, $F8 ; |........|
  $5422:  .byte $07, $B0, $01, $03, $03, $F8, $07, $16 ; |........|
  $542A:  .byte $13, $DC, $05, $A0, $05, $16, $13, $DC ; |........|
  $5432:  .byte $05, $17, $11, $54, $0B, $B0, $01, $17 ; |...T....|
  $543A:  .byte $13, $54, $0B, $13, $12, $08, $07, $B0 ; |.T......|
  $5442:  .byte $01, $13, $12, $08, $07, $03, $03, $F8 ; |........|
  $544A:  .byte $07, $B0, $01, $03, $03, $F8, $07, $17 ; |........|
  $5452:  .byte $10, $DC, $05, $A8, $05, $17, $10, $DC ; |........|
  $545A:  .byte $05, $13, $0E, $FC, $08, $B0, $01, $13 ; |........|
  $5462:  .byte $0E, $FC, $08, $15, $0C, $FC, $08, $B0 ; |........|
  $546A:  .byte $01, $15, $0C, $FC, $08, $03, $03, $F8 ; |........|
  $5472:  .byte $07, $B0, $01, $03, $03, $F8, $07, $17 ; |........|
  $547A:  .byte $10, $DC, $05, $A8, $05, $17, $10, $DC ; |........|
  $5482:  .byte $05, $13, $11, $0A, $00, $B0, $01, $13 ; |........|
  $548A:  .byte $11, $0A, $00, $15, $11, $FC, $08, $B0 ; |........|
  $5492:  .byte $01, $15, $11, $FC, $08, $03, $03, $F8 ; |........|
  $549A:  .byte $07, $B0, $01, $03, $03, $F8, $07, $17 ; |........|
  $54A2:  .byte $10, $DC, $05, $A8, $05, $17, $10, $DC ; |........|
  $54AA:  .byte $05, $10, $10, $D0, $07, $B0, $01, $10 ; |........|
  $54B2:  .byte $10, $D0, $07, $10, $12, $08, $07, $B0 ; |........|
  $54BA:  .byte $01, $10, $12, $08, $07, $03, $03, $F8 ; |........|
  $54C2:  .byte $07, $B0, $01, $03, $03, $F8, $07, $17 ; |........|
  $54CA:  .byte $10, $DC, $05, $A8, $05, $17, $10, $DC ; |........|
  $54D2:  .byte $05, $16, $0D, $B0, $04, $B0, $01, $13 ; |........|
  $54DA:  .byte $0E, $B0, $04, $16, $0D, $F0, $0A, $B0 ; |........|
  $54E2:  .byte $01, $16, $0D, $F0, $0A, $03, $03, $F8 ; |........|
  $54EA:  .byte $07, $B0, $01, $03, $03, $F8, $07, $13 ; |........|
  $54F2:  .byte $0B, $DC, $05, $A8, $05, $13, $0B, $DC ; |........|
  $54FA:  .byte $05, $0D, $08, $D0, $07, $B0, $01, $0D ; |........|
  $5502:  .byte $08, $D0, $07, $13, $0A, $08, $07, $B0 ; |........|
  $550A:  .byte $01, $13, $0A, $08, $07, $03, $03, $F8 ; |........|
  $5512:  .byte $07, $B0, $01, $03, $03, $F8, $07, $15 ; |........|
  $551A:  .byte $0A, $AC, $0D, $A8, $05, $15, $0A, $AC ; |........|
  $5522:  .byte $0D, $15, $16, $32, $00, $B0, $01, $15 ; |...2....|
  $552A:  .byte $16, $32, $00, $15, $16, $C4, $09, $B0 ; |.2......|
  $5532:  .byte $01, $15, $16, $C4, $09, $03, $03, $F8 ; |........|
  $553A:  .byte $07, $B0, $01, $03, $03, $F8, $07, $16 ; |........|
  $5542:  .byte $18, $AC, $0D, $A8, $05, $16, $18, $AC ; |........|
  $554A:  .byte $0D, $18, $12, $0A, $0F, $B0, $01, $18 ; |........|
  $5552:  .byte $12, $0A, $0F, $15, $16, $F0, $0A, $B0 ; |........|
  $555A:  .byte $01, $15, $16, $08, $07, $03, $03, $F8 ; |........|
  $5562:  .byte $07, $B0, $01, $03, $03, $F8, $07, $18 ; |........|
  $556A:  .byte $12, $AC, $0D, $A8, $05, $18, $12, $AC ; |........|
  $5572:  .byte $0D, $10, $0F, $AC, $0D, $B0, $01, $10 ; |........|
  $557A:  .byte $0F, $AC, $0D, $13, $0E, $C4, $09, $B0 ; |........|
  $5582:  .byte $01, $13, $0E, $C4, $09, $03, $03, $F8 ; |........|
  $558A:  .byte $07, $B0, $01, $03, $03, $F8, $07, $15 ; |........|
  $5592:  .byte $0C, $DC, $05, $A8, $05, $15, $0C, $DC ; |........|
  $559A:  .byte $05, $13, $10, $AC, $0D, $B0, $01, $13 ; |........|
  $55A2:  .byte $10, $AC, $0D, $13, $0E, $C4, $09, $B0 ; |........|
  $55AA:  .byte $01, $13, $0E, $C4, $09, $03, $03, $F8 ; |........|
  $55B2:  .byte $07, $B0, $01, $03, $03, $F8, $07, $15 ; |........|
  $55BA:  .byte $0D, $DC, $05, $A8, $05, $15, $0D, $DC ; |........|
  $55C2:  .byte $05, $0F, $0D, $C4, $09, $B0, $01, $0F ; |........|
  $55CA:  .byte $0D, $C4, $09, $12, $11, $08, $07, $B0 ; |........|
  $55D2:  .byte $01, $12, $11, $08, $07, $03, $03, $F8 ; |........|
  $55DA:  .byte $07, $B0, $01, $03, $03, $F8, $07, $16 ; |........|
  $55E2:  .byte $13, $14, $05, $A8, $05, $16, $13, $14 ; |........|
  $55EA:  .byte $05, $10, $0F, $C4, $09, $B0, $01, $10 ; |........|
  $55F2:  .byte $0F, $C4, $09, $12, $10, $08, $07, $B0 ; |........|
  $55FA:  .byte $01, $12, $10, $08, $07, $03, $03, $F8 ; |........|
  $5602:  .byte $07, $B0, $01, $03, $03, $F8, $07, $16 ; |........|
  $560A:  .byte $13, $14, $05, $A8, $05, $16, $13, $14 ; |........|
  $5612:  .byte $05, $0F, $0F, $08, $07, $B0, $01, $0F ; |........|
  $561A:  .byte $0F, $FC, $08, $0F, $0F, $C4, $09, $B0 ; |........|
  $5622:  .byte $01, $0F, $0F, $C4, $09, $03, $03, $F8 ; |........|
  $562A:  .byte $07, $B0, $01, $03, $03, $F8, $07, $0F ; |........|
  $5632:  .byte $0F, $F8, $07, $A8, $05, $0F, $0F, $F8 ; |........|
  $563A:  .byte $07, $16, $0E, $FC, $08, $B0, $01, $0E ; |........|
  $5642:  .byte $0E, $FC, $08, $19, $0E, $F8, $07, $B0 ; |........|
  $564A:  .byte $01, $0E, $0E, $F8, $07, $03, $03, $F8 ; |........|
  $5652:  .byte $07, $B0, $01, $03, $03, $F8, $07, $16 ; |........|
  $565A:  .byte $0E, $F8, $07, $A0, $05, $0E, $0E, $F8 ; |........|
  $5662:  .byte $07, $15, $17, $C4, $09, $B0, $01, $0B ; |........|
  $566A:  .byte $15, $C4, $09, $16, $17, $BC, $02, $B0 ; |........|
  $5672:  .byte $01, $0B, $16, $BC, $02, $03, $03, $F8 ; |........|
  $567A:  .byte $07, $B0, $01, $03, $03, $F8, $07, $16 ; |........|
  $5682:  .byte $17, $F4, $01, $A0, $03, $0B, $16, $F4 ; |........|
  $568A:  .byte $01, $15, $07, $F8, $07, $B0, $01, $0E ; |........|
  $5692:  .byte $07, $F8, $07, $12, $14, $64, $00, $B0 ; |.....d..|
  $569A:  .byte $01, $15, $07, $64, $00, $03, $03, $F8 ; |...d....|
  $56A2:  .byte $07, $B0, $01, $03, $03, $F8, $07, $12 ; |........|
  $56AA:  .byte $14, $40, $00, $A0, $05, $15, $07, $40 ; |.@.....@|
  $56B2:  .byte $00, $0E, $14, $FC, $08, $B0, $01, $0E ; |........|
  $56BA:  .byte $14, $FC, $08, $0E, $14, $08, $07, $B0 ; |........|
  $56C2:  .byte $01, $0E, $14, $08, $07, $03, $03, $F8 ; |........|
  $56CA:  .byte $07, $B0, $01, $03, $03, $F8, $07, $0E ; |........|
  $56D2:  .byte $11, $F8, $07, $A8, $05, $0E, $11, $F8 ; |........|
  $56DA:  .byte $07, $13, $08, $C4, $09, $B0, $01, $0C ; |........|
  $56E2:  .byte $08, $C4, $09, $13, $08, $08, $07, $B0 ; |........|
  $56EA:  .byte $01, $13, $08, $08, $07, $03, $03, $F8 ; |........|
  $56F2:  .byte $07, $B0, $01, $03, $03, $F8, $07, $0E ; |........|
  $56FA:  .byte $0A, $F8, $07, $A8, $05, $0E, $0A, $F8 ; |........|
  $5702:  .byte $07, $16, $0A, $FC, $08, $B0, $01, $16 ; |........|
  $570A:  .byte $0A, $FC, $08, $15, $11, $34, $08, $B0 ; |.....4..|
  $5712:  .byte $01, $15, $11, $34, $08, $03, $03, $F8 ; |...4....|
  $571A:  .byte $07, $B0, $01, $03, $03, $F8, $07, $16 ; |........|
  $5722:  .byte $11, $F8, $07, $A8, $05, $16, $11, $F8 ; |........|
  $572A:  .byte $07, $0F, $10, $B8, $0B, $B0, $01, $0F ; |........|
  $5732:  .byte $10, $B8, $0B, $10, $12, $20, $03, $B0 ; |..... ..|
  $573A:  .byte $01, $10, $12, $20, $03, $03, $03, $F8 ; |... ....|
  $5742:  .byte $07, $B0, $01, $03, $03, $F8, $07, $12 ; |........|
  $574A:  .byte $13, $D0, $07, $A8, $05, $12, $13, $D0 ; |........|
  $5752:  .byte $07, $13, $0A, $C4, $09, $B0, $01, $13 ; |........|
  $575A:  .byte $0A, $C4, $09, $0F, $08, $FC, $08, $B0 ; |........|
  $5762:  .byte $01, $0F, $08, $FC, $08, $03, $03, $F8 ; |........|
  $576A:  .byte $07, $B0, $01, $03, $03, $F8, $07, $12 ; |........|
  $5772:  .byte $0D, $F8, $07, $A8, $05, $12, $0D, $F8 ; |........|
  $577A:  .byte $07, $0D, $0F, $C4, $09, $B0, $01, $0D ; |........|
  $5782:  .byte $0F, $C4, $09, $0C, $0E, $08, $07, $B0 ; |........|
  $578A:  .byte $01, $0C, $0E, $08, $07, $03, $03, $F8 ; |........|
  $5792:  .byte $07, $B0, $01, $03, $03, $F8, $07, $0C ; |........|
  $579A:  .byte $10, $04, $06, $A8, $05, $0C, $10, $04 ; |........|
  $57A2:  .byte $06, $10, $11, $FC, $08, $B0, $01, $10 ; |........|
  $57AA:  .byte $11, $FC, $08, $10, $14, $08, $07, $B0 ; |........|
  $57B2:  .byte $01, $10, $14, $08, $07, $03, $03, $F8 ; |........|
  $57BA:  .byte $07, $B0, $01, $03, $03, $F8, $07, $13 ; |........|
  $57C2:  .byte $17, $F8, $07, $A8, $05, $13, $17, $F8 ; |........|
  $57CA:  .byte $07, $0F, $11, $40, $06, $B0, $01, $0F ; |...@....|
  $57D2:  .byte $11, $40, $06, $11, $10, $FC, $08, $B0 ; |.@......|
  $57DA:  .byte $01, $11, $10, $FC, $08, $03, $03, $F8 ; |........|
  $57E2:  .byte $07, $B0, $01, $03, $03, $F8, $07, $13 ; |........|
  $57EA:  .byte $12, $D0, $07, $A8, $05, $13, $12, $D0 ; |........|
  $57F2:  .byte $07, $16, $0B, $FC, $08, $B0, $01, $0D ; |........|
  $57FA:  .byte $09, $FC, $08, $13, $0A, $DC, $05, $B0 ; |........|
  $5802:  .byte $01, $13, $0A, $DC, $05, $03, $03, $F8 ; |........|
  $580A:  .byte $07, $B0, $01, $03, $03, $F8, $07, $16 ; |........|
  $5812:  .byte $08, $DC, $05, $A8, $05, $16, $08, $DC ; |........|
  $581A:  .byte $05, $0D, $11, $FC, $08, $B0, $01, $0D ; |........|
  $5822:  .byte $11, $FC, $08, $0D, $11, $FC, $08, $B0 ; |........|
  $582A:  .byte $01, $0D, $11, $FC, $08, $03, $03, $F8 ; |........|
  $5832:  .byte $07, $B0, $01, $03, $03, $F8, $07, $0F ; |........|
  $583A:  .byte $11, $F8, $07, $A8, $05, $0F, $11, $F8 ; |........|
  $5842:  .byte $07, $0D, $0D, $FC, $08, $B0, $01, $0D ; |........|
  $584A:  .byte $0D, $FC, $08, $0B, $0B, $08, $07, $B0 ; |........|
  $5852:  .byte $01, $0B, $0B, $08, $07, $03, $03, $F8 ; |........|
  $585A:  .byte $07, $B0, $01, $03, $03, $F8, $07, $0E ; |........|
  $5862:  .byte $0D, $DC, $05, $A8, $05, $0E, $0D, $DC ; |........|
  $586A:  .byte $05, $11, $13, $FC, $08, $B0, $01, $11 ; |........|
  $5872:  .byte $13, $FC, $08, $10, $12, $08, $07, $B0 ; |........|
  $587A:  .byte $01, $10, $12, $08, $07, $03, $03, $F8 ; |........|
  $5882:  .byte $07, $B0, $01, $03, $03, $F8, $07, $11 ; |........|
  $588A:  .byte $10, $DC, $05, $A8, $05, $11, $10, $DC ; |........|
  $5892:  .byte $05, $08, $17, $FC, $08, $B0, $01, $18 ; |........|
  $589A:  .byte $0E, $FC, $08, $12, $09, $08, $07, $B0 ; |........|
  $58A2:  .byte $01, $12, $09, $08, $07, $03, $03, $F8 ; |........|
  $58AA:  .byte $07, $B0, $01, $03, $03, $F8, $07, $15 ; |........|
  $58B2:  .byte $0E, $F8, $07, $A8, $05, $15, $0E, $F8 ; |........|
  $58BA:  .byte $07, $0F, $10, $B8, $0B, $B0, $01, $0F ; |........|
  $58C2:  .byte $10, $B8, $0B, $10, $12, $20, $03, $B0 ; |..... ..|
  $58CA:  .byte $01, $10, $12, $20, $03, $03, $03, $F8 ; |... ....|
  $58D2:  .byte $07, $B0, $01, $03, $03, $F8, $07, $14 ; |........|
  $58DA:  .byte $0F, $C4, $09, $A8, $05, $14, $0F, $C4 ; |........|
  $58E2:  .byte $09, $12, $0A, $C4, $09, $B0, $01, $12 ; |........|
  $58EA:  .byte $0A, $C4, $09, $0F, $08, $FC, $08, $B0 ; |........|
  $58F2:  .byte $01, $0F, $08, $FC, $08, $03, $03, $F8 ; |........|
  $58FA:  .byte $07, $B0, $01, $03, $03, $F8, $07, $0E ; |........|
  $5902:  .byte $0A, $F8, $07, $A8, $05, $0E, $0A, $F8 ; |........|
  $590A:  .byte $07, $0E, $09, $FC, $08, $B0, $01, $0E ; |........|
  $5912:  .byte $09, $FC, $08, $0D, $0A, $54, $0B, $B0 ; |.....T..|
  $591A:  .byte $01, $0D, $0A, $54, $0B, $03, $03, $F8 ; |...T....|
  $5922:  .byte $07, $B0, $01, $03, $03, $F8, $07, $0C ; |........|
  $592A:  .byte $0C, $78, $05, $A8, $05, $0C, $0C, $78 ; |.x.....x|
  $5932:  .byte $05, $10, $14, $FC, $08, $B0, $01, $10 ; |........|
  $593A:  .byte $14, $FC, $08, $11, $11, $60, $09, $B0 ; |.....`..|
  $5942:  .byte $01, $11, $11, $60, $09, $03, $03, $F8 ; |...`....|
  $594A:  .byte $07, $B0, $01, $03, $03, $F8, $07, $13 ; |........|
  $5952:  .byte $11, $F8, $07, $A8, $05, $13, $11, $F8 ; |........|
  $595A:  .byte $07, $0D, $10, $FC, $08, $B0, $01, $0D ; |........|
  $5962:  .byte $10, $FC, $08, $0F, $10, $2C, $01, $B0 ; |.....,..|
  $596A:  .byte $01, $0F, $10, $2C, $01, $03, $03, $F8 ; |...,....|
  $5972:  .byte $07, $B0, $01, $03, $03, $F8, $07, $13 ; |........|
  $597A:  .byte $10, $D0, $07, $A8, $05, $13, $10, $D0 ; |........|
  $5982:  .byte $07, $0E, $08, $54, $0B, $B0, $01, $0E ; |...T....|
  $598A:  .byte $08, $54, $0B, $14, $09, $FC, $08, $B0 ; |.T......|
  $5992:  .byte $01, $14, $09, $FC, $08, $03, $03, $F8 ; |........|
  $599A:  .byte $07, $B0, $01, $03, $03, $F8, $07, $14 ; |........|
  $59A2:  .byte $0C, $DC, $05, $A8, $05, $14, $0C, $DC ; |........|
  $59AA:  .byte $05, $0D, $13, $98, $08, $B0, $01, $0D ; |........|
  $59B2:  .byte $13, $98, $08, $0B, $11, $FC, $08, $B0 ; |........|
  $59BA:  .byte $01, $0B, $11, $FC, $08, $03, $03, $F8 ; |........|
  $59C2:  .byte $07, $B0, $01, $03, $03, $F8, $07, $0D ; |........|
  $59CA:  .byte $10, $DC, $05, $A8, $05, $0D, $10, $DC ; |........|
  $59D2:  .byte $05, $0D, $0E, $D0, $07, $B0, $01, $0D ; |........|
  $59DA:  .byte $0E, $D0, $07, $0B, $0E, $28, $0A, $B0 ; |.....(..|
  $59E2:  .byte $01, $0B, $0E, $28, $0A, $03, $03, $F8 ; |...(....|
  $59EA:  .byte $07, $B0, $01, $03, $03, $F8, $07, $0E ; |........|
  $59F2:  .byte $10, $DC, $05, $A8, $05, $0E, $10, $DC ; |........|
  $59FA:  .byte $05, $13, $07, $98, $08, $B0, $01, $13 ; |........|
  $5A02:  .byte $07, $98, $08, $0F, $08, $FC, $08, $B0 ; |........|
  $5A0A:  .byte $01, $0F, $08, $FC, $08, $03, $03, $F8 ; |........|
  $5A12:  .byte $07, $B0, $01, $03, $03, $F8, $07, $13 ; |........|
  $5A1A:  .byte $09, $DC, $05, $A8, $05, $13, $09, $DC ; |........|
  $5A22:  .byte $05, $16, $16, $40, $06, $B0, $01, $16 ; |...@....|
  $5A2A:  .byte $16, $40, $06, $11, $16, $60, $09, $B0 ; |.@...`..|
  $5A32:  .byte $01, $11, $16, $60, $09, $03, $03, $F8 ; |...`....|
  $5A3A:  .byte $07, $B0, $01, $03, $03, $F8, $07, $16 ; |........|
  $5A42:  .byte $17, $DC, $05, $A8, $05, $16, $17, $DC ; |........|
  $5A4A:  .byte $05, $16, $17, $40, $06, $B0, $01, $16 ; |...@....|
  $5A52:  .byte $17, $40, $06, $12, $15, $60, $09, $B0 ; |.@...`..|
  $5A5A:  .byte $01, $12, $15, $60, $09, $03, $03, $F8 ; |...`....|
  $5A62:  .byte $07, $B0, $01, $03, $03, $F8, $07, $17 ; |........|
  $5A6A:  .byte $17, $DC, $05, $A8, $05, $17, $17, $DC ; |........|
  $5A72:  .byte $05                                    ; |.|
L_5A73:
  $5A73: A9 BA     LDA #$BA              
  $5A75: 85 F0     STA $F0               
  $5A77: A9 44     LDA #$44               ; 'D'
  $5A79: 85 F1     STA $F1               
  $5A7B: A9 0A     LDA #$0A              
  $5A7D: 4C F2 95  JMP BR_DRAW_WEAPON_ICON
D_5A80:
  $5A80:  .byte $00                                    ; |.|
IN_LOAD_FILE_BY_IDX:
  $5A81: 8E 80 5A  STX D_5A80            
  $5A84: 8A        TXA                   
  $5A85: 48        PHA                   
  $5A86: AE 80 5A  LDX D_5A80            
  $5A89: A9 00     LDA #$00              
  $5A8B: A2 08     LDX #$08              
  $5A8D: A8        TAY                   
  $5A8E: 20 BA FF  JSR KERNAL_SETLFS     
  $5A91: AE 80 5A  LDX D_5A80            
  $5A94: BD C5 5A  LDA D_5AC5,X          
  $5A97: 48        PHA                   
  $5A98: BC C1 5A  LDY D_5AC1,X          
  $5A9B: BD BD 5A  LDA D_5ABD,X          
  $5A9E: AA        TAX                   
  $5A9F: 68        PLA                   
  $5AA0: 20 BD FF  JSR KERNAL_SETNAM     
  $5AA3: AE 80 5A  LDX D_5A80            
  $5AA6: BC CD 5A  LDY D_5ACD,X          
  $5AA9: BD C9 5A  LDA D_5AC9,X          
  $5AAC: AA        TAX                   
  $5AAD: A9 00     LDA #$00              
  $5AAF: 20 D5 FF  JSR KERNAL_LOAD       
  $5AB2: 68        PLA                   
  $5AB3: AA        TAX                   
  $5AB4: 60        RTS                   
IN_FILE_NAME_TABLE:
  $5AB5:  .byte $53                                    ; |S|
  $5AB6:  .byte $41                                    ; |A|
  $5AB7:  .byte $49                                    ; |I|
D_5AB8:
  $5AB8:  .byte $30, $46, $36, $46, $39                ; |0F6F9|
D_5ABD:
  $5ABD:  .byte $B5, $B6, $B9, $BB                     ; |....|
D_5AC1:
  $5AC1:  .byte $5A, $5A, $5A, $5A                     ; |ZZZZ|
D_5AC5:
  $5AC5:  .byte $01, $03, $02, $02                     ; |....|
D_5AC9:
  $5AC9:  .byte $00, $10, $00, $00                     ; |....|
D_5ACD:
  $5ACD:  .byte $09, $80, $68, $04                     ; |..h.|
