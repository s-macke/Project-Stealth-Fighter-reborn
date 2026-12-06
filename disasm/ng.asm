; Module: ng (Post-mission debriefing, awards & rank promotions)
; File:   data/extract/ng (9948 bytes, PRG header=$2000)
; Base:   $A000-$C6DA (9946 bytes)
; Symbols: disasm/symbols/debrief.json
; Mode:   flow-based recursive descent (group: ng)
; Stats:  1928 instructions, 4380 B code (44.0%), 5566 B data/unreached

NG_DEBRIEF_MAIN:
  $A000: 78        SEI                   
  $A001: A9 34     LDA #$34               ; '4'
  $A003: 85 01     STA CPU_PORT          
  $A005: A0 00     LDY #$00              
L_A007:
  $A007: B9 00 F0  LDA $F000,Y           
  $A00A: 99 00 CE  STA $CE00,Y           
  $A00D: B9 00 F1  LDA $F100,Y           
  $A010: 99 00 CF  STA $CF00,Y           
  $A013: C8        INY                   
  $A014: D0 F1     BNE L_A007            
  $A016: A9 36     LDA #$36               ; '6'
  $A018: 85 01     STA CPU_PORT          
  $A01A: 58        CLI                   
  $A01B: AD 8C CF  LDA OUTCOME_CODE      
  $A01E: D0 03     BNE L_A023            
  $A020: 4C 43 A1  JMP L_A143            
L_A023:
  $A023: AD 91 CF  LDA $CF91             
  $A026: C9 61     CMP #$61               ; 'a'
  $A028: AD 92 CF  LDA $CF92             
  $A02B: E9 04     SBC #$04              
  $A02D: B0 70     BCS L_A09F            
  $A02F: AD 91 CF  LDA $CF91             
  $A032: C9 A0     CMP #$A0              
  $A034: AD 92 CF  LDA $CF92             
  $A037: E9 00     SBC #$00              
  $A039: 90 1E     BCC L_A059            
  $A03B: AD 91 CF  LDA $CF91             
  $A03E: 4E 92 CF  LSR $CF92             
  $A041: 6A        ROR A                 
  $A042: 4E 92 CF  LSR $CF92             
  $A045: 6A        ROR A                 
  $A046: 4E 92 CF  LSR $CF92             
  $A049: 6A        ROR A                 
  $A04A: 18        CLC                   
  $A04B: 69 FF     ADC #$FF              
  $A04D: 85 E8     STA $E8               
  $A04F: AD 92 CF  LDA $CF92             
  $A052: 69 00     ADC #$00              
  $A054: 85 E9     STA $E9               
  $A056: 4C CD A0  JMP L_A0CD            
L_A059:
  $A059: AD 91 CF  LDA $CF91             
  $A05C: 4E 92 CF  LSR $CF92             
  $A05F: 6A        ROR A                 
  $A060: 4E 92 CF  LSR $CF92             
  $A063: 6A        ROR A                 
  $A064: 85 E8     STA $E8               
  $A066: 18        CLC                   
  $A067: AD 92 CF  LDA $CF92             
  $A06A: 69 01     ADC #$01              
  $A06C: 85 E9     STA $E9               
  $A06E: AD 8F CF  LDA $CF8F             
  $A071: F0 12     BEQ L_A085            
  $A073: 30 05     BMI L_A07A            
  $A075: 49 FF     EOR #$FF              
  $A077: 18        CLC                   
  $A078: 69 01     ADC #$01              
L_A07A:
  $A07A: 18        CLC                   
  $A07B: 65 E8     ADC $E8               
  $A07D: 85 E8     STA $E8               
  $A07F: A5 E9     LDA $E9               
  $A081: 69 FF     ADC #$FF              
  $A083: 85 E9     STA $E9               
L_A085:
  $A085: AD 90 CF  LDA $CF90             
  $A088: F0 12     BEQ L_A09C            
  $A08A: 30 05     BMI L_A091            
  $A08C: 49 FF     EOR #$FF              
  $A08E: 18        CLC                   
  $A08F: 69 01     ADC #$01              
L_A091:
  $A091: 18        CLC                   
  $A092: 65 E8     ADC $E8               
  $A094: 85 E8     STA $E8               
  $A096: A5 E9     LDA $E9               
  $A098: 69 FF     ADC #$FF              
  $A09A: 85 E9     STA $E9               
L_A09C:
  $A09C: 4C CD A0  JMP L_A0CD            
L_A09F:
  $A09F: A9 04     LDA #$04              
  $A0A1: 85 E7     STA $E7               
  $A0A3: A9 5B     LDA #$5B               ; '['
  $A0A5: 85 E6     STA $E6               
  $A0A7: A9 A0     LDA #$A0              
  $A0A9: 38        SEC                   
  $A0AA: A0 FF     LDY #$FF              
L_A0AC:
  $A0AC: A5 E5     LDA $E5               
  $A0AE: ED 91 CF  SBC $CF91             
  $A0B1: 85 E5     STA $E5               
  $A0B3: A5 E6     LDA $E6               
  $A0B5: ED 92 CF  SBC $CF92             
  $A0B8: 85 E6     STA $E6               
  $A0BA: A5 E7     LDA $E7               
  $A0BC: E9 00     SBC #$00              
  $A0BE: 85 E7     STA $E7               
  $A0C0: C8        INY                   
  $A0C1: B0 E9     BCS L_A0AC            
  $A0C3: 98        TYA                   
  $A0C4: 69 40     ADC #$40               ; '@'
  $A0C6: 85 E8     STA $E8               
  $A0C8: A9 00     LDA #$00              
  $A0CA: 2A        ROL A                 
  $A0CB: 85 E9     STA $E9               
L_A0CD:
  $A0CD: AD 90 CF  LDA $CF90             
  $A0D0: C9 20     CMP #$20               ; ' '
  $A0D2: B0 04     BCS L_A0D8            
  $A0D4: A2 02     LDX #$02              
  $A0D6: D0 1A     BNE L_A0F2            
L_A0D8:
  $A0D8: C9 80     CMP #$80              
  $A0DA: B0 04     BCS L_A0E0            
  $A0DC: A2 03     LDX #$03              
  $A0DE: D0 12     BNE L_A0F2            
L_A0E0:
  $A0E0: C9 E8     CMP #$E8              
  $A0E2: B0 04     BCS L_A0E8            
  $A0E4: A2 00     LDX #$00              
  $A0E6: F0 0A     BEQ L_A0F2            
L_A0E8:
  $A0E8: C9 F8     CMP #$F8              
  $A0EA: B0 04     BCS L_A0F0            
  $A0EC: A2 01     LDX #$01              
  $A0EE: D0 02     BNE L_A0F2            
L_A0F0:
  $A0F0: A2 02     LDX #$02              
L_A0F2:
  $A0F2: 86 F0     STX $F0               
  $A0F4: AD 8F CF  LDA $CF8F             
  $A0F7: C9 80     CMP #$80              
  $A0F9: 90 02     BCC L_A0FD            
  $A0FB: 49 FF     EOR #$FF              
L_A0FD:
  $A0FD: C9 20     CMP #$20               ; ' '
  $A0FF: B0 05     BCS L_A106            
  $A101: BD 12 A9  LDA D_A912,X          
  $A104: D0 15     BNE L_A11B            
L_A106:
  $A106: C9 40     CMP #$40               ; '@'
  $A108: B0 05     BCS L_A10F            
  $A10A: BD 16 A9  LDA D_A916,X          
  $A10D: D0 0C     BNE L_A11B            
L_A10F:
  $A10F: C9 60     CMP #$60               ; '`'
  $A111: B0 05     BCS L_A118            
  $A113: BD 1A A9  LDA D_A91A,X          
  $A116: D0 03     BNE L_A11B            
L_A118:
  $A118: BD 1E A9  LDA D_A91E,X          
L_A11B:
  $A11B: 85 E5     STA $E5               
  $A11D: A5 E8     LDA $E8               
  $A11F: 85 E6     STA $E6               
  $A121: A5 E9     LDA $E9               
  $A123: 85 E7     STA $E7               
  $A125: 20 50 A8  JSR L_A850            
  $A128: A5 E7     LDA $E7               
  $A12A: F0 04     BEQ L_A130            
  $A12C: A9 FF     LDA #$FF              
  $A12E: 85 E6     STA $E6               
L_A130:
  $A130: A5 E6     LDA $E6               
  $A132: 20 F3 A8  JSR L_A8F3            
  $A135: C5 E6     CMP $E6               
  $A137: F0 07     BEQ L_A140            
  $A139: 90 05     BCC L_A140            
  $A13B: A9 05     LDA #$05              
  $A13D: 8D 3A CF  STA PILOT_STATUS      
L_A140:
  $A140: 20 BC BA  JSR NG_CLASSIFY_LANDING_ZONE
L_A143:
  $A143: AD 33 CF  LDA $CF33             
  $A146: 85 38     STA $38               
  $A148: A9 00     LDA #$00              
  $A14A: 85 E6     STA $E6               
  $A14C: 85 E7     STA $E7               
  $A14E: 8D 7D A9  STA D_A97D            
  $A151: 8D 7E A9  STA D_A97E            
  $A154: AE 58 CF  LDX $CF58             
  $A157: AD 85 CF  LDA $CF85             
  $A15A: 29 7F     AND #$7F              
  $A15C: 8D 85 CF  STA $CF85             
  $A15F: A8        TAY                   
  $A160: B9 66 A9  LDA D_A966,Y          
  $A163: 8D 7D A9  STA D_A97D            
  $A166: D0 1A     BNE L_A182            
  $A168: AD 32 CF  LDA $CF32             
  $A16B: C9 FF     CMP #$FF              
  $A16D: D0 33     BNE L_A1A2            
  $A16F: AD 85 CF  LDA $CF85             
  $A172: C9 05     CMP #$05              
  $A174: B0 06     BCS L_A17C            
  $A176: CE 33 CF  DEC $CF33             
  $A179: 4C 98 A1  JMP L_A198            
L_A17C:
  $A17C: CE 34 CF  DEC $CF34             
  $A17F: 4C 98 A1  JMP L_A198            
L_A182:
  $A182: AD 8C CF  LDA OUTCOME_CODE      
  $A185: D0 1B     BNE L_A1A2            
  $A187: AD 3A CF  LDA PILOT_STATUS      
  $A18A: D0 16     BNE L_A1A2            
  $A18C: AD 8A CF  LDA RECON_TARGET_FILM_LO
  $A18F: C9 2C     CMP #$2C               ; ','
  $A191: AD 8B CF  LDA RECON_TARGET_FILM_HI
  $A194: E9 01     SBC #$01              
  $A196: 90 0A     BCC L_A1A2            
L_A198:
  $A198: A9 01     LDA #$01              
  $A19A: 8D 7E A9  STA D_A97E            
  $A19D: BD 22 A9  LDA D_A922,X          
  $A1A0: 85 E6     STA $E6               
L_A1A2:
  $A1A2: AC 33 CF  LDY $CF33             
  $A1A5: F0 12     BEQ L_A1B9            
L_A1A7:
  $A1A7: 18        CLC                   
  $A1A8: A5 E6     LDA $E6               
  $A1AA: 7D 25 A9  ADC D_A925,X          
  $A1AD: 85 E6     STA $E6               
  $A1AF: A5 E7     LDA $E7               
  $A1B1: 7D 28 A9  ADC D_A928,X          
  $A1B4: 85 E7     STA $E7               
  $A1B6: 88        DEY                   
  $A1B7: D0 EE     BNE L_A1A7            
L_A1B9:
  $A1B9: AC 34 CF  LDY $CF34             
  $A1BC: F0 12     BEQ L_A1D0            
L_A1BE:
  $A1BE: 18        CLC                   
  $A1BF: A5 E6     LDA $E6               
  $A1C1: 7D 2B A9  ADC D_A92B,X          
  $A1C4: 85 E6     STA $E6               
  $A1C6: A5 E7     LDA $E7               
  $A1C8: 7D 2E A9  ADC D_A92E,X          
  $A1CB: 85 E7     STA $E7               
  $A1CD: 88        DEY                   
  $A1CE: D0 EE     BNE L_A1BE            
L_A1D0:
  $A1D0: AC 35 CF  LDY $CF35             
  $A1D3: F0 12     BEQ L_A1E7            
L_A1D5:
  $A1D5: 18        CLC                   
  $A1D6: A5 E6     LDA $E6               
  $A1D8: 7D 31 A9  ADC D_A931,X          
  $A1DB: 85 E6     STA $E6               
  $A1DD: A5 E7     LDA $E7               
  $A1DF: 7D 34 A9  ADC D_A934,X          
  $A1E2: 85 E7     STA $E7               
  $A1E4: 88        DEY                   
  $A1E5: D0 EE     BNE L_A1D5            
L_A1E7:
  $A1E7: A5 E6     LDA $E6               
  $A1E9: C9 00     CMP #$00              
  $A1EB: A5 E7     LDA $E7               
  $A1ED: E9 80     SBC #$80              
  $A1EF: 90 06     BCC L_A1F7            
  $A1F1: A9 00     LDA #$00              
  $A1F3: 85 E6     STA $E6               
  $A1F5: 85 E7     STA $E7               
L_A1F7:
  $A1F7: BD 3C A9  LDA D_A93C,X          
  $A1FA: 85 E5     STA $E5               
  $A1FC: 20 50 A8  JSR L_A850            
  $A1FF: AE 57 CF  LDX MISSION_REGION    
  $A202: D0 08     BNE L_A20C            
  $A204: AE 59 CF  LDX $CF59             
  $A207: BD 41 A9  LDA D_A941,X          
  $A20A: D0 0E     BNE L_A21A            
L_A20C:
  $A20C: BD 37 A9  LDA D_A937,X          
  $A20F: 85 E5     STA $E5               
  $A211: 20 50 A8  JSR L_A850            
  $A214: AE 59 CF  LDX $CF59             
  $A217: BD 3F A9  LDA D_A93F,X          
L_A21A:
  $A21A: 85 E5     STA $E5               
  $A21C: 20 50 A8  JSR L_A850            
  $A21F: AE A8 CE  LDX $CEA8             
  $A222: BD 44 A9  LDA D_A944,X          
  $A225: 85 E5     STA $E5               
  $A227: 20 50 A8  JSR L_A850            
  $A22A: AE 5A CF  LDX $CF5A             
  $A22D: BD 47 A9  LDA D_A947,X          
  $A230: 85 E5     STA $E5               
  $A232: 20 50 A8  JSR L_A850            
  $A235: AE 8C CF  LDX OUTCOME_CODE      
  $A238: BD 4A A9  LDA D_A94A,X          
  $A23B: 85 E5     STA $E5               
  $A23D: 20 50 A8  JSR L_A850            
  $A240: AD BD CF  LDA $CFBD             
  $A243: C9 46     CMP #$46               ; 'F'
  $A245: B0 04     BCS L_A24B            
  $A247: A9 08     LDA #$08              
  $A249: D0 12     BNE L_A25D            
L_A24B:
  $A24B: C9 5A     CMP #$5A               ; 'Z'
  $A24D: B0 04     BCS L_A253            
  $A24F: A9 09     LDA #$09              
  $A251: D0 0A     BNE L_A25D            
L_A253:
  $A253: C9 73     CMP #$73               ; 's'
  $A255: B0 04     BCS L_A25B            
  $A257: A9 0A     LDA #$0A              
  $A259: D0 02     BNE L_A25D            
L_A25B:
  $A25B: A9 0B     LDA #$0B              
L_A25D:
  $A25D: 85 E5     STA $E5               
  $A25F: 20 50 A8  JSR L_A850            
  $A262: 20 5F A8  JSR L_A85F            
  $A265: A5 E8     LDA $E8               
  $A267: 8D 53 CF  STA $CF53             
  $A26A: A5 E9     LDA $E9               
  $A26C: 8D 54 CF  STA $CF54             
  $A26F: AD 4E CF  LDA $CF4E             
  $A272: 4A        LSR A                 
  $A273: 4A        LSR A                 
  $A274: 4A        LSR A                 
  $A275: 4A        LSR A                 
  $A276: D0 18     BNE L_A290            
  $A278: A0 04     LDY #$04              
  $A27A: 20 F4 A7  JSR L_A7F4            
  $A27D: 08        PHP                   
  $A27E: 0A        ASL A                 
  $A27F: 0A        ASL A                 
  $A280: 0A        ASL A                 
  $A281: 0A        ASL A                 
  $A282: 4D 4E CF  EOR $CF4E             
  $A285: 29 F0     AND #$F0              
  $A287: 4D 4E CF  EOR $CF4E             
  $A28A: 8D 4E CF  STA $CF4E             
  $A28D: 28        PLP                   
  $A28E: B0 5C     BCS L_A2EC            
L_A290:
  $A290: AD 4E CF  LDA $CF4E             
  $A293: 29 0F     AND #$0F              
  $A295: A0 03     LDY #$03              
  $A297: 20 F4 A7  JSR L_A7F4            
  $A29A: 4D 4E CF  EOR $CF4E             
  $A29D: 29 0F     AND #$0F              
  $A29F: 4D 4E CF  EOR $CF4E             
  $A2A2: 8D 4E CF  STA $CF4E             
  $A2A5: B0 45     BCS L_A2EC            
  $A2A7: AD 4D CF  LDA $CF4D             
  $A2AA: 4A        LSR A                 
  $A2AB: 4A        LSR A                 
  $A2AC: 4A        LSR A                 
  $A2AD: 4A        LSR A                 
  $A2AE: A0 02     LDY #$02              
  $A2B0: 20 F4 A7  JSR L_A7F4            
  $A2B3: 08        PHP                   
  $A2B4: 0A        ASL A                 
  $A2B5: 0A        ASL A                 
  $A2B6: 0A        ASL A                 
  $A2B7: 0A        ASL A                 
  $A2B8: 4D 4D CF  EOR $CF4D             
  $A2BB: 29 F0     AND #$F0              
  $A2BD: 4D 4D CF  EOR $CF4D             
  $A2C0: 8D 4D CF  STA $CF4D             
  $A2C3: 28        PLP                   
  $A2C4: B0 26     BCS L_A2EC            
  $A2C6: AD 4D CF  LDA $CF4D             
  $A2C9: 29 0F     AND #$0F              
  $A2CB: A0 01     LDY #$01              
  $A2CD: 20 F4 A7  JSR L_A7F4            
  $A2D0: 4D 4D CF  EOR $CF4D             
  $A2D3: 29 0F     AND #$0F              
  $A2D5: 4D 4D CF  EOR $CF4D             
  $A2D8: 8D 4D CF  STA $CF4D             
  $A2DB: B0 0F     BCS L_A2EC            
  $A2DD: AD 4C CF  LDA $CF4C             
  $A2E0: A0 00     LDY #$00              
  $A2E2: 20 F4 A7  JSR L_A7F4            
  $A2E5: 8D 4C CF  STA $CF4C             
  $A2E8: B0 02     BCS L_A2EC            
  $A2EA: A0 FF     LDY #$FF              
L_A2EC:
  $A2EC: 84 FF     STY $FF               
  $A2EE: A9 00     LDA #$00              
  $A2F0: 85 FE     STA $FE               
  $A2F2: AD 53 CF  LDA $CF53             
  $A2F5: CD 4F CF  CMP $CF4F             
  $A2F8: AD 54 CF  LDA $CF54             
  $A2FB: ED 50 CF  SBC $CF50             
  $A2FE: 90 0C     BCC L_A30C            
  $A300: AD 53 CF  LDA $CF53             
  $A303: 8D 4F CF  STA $CF4F             
  $A306: AD 54 CF  LDA $CF54             
  $A309: 8D 50 CF  STA $CF50             
L_A30C:
  $A30C: 18        CLC                   
  $A30D: AD 51 CF  LDA $CF51             
  $A310: 6D 53 CF  ADC $CF53             
  $A313: 8D 51 CF  STA $CF51             
  $A316: AD 52 CF  LDA $CF52             
  $A319: 6D 54 CF  ADC $CF54             
  $A31C: 8D 52 CF  STA $CF52             
  $A31F: EE 55 CF  INC $CF55             
  $A322: AC 4B CF  LDY PILOT_RANK        
  $A325: AD 55 CF  LDA $CF55             
  $A328: D9 4E A9  CMP D_A94E,Y          
  $A32B: 90 37     BCC L_A364            
  $A32D: AD 51 CF  LDA $CF51             
  $A330: D9 54 A9  CMP D_A954,Y          
  $A333: AD 52 CF  LDA $CF52             
  $A336: F9 5A A9  SBC D_A95A,Y          
  $A339: 90 29     BCC L_A364            
  $A33B: B9 60 A9  LDA D_A960,Y          
  $A33E: 85 E5     STA $E5               
  $A340: AD 55 CF  LDA $CF55             
  $A343: 85 E6     STA $E6               
  $A345: A9 00     LDA #$00              
  $A347: 85 E7     STA $E7               
  $A349: 20 49 C0  JSR L_C049            
  $A34C: AD 51 CF  LDA $CF51             
  $A34F: C5 E8     CMP $E8               
  $A351: AD 52 CF  LDA $CF52             
  $A354: E5 E9     SBC $E9               
  $A356: 90 0C     BCC L_A364            
  $A358: AD 53 CF  LDA $CF53             
  $A35B: 0D 54 CF  ORA $CF54             
  $A35E: F0 04     BEQ L_A364            
  $A360: A9 01     LDA #$01              
  $A362: 85 FE     STA $FE               
L_A364:
  $A364: AD 57 CF  LDA MISSION_REGION    
  $A367: F0 03     BEQ L_A36C            
  $A369: 20 11 BB  JSR NG_SHOW_PILOT_OUTCOME
L_A36C:
  $A36C: 20 17 C1  JSR L_C117            
  $A36F: AD 3A CF  LDA PILOT_STATUS      
  $A372: F0 4B     BEQ L_A3BF            
  $A374: AD 57 CF  LDA MISSION_REGION    
  $A377: D0 2A     BNE L_A3A3            
  $A379: A2 7F     LDX #$7F              
  $A37B: A9 A9     LDA #$A9              
  $A37D: 20 53 C1  JSR L_C153            
  $A380: 20 81 C0  JSR L_C081            
  $A383: A2 A2     LDX #$A2              
  $A385: A9 A9     LDA #$A9              
  $A387: 20 53 C1  JSR L_C153            
  $A38A: AD 7E A9  LDA D_A97E            
  $A38D: F0 0A     BEQ L_A399            
  $A38F: A2 B7     LDX #$B7              
  $A391: A9 A9     LDA #$A9              
  $A393: 20 53 C1  JSR L_C153            
  $A396: 4C 11 A4  JMP L_A411            
L_A399:
  $A399: A2 D4     LDX #$D4              
  $A39B: A9 A9     LDA #$A9              
  $A39D: 20 53 C1  JSR L_C153            
  $A3A0: 4C 11 A4  JMP L_A411            
L_A3A3:
  $A3A3: 20 81 C0  JSR L_C081            
  $A3A6: AD 7E A9  LDA D_A97E            
  $A3A9: F0 0A     BEQ L_A3B5            
  $A3AB: A2 F8     LDX #$F8              
  $A3AD: A9 A9     LDA #$A9              
  $A3AF: 20 53 C1  JSR L_C153            
  $A3B2: 4C 11 A4  JMP L_A411            
L_A3B5:
  $A3B5: A2 30     LDX #$30               ; '0'
  $A3B7: A9 AA     LDA #$AA              
  $A3B9: 20 53 C1  JSR L_C153            
  $A3BC: 4C 11 A4  JMP L_A411            
L_A3BF:
  $A3BF: AD 8C CF  LDA OUTCOME_CODE      
  $A3C2: F0 34     BEQ L_A3F8            
  $A3C4: C9 03     CMP #$03              
  $A3C6: D0 14     BNE L_A3DC            
  $A3C8: A2 4C     LDX #$4C               ; 'L'
  $A3CA: A9 AA     LDA #$AA              
  $A3CC: 20 53 C1  JSR L_C153            
  $A3CF: 20 81 C0  JSR L_C081            
  $A3D2: A2 7C     LDX #$7C               ; '|'
  $A3D4: A9 AA     LDA #$AA              
  $A3D6: 20 53 C1  JSR L_C153            
  $A3D9: 4C 11 A4  JMP L_A411            
L_A3DC:
  $A3DC: 20 81 C0  JSR L_C081            
  $A3DF: AD 7E A9  LDA D_A97E            
  $A3E2: F0 0A     BEQ L_A3EE            
  $A3E4: A2 98     LDX #$98              
  $A3E6: A9 AA     LDA #$AA              
  $A3E8: 20 53 C1  JSR L_C153            
  $A3EB: 4C 11 A4  JMP L_A411            
L_A3EE:
  $A3EE: A2 E0     LDX #$E0              
  $A3F0: A9 AA     LDA #$AA              
  $A3F2: 20 53 C1  JSR L_C153            
  $A3F5: 4C 11 A4  JMP L_A411            
L_A3F8:
  $A3F8: 20 81 C0  JSR L_C081            
  $A3FB: AD 7E A9  LDA D_A97E            
  $A3FE: D0 0A     BNE L_A40A            
  $A400: A2 1A     LDX #$1A              
  $A402: A9 AB     LDA #$AB              
  $A404: 20 53 C1  JSR L_C153            
  $A407: 4C 11 A4  JMP L_A411            
L_A40A:
  $A40A: A2 5B     LDX #$5B               ; '['
  $A40C: A9 AB     LDA #$AB              
  $A40E: 20 53 C1  JSR L_C153            
L_A411:
  $A411: A2 89     LDX #$89              
  $A413: A9 AB     LDA #$AB              
  $A415: 20 53 C1  JSR L_C153            
  $A418: AE 53 CF  LDX $CF53             
  $A41B: AD 54 CF  LDA $CF54             
  $A41E: A0 01     LDY #$01              
  $A420: 20 6A BF  JSR L_BF6A            
  $A423: 20 2D C1  JSR L_C12D            
  $A426: A2 B8     LDX #$B8              
  $A428: A9 AB     LDA #$AB              
  $A42A: 20 53 C1  JSR L_C153            
  $A42D: A6 38     LDX $38               
  $A42F: F0 40     BEQ L_A471            
  $A431: E0 01     CPX #$01              
  $A433: D0 0A     BNE L_A43F            
  $A435: A2 BC     LDX #$BC              
  $A437: A9 AB     LDA #$AB              
  $A439: 20 53 C1  JSR L_C153            
  $A43C: 4C 71 A4  JMP L_A471            
L_A43F:
  $A43F: E0 05     CPX #$05              
  $A441: B0 14     BCS L_A457            
  $A443: A9 00     LDA #$00              
  $A445: A0 01     LDY #$01              
  $A447: 20 79 BF  JSR L_BF79            
  $A44A: 20 2D C1  JSR L_C12D            
  $A44D: A2 DD     LDX #$DD              
  $A44F: A9 AB     LDA #$AB              
  $A451: 20 53 C1  JSR L_C153            
  $A454: 4C 71 A4  JMP L_A471            
L_A457:
  $A457: A2 FD     LDX #$FD              
  $A459: A9 AB     LDA #$AB              
  $A45B: 20 53 C1  JSR L_C153            
  $A45E: A6 38     LDX $38               
  $A460: A9 00     LDA #$00              
  $A462: A0 01     LDY #$01              
  $A464: 20 79 BF  JSR L_BF79            
  $A467: 20 2D C1  JSR L_C12D            
  $A46A: A2 27     LDX #$27               ; '''
  $A46C: A9 AC     LDA #$AC              
  $A46E: 20 53 C1  JSR L_C153            
L_A471:
  $A471: AD 36 CF  LDA $CF36             
  $A474: 0D 37 CF  ORA $CF37             
  $A477: F0 19     BEQ L_A492            
  $A479: A2 7F     LDX #$7F              
  $A47B: A9 AC     LDA #$AC              
  $A47D: 20 53 C1  JSR L_C153            
  $A480: 20 72 A8  JSR L_A872            
  $A483: A0 01     LDY #$01              
  $A485: 20 79 BF  JSR L_BF79            
  $A488: 20 2D C1  JSR L_C12D            
  $A48B: A2 B5     LDX #$B5              
  $A48D: A9 AC     LDA #$AC              
  $A48F: 20 53 C1  JSR L_C153            
L_A492:
  $A492: AD 58 CF  LDA $CF58             
  $A495: F0 31     BEQ L_A4C8            
  $A497: AD 34 CF  LDA $CF34             
  $A49A: F0 5B     BEQ NG_SELECT_DEBRIEF_SCREEN
  $A49C: A2 BA     LDX #$BA              
  $A49E: A9 AC     LDA #$AC              
  $A4A0: 20 53 C1  JSR L_C153            
  $A4A3: AE 34 CF  LDX $CF34             
  $A4A6: E0 01     CPX #$01              
  $A4A8: F0 14     BEQ L_A4BE            
  $A4AA: A9 00     LDA #$00              
  $A4AC: A0 01     LDY #$01              
  $A4AE: 20 79 BF  JSR L_BF79            
  $A4B1: 20 53 C1  JSR L_C153            
  $A4B4: A2 F5     LDX #$F5              
  $A4B6: A9 AC     LDA #$AC              
  $A4B8: 20 53 C1  JSR L_C153            
  $A4BB: 4C F7 A4  JMP NG_SELECT_DEBRIEF_SCREEN
L_A4BE:
  $A4BE: A2 12     LDX #$12              
  $A4C0: A9 AD     LDA #$AD              
  $A4C2: 20 53 C1  JSR L_C153            
  $A4C5: 4C F7 A4  JMP NG_SELECT_DEBRIEF_SCREEN
L_A4C8:
  $A4C8: AD 57 CF  LDA MISSION_REGION    
  $A4CB: F0 2A     BEQ NG_SELECT_DEBRIEF_SCREEN
  $A4CD: AD 34 CF  LDA $CF34             
  $A4D0: F0 25     BEQ NG_SELECT_DEBRIEF_SCREEN
  $A4D2: C9 02     CMP #$02              
  $A4D4: B0 0A     BCS L_A4E0            
  $A4D6: A2 2D     LDX #$2D               ; '-'
  $A4D8: A9 AD     LDA #$AD              
  $A4DA: 20 53 C1  JSR L_C153            
  $A4DD: 4C F7 A4  JMP NG_SELECT_DEBRIEF_SCREEN
L_A4E0:
  $A4E0: AE 34 CF  LDX $CF34             
  $A4E3: A9 00     LDA #$00              
  $A4E5: A0 01     LDY #$01              
  $A4E7: 20 79 BF  JSR L_BF79            
  $A4EA: 20 53 C1  JSR L_C153            
  $A4ED: A2 B7     LDX #$B7              
  $A4EF: A9 AD     LDA #$AD              
  $A4F1: 20 53 C1  JSR L_C153            
  $A4F4: 4C F7 A4  JMP NG_SELECT_DEBRIEF_SCREEN
NG_SELECT_DEBRIEF_SCREEN:
  $A4F7: AD 3A CF  LDA PILOT_STATUS      
  $A4FA: D0 19     BNE L_A515            
  $A4FC: A9 02     LDA #$02              
  $A4FE: 8D 05 B1  STA D_B105            
  $A501: AD 7E A9  LDA D_A97E            
  $A504: F0 23     BEQ L_A529            
  $A506: A2 04     LDX #$04              
  $A508: 20 52 C6  JSR NG_LOAD_FILE_BY_IDX
  $A50B: A2 00     LDX #$00              
  $A50D: A9 58     LDA #$58               ; 'X'
  $A50F: 20 74 C5  JSR NG_RLE_DECOMPRESS 
  $A512: 4C 35 A5  JMP L_A535            
L_A515:
  $A515: AD 57 CF  LDA MISSION_REGION    
  $A518: F0 0F     BEQ L_A529            
  $A51A: A2 03     LDX #$03              
  $A51C: 20 52 C6  JSR NG_LOAD_FILE_BY_IDX
  $A51F: A2 00     LDX #$00              
  $A521: A9 58     LDA #$58               ; 'X'
  $A523: 20 74 C5  JSR NG_RLE_DECOMPRESS 
  $A526: 4C 35 A5  JMP L_A535            
L_A529:
  $A529: A2 05     LDX #$05              
  $A52B: 20 52 C6  JSR NG_LOAD_FILE_BY_IDX
  $A52E: A2 00     LDX #$00              
  $A530: A9 58     LDA #$58               ; 'X'
  $A532: 20 74 C5  JSR NG_RLE_DECOMPRESS 
L_A535:
  $A535: 20 27 BC  JSR L_BC27            
  $A538: 20 45 BC  JSR L_BC45            
  $A53B: A9 00     LDA #$00              
  $A53D: 85 33     STA $33               
  $A53F: A9 27     LDA #$27               ; '''
  $A541: 85 35     STA $35               
  $A543: A9 0A     LDA #$0A              
  $A545: 85 34     STA $34               
  $A547: A9 18     LDA #$18              
  $A549: 85 36     STA $36               
  $A54B: 20 63 C1  JSR L_C163            
  $A54E: 20 D3 BB  JSR L_BBD3            
  $A551: 20 F7 A8  JSR L_A8F7            
  $A554: 20 C3 BB  JSR L_BBC3            
  $A557: 20 17 C1  JSR L_C117            
  $A55A: A4 FF     LDY $FF               
  $A55C: 30 33     BMI L_A591            
  $A55E: 20 81 C0  JSR L_C081            
  $A561: A4 FF     LDY $FF               
  $A563: F0 25     BEQ L_A58A            
  $A565: 88        DEY                   
  $A566: F0 1B     BEQ L_A583            
  $A568: 88        DEY                   
  $A569: F0 11     BEQ L_A57C            
  $A56B: 88        DEY                   
  $A56C: F0 07     BEQ L_A575            
  $A56E: A2 67     LDX #$67               ; 'g'
  $A570: A9 AF     LDA #$AF              
  $A572: 4C 8E A5  JMP L_A58E            
L_A575:
  $A575: A2 0E     LDX #$0E              
  $A577: A9 AF     LDA #$AF              
  $A579: 4C 8E A5  JMP L_A58E            
L_A57C:
  $A57C: A2 C4     LDX #$C4              
  $A57E: A9 AE     LDA #$AE              
  $A580: 4C 8E A5  JMP L_A58E            
L_A583:
  $A583: A2 86     LDX #$86              
  $A585: A9 AE     LDA #$AE              
  $A587: 4C 8E A5  JMP L_A58E            
L_A58A:
  $A58A: A2 3F     LDX #$3F               ; '?'
  $A58C: A9 AE     LDA #$AE              
L_A58E:
  $A58E: 20 53 C1  JSR L_C153            
L_A591:
  $A591: 20 81 C0  JSR L_C081            
  $A594: A5 FE     LDA $FE               
  $A596: F0 51     BEQ L_A5E9            
  $A598: EE 4B CF  INC PILOT_RANK        
  $A59B: AC 4B CF  LDY PILOT_RANK        
  $A59E: 88        DEY                   
  $A59F: F0 3E     BEQ L_A5DF            
  $A5A1: 88        DEY                   
  $A5A2: F0 31     BEQ L_A5D5            
  $A5A4: 88        DEY                   
  $A5A5: F0 24     BEQ L_A5CB            
  $A5A7: 88        DEY                   
  $A5A8: F0 17     BEQ L_A5C1            
  $A5AA: 88        DEY                   
  $A5AB: F0 0A     BEQ L_A5B7            
  $A5AD: A2 AD     LDX #$AD              
  $A5AF: A9 B0     LDA #$B0              
  $A5B1: 20 53 C1  JSR L_C153            
  $A5B4: 4C F0 A5  JMP L_A5F0            
L_A5B7:
  $A5B7: A2 8D     LDX #$8D              
  $A5B9: A9 B0     LDA #$B0              
  $A5BB: 20 53 C1  JSR L_C153            
  $A5BE: 4C F0 A5  JMP L_A5F0            
L_A5C1:
  $A5C1: A2 67     LDX #$67               ; 'g'
  $A5C3: A9 B0     LDA #$B0              
  $A5C5: 20 53 C1  JSR L_C153            
  $A5C8: 4C F0 A5  JMP L_A5F0            
L_A5CB:
  $A5CB: A2 4E     LDX #$4E               ; 'N'
  $A5CD: A9 B0     LDA #$B0              
  $A5CF: 20 53 C1  JSR L_C153            
  $A5D2: 4C F0 A5  JMP L_A5F0            
L_A5D5:
  $A5D5: A2 33     LDX #$33               ; '3'
  $A5D7: A9 B0     LDA #$B0              
  $A5D9: 20 53 C1  JSR L_C153            
  $A5DC: 4C F0 A5  JMP L_A5F0            
L_A5DF:
  $A5DF: A2 0F     LDX #$0F              
  $A5E1: A9 B0     LDA #$B0              
  $A5E3: 20 53 C1  JSR L_C153            
  $A5E6: 4C F0 A5  JMP L_A5F0            
L_A5E9:
  $A5E9: A2 EF     LDX #$EF              
  $A5EB: A9 AF     LDA #$AF              
  $A5ED: 20 53 C1  JSR L_C153            
L_A5F0:
  $A5F0: 20 F3 BD  JSR NG_SHOW_RANK_AND_MEDAL
  $A5F3: A9 00     LDA #$00              
  $A5F5: 85 33     STA $33               
  $A5F7: A9 27     LDA #$27               ; '''
  $A5F9: 85 35     STA $35               
  $A5FB: A9 11     LDA #$11              
  $A5FD: 85 34     STA $34               
  $A5FF: A9 17     LDA #$17              
  $A601: 85 36     STA $36               
  $A603: 20 63 C1  JSR L_C163            
  $A606: 20 F7 A8  JSR L_A8F7            
  $A609: A9 B4     LDA #$B4              
  $A60B: 85 FB     STA $FB               
  $A60D: A9 01     LDA #$01              
  $A60F: 20 BF C4  JSR L_C4BF            
  $A612: A9 1B     LDA #$1B              
  $A614: 8D 11 D0  STA VIC_CTRL1         
  $A617: 20 C3 BB  JSR L_BBC3            
  $A61A: 20 F6 C4  JSR L_C4F6            
  $A61D: AD 57 CF  LDA MISSION_REGION    
  $A620: D0 08     BNE L_A62A            
  $A622: A9 00     LDA #$00              
  $A624: 8D 3A CF  STA PILOT_STATUS      
  $A627: 4C 06 A7  JMP L_A706            
L_A62A:
  $A62A: AD 3A CF  LDA PILOT_STATUS      
  $A62D: F0 03     BEQ L_A632            
  $A62F: 4C 06 A7  JMP L_A706            
L_A632:
  $A632: 20 17 C1  JSR L_C117            
  $A635: AD 4B CF  LDA PILOT_RANK        
  $A638: C9 06     CMP #$06              
  $A63A: F0 49     BEQ L_A685            
  $A63C: AD 55 CF  LDA $CF55             
  $A63F: C9 63     CMP #$63               ; 'c'
  $A641: F0 4F     BEQ L_A692            
  $A643: A5 FE     LDA $FE               
  $A645: D0 58     BNE L_A69F            
  $A647: A5 FF     LDA $FF               
  $A649: C9 FF     CMP #$FF              
  $A64B: D0 52     BNE L_A69F            
  $A64D: AD 7E A9  LDA D_A97E            
  $A650: D0 03     BNE L_A655            
  $A652: 4C BC A6  JMP L_A6BC            
L_A655:
  $A655: AD 8C CF  LDA OUTCOME_CODE      
  $A658: C9 03     CMP #$03              
  $A65A: D0 03     BNE L_A65F            
  $A65C: 4C BC A6  JMP L_A6BC            
L_A65F:
  $A65F: 20 5D A7  JSR NG_UNPACK_BQ_SCENE2
  $A662: 20 27 BC  JSR L_BC27            
  $A665: 20 F3 A8  JSR L_A8F3            
L_A668:
  $A668: C9 05     CMP #$05              
  $A66A: 90 04     BCC L_A670            
  $A66C: E9 05     SBC #$05              
  $A66E: B0 F8     BCS L_A668            
L_A670:
  $A670: AE 93 CF  LDX $CF93             
  $A673: E0 02     CPX #$02              
  $A675: 90 02     BCC L_A679            
  $A677: 69 04     ADC #$04              
L_A679:
  $A679: 0A        ASL A                 
  $A67A: A8        TAY                   
  $A67B: B9 C1 B4  LDA D_B4C1,Y          
  $A67E: AA        TAX                   
  $A67F: B9 C2 B4  LDA D_B4C2,Y          
  $A682: 4C D6 A6  JMP L_A6D6            
L_A685:
  $A685: 20 26 A7  JSR NG_UNPACK_BQ_SCENE1
  $A688: 20 27 BC  JSR L_BC27            
  $A68B: A2 21     LDX #$21               ; '!'
  $A68D: A9 B1     LDA #$B1              
  $A68F: 4C D6 A6  JMP L_A6D6            
L_A692:
  $A692: 20 26 A7  JSR NG_UNPACK_BQ_SCENE1
  $A695: 20 27 BC  JSR L_BC27            
  $A698: A2 AD     LDX #$AD              
  $A69A: A9 B1     LDA #$B1              
  $A69C: 4C D6 A6  JMP L_A6D6            
L_A69F:
  $A69F: 20 26 A7  JSR NG_UNPACK_BQ_SCENE1
  $A6A2: 20 27 BC  JSR L_BC27            
  $A6A5: 20 F3 A8  JSR L_A8F3            
L_A6A8:
  $A6A8: C9 05     CMP #$05              
  $A6AA: 90 04     BCC L_A6B0            
  $A6AC: E9 05     SBC #$05              
  $A6AE: B0 F8     BCS L_A6A8            
L_A6B0:
  $A6B0: 0A        ASL A                 
  $A6B1: A8        TAY                   
  $A6B2: B9 31 B2  LDA D_B231,Y          
  $A6B5: AA        TAX                   
  $A6B6: B9 32 B2  LDA D_B232,Y          
  $A6B9: 4C D6 A6  JMP L_A6D6            
L_A6BC:
  $A6BC: 20 A4 A7  JSR NG_UNPACK_BQ_BASE 
  $A6BF: 20 27 BC  JSR L_BC27            
  $A6C2: 20 F3 A8  JSR L_A8F3            
L_A6C5:
  $A6C5: C9 07     CMP #$07              
  $A6C7: 90 04     BCC L_A6CD            
  $A6C9: E9 07     SBC #$07              
  $A6CB: B0 F8     BCS L_A6C5            
L_A6CD:
  $A6CD: 0A        ASL A                 
  $A6CE: A8        TAY                   
  $A6CF: B9 9B B8  LDA D_B89B,Y          
  $A6D2: AA        TAX                   
  $A6D3: B9 9C B8  LDA D_B89C,Y          
L_A6D6:
  $A6D6: 20 53 C1  JSR L_C153            
  $A6D9: A9 00     LDA #$00              
  $A6DB: 85 33     STA $33               
  $A6DD: A9 27     LDA #$27               ; '''
  $A6DF: 85 35     STA $35               
  $A6E1: A9 14     LDA #$14              
  $A6E3: 85 34     STA $34               
  $A6E5: A9 17     LDA #$17              
  $A6E7: 85 36     STA $36               
  $A6E9: 20 63 C1  JSR L_C163            
  $A6EC: 20 05 BC  JSR L_BC05            
  $A6EF: A9 02     LDA #$02              
  $A6F1: 8D 05 B1  STA D_B105            
  $A6F4: 20 F7 A8  JSR L_A8F7            
  $A6F7: A9 D2     LDA #$D2              
  $A6F9: 85 FB     STA $FB               
  $A6FB: A9 01     LDA #$01              
  $A6FD: 20 BF C4  JSR L_C4BF            
  $A700: 20 C3 BB  JSR L_BBC3            
  $A703: 20 F6 C4  JSR L_C4F6            
L_A706:
  $A706: AD 3A CF  LDA PILOT_STATUS      
  $A709: F0 07     BEQ L_A712            
  $A70B: A9 01     LDA #$01              
  $A70D: 8D 3A CF  STA PILOT_STATUS      
  $A710: D0 0C     BNE L_A71E            
L_A712:
  $A712: AD 55 CF  LDA $CF55             
  $A715: C9 63     CMP #$63               ; 'c'
  $A717: 90 05     BCC L_A71E            
  $A719: A9 02     LDA #$02              
  $A71B: 8D 3A CF  STA PILOT_STATUS      
L_A71E:
  $A71E: A2 09     LDX #$09              
  $A720: 20 52 C6  JSR NG_LOAD_FILE_BY_IDX
  $A723: 4C 00 09  JMP $0900             
NG_UNPACK_BQ_SCENE1:
  $A726: 20 A4 A7  JSR NG_UNPACK_BQ_BASE 
  $A729: 18        CLC                   
  $A72A: AD 03 0C  LDA $0C03             
  $A72D: 69 00     ADC #$00              
  $A72F: 85 18     STA $18               
  $A731: AD 04 0C  LDA $0C04             
  $A734: 69 0C     ADC #$0C              
  $A736: 85 19     STA $19               
  $A738: A9 00     LDA #$00              
  $A73A: 85 FC     STA $FC               
  $A73C: A9 70     LDA #$70               ; 'p'
  $A73E: 85 FD     STA $FD               
  $A740: A0 00     LDY #$00              
L_A742:
  $A742: B1 18     LDA ($18),Y           
  $A744: 91 FC     STA ($FC),Y           
  $A746: C8        INY                   
  $A747: D0 F9     BNE L_A742            
  $A749: E6 FD     INC $FD               
  $A74B: E6 19     INC $19               
  $A74D: A5 FD     LDA $FD               
  $A74F: C9 90     CMP #$90              
  $A751: 90 EF     BCC L_A742            
  $A753: A2 00     LDX #$00              
  $A755: A9 70     LDA #$70               ; 'p'
  $A757: 20 74 C5  JSR NG_RLE_DECOMPRESS 
  $A75A: 4C CE A7  JMP NG_XOR_BQ_DELTA   
NG_UNPACK_BQ_SCENE2:
  $A75D: 20 A4 A7  JSR NG_UNPACK_BQ_BASE 
  $A760: 18        CLC                   
  $A761: AD 03 0C  LDA $0C03             
  $A764: 69 00     ADC #$00              
  $A766: 85 FC     STA $FC               
  $A768: AD 04 0C  LDA $0C04             
  $A76B: 69 0C     ADC #$0C              
  $A76D: 85 FD     STA $FD               
  $A76F: 18        CLC                   
  $A770: A0 03     LDY #$03              
  $A772: B1 FC     LDA ($FC),Y           
  $A774: 65 FC     ADC $FC               
  $A776: 85 18     STA $18               
  $A778: C8        INY                   
  $A779: B1 FC     LDA ($FC),Y           
  $A77B: 65 FD     ADC $FD               
  $A77D: 85 19     STA $19               
  $A77F: A9 00     LDA #$00              
  $A781: 85 FC     STA $FC               
  $A783: A9 70     LDA #$70               ; 'p'
  $A785: 85 FD     STA $FD               
  $A787: A0 00     LDY #$00              
L_A789:
  $A789: B1 18     LDA ($18),Y           
  $A78B: 91 FC     STA ($FC),Y           
  $A78D: C8        INY                   
  $A78E: D0 F9     BNE L_A789            
  $A790: E6 FD     INC $FD               
  $A792: E6 19     INC $19               
  $A794: A5 FD     LDA $FD               
  $A796: C9 90     CMP #$90              
  $A798: 90 EF     BCC L_A789            
  $A79A: A2 00     LDX #$00              
  $A79C: A9 70     LDA #$70               ; 'p'
  $A79E: 20 74 C5  JSR NG_RLE_DECOMPRESS 
  $A7A1: 4C CE A7  JMP NG_XOR_BQ_DELTA   
NG_UNPACK_BQ_BASE:
  $A7A4: A9 00     LDA #$00              
  $A7A6: 85 18     STA $18               
  $A7A8: A9 0C     LDA #$0C              
  $A7AA: 85 19     STA $19               
  $A7AC: A9 00     LDA #$00              
  $A7AE: 85 FC     STA $FC               
  $A7B0: A9 40     LDA #$40               ; '@'
  $A7B2: 85 FD     STA $FD               
  $A7B4: A0 00     LDY #$00              
L_A7B6:
  $A7B6: B1 18     LDA ($18),Y           
  $A7B8: 91 FC     STA ($FC),Y           
  $A7BA: C8        INY                   
  $A7BB: D0 F9     BNE L_A7B6            
  $A7BD: E6 19     INC $19               
  $A7BF: E6 FD     INC $FD               
  $A7C1: A5 FD     LDA $FD               
  $A7C3: C9 60     CMP #$60               ; '`'
  $A7C5: 90 EF     BCC L_A7B6            
  $A7C7: A2 00     LDX #$00              
  $A7C9: A9 40     LDA #$40               ; '@'
  $A7CB: 4C 74 C5  JMP NG_RLE_DECOMPRESS 
NG_XOR_BQ_DELTA:
  $A7CE: A9 00     LDA #$00              
  $A7D0: 85 18     STA $18               
  $A7D2: A9 70     LDA #$70               ; 'p'
  $A7D4: 85 19     STA $19               
  $A7D6: A9 00     LDA #$00              
  $A7D8: 85 FC     STA $FC               
  $A7DA: A9 40     LDA #$40               ; '@'
  $A7DC: 85 FD     STA $FD               
  $A7DE: A0 00     LDY #$00              
L_A7E0:
  $A7E0: B1 18     LDA ($18),Y           
  $A7E2: 51 FC     EOR ($FC),Y           
  $A7E4: 91 FC     STA ($FC),Y           
  $A7E6: C8        INY                   
  $A7E7: D0 F7     BNE L_A7E0            
  $A7E9: E6 19     INC $19               
  $A7EB: E6 FD     INC $FD               
  $A7ED: A5 FD     LDA $FD               
  $A7EF: C9 68     CMP #$68               ; 'h'
  $A7F1: 90 ED     BCC L_A7E0            
  $A7F3: 60        RTS                   
L_A7F4:
  $A7F4: 8D 45 A8  STA D_A845            
  $A7F7: 85 E5     STA $E5               
  $A7F9: 8C 44 A8  STY D_A844            
  $A7FC: C9 09     CMP #$09              
  $A7FE: 90 03     BCC L_A803            
  $A800: 18        CLC                   
  $A801: 90 3D     BCC L_A840            
L_A803:
  $A803: B9 46 A8  LDA D_A846,Y          
  $A806: 85 E6     STA $E6               
  $A808: B9 4B A8  LDA D_A84B,Y          
  $A80B: 85 E7     STA $E7               
  $A80D: 20 49 C0  JSR L_C049            
  $A810: A9 09     LDA #$09              
  $A812: 85 E5     STA $E5               
  $A814: A5 E8     LDA $E8               
  $A816: 85 E6     STA $E6               
  $A818: A5 E9     LDA $E9               
  $A81A: 85 E7     STA $E7               
  $A81C: 20 50 A8  JSR L_A850            
  $A81F: 18        CLC                   
  $A820: AC 44 A8  LDY D_A844            
  $A823: B9 46 A8  LDA D_A846,Y          
  $A826: 65 E6     ADC $E6               
  $A828: 85 E6     STA $E6               
  $A82A: B9 4B A8  LDA D_A84B,Y          
  $A82D: 65 E7     ADC $E7               
  $A82F: 85 E7     STA $E7               
  $A831: AD 53 CF  LDA $CF53             
  $A834: C5 E6     CMP $E6               
  $A836: AD 54 CF  LDA $CF54             
  $A839: E5 E7     SBC $E7               
  $A83B: 90 03     BCC L_A840            
  $A83D: EE 45 A8  INC D_A845            
L_A840:
  $A840: AD 45 A8  LDA D_A845            
  $A843: 60        RTS                   
D_A844:
  $A844:  .byte $00                                    ; |.|
D_A845:
  $A845:  .byte $00                                    ; |.|
D_A846:
  $A846:  .byte $1E, $46, $73, $A5, $DC                ; |.Fs..|
D_A84B:
  $A84B:  .byte $00, $00, $00, $00, $00                ; |.....|
L_A850:
  $A850: 20 49 C0  JSR L_C049            
  $A853: 20 5F A8  JSR L_A85F            
  $A856: A5 E8     LDA $E8               
  $A858: 85 E6     STA $E6               
  $A85A: A5 E9     LDA $E9               
  $A85C: 85 E7     STA $E7               
  $A85E: 60        RTS                   
L_A85F:
  $A85F: 46 EA     LSR $EA               
  $A861: 66 E9     ROR $E9               
  $A863: 66 E8     ROR $E8               
  $A865: 46 EA     LSR $EA               
  $A867: 66 E9     ROR $E9               
  $A869: 66 E8     ROR $E8               
  $A86B: 46 EA     LSR $EA               
  $A86D: 66 E9     ROR $E9               
  $A86F: 66 E8     ROR $E8               
  $A871: 60        RTS                   
L_A872:
  $A872: 38        SEC                   
  $A873: AD 36 CF  LDA $CF36             
  $A876: ED 38 CF  SBC $CF38             
  $A879: 85 FC     STA $FC               
  $A87B: AD 37 CF  LDA $CF37             
  $A87E: ED 39 CF  SBC $CF39             
  $A881: 85 FD     STA $FD               
  $A883: A5 FC     LDA $FC               
  $A885: 0A        ASL A                 
  $A886: 85 E8     STA $E8               
  $A888: A5 FD     LDA $FD               
  $A88A: 2A        ROL A                 
  $A88B: 85 E9     STA $E9               
  $A88D: A9 00     LDA #$00              
  $A88F: 2A        ROL A                 
  $A890: 85 EA     STA $EA               
  $A892: 18        CLC                   
  $A893: A5 E8     LDA $E8               
  $A895: 65 FC     ADC $FC               
  $A897: 85 E8     STA $E8               
  $A899: A5 E9     LDA $E9               
  $A89B: 65 FD     ADC $FD               
  $A89D: 85 E9     STA $E9               
  $A89F: A5 EA     LDA $EA               
  $A8A1: 69 00     ADC #$00              
  $A8A3: 85 EA     STA $EA               
  $A8A5: 06 E8     ASL $E8               
  $A8A7: 26 E9     ROL $E9               
  $A8A9: 26 EA     ROL $EA               
  $A8AB: 06 E8     ASL $E8               
  $A8AD: 26 E9     ROL $E9               
  $A8AF: 26 EA     ROL $EA               
  $A8B1: 06 E8     ASL $E8               
  $A8B3: 26 E9     ROL $E9               
  $A8B5: 26 EA     ROL $EA               
  $A8B7: 18        CLC                   
  $A8B8: A5 E8     LDA $E8               
  $A8BA: 65 FC     ADC $FC               
  $A8BC: 85 E8     STA $E8               
  $A8BE: A5 E9     LDA $E9               
  $A8C0: 65 FD     ADC $FD               
  $A8C2: 85 E9     STA $E9               
  $A8C4: A5 EA     LDA $EA               
  $A8C6: 69 00     ADC #$00              
  $A8C8: 85 EA     STA $EA               
  $A8CA: 06 E8     ASL $E8               
  $A8CC: 26 E9     ROL $E9               
  $A8CE: 26 EA     ROL $EA               
  $A8D0: 06 E8     ASL $E8               
  $A8D2: 26 E9     ROL $E9               
  $A8D4: 26 EA     ROL $EA               
  $A8D6: 38        SEC                   
  $A8D7: A2 FF     LDX #$FF              
L_A8D9:
  $A8D9: A5 E8     LDA $E8               
  $A8DB: ED 36 CF  SBC $CF36             
  $A8DE: 85 E8     STA $E8               
  $A8E0: A5 E9     LDA $E9               
  $A8E2: ED 37 CF  SBC $CF37             
  $A8E5: 85 E9     STA $E9               
  $A8E7: A5 EA     LDA $EA               
  $A8E9: E9 00     SBC #$00              
  $A8EB: 85 EA     STA $EA               
  $A8ED: E8        INX                   
  $A8EE: B0 E9     BCS L_A8D9            
  $A8F0: A9 00     LDA #$00              
  $A8F2: 60        RTS                   
L_A8F3:
  $A8F3: AD 1B D4  LDA SID_OSC3          
  $A8F6: 60        RTS                   
L_A8F7:
  $A8F7: 20 17 C1  JSR L_C117            
  $A8FA: A2 05     LDX #$05              
  $A8FC: A9 B1     LDA #$B1              
  $A8FE: 20 53 C1  JSR L_C153            
  $A901: A9 07     LDA #$07              
  $A903: 85 33     STA $33               
  $A905: A9 27     LDA #$27               ; '''
  $A907: 85 35     STA $35               
  $A909: A9 18     LDA #$18              
  $A90B: 85 34     STA $34               
  $A90D: 85 36     STA $36               
  $A90F: 4C 63 C1  JMP L_C163            
D_A912:
  $A912:  .byte $04, $07, $08, $08                     ; |....|
D_A916:
  $A916:  .byte $03, $05, $07, $06                     ; |....|
D_A91A:
  $A91A:  .byte $03, $03, $04, $05                     ; |....|
D_A91E:
  $A91E:  .byte $02, $02, $02, $03                     ; |....|
D_A922:
  $A922:  .byte $7D, $64, $64                          ; |}dd|
D_A925:
  $A925:  .byte $0A, $10, $10                          ; |...|
D_A928:
  $A928:  .byte $00, $00, $00                          ; |...|
D_A92B:
  $A92B:  .byte $0A, $18, $18                          ; |...|
D_A92E:
  $A92E:  .byte $00, $00, $00                          ; |...|
D_A931:
  $A931:  .byte $D3, $D8, $D8                          ; |...|
D_A934:
  $A934:  .byte $FF, $FF, $FF                          ; |...|
D_A937:
  $A937:  .byte $08, $08, $0A, $0C, $0D                ; |.....|
D_A93C:
  $A93C:  .byte $08, $0A, $0C                          ; |...|
D_A93F:
  $A93F:  .byte $07, $09                               ; |..|
D_A941:
  $A941:  .byte $01, $02, $02                          ; |...|
D_A944:
  $A944:  .byte $08, $0A, $0C                          ; |...|
D_A947:
  $A947:  .byte $08, $0A, $0C                          ; |...|
D_A94A:
  $A94A:  .byte $08, $06, $04, $02                     ; |....|
D_A94E:
  $A94E:  .byte $02, $05, $0A, $14, $28, $63           ; |....(c|
D_A954:
  $A954:  .byte $28, $96, $4A, $D5, $40, $98           ; |(.J.@.|
D_A95A:
  $A95A:  .byte $00, $00, $01, $02, $06, $08           ; |......|
D_A960:
  $A960:  .byte $0F, $14, $17, $1A, $1C, $16           ; |......|
D_A966:
  $A966:  .byte $00, $00, $00, $00, $00, $01, $01, $01 ; |........|
  $A96E:  .byte $01, $01, $00, $00, $00, $00, $00, $01 ; |........|
  $A976:  .byte $01, $01, $00, $00, $00, $01, $00      ; |.......|
D_A97D:
  $A97D:  .byte $00                                    ; |.|
D_A97E:
  $A97E:  .byte $00, $01                               ; |..|
  $A980:  .text "If this had been a REAL mission, "
  $A9A1:  .byte $00, $01                               ; |..|
  $A9A3:  .text " would now be dead."
  $A9B6:  .byte $00, $01                               ; |..|
  $A9B8:  .text " The mission was a success!"
  $A9D3:  .byte $00, $01                               ; |..|
  $A9D5:  .text " The mission was not accomplished."
  $A9F7:  .byte $00, $01                               ; |..|
  $A9F9:  .text " was killed in action after accomplishin"
  $AA21:  .text "g his mission."
  $AA2F:  .byte $00, $01                               ; |..|
  $AA31:  .text " died in the line of duty."
  $AA4B:  .byte $00, $01                               ; |..|
  $AA4D:  .text "After an embarrassing international inci"
  $AA75:  .text "dent, "
  $AA7B:  .byte $00, $01                               ; |..|
  $AA7D:  .text " returned to his squadron."
  $AA97:  .byte $00, $01                               ; |..|
  $AA99:  .text " survived ejection after successfully ac"
  $AAC1:  .text "hieving his mission objective."
  $AADF:  .byte $00, $01                               ; |..|
  $AAE1:  .text " survived ejection but failed to accompl"
  $AB09:  .text "ish the mission."
  $AB19:  .byte $00, $01                               ; |..|
  $AB1B:  .text " landed safely but failed to accomplish "
  $AB43:  .text "his assigned objective."
  $AB5A:  .byte $00, $01                               ; |..|
  $AB5C:  .text " landed safely and accomplished his miss"
  $AB84:  .byte $69, $6F, $6E, $21, $00, $01           ; |ion!..|
  $AB8A:  .text " The performance rating for this mission"
  $ABB2:  .byte $20, $77, $61, $73, $20, $00, $01, $2E ; | was ...|
  $ABBA:  .byte $20, $00, $01                          ; | ..|
  $ABBD:  .text "One enemy plane was shot down. "
  $ABDC:  .byte $00, $01                               ; |..|
  $ABDE:  .text " enemy planes were shot down. "
  $ABFC:  .byte $00, $01                               ; |..|
  $ABFE:  .text "In a rare display of dogfighting skill, "
  $AC26:  .byte $00, $01                               ; |..|
  $AC28:  .text " enemy planes were shot down during this"
  $AC50:  .text " mission, making the pilot a one-mission"
  $AC78:  .text " ace! "
  $AC7E:  .byte $00, $01                               ; |..|
  $AC80:  .text "The stealth performance rating for this "
  $ACA8:  .text "mission was "
  $ACB4:  .byte $00, $01, $25, $2E, $20, $00, $01      ; |..%. ..|
  $ACBB:  .text "USAF command appreciated the effort put "
  $ACE3:  .text "forth to hit the "
  $ACF4:  .byte $00, $01                               ; |..|
  $ACF6:  .text " additional ground targets."
  $AD11:  .byte $00, $01                               ; |..|
  $AD13:  .text "additional ground target."
  $AD2C:  .byte $00, $01                               ; |..|
  $AD2E:  .text "One additional ground target was hit. Th"
  $AD56:  .text "e Soviet UN Ambassador attempted to emba"
  $AD7E:  .text "rrass the USA with photos of the destroy"
  $ADA6:  .text "ed installation."
  $ADB6:  .byte $00, $01                               ; |..|
  $ADB8:  .text " additional ground targets were hit. The"
  $ADE0:  .text " American President was plagued with que"
  $AE08:  .text "stions about the enormous amounts of dam"
  $AE30:  .text "age inflicted."
  $AE3E:  .byte $00, $01, $A0, $F7, $E1, $F3, $A0, $E1 ; |........|
  $AE46:  .byte $F7, $E1, $F2, $E4, $E5, $E4, $A0, $F4 ; |........|
  $AE4E:  .byte $E8, $E5, $A0, $C1, $C9, $D2, $CD, $C1 ; |........|
  $AE56:  .byte $CE, $A7, $F3, $A0, $CD, $C5, $C4, $C1 ; |........|
  $AE5E:  .byte $CC                                    ; |.|
  $AE5F:  .text " for exceptional mission performance. "
  $AE85:  .byte $00, $01                               ; |..|
  $AE87:  .text " was awarded the BRONZE STAR for valor i"
  $AEAF:  .text "n the line of duty. "
  $AEC3:  .byte $00, $01                               ; |..|
  $AEC5:  .text " was awarded the SILVER STAR for heroism"
  $AEED:  .text " while flying a combat mission. "
  $AF0D:  .byte $00, $01                               ; |..|
  $AF0F:  .text " was awarded the DISTINGUISHED FLYING CR"
  $AF37:  .text "OSS for valor and heroism on a combat mi"
  $AF5F:  .text "ssion. "
  $AF66:  .byte $00, $01                               ; |..|
  $AF68:  .text " was awarded the CONGRESSIONAL MEDAL OF "
  $AF90:  .text "HONOR,"
  $AF96:  .byte $A0, $C1, $ED, $E5, $F2, $E9, $E3, $E1 ; |........|
  $AF9E:  .byte $A7, $F3, $A0, $E7, $F2, $E5, $E1, $F4 ; |........|
  $AFA6:  .byte $E5, $F3, $F4, $A0, $ED, $E9, $EC, $E9 ; |........|
  $AFAE:  .byte $F4, $E1, $F2, $F9, $A0, $E4, $E5, $E3 ; |........|
  $AFB6:  .byte $EF, $F2, $E1, $F4, $E9, $EF, $EE, $AC ; |........|
  $AFBE:  .text " for heroism above and beyond the call o"
  $AFE6:  .text "f duty. "
  $AFEE:  .byte $00, $01                               ; |..|
  $AFF0:  .text " remained at his present rank."
  $B00E:  .byte $00, $01                               ; |..|
  $B010:  .text " was promoted to FIRST LIEUTENANT."
  $B032:  .byte $00, $01                               ; |..|
  $B034:  .text " was promoted to CAPTAIN."
  $B04D:  .byte $00, $01                               ; |..|
  $B04F:  .text " was promoted to MAJOR."
  $B066:  .byte $00, $01                               ; |..|
  $B068:  .text " was promoted to LIEUTENANT COLONEL."
  $B08C:  .byte $00, $01                               ; |..|
  $B08E:  .text " was promoted to full COLONEL."
  $B0AC:  .byte $00, $01                               ; |..|
  $B0AE:  .text " flew 99 missions with a great record. H"
  $B0D6:  .text "e gets a final promotion to BRIGADIER GE"
  $B0FE:  .text "NERAL."
  $B104:  .byte $00                                    ; |.|
D_B105:
  $B105:  .byte $02                                    ; |.|
  $B106:  .text "Press trigger to continue."
  $B120:  .byte $00, $01                               ; |..|
  $B122:  .text "-Sierra Hotel, a real general!"
  $B140:  .byte $0D                                    ; |.|
  $B141:  .text "-Man, that silver star is blinding me."
  $B167:  .byte $0D                                    ; |.|
  $B168:  .text "-Can you walk on water too?"
  $B183:  .byte $0D                                    ; |.|
  $B184:  .text "-Have fun flying a desk at the Pentagon!"
  $B1AC:  .byte $00, $01                               ; |..|
  $B1AE:  .text "- Wow, you survived 99 missions!"
  $B1CE:  .byte $0D                                    ; |.|
  $B1CF:  .text "- Gonna be flying a desk now?"
  $B1EC:  .byte $0D                                    ; |.|
  $B1ED:  .text "- Lined up a nice, quiet airline job?"
  $B212:  .byte $0D, $AD, $A0, $D7, $E5, $A7, $EC, $EC ; |........|
  $B21A:  .byte $A0, $ED, $E9, $F3, $F3, $A0, $F9, $EF ; |........|
  $B222:  .byte $F5, $A0, $E1, $F2, $EF, $F5, $EE, $E4 ; |........|
  $B22A:  .byte $A0, $E8, $E5, $F2, $E5, $AE, $00      ; |.......|
D_B231:
  $B231:  .byte $3B                                    ; |;|
D_B232:
  $B232:  .byte $B2, $B0, $B2, $3F, $B3, $AE, $B3, $3D ; |...?...=|
  $B23A:  .byte $B4, $01, $AD, $A0, $C4, $F2, $E9, $EE ; |........|
  $B242:  .byte $EB, $A0, $F5, $F0, $AC, $A0, $E9, $F4 ; |........|
  $B24A:  .byte $A7, $F3, $A0, $F0, $E1, $F2, $F4, $F9 ; |........|
  $B252:  .byte $A0, $F4, $E9, $ED, $E5, $AE, $0D, $AD ; |........|
  $B25A:  .byte $A0, $CC, $E5, $F4, $A7, $F3, $A0, $F4 ; |........|
  $B262:  .byte $F2, $F9, $A0, $E3, $E1, $F2, $F2, $E9 ; |........|
  $B26A:  .byte $E5, $F2, $A0, $EC, $E1, $EE, $E4, $E9 ; |........|
  $B272:  .byte $EE, $E7, $F3, $A0, $EF, $EE, $A0, $F4 ; |........|
  $B27A:  .byte $E8, $E5, $A0, $E2, $E1, $F2, $A1, $0D ; |........|
  $B282:  .text "- Burrppp."
  $B28C:  .byte $0D                                    ; |.|
  $B28D:  .text "- Who used my scarf as a bar rag?!"
  $B2AF:  .byte $00, $01                               ; |..|
  $B2B1:  .text "- Big pucker factor mission, huh?"
  $B2D2:  .byte $0D, $AD, $A0, $CC, $E5, $F4, $A7, $F3 ; |........|
  $B2DA:  .byte $A0, $F0, $E1, $F2, $F4, $F9, $A0, $A7 ; |........|
  $B2E2:  .byte $F4, $E9, $EC, $EC, $A0, $F7, $E5, $A0 ; |........|
  $B2EA:  .byte $E4, $F2, $EF, $F0, $A1, $0D           ; |......|
  $B2F0:  .text "- Have another on Mikoyan-Gurevich..."
  $B315:  .byte $0D                                    ; |.|
  $B316:  .text "- Got to have MiGs before you have aces."
  $B33E:  .byte $00, $01                               ; |..|
  $B340:  .text "- Drinks on the house tonight!"
  $B35E:  .byte $0D                                    ; |.|
  $B35F:  .text "- Even my lemonade?"
  $B372:  .byte $0D, $AD, $A0, $C7, $E9, $A7, $ED, $E5 ; |........|
  $B37A:  .byte $A0, $E1, $EE, $EF, $F4, $E8, $E5, $F2 ; |........|
  $B382:  .byte $AC, $A0, $CA, $E1, $E3, $EB, $AE, $0D ; |........|
  $B38A:  .byte $AD, $A0, $D9, $EF, $F5, $A7, $F2, $E5 ; |........|
  $B392:  .byte $A0, $F4, $E8, $E5, $A0, $EE, $E5, $F7 ; |........|
  $B39A:  .byte $A0, $D3, $F4, $E5, $F6, $E5, $A0, $C3 ; |........|
  $B3A2:  .byte $E1, $EE, $F9, $EF, $EE, $AC, $A0, $E8 ; |........|
  $B3AA:  .byte $F5, $E8, $BF, $00, $01, $AD, $A0, $D4 ; |........|
  $B3B2:  .byte $E8, $E9, $EE, $EB, $A0, $F7, $E5, $A0 ; |........|
  $B3BA:  .byte $EF, $F5, $E7, $E8, $F4, $A7, $E1, $A0 ; |........|
  $B3C2:  .byte $F3, $E1, $EC, $F5, $F4, $E5, $A0, $E8 ; |........|
  $B3CA:  .byte $E9, $ED, $BF, $0D, $AD, $A0, $CE, $E1 ; |........|
  $B3D2:  .byte $E8, $AC, $A0, $E8, $E9, $F3, $A0, $E8 ; |........|
  $B3DA:  .byte $E5, $E1, $E4, $A7, $F3, $A0, $E2, $E9 ; |........|
  $B3E2:  .byte $E7, $A0, $E5, $EE, $EF, $F5, $E7, $E8 ; |........|
  $B3EA:  .byte $A0, $E1, $EC, $F2, $E5, $E1, $E4, $F9 ; |........|
  $B3F2:  .byte $AE, $0D                               ; |..|
  $B3F4:  .text "- Be even bigger tomorrow morning!"
  $B416:  .byte $0D, $AD, $A0, $C8, $E5, $A7, $F3, $A0 ; |........|
  $B41E:  .byte $F4, $EF, $EF, $A0, $E7, $EF, $EF, $E4 ; |........|
  $B426:  .byte $A0, $F4, $EF, $A0, $E5, $F6, $E5, $EE ; |........|
  $B42E:  .byte $A0, $EE, $E5, $E5, $E4, $A0, $E1, $A0 ; |........|
  $B436:  .byte $E3, $E8, $F5, $F4, $E5, $AE, $00, $01 ; |........|
  $B43E:  .text "- Time for a toast!"
  $B451:  .byte $0D                                    ; |.|
  $B452:  .text "- Wait a minute, the enemy was toast."
  $B477:  .byte $0D, $AD, $A0, $C8, $EF, $F7, $A0, $A7 ; |........|
  $B47F:  .byte $E2, $EF, $F5, $F4, $A0, $E1, $A0, $F2 ; |........|
  $B487:  .byte $EF, $F5, $EE, $E4, $A0, $EF, $E6, $A0 ; |........|
  $B48F:  .byte $CB, $E1, $ED, $E9, $EB, $E1, $FA, $E5 ; |........|
  $B497:  .byte $F3, $BF, $0D, $AD, $A0, $CE, $E1, $E8 ; |........|
  $B49F:  .byte $AC, $A0, $E3, $F2, $E1, $F3, $E8, $E9 ; |........|
  $B4A7:  .byte $EE, $A7, $A0, $E9, $EE, $F4, $EF, $A0 ; |........|
  $B4AF:  .byte $A7, $E5, $ED, $A0, $E7, $EF, $F4, $A0 ; |........|
  $B4B7:  .byte $EE, $EF, $A0, $F3, $F4, $F9, $EC, $E5 ; |........|
  $B4BF:  .byte $AE, $00                               ; |..|
D_B4C1:
  $B4C1:  .byte $D5                                    ; |.|
D_B4C2:
  $B4C2:  .byte $B4, $1B, $B5, $81, $B5, $E1, $B5, $3E ; |.......>|
  $B4CA:  .byte $B6, $AF, $B6, $09, $B7, $6C, $B7, $CC ; |.....l..|
  $B4D2:  .byte $B7, $3A, $B8, $01, $AD, $A0, $D9, $EF ; |.:......|
  $B4DA:  .byte $F5, $A7, $F2, $E5, $A0, $F4, $EF, $E4 ; |........|
  $B4E2:  .byte $E1, $F9, $A7, $F3, $A0, $C1, $E3, $E5 ; |........|
  $B4EA:  .byte $AD, $EF, $E6, $AD, $F4, $E8, $E5, $AD ; |........|
  $B4F2:  .byte $C2, $E1, $F3, $E5, $BF, $0D           ; |......|
  $B4F8:  .text "- Have another, hotshot."
  $B510:  .byte $0D                                    ; |.|
  $B511:  .text "- Burrpp!"
  $B51A:  .byte $00, $01                               ; |..|
  $B51C:  .text "- Gonna slouch yer way to 99, eh?"
  $B53D:  .byte $0D                                    ; |.|
  $B53E:  .text "- Naw, he just needs his baby sleep."
  $B562:  .byte $0D                                    ; |.|
  $B563:  .text "- Rested up for the next one?"
  $B580:  .byte $00, $01                               ; |..|
  $B582:  .text "- Smooth mission this time, huh?"
  $B5A2:  .byte $0D, $AD, $A0, $C8, $E5, $F9, $AC, $A0 ; |........|
  $B5AA:  .byte $F4, $E8, $E5, $A0, $ED, $E1, $EE, $A7 ; |........|
  $B5B2:  .byte $F3, $A0, $EE, $E1, $ED, $E5, $A0, $E9 ; |........|
  $B5BA:  .byte $F3, $A0, $D3, $E9, $EC, $EB, $AE, $0D ; |........|
  $B5C2:  .text "- So, okay Silk, have another!"
  $B5E0:  .byte $00, $01                               ; |..|
  $B5E2:  .text "- Heard you had a quiet time."
  $B5FF:  .byte $0D                                    ; |.|
  $B600:  .text "- Catching up on your sleep?"
  $B61C:  .byte $0D                                    ; |.|
  $B61D:  .text "- Naw, his snoring wakes him up!"
  $B63D:  .byte $00, $01                               ; |..|
  $B63F:  .text "- Too bad it was so quiet up there."
  $B662:  .byte $0D                                    ; |.|
  $B663:  .text "- Think the baddies need invitations?"
  $B688:  .byte $0D, $AD, $A0, $D4, $E8, $E5, $F9, $A7 ; |........|
  $B690:  .byte $F2, $E5, $A0, $EA, $F5, $F3, $F4, $A0 ; |........|
  $B698:  .byte $E6, $EC, $F9, $E9, $EE, $E7, $A0, $D7 ; |........|
  $B6A0:  .byte $E8, $E9, $F3, $EB, $E5, $F9, $A0, $C4 ; |........|
  $B6A8:  .byte $E5, $EC, $F4, $E1, $F3, $AE, $00, $01 ; |........|
  $B6B0:  .text "- Glad to have you back!"
  $B6C8:  .byte $0D                                    ; |.|
  $B6C9:  .text "- Love that pucker factor, eh?"
  $B6E7:  .byte $0D                                    ; |.|
  $B6E8:  .text "- One outstanding piece of work."
  $B708:  .byte $00, $01                               ; |..|
  $B70A:  .text "- Another notch in the gunbelt."
  $B729:  .byte $0D, $AD, $A0, $D7, $E5, $EC, $EC, $AC ; |........|
  $B731:  .byte $A0, $F4, $E8, $E5, $F9, $A0, $E3, $E1 ; |........|
  $B739:  .byte $EE, $A7, $F4, $A0, $E1, $EC, $EC, $A0 ; |........|
  $B741:  .byte $E2, $E5, $A0, $ED, $E9, $EC, $EB, $A0 ; |........|
  $B749:  .byte $F2, $F5, $EE, $F3, $AE, $0D           ; |......|
  $B74F:  .text "- Drink up and have another!"
  $B76B:  .byte $00, $01, $AD, $A0, $A7, $D7, $E1, $F9 ; |........|
  $B773:  .byte $A0, $F4, $EF, $A0, $E7, $EF, $AC, $A0 ; |........|
  $B77B:  .byte $ED, $E1, $EE, $A1, $0D                ; |.....|
  $B780:  .text "- Hey, leave some MiGs for the rest of u"
  $B7A8:  .byte $73, $21, $0D, $AD, $A0, $C6, $E5, $E5 ; |s!......|
  $B7B0:  .byte $EC, $E9, $EE, $A7, $A0, $EC, $E9, $EB ; |........|
  $B7B8:  .byte $E5, $A0, $E1, $A0, $F2, $E5, $E1, $EC ; |........|
  $B7C0:  .byte $A0, $F0, $E9, $EC, $EF, $F4, $A0, $F9 ; |........|
  $B7C8:  .byte $E5, $F4, $BF, $00, $01                ; |.....|
  $B7CD:  .text "- Love that pucker factor!"
  $B7E7:  .byte $0D, $AD, $A0, $C7, $EF, $EE, $EE, $E1 ; |........|
  $B7EF:  .byte $A7, $A0, $F7, $F2, $E9, $F4, $E5, $A0 ; |........|
  $B7F7:  .byte $F9, $E5, $F2, $A0, $ED, $E5, $ED, $EF ; |........|
  $B7FF:  .byte $E9, $F2, $F3, $A0, $EC, $E9, $EB, $E5 ; |........|
  $B807:  .byte $A0, $C3, $E8, $F5, $E3, $EB, $F9, $BF ; |........|
  $B80F:  .byte $0D, $AD, $A0, $CE, $E1, $F7, $AC, $A0 ; |........|
  $B817:  .byte $E8, $E5, $A7, $F3, $A0, $E7, $EF, $EE ; |........|
  $B81F:  .byte $EE, $E1, $A0, $E2, $E5, $A0, $E1, $A0 ; |........|
  $B827:  .byte $ED, $EF, $F6, $E9, $E5, $A0, $EF, $E6 ; |........|
  $B82F:  .byte $A0, $F4, $E8, $E5, $A0, $F7, $E5, $E5 ; |........|
  $B837:  .byte $EB, $AE, $00, $01                     ; |....|
  $B83B:  .text "- He just earned man-of-the-month."
  $B85D:  .byte $0D, $AD, $A0, $D9, $EF, $F5, $A0, $E4 ; |........|
  $B865:  .byte $EF, $EE, $A7, $F4, $A0, $ED, $E5, $E1 ; |........|
  $B86D:  .byte $EE, $AE, $AE, $AE, $0D                ; |.....|
  $B872:  .text "- Yeap! The official Sierra Hotel scarf!"
  $B89A:  .byte $00                                    ; |.|
D_B89B:
  $B89B:  .byte $A9                                    ; |.|
D_B89C:
  $B89C:  .byte $B8, $D6, $B8, $FB, $B8, $1A, $B9, $42 ; |.......B|
  $B8A4:  .byte $B9, $69, $B9, $8E, $B9, $01, $0D      ; |.i.....|
  $B8AB:  .text "Gee, it can get downright nasty out ther"
  $B8D3:  .byte $65, $2E, $00, $01, $0D                ; |e....|
  $B8D8:  .text "Time for some more simulator time."
  $B8FA:  .byte $00, $01, $0D, $C8, $ED, $ED, $ED, $AC ; |........|
  $B902:  .byte $A0, $F7, $E8, $E5, $F2, $E5, $A7, $F3 ; |........|
  $B90A:  .byte $A0, $F4, $E8, $E1, $F4, $A0, $ED, $E1 ; |........|
  $B912:  .byte $EE, $F5, $E1, $EC, $AE, $AE, $AE, $00 ; |........|
  $B91A:  .byte $01, $0D                               ; |..|
  $B91C:  .text "The bad guys must be getting smarter."
  $B941:  .byte $00, $01, $0D                          ; |...|
  $B944:  .text "Time to quit this Whiskey Delta bit."
  $B968:  .byte $00, $01, $0D                          ; |...|
  $B96B:  .text "Working on a promo to wing weenie?"
  $B98D:  .byte $00, $01, $0D, $C4, $E1, $F2, $EE, $AE ; |........|
  $B995:  .byte $A0, $CE, $E5, $F8, $F4, $A0, $F4, $E9 ; |........|
  $B99D:  .byte $ED, $E5, $A0, $F4, $E8, $E5, $F9, $A7 ; |........|
  $B9A5:  .byte $F2, $E5, $A0, $E7, $EF, $EE, $EE, $E1 ; |........|
  $B9AD:  .byte $A0, $E2, $E5, $A0, $F4, $EF, $E1, $F3 ; |........|
  $B9B5:  .byte $F4, $AE, $00, $54, $64, $C4, $CC, $02 ; |...Td...|
  $B9BD:  .byte $3C, $64, $CC, $DC, $02, $C4, $F4, $AC ; |<d......|
  $B9C5:  .byte $B4, $02, $BC, $CC, $C4, $CC, $02, $2C ; |.......,|
  $B9CD:  .byte $DC, $8C, $DC, $01, $64, $A4, $7C, $8C ; |....d.|.|
  $B9D5:  .byte $01, $6C, $A4, $6C, $7C, $01, $8C, $A4 ; |.l.l|...|
  $B9DD:  .byte $64, $6C, $01, $00, $54, $64, $C4, $CC ; |dl..Td..|
  $B9E5:  .byte $02, $3C, $64, $CC, $DC, $02, $C4, $F4 ; |.<d.....|
  $B9ED:  .byte $AC, $B4, $02, $BC, $CC, $C4, $CC, $02 ; |........|
  $B9F5:  .byte $2C, $DC, $8C, $DC, $01, $64, $A4, $7C ; |,....d.||
  $B9FD:  .byte $8C, $01, $6C, $A4, $6C, $7C, $01, $8C ; |..l.l|..|
  $BA05:  .byte $A4, $64, $6C, $01, $00, $2C, $34, $04 ; |.dl..,4.|
  $BA0D:  .byte $EC, $02, $34, $3C, $04, $94, $02, $3C ; |..4<...<|
  $BA15:  .byte $44, $04, $84, $02, $44, $54, $04, $6C ; |D...DT.l|
  $BA1D:  .byte $02, $54, $6C, $04, $5C, $02, $6C, $B4 ; |.Tl.\.l.|
  $BA25:  .byte $04, $3C, $02, $94, $B4, $04, $4C, $02 ; |.<....L.|
  $BA2D:  .byte $B4, $D4, $04, $34, $02, $44, $54, $6C ; |...4.DTl|
  $BA35:  .byte $8C, $01, $54, $7C, $5C, $6C, $01, $6C ; |..T|\l.l|
  $BA3D:  .byte $94, $3C, $5C, $01, $94, $B4, $4C, $5C ; |.<\...L\|
  $BA45:  .byte $01, $B4, $DC, $34, $4C, $01, $3C, $44 ; |...4L.<D|
  $BA4D:  .byte $84, $94, $01, $00, $74, $94, $94, $A4 ; |....t...|
  $BA55:  .byte $02, $84, $8C, $84, $94, $02, $5C, $74 ; |......\t|
  $BA5D:  .byte $9C, $A4, $02, $04, $74, $7C, $9C, $02 ; |....t|..|
  $BA65:  .byte $04, $5C, $3C, $7C, $02, $04, $44, $04 ; |.\<|..D.|
  $BA6D:  .byte $3C, $02, $04, $7C, $A4, $F4, $01, $04 ; |<..|....|
  $BA75:  .byte $5C, $9C, $A4, $01, $44, $64, $04, $3C ; |\...Dd.<|
  $BA7D:  .byte $01, $7C, $94, $94, $A4, $01, $00, $04 ; |.|......|
  $BA85:  .byte $34, $8C, $F4, $01, $44, $5C, $AC, $CC ; |4...D\..|
  $BA8D:  .byte $01, $5C, $7C, $9C, $AC, $01, $7C, $8C ; |.\|...|.|
  $BA95:  .byte $B4, $F4, $01, $5C, $7C, $AC, $F4, $02 ; |...\|...|
  $BA9D:  .byte $4C, $5C, $9C, $AC, $02, $04, $4C, $8C ; |L\....L.|
  $BAA5:  .byte $F4, $02, $04, $4C, $6C, $8C, $02, $04 ; |...Ll...|
  $BAAD:  .byte $44, $04, $6C, $02, $44, $5C, $04, $54 ; |D.l.D\.T|
  $BAB5:  .byte $02, $5C, $8C, $04, $3C, $02, $00      ; |.\..<..|
NG_CLASSIFY_LANDING_ZONE:
  $BABC: AD 57 CF  LDA MISSION_REGION    
  $BABF: 0A        ASL A                 
  $BAC0: A8        TAY                   
  $BAC1: B9 07 BB  LDA D_BB07,Y          
  $BAC4: 85 FC     STA $FC               
  $BAC6: B9 08 BB  LDA D_BB08,Y          
  $BAC9: 85 FD     STA $FD               
  $BACB: A9 03     LDA #$03              
  $BACD: 8D 8C CF  STA OUTCOME_CODE      
L_BAD0:
  $BAD0: A0 00     LDY #$00              
  $BAD2: B1 FC     LDA ($FC),Y           
  $BAD4: F0 30     BEQ L_BB06            
  $BAD6: AD 8D CF  LDA $CF8D             
  $BAD9: D1 FC     CMP ($FC),Y           
  $BADB: 90 19     BCC L_BAF6            
  $BADD: C8        INY                   
  $BADE: D1 FC     CMP ($FC),Y           
  $BAE0: B0 14     BCS L_BAF6            
  $BAE2: C8        INY                   
  $BAE3: AD 8E CF  LDA $CF8E             
  $BAE6: D1 FC     CMP ($FC),Y           
  $BAE8: 90 0C     BCC L_BAF6            
  $BAEA: C8        INY                   
  $BAEB: D1 FC     CMP ($FC),Y           
  $BAED: B0 07     BCS L_BAF6            
  $BAEF: C8        INY                   
  $BAF0: B1 FC     LDA ($FC),Y           
  $BAF2: 8D 8C CF  STA OUTCOME_CODE      
  $BAF5: 60        RTS                   
L_BAF6:
  $BAF6: 18        CLC                   
  $BAF7: A5 FC     LDA $FC               
  $BAF9: 69 05     ADC #$05              
  $BAFB: 85 FC     STA $FC               
  $BAFD: A5 FD     LDA $FD               
  $BAFF: 69 00     ADC #$00              
  $BB01: 85 FD     STA $FD               
  $BB03: 4C D0 BA  JMP L_BAD0            
L_BB06:
  $BB06: 60        RTS                   
D_BB07:
  $BB07:  .byte $B8                                    ; |.|
D_BB08:
  $BB08:  .byte $B9, $E1, $B9, $0A, $BA, $51, $BA, $84 ; |.....Q..|
  $BB10:  .byte $BA                                    ; |.|
NG_SHOW_PILOT_OUTCOME:
  $BB11: AD 3A CF  LDA PILOT_STATUS      
  $BB14: F0 3D     BEQ L_BB53            
  $BB16: A2 00     LDX #$00              
  $BB18: 20 52 C6  JSR NG_LOAD_FILE_BY_IDX
  $BB1B: A2 00     LDX #$00              
  $BB1D: A9 58     LDA #$58               ; 'X'
  $BB1F: 20 74 C5  JSR NG_RLE_DECOMPRESS 
  $BB22: 20 27 BC  JSR L_BC27            
  $BB25: 20 45 BC  JSR L_BC45            
  $BB28: 20 17 C1  JSR L_C117            
  $BB2B: AD 3A CF  LDA PILOT_STATUS      
  $BB2E: 0A        ASL A                 
  $BB2F: A8        TAY                   
  $BB30: B9 7E BC  LDA D_BC7E,Y          
  $BB33: AA        TAX                   
  $BB34: B9 7F BC  LDA D_BC7F,Y          
  $BB37: 20 53 C1  JSR L_C153            
  $BB3A: A9 14     LDA #$14              
  $BB3C: 85 34     STA $34               
  $BB3E: A9 17     LDA #$17              
  $BB40: 85 36     STA $36               
  $BB42: A9 00     LDA #$00              
  $BB44: 85 33     STA $33               
  $BB46: A9 27     LDA #$27               ; '''
  $BB48: 85 35     STA $35               
  $BB4A: 20 63 C1  JSR L_C163            
  $BB4D: 20 D3 BB  JSR L_BBD3            
  $BB50: 4C C3 BB  JMP L_BBC3            
L_BB53:
  $BB53: AD 8C CF  LDA OUTCOME_CODE      
  $BB56: F0 72     BEQ L_BBCA            
  $BB58: C9 03     CMP #$03              
  $BB5A: D0 4A     BNE L_BBA6            
  $BB5C: A2 01     LDX #$01              
  $BB5E: 20 52 C6  JSR NG_LOAD_FILE_BY_IDX
  $BB61: A2 00     LDX #$00              
  $BB63: A9 58     LDA #$58               ; 'X'
  $BB65: 20 74 C5  JSR NG_RLE_DECOMPRESS 
  $BB68: 20 27 BC  JSR L_BC27            
  $BB6B: 20 45 BC  JSR L_BC45            
  $BB6E: 20 17 C1  JSR L_C117            
  $BB71: 20 81 C0  JSR L_C081            
  $BB74: A2 7B     LDX #$7B               ; '{'
  $BB76: A9 BC     LDA #$BC              
  $BB78: 20 53 C1  JSR L_C153            
  $BB7B: A9 02     LDA #$02              
  $BB7D: 85 33     STA $33               
  $BB7F: A9 1A     LDA #$1A              
  $BB81: 85 35     STA $35               
  $BB83: A9 06     LDA #$06              
  $BB85: 85 34     STA $34               
  $BB87: 85 36     STA $36               
  $BB89: 20 63 C1  JSR L_C163            
  $BB8C: 20 11 C4  JSR L_C411            
  $BB8F: A9 02     LDA #$02              
  $BB91: 8D 26 D0  STA VIC_SPMC1         
  $BB94: A0 05     LDY #$05              
  $BB96: A2 0B     LDX #$0B              
  $BB98: A9 18     LDA #$18              
  $BB9A: 20 5B C4  JSR L_C45B            
  $BB9D: 20 D3 BB  JSR L_BBD3            
  $BBA0: 20 C3 BB  JSR L_BBC3            
  $BBA3: 4C 55 C4  JMP L_C455            
L_BBA6:
  $BBA6: A2 02     LDX #$02              
  $BBA8: 20 52 C6  JSR NG_LOAD_FILE_BY_IDX
  $BBAB: A2 00     LDX #$00              
  $BBAD: A9 40     LDA #$40               ; '@'
  $BBAF: 20 74 C5  JSR NG_RLE_DECOMPRESS 
  $BBB2: 20 27 BC  JSR L_BC27            
  $BBB5: 20 05 BC  JSR L_BC05            
  $BBB8: A9 00     LDA #$00              
  $BBBA: 20 BF C4  JSR L_C4BF            
  $BBBD: 20 C3 BB  JSR L_BBC3            
  $BBC0: 4C F6 C4  JMP L_C4F6            
L_BBC3:
  $BBC3: AD 00 DC  LDA CIA1_PRA          
  $BBC6: 29 10     AND #$10              
  $BBC8: D0 F9     BNE L_BBC3            
L_BBCA:
  $BBCA: AD 11 D0  LDA VIC_CTRL1         
  $BBCD: 29 EF     AND #$EF              
  $BBCF: 8D 11 D0  STA VIC_CTRL1         
  $BBD2: 60        RTS                   
L_BBD3:
  $BBD3: AD 00 DD  LDA CIA2_PRA          
  $BBD6: 29 FC     AND #$FC              
  $BBD8: 09 02     ORA #$02              
  $BBDA: 8D 00 DD  STA CIA2_PRA          
  $BBDD: A9 1B     LDA #$1B              
  $BBDF: 8D 11 D0  STA VIC_CTRL1         
  $BBE2: A9 D8     LDA #$D8              
  $BBE4: 8D 16 D0  STA VIC_CTRL2         
  $BBE7: A9 8A     LDA #$8A              
  $BBE9: 8D 18 D0  STA VIC_MEMPTR        
  $BBEC: AD E8 63  LDA $63E8             
  $BBEF: 8D 20 D0  STA VIC_BORDER        
  $BBF2: AD E9 63  LDA $63E9             
  $BBF5: 8D 21 D0  STA VIC_BG0           
  $BBF8: AD EA 63  LDA $63EA             
  $BBFB: 8D 22 D0  STA VIC_BG1           
  $BBFE: AD EB 63  LDA $63EB             
  $BC01: 8D 23 D0  STA VIC_BG2           
  $BC04: 60        RTS                   
L_BC05:
  $BC05: AD 00 DD  LDA CIA2_PRA          
  $BC08: 29 FC     AND #$FC              
  $BC0A: 09 02     ORA #$02              
  $BC0C: 8D 00 DD  STA CIA2_PRA          
  $BC0F: A9 3B     LDA #$3B               ; ';'
  $BC11: 8D 11 D0  STA VIC_CTRL1         
  $BC14: A9 D8     LDA #$D8              
  $BC16: 8D 16 D0  STA VIC_CTRL2         
  $BC19: A9 80     LDA #$80              
  $BC1B: 8D 18 D0  STA VIC_MEMPTR        
  $BC1E: A9 00     LDA #$00              
  $BC20: 8D 20 D0  STA VIC_BORDER        
  $BC23: 8D 21 D0  STA VIC_BG0           
  $BC26: 60        RTS                   
L_BC27:
  $BC27: A0 00     LDY #$00              
L_BC29:
  $BC29: B9 00 64  LDA $6400,Y           
  $BC2C: 99 00 D8  STA $D800,Y           
  $BC2F: B9 00 65  LDA $6500,Y           
  $BC32: 99 00 D9  STA $D900,Y           
  $BC35: B9 00 66  LDA $6600,Y           
  $BC38: 99 00 DA  STA $DA00,Y           
  $BC3B: B9 00 67  LDA $6700,Y           
  $BC3E: 99 00 DB  STA $DB00,Y           
  $BC41: C8        INY                   
  $BC42: D0 E5     BNE L_BC29            
  $BC44: 60        RTS                   
L_BC45:
  $BC45: A0 00     LDY #$00              
L_BC47:
  $BC47: B9 00 58  LDA $5800,Y           
  $BC4A: 99 00 68  STA $6800,Y           
  $BC4D: B9 00 59  LDA $5900,Y           
  $BC50: 99 00 69  STA $6900,Y           
  $BC53: B9 00 5A  LDA $5A00,Y           
  $BC56: 99 00 6A  STA $6A00,Y           
  $BC59: B9 00 5B  LDA $5B00,Y           
  $BC5C: 99 00 6B  STA $6B00,Y           
  $BC5F: B9 00 5C  LDA $5C00,Y           
  $BC62: 99 00 6C  STA $6C00,Y           
  $BC65: B9 00 5D  LDA $5D00,Y           
  $BC68: 99 00 6D  STA $6D00,Y           
  $BC6B: B9 00 5E  LDA $5E00,Y           
  $BC6E: 99 00 6E  STA $6E00,Y           
  $BC71: B9 00 5F  LDA $5F00,Y           
  $BC74: 99 00 6F  STA $6F00,Y           
  $BC77: C8        INY                   
  $BC78: D0 CD     BNE L_BC47            
  $BC7A: 60        RTS                   
  $BC7B:  .byte $01, $2C, $00                          ; |.,.|
D_BC7E:
  $BC7E:  .byte $00                                    ; |.|
D_BC7F:
  $BC7F:  .byte $00, $8A, $BC, $C3, $BC, $1A, $BD, $63 ; |.......c|
  $BC87:  .byte $BD, $A2, $BD, $01                     ; |....|
  $BC8B:  .text "At zero altitude, your plane disintegrat"
  $BCB3:  .text "ed upon impact."
  $BCC2:  .byte $00, $01                               ; |..|
  $BCC4:  .text "Your plane crashed because the reserves "
  $BCEC:  .text "in the main fuel tank were totally exhau"
  $BD14:  .byte $73, $74, $65, $64, $2E, $00, $01      ; |sted...|
  $BD1B:  .text "Your aircraft, destroyed by enemy missil"
  $BD43:  .text "es, crashed before you ejected."
  $BD62:  .byte $00, $01                               ; |..|
  $BD64:  .text "Your plane crashed onto the runway, cart"
  $BD8C:  .text "wheeled and exploded."
  $BDA1:  .byte $00, $01                               ; |..|
  $BDA3:  .text "Unfortunately, your attempt to eject fro"
  $BDCB:  .text "m the aircraft failed. You were killed."
  $BDF2:  .byte $00                                    ; |.|
NG_SHOW_RANK_AND_MEDAL:
  $BDF3: AD 4B CF  LDA PILOT_RANK        
  $BDF6: 09 30     ORA #$30               ; '0'
  $BDF8: 8D 9B C6  STA NG_RANK_FILE_DIGIT
  $BDFB: A2 0A     LDX #$0A              
  $BDFD: 20 52 C6  JSR NG_LOAD_FILE_BY_IDX
  $BE00: A2 00     LDX #$00              
  $BE02: A9 40     LDA #$40               ; '@'
  $BE04: 20 74 C5  JSR NG_RLE_DECOMPRESS 
  $BE07: 20 27 BC  JSR L_BC27            
  $BE0A: A5 FF     LDA $FF               
  $BE0C: C9 FF     CMP #$FF              
  $BE0E: D0 01     BNE L_BE11            
  $BE10: 60        RTS                   
L_BE11:
  $BE11: 09 30     ORA #$30               ; '0'
  $BE13: 8D 9D C6  STA NG_MEDAL_FILE_DIGIT
  $BE16: A2 0B     LDX #$0B              
  $BE18: 20 52 C6  JSR NG_LOAD_FILE_BY_IDX
  $BE1B: A2 00     LDX #$00              
  $BE1D: A9 70     LDA #$70               ; 'p'
  $BE1F: 20 74 C5  JSR NG_RLE_DECOMPRESS 
  $BE22: A2 00     LDX #$00              
L_BE24:
  $BE24: BD 00 70  LDA $7000,X           
  $BE27: 9D 00 40  STA $4000,X           
  $BE2A: BD 40 71  LDA $7140,X           
  $BE2D: 9D 40 41  STA $4140,X           
  $BE30: BD 80 72  LDA $7280,X           
  $BE33: 9D 80 42  STA $4280,X           
  $BE36: BD C0 73  LDA $73C0,X           
  $BE39: 9D C0 43  STA $43C0,X           
  $BE3C: BD 00 75  LDA $7500,X           
  $BE3F: 9D 00 45  STA $4500,X           
  $BE42: BD 40 76  LDA $7640,X           
  $BE45: 9D 40 46  STA $4640,X           
  $BE48: BD 80 77  LDA $7780,X           
  $BE4B: 9D 80 47  STA $4780,X           
  $BE4E: BD C0 78  LDA $78C0,X           
  $BE51: 9D C0 48  STA $48C0,X           
  $BE54: BD 00 7A  LDA $7A00,X           
  $BE57: 9D 00 4A  STA $4A00,X           
  $BE5A: BD 40 7B  LDA $7B40,X           
  $BE5D: 9D 40 4B  STA $4B40,X           
  $BE60: BD 80 7C  LDA $7C80,X           
  $BE63: 9D 80 4C  STA $4C80,X           
  $BE66: BD C0 7D  LDA $7DC0,X           
  $BE69: 9D C0 4D  STA $4DC0,X           
  $BE6C: BD 00 7F  LDA $7F00,X           
  $BE6F: 9D 00 4F  STA $4F00,X           
  $BE72: BD 40 80  LDA $8040,X           
  $BE75: 9D 40 50  STA $5040,X           
  $BE78: BD 80 81  LDA $8180,X           
  $BE7B: 9D 80 51  STA $5180,X           
  $BE7E: BD C0 82  LDA $82C0,X           
  $BE81: 9D C0 52  STA $52C0,X           
  $BE84: E8        INX                   
  $BE85: E0 A0     CPX #$A0              
  $BE87: 90 9B     BCC L_BE24            
  $BE89: A2 00     LDX #$00              
L_BE8B:
  $BE8B: BD 00 90  LDA $9000,X           
  $BE8E: 9D 00 60  STA $6000,X           
  $BE91: BD 28 90  LDA $9028,X           
  $BE94: 9D 28 60  STA $6028,X           
  $BE97: BD 50 90  LDA $9050,X           
  $BE9A: 9D 50 60  STA $6050,X           
  $BE9D: BD 78 90  LDA $9078,X           
  $BEA0: 9D 78 60  STA $6078,X           
  $BEA3: BD A0 90  LDA $90A0,X           
  $BEA6: 9D A0 60  STA $60A0,X           
  $BEA9: BD C8 90  LDA $90C8,X           
  $BEAC: 9D C8 60  STA $60C8,X           
  $BEAF: BD F0 90  LDA $90F0,X           
  $BEB2: 9D F0 60  STA $60F0,X           
  $BEB5: BD 18 91  LDA $9118,X           
  $BEB8: 9D 18 61  STA $6118,X           
  $BEBB: BD 40 91  LDA $9140,X           
  $BEBE: 9D 40 61  STA $6140,X           
  $BEC1: BD 68 91  LDA $9168,X           
  $BEC4: 9D 68 61  STA $6168,X           
  $BEC7: BD 90 91  LDA $9190,X           
  $BECA: 9D 90 61  STA $6190,X           
  $BECD: BD B8 91  LDA $91B8,X           
  $BED0: 9D B8 61  STA $61B8,X           
  $BED3: BD E0 91  LDA $91E0,X           
  $BED6: 9D E0 61  STA $61E0,X           
  $BED9: BD 08 92  LDA $9208,X           
  $BEDC: 9D 08 62  STA $6208,X           
  $BEDF: BD 30 92  LDA $9230,X           
  $BEE2: 9D 30 62  STA $6230,X           
  $BEE5: BD 58 92  LDA $9258,X           
  $BEE8: 9D 58 62  STA $6258,X           
  $BEEB: E8        INX                   
  $BEEC: E0 14     CPX #$14              
  $BEEE: 90 9B     BCC L_BE8B            
  $BEF0: A2 00     LDX #$00              
L_BEF2:
  $BEF2: BD 00 94  LDA $9400,X           
  $BEF5: 9D 00 D8  STA $D800,X           
  $BEF8: BD 28 94  LDA $9428,X           
  $BEFB: 9D 28 D8  STA $D828,X           
  $BEFE: BD 50 94  LDA $9450,X           
  $BF01: 9D 50 D8  STA $D850,X           
  $BF04: BD 78 94  LDA $9478,X           
  $BF07: 9D 78 D8  STA $D878,X           
  $BF0A: BD A0 94  LDA $94A0,X           
  $BF0D: 9D A0 D8  STA $D8A0,X           
  $BF10: BD C8 94  LDA $94C8,X           
  $BF13: 9D C8 D8  STA $D8C8,X           
  $BF16: BD F0 94  LDA $94F0,X           
  $BF19: 9D F0 D8  STA $D8F0,X           
  $BF1C: BD 18 95  LDA $9518,X           
  $BF1F: 9D 18 D9  STA $D918,X           
  $BF22: BD 40 95  LDA $9540,X           
  $BF25: 9D 40 D9  STA $D940,X           
  $BF28: BD 68 95  LDA $9568,X           
  $BF2B: 9D 68 D9  STA $D968,X           
  $BF2E: BD 90 95  LDA $9590,X           
  $BF31: 9D 90 D9  STA $D990,X           
  $BF34: BD B8 95  LDA $95B8,X           
  $BF37: 9D B8 D9  STA $D9B8,X           
  $BF3A: BD E0 95  LDA $95E0,X           
  $BF3D: 9D E0 D9  STA $D9E0,X           
  $BF40: BD 08 96  LDA $9608,X           
  $BF43: 9D 08 DA  STA $DA08,X           
  $BF46: BD 30 96  LDA $9630,X           
  $BF49: 9D 30 DA  STA $DA30,X           
  $BF4C: BD 58 96  LDA $9658,X           
  $BF4F: 9D 58 DA  STA $DA58,X           
  $BF52: E8        INX                   
  $BF53: E0 14     CPX #$14              
  $BF55: 90 9B     BCC L_BEF2            
  $BF57: 60        RTS                   
  $BF58:  .byte $86, $E8, $85, $E9, $8C, $05, $C0, $A9 ; |........|
  $BF60:  .byte $30, $8D, $0C, $C0, $8D, $0B, $C0, $4C ; |0......L|
  $BF68:  .byte $95, $BF                               ; |..|
L_BF6A:
  $BF6A: 86 E8     STX $E8               
  $BF6C: 85 E9     STA $E9               
  $BF6E: 8C 05 C0  STY D_C005            
  $BF71: A9 30     LDA #$30               ; '0'
  $BF73: 8D 0C C0  STA D_C00C            
  $BF76: 4C 8D BF  JMP L_BF8D            
L_BF79:
  $BF79: 86 E8     STX $E8               
  $BF7B: 85 E9     STA $E9               
  $BF7D: 8C 05 C0  STY D_C005            
  $BF80: A9 2C     LDA #$2C               ; ','
  $BF82: 8D 09 C0  STA D_C009            
  $BF85: 20 0E C0  JSR L_C00E            
  $BF88: 09 30     ORA #$30               ; '0'
  $BF8A: 8D 0C C0  STA D_C00C            
L_BF8D:
  $BF8D: 20 0E C0  JSR L_C00E            
  $BF90: 09 30     ORA #$30               ; '0'
  $BF92: 8D 0B C0  STA D_C00B            
  $BF95: 20 0E C0  JSR L_C00E            
  $BF98: 09 30     ORA #$30               ; '0'
  $BF9A: 8D 0A C0  STA D_C00A            
  $BF9D: 20 0E C0  JSR L_C00E            
  $BFA0: 09 30     ORA #$30               ; '0'
  $BFA2: 8D 08 C0  STA D_C008            
  $BFA5: 20 0E C0  JSR L_C00E            
  $BFA8: 09 30     ORA #$30               ; '0'
  $BFAA: 8D 07 C0  STA D_C007            
  $BFAD: 20 0E C0  JSR L_C00E            
  $BFB0: 09 30     ORA #$30               ; '0'
  $BFB2: 8D 06 C0  STA D_C006            
  $BFB5: AC 05 C0  LDY D_C005            
  $BFB8: C9 30     CMP #$30               ; '0'
  $BFBA: F0 05     BEQ L_BFC1            
  $BFBC: A2 05     LDX #$05              
  $BFBE: A9 C0     LDA #$C0              
  $BFC0: 60        RTS                   
L_BFC1:
  $BFC1: AD 07 C0  LDA D_C007            
  $BFC4: C9 30     CMP #$30               ; '0'
  $BFC6: F0 08     BEQ L_BFD0            
  $BFC8: 8C 06 C0  STY D_C006            
  $BFCB: A2 06     LDX #$06              
  $BFCD: A9 C0     LDA #$C0              
  $BFCF: 60        RTS                   
L_BFD0:
  $BFD0: AD 08 C0  LDA D_C008            
  $BFD3: C9 30     CMP #$30               ; '0'
  $BFD5: F0 08     BEQ L_BFDF            
  $BFD7: 8C 07 C0  STY D_C007            
  $BFDA: A2 07     LDX #$07              
  $BFDC: A9 C0     LDA #$C0              
  $BFDE: 60        RTS                   
L_BFDF:
  $BFDF: AD 0A C0  LDA D_C00A            
  $BFE2: C9 30     CMP #$30               ; '0'
  $BFE4: F0 08     BEQ L_BFEE            
  $BFE6: 8C 09 C0  STY D_C009            
  $BFE9: A2 09     LDX #$09              
  $BFEB: A9 C0     LDA #$C0              
  $BFED: 60        RTS                   
L_BFEE:
  $BFEE: AD 0B C0  LDA D_C00B            
  $BFF1: C9 30     CMP #$30               ; '0'
  $BFF3: F0 08     BEQ L_BFFD            
  $BFF5: 8C 0A C0  STY D_C00A            
  $BFF8: A2 0A     LDX #$0A              
  $BFFA: A9 C0     LDA #$C0              
  $BFFC: 60        RTS                   
L_BFFD:
  $BFFD: 8C 0B C0  STY D_C00B            
  $C000: A2 0B     LDX #$0B              
  $C002: A9 C0     LDA #$C0              
  $C004: 60        RTS                   
D_C005:
  $C005:  .byte $00                                    ; |.|
D_C006:
  $C006:  .byte $30                                    ; |0|
D_C007:
  $C007:  .byte $30                                    ; |0|
D_C008:
  $C008:  .byte $30                                    ; |0|
D_C009:
  $C009:  .byte $2C                                    ; |,|
D_C00A:
  $C00A:  .byte $30                                    ; |0|
D_C00B:
  $C00B:  .byte $30                                    ; |0|
D_C00C:
  $C00C:  .byte $30, $00                               ; |0.|
L_C00E:
  $C00E: A9 00     LDA #$00              
  $C010: 85 EA     STA $EA               
  $C012: 85 EE     STA $EE               
  $C014: 85 EF     STA $EF               
  $C016: A9 A0     LDA #$A0              
  $C018: 85 EB     STA $EB               
  $C01A: A0 0D     LDY #$0D              
L_C01C:
  $C01C: 38        SEC                   
  $C01D: A5 E8     LDA $E8               
  $C01F: E5 EA     SBC $EA               
  $C021: 85 EC     STA $EC               
  $C023: A5 E9     LDA $E9               
  $C025: E5 EB     SBC $EB               
  $C027: 85 ED     STA $ED               
  $C029: 90 08     BCC L_C033            
  $C02B: A5 EC     LDA $EC               
  $C02D: 85 E8     STA $E8               
  $C02F: A5 ED     LDA $ED               
  $C031: 85 E9     STA $E9               
L_C033:
  $C033: 26 EE     ROL $EE               
  $C035: 26 EF     ROL $EF               
  $C037: 46 EB     LSR $EB               
  $C039: 66 EA     ROR $EA               
  $C03B: 88        DEY                   
  $C03C: D0 DE     BNE L_C01C            
  $C03E: A5 E8     LDA $E8               
  $C040: A4 EE     LDY $EE               
  $C042: 84 E8     STY $E8               
  $C044: A4 EF     LDY $EF               
  $C046: 84 E9     STY $E9               
  $C048: 60        RTS                   
L_C049:
  $C049: A9 00     LDA #$00              
  $C04B: 85 E8     STA $E8               
  $C04D: 85 E9     STA $E9               
  $C04F: 85 EA     STA $EA               
  $C051: A4 E5     LDY $E5               
  $C053: F0 2B     BEQ L_C080            
  $C055: A4 E6     LDY $E6               
  $C057: D0 04     BNE L_C05D            
  $C059: A4 E7     LDY $E7               
  $C05B: F0 23     BEQ L_C080            
L_C05D:
  $C05D: A4 E6     LDY $E6               
  $C05F: D0 02     BNE L_C063            
  $C061: C6 E7     DEC $E7               
L_C063:
  $C063: C6 E6     DEC $E6               
  $C065: A0 08     LDY #$08              
L_C067:
  $C067: 46 E5     LSR $E5               
  $C069: 90 0C     BCC L_C077            
  $C06B: A5 E9     LDA $E9               
  $C06D: 65 E6     ADC $E6               
  $C06F: 85 E9     STA $E9               
  $C071: A5 EA     LDA $EA               
  $C073: 65 E7     ADC $E7               
  $C075: 85 EA     STA $EA               
L_C077:
  $C077: 66 EA     ROR $EA               
  $C079: 66 E9     ROR $E9               
  $C07B: 66 E8     ROR $E8               
  $C07D: 88        DEY                   
  $C07E: D0 E7     BNE L_C067            
L_C080:
  $C080: 60        RTS                   
L_C081:
  $C081: AD 4B CF  LDA PILOT_RANK        
  $C084: 0A        ASL A                 
  $C085: A8        TAY                   
  $C086: BE B2 C0  LDX D_C0B2,Y          
  $C089: B9 B3 C0  LDA D_C0B3,Y          
  $C08C: 20 53 C1  JSR L_C153            
  $C08F: A0 0F     LDY #$0F              
L_C091:
  $C091: B9 3B CF  LDA PILOT_NAME_LEN,Y  
  $C094: C9 20     CMP #$20               ; ' '
  $C096: D0 0A     BNE L_C0A2            
  $C098: A9 00     LDA #$00              
  $C09A: 99 FE C0  STA D_C0FE,Y          
  $C09D: 88        DEY                   
  $C09E: D0 F1     BNE L_C091            
  $C0A0: F0 09     BEQ L_C0AB            
L_C0A2:
  $C0A2: B9 3B CF  LDA PILOT_NAME_LEN,Y  
  $C0A5: 99 FE C0  STA D_C0FE,Y          
  $C0A8: 88        DEY                   
  $C0A9: D0 F7     BNE L_C0A2            
L_C0AB:
  $C0AB: A2 FE     LDX #$FE              
  $C0AD: A9 C0     LDA #$C0              
  $C0AF: 4C 53 C1  JMP L_C153            
D_C0B2:
  $C0B2:  .byte $C0                                    ; |.|
D_C0B3:
  $C0B3:  .byte $C0, $CA, $C0, $D4, $C0, $DC, $C0, $E3 ; |........|
  $C0BB:  .byte $C0, $ED, $C0, $F4, $C0, $01           ; |......|
  $C0C1:  .text "2nd Lt. "
  $C0C9:  .byte $00, $01                               ; |..|
  $C0CB:  .text "1st Lt. "
  $C0D3:  .byte $00, $01                               ; |..|
  $C0D5:  .text "Capt. "
  $C0DB:  .byte $00, $01, $4D, $61, $6A, $2E, $20, $00 ; |..Maj. .|
  $C0E3:  .byte $01                                    ; |.|
  $C0E4:  .text "Lt.Col. "
  $C0EC:  .byte $00, $01, $43, $6F, $6C, $2E, $20, $00 ; |..Col. .|
  $C0F4:  .byte $01                                    ; |.|
  $C0F5:  .text "Brig.G. "
  $C0FD:  .byte $00                                    ; |.|
D_C0FE:
  $C0FE:  .byte $01, $20, $20, $20, $20, $20, $20, $20 ; |.       |
  $C106:  .byte $20, $20, $20, $20, $20, $20, $20, $20 ; |        |
  $C10E:  .byte $00, $86, $1A, $85, $1B, $8C, $79, $C2 ; |......y.|
  $C116:  .byte $60                                    ; |`|
L_C117:
  $C117: A9 00     LDA #$00              
  $C119: 8D 79 C2  STA D_C279            
  $C11C: A9 7B     LDA #$7B               ; '{'
  $C11E: 85 1A     STA $1A               
  $C120: A9 C2     LDA #$C2              
  $C122: 85 1B     STA $1B               
  $C124: A9 41     LDA #$41               ; 'A'
  $C126: 85 1C     STA $1C               
  $C128: A9 C3     LDA #$C3              
  $C12A: 85 1D     STA $1D               
  $C12C: 60        RTS                   
L_C12D:
  $C12D: 86 08     STX $08               
  $C12F: 85 09     STA $09               
  $C131: A6 1C     LDX $1C               
  $C133: A5 1D     LDA $1D               
  $C135: 20 53 C1  JSR L_C153            
  $C138: A0 00     LDY #$00              
  $C13A: B1 08     LDA ($08),Y           
  $C13C: 91 1C     STA ($1C),Y           
L_C13E:
  $C13E: C8        INY                   
  $C13F: B1 08     LDA ($08),Y           
  $C141: 91 1C     STA ($1C),Y           
  $C143: D0 F9     BNE L_C13E            
  $C145: C8        INY                   
  $C146: 98        TYA                   
  $C147: 18        CLC                   
  $C148: 65 1C     ADC $1C               
  $C14A: 85 1C     STA $1C               
  $C14C: A9 00     LDA #$00              
  $C14E: 65 1D     ADC $1D               
  $C150: 85 1D     STA $1D               
  $C152: 60        RTS                   
L_C153:
  $C153: AC 79 C2  LDY D_C279            
  $C156: C8        INY                   
  $C157: 91 1A     STA ($1A),Y           
  $C159: 88        DEY                   
  $C15A: 8A        TXA                   
  $C15B: 91 1A     STA ($1A),Y           
  $C15D: C8        INY                   
  $C15E: C8        INY                   
  $C15F: 8C 79 C2  STY D_C279            
  $C162: 60        RTS                   
L_C163:
  $C163: 38        SEC                   
  $C164: A5 35     LDA $35               
  $C166: E5 33     SBC $33               
  $C168: 8D F7 C1  STA D_C1F7            
  $C16B: EE F7 C1  INC D_C1F7            
  $C16E: A5 34     LDA $34               
  $C170: 85 37     STA $37               
  $C172: 20 B7 C2  JSR L_C2B7            
L_C175:
  $C175: A9 00     LDA #$00              
  $C177: 8D F5 C1  STA D_C1F5            
  $C17A: 8D F6 C1  STA D_C1F6            
  $C17D: 20 C4 C2  JSR L_C2C4            
L_C180:
  $C180: AC F5 C1  LDY D_C1F5            
  $C183: 48        PHA                   
  $C184: 8A        TXA                   
  $C185: 99 20 C2  STA D_C220,Y          
  $C188: 68        PLA                   
  $C189: 99 F8 C1  STA D_C1F8,Y          
  $C18C: C9 0D     CMP #$0D              
  $C18E: D0 09     BNE L_C199            
  $C190: 8C F6 C1  STY D_C1F6            
  $C193: 20 F5 C2  JSR L_C2F5            
  $C196: 4C E0 C1  JMP L_C1E0            
L_C199:
  $C199: C9 20     CMP #$20               ; ' '
  $C19B: D0 06     BNE L_C1A3            
  $C19D: 8C F6 C1  STY D_C1F6            
  $C1A0: 20 F5 C2  JSR L_C2F5            
L_C1A3:
  $C1A3: C9 2D     CMP #$2D               ; '-'
  $C1A5: D0 07     BNE L_C1AE            
  $C1A7: C8        INY                   
  $C1A8: 8C F6 C1  STY D_C1F6            
  $C1AB: 20 F5 C2  JSR L_C2F5            
L_C1AE:
  $C1AE: 20 C4 C2  JSR L_C2C4            
  $C1B1: EE F5 C1  INC D_C1F5            
  $C1B4: AC F5 C1  LDY D_C1F5            
  $C1B7: CC F7 C1  CPY D_C1F7            
  $C1BA: 90 C4     BCC L_C180            
  $C1BC: C9 0D     CMP #$0D              
  $C1BE: D0 0C     BNE L_C1CC            
  $C1C0: AD F7 C1  LDA D_C1F7            
  $C1C3: 8D F6 C1  STA D_C1F6            
  $C1C6: 20 F5 C2  JSR L_C2F5            
  $C1C9: 4C E0 C1  JMP L_C1E0            
L_C1CC:
  $C1CC: C9 20     CMP #$20               ; ' '
  $C1CE: D0 10     BNE L_C1E0            
  $C1D0: AD F7 C1  LDA D_C1F7            
  $C1D3: 8D F6 C1  STA D_C1F6            
L_C1D6:
  $C1D6: 20 F5 C2  JSR L_C2F5            
  $C1D9: 20 C4 C2  JSR L_C2C4            
  $C1DC: C9 20     CMP #$20               ; ' '
  $C1DE: F0 F6     BEQ L_C1D6            
L_C1E0:
  $C1E0: 20 48 C2  JSR L_C248            
  $C1E3: 20 0C C3  JSR L_C30C            
  $C1E6: A5 34     LDA $34               
  $C1E8: C5 36     CMP $36               
  $C1EA: F0 04     BEQ L_C1F0            
  $C1EC: E6 34     INC $34               
  $C1EE: D0 85     BNE L_C175            
L_C1F0:
  $C1F0: A5 37     LDA $37               
  $C1F2: 85 34     STA $34               
  $C1F4: 60        RTS                   
D_C1F5:
  $C1F5:  .byte $00                                    ; |.|
D_C1F6:
  $C1F6:  .byte $00                                    ; |.|
D_C1F7:
  $C1F7:  .byte $00                                    ; |.|
D_C1F8:
  $C1F8:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $C200:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $C208:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $C210:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $C218:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
D_C220:
  $C220:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $C228:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $C230:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $C238:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $C240:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
L_C248:
  $C248: 20 81 C3  JSR L_C381            
  $C24B: A0 00     LDY #$00              
L_C24D:
  $C24D: CC F6 C1  CPY D_C1F6            
  $C250: F0 18     BEQ L_C26A            
  $C252: B9 F8 C1  LDA D_C1F8,Y          
  $C255: F0 13     BEQ L_C26A            
  $C257: AA        TAX                   
  $C258: BD 96 C3  LDA D_C396,X          
  $C25B: 91 0A     STA ($0A),Y           
  $C25D: B9 20 C2  LDA D_C220,Y          
  $C260: 91 0E     STA ($0E),Y           
  $C262: C8        INY                   
  $C263: CC F7 C1  CPY D_C1F7            
  $C266: F0 10     BEQ L_C278            
  $C268: D0 E3     BNE L_C24D            
L_C26A:
  $C26A: A9 00     LDA #$00              
  $C26C: 91 0A     STA ($0A),Y           
  $C26E: A9 01     LDA #$01              
  $C270: 91 0E     STA ($0E),Y           
  $C272: C8        INY                   
  $C273: CC F7 C1  CPY D_C1F7            
  $C276: D0 F2     BNE L_C26A            
L_C278:
  $C278: 60        RTS                   
D_C279:
  $C279:  .byte $00                                    ; |.|
D_C27A:
  $C27A:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $C282:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $C28A:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $C292:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $C29A:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $C2A2:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $C2AA:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $C2B2:  .byte $00, $00, $00, $00, $00                ; |.....|
L_C2B7:
  $C2B7: A9 FF     LDA #$FF              
  $C2B9: 8D F3 C2  STA D_C2F3            
  $C2BC: A0 00     LDY #$00              
  $C2BE: 8C 7A C2  STY D_C27A            
  $C2C1: 4C 23 C3  JMP L_C323            
L_C2C4:
  $C2C4: AD F3 C2  LDA D_C2F3            
  $C2C7: F0 23     BEQ L_C2EC            
L_C2C9:
  $C2C9: AE F4 C2  LDX D_C2F4            
  $C2CC: A0 00     LDY #$00              
  $C2CE: B1 08     LDA ($08),Y           
  $C2D0: 29 7F     AND #$7F              
  $C2D2: D0 18     BNE L_C2EC            
  $C2D4: EE 7A C2  INC D_C27A            
  $C2D7: EE 7A C2  INC D_C27A            
  $C2DA: 20 23 C3  JSR L_C323            
  $C2DD: AD 7A C2  LDA D_C27A            
  $C2E0: CD 79 C2  CMP D_C279            
  $C2E3: D0 E4     BNE L_C2C9            
  $C2E5: A9 00     LDA #$00              
  $C2E7: 8D F3 C2  STA D_C2F3            
  $C2EA: A9 20     LDA #$20               ; ' '
L_C2EC:
  $C2EC: E6 08     INC $08               
  $C2EE: D0 02     BNE L_C2F2            
  $C2F0: E6 09     INC $09               
L_C2F2:
  $C2F2: 60        RTS                   
D_C2F3:
  $C2F3:  .byte $00                                    ; |.|
D_C2F4:
  $C2F4:  .byte $00                                    ; |.|
L_C2F5:
  $C2F5: A5 08     LDA $08               
  $C2F7: 8D 3D C3  STA D_C33D            
  $C2FA: A5 09     LDA $09               
  $C2FC: 8D 3E C3  STA D_C33E            
  $C2FF: AD 7A C2  LDA D_C27A            
  $C302: 8D 3F C3  STA D_C33F            
  $C305: AD F4 C2  LDA D_C2F4            
  $C308: 8D 40 C3  STA D_C340            
  $C30B: 60        RTS                   
L_C30C:
  $C30C: AD 3D C3  LDA D_C33D            
  $C30F: 85 08     STA $08               
  $C311: AD 3E C3  LDA D_C33E            
  $C314: 85 09     STA $09               
  $C316: AC 3F C3  LDY D_C33F            
  $C319: 8C 7A C2  STY D_C27A            
  $C31C: AD 40 C3  LDA D_C340            
  $C31F: 8D F4 C2  STA D_C2F4            
  $C322: 60        RTS                   
L_C323:
  $C323: AC 7A C2  LDY D_C27A            
  $C326: B1 1A     LDA ($1A),Y           
  $C328: 85 08     STA $08               
  $C32A: C8        INY                   
  $C32B: B1 1A     LDA ($1A),Y           
  $C32D: 85 09     STA $09               
  $C32F: A0 00     LDY #$00              
  $C331: B1 08     LDA ($08),Y           
  $C333: 8D F4 C2  STA D_C2F4            
  $C336: E6 08     INC $08               
  $C338: D0 02     BNE L_C33C            
  $C33A: E6 09     INC $09               
L_C33C:
  $C33C: 60        RTS                   
D_C33D:
  $C33D:  .byte $00                                    ; |.|
D_C33E:
  $C33E:  .byte $00                                    ; |.|
D_C33F:
  $C33F:  .byte $00                                    ; |.|
D_C340:
  $C340:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $C348:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $C350:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $C358:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $C360:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $C368:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $C370:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $C378:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $C380:  .byte $00                                    ; |.|
L_C381:
  $C381: A5 34     LDA $34               
  $C383: 85 0A     STA $0A               
  $C385: A9 00     LDA #$00              
  $C387: 85 0B     STA $0B               
  $C389: 06 0A     ASL $0A               
  $C38B: 06 0A     ASL $0A               
  $C38D: A5 34     LDA $34               
  $C38F: 65 0A     ADC $0A               
  $C391: 85 0A     STA $0A               
  $C393: 06 0A     ASL $0A               
  $C395: 06 0A     ASL $0A               
  $C397: 26 0B     ROL $0B               
  $C399: 06 0A     ASL $0A               
  $C39B: 26 0B     ROL $0B               
  $C39D: A5 0A     LDA $0A               
  $C39F: 65 33     ADC $33               
  $C3A1: 85 0A     STA $0A               
  $C3A3: A5 0B     LDA $0B               
  $C3A5: 69 60     ADC #$60               ; '`'
  $C3A7: 85 0B     STA $0B               
  $C3A9: A5 0A     LDA $0A               
  $C3AB: 85 0E     STA $0E               
  $C3AD: A5 0B     LDA $0B               
  $C3AF: 29 03     AND #$03              
  $C3B1: 09 D8     ORA #$D8              
  $C3B3: 85 0F     STA $0F               
  $C3B5: 60        RTS                   
  $C3B6:  .byte $00, $48, $29, $00, $00                ; |.H)..|
  $C3BB:  .text "IK+LMO'&'%N"
  $C3C6:  .byte $1B, $1C, $1D, $1E, $1F, $20, $21, $22 ; |..... !"|
  $C3CE:  .byte $23, $24, $2A, $46, $00, $4A, $00, $28 ; |#$*F.J.(|
  $C3D6:  .byte $47, $01, $02, $03, $04, $05, $06, $07 ; |G.......|
  $C3DE:  .byte $08, $09, $0A, $0B, $0C, $0D, $0E, $0F ; |........|
  $C3E6:  .byte $10, $11, $12, $13, $14, $15, $16, $17 ; |........|
  $C3EE:  .byte $18, $19, $1A, $00, $00, $00, $00, $50 ; |.......P|
  $C3F6:  .byte $00, $2C, $2D, $2E, $2F, $30, $31, $32 ; |.,-./012|
  $C3FE:  .text "3456789:;<=>?@ABCDE"
L_C411:
  $C411: A0 00     LDY #$00              
  $C413: A9 FF     LDA #$FF              
L_C415:
  $C415: 99 00 70  STA $7000,Y           
  $C418: C8        INY                   
  $C419: C0 0C     CPY #$0C              
  $C41B: D0 F8     BNE L_C415            
  $C41D: A9 00     LDA #$00              
L_C41F:
  $C41F: 99 00 70  STA $7000,Y           
  $C422: C8        INY                   
  $C423: C0 40     CPY #$40               ; '@'
  $C425: D0 F8     BNE L_C41F            
  $C427: A0 00     LDY #$00              
  $C429: A9 C0     LDA #$C0              
L_C42B:
  $C42B: 99 F8 63  STA $63F8,Y           
  $C42E: C8        INY                   
  $C42F: C0 08     CPY #$08              
  $C431: D0 F8     BNE L_C42B            
  $C433: A0 00     LDY #$00              
  $C435: 98        TYA                   
L_C436:
  $C436: 99 00 D0  STA VIC_SP0X,Y        
  $C439: C8        INY                   
  $C43A: C0 11     CPY #$11              
  $C43C: D0 F8     BNE L_C436            
  $C43E: A9 00     LDA #$00              
  $C440: 8D 1A D0  STA VIC_IMR           
  $C443: A9 FF     LDA #$FF              
  $C445: 8D 17 D0  STA VIC_YXPAND        
  $C448: 8D 1D D0  STA VIC_XXPAND        
  $C44B: 8D 15 D0  STA VIC_SPENA         
  $C44E: 8D 1B D0  STA VIC_SPBGPR        
  $C451: 8D 1C D0  STA VIC_SPMC          
  $C454: 60        RTS                   
L_C455:
  $C455: A9 00     LDA #$00              
  $C457: 8D 15 D0  STA VIC_SPENA         
  $C45A: 60        RTS                   
L_C45B:
  $C45B: 0A        ASL A                 
  $C45C: 0A        ASL A                 
  $C45D: 0A        ASL A                 
  $C45E: 69 32     ADC #$32               ; '2'
  $C460: 8D A5 C4  STA D_C4A5            
  $C463: 8A        TXA                   
  $C464: 0A        ASL A                 
  $C465: 0A        ASL A                 
  $C466: 69 0C     ADC #$0C              
  $C468: 8D A4 C4  STA D_C4A4            
  $C46B: BE A6 C4  LDX D_C4A6,Y          
  $C46E: 8E 15 D0  STX VIC_SPENA         
  $C471: 98        TYA                   
  $C472: 0A        ASL A                 
  $C473: A8        TAY                   
L_C474:
  $C474: 88        DEY                   
  $C475: 88        DEY                   
  $C476: AD A4 C4  LDA D_C4A4            
  $C479: 0A        ASL A                 
  $C47A: 99 00 D0  STA VIC_SP0X,Y        
  $C47D: B9 AF C4  LDA D_C4AF,Y          
  $C480: 90 06     BCC L_C488            
  $C482: 0D 10 D0  ORA VIC_MSIGX         
  $C485: 4C 8D C4  JMP L_C48D            
L_C488:
  $C488: 49 FF     EOR #$FF              
  $C48A: 2D 10 D0  AND VIC_MSIGX         
L_C48D:
  $C48D: 8D 10 D0  STA VIC_MSIGX         
  $C490: AD A5 C4  LDA D_C4A5            
  $C493: 99 01 D0  STA VIC_SP0Y,Y        
  $C496: 18        CLC                   
  $C497: AD A4 C4  LDA D_C4A4            
  $C49A: 69 18     ADC #$18              
  $C49C: 8D A4 C4  STA D_C4A4            
  $C49F: C0 00     CPY #$00              
  $C4A1: D0 D1     BNE L_C474            
  $C4A3: 60        RTS                   
D_C4A4:
  $C4A4:  .byte $00                                    ; |.|
D_C4A5:
  $C4A5:  .byte $00                                    ; |.|
D_C4A6:
  $C4A6:  .byte $00, $01, $03, $07, $0F, $1F, $3F, $7F ; |......?.|
  $C4AE:  .byte $FF                                    ; |.|
D_C4AF:
  $C4AF:  .byte $01, $00, $02, $00, $04, $00, $08, $00 ; |........|
  $C4B7:  .byte $10, $00, $20, $00, $40, $00, $80, $00 ; |.. .@...|
L_C4BF:
  $C4BF: 78        SEI                   
  $C4C0: A2 7F     LDX #$7F              
  $C4C2: 8E 0D DC  STX CIA1_ICR          
  $C4C5: AE 0D DC  LDX CIA1_ICR          
  $C4C8: AE 14 03  LDX IRQ_VEC_LO        
  $C4CB: 8E F8 C4  STX D_C4F8            
  $C4CE: AE 15 03  LDX IRQ_VEC_HI        
  $C4D1: 8E FD C4  STX D_C4FD            
  $C4D4: 0A        ASL A                 
  $C4D5: A8        TAY                   
  $C4D6: B9 15 C5  LDA D_C515,Y          
  $C4D9: 8D 14 03  STA IRQ_VEC_LO        
  $C4DC: B9 16 C5  LDA D_C516,Y          
  $C4DF: 8D 15 03  STA IRQ_VEC_HI        
  $C4E2: AD 11 D0  LDA VIC_CTRL1         
  $C4E5: 29 7F     AND #$7F              
  $C4E7: 8D 11 D0  STA VIC_CTRL1         
  $C4EA: A9 00     LDA #$00              
  $C4EC: 8D 12 D0  STA VIC_RASTER        
  $C4EF: A9 01     LDA #$01              
  $C4F1: 8D 1A D0  STA VIC_IMR           
  $C4F4: 58        CLI                   
  $C4F5: 60        RTS                   
L_C4F6:
  $C4F6: 78        SEI                   
  $C4F7: A9 00     LDA #$00              
  $C4F9: 8D 14 03  STA IRQ_VEC_LO        
  $C4FC: A9 00     LDA #$00              
  $C4FE: 8D 15 03  STA IRQ_VEC_HI        
  $C501: A9 81     LDA #$81              
  $C503: 8D 0D DC  STA CIA1_ICR          
  $C506: AD 0D DC  LDA CIA1_ICR          
  $C509: A9 00     LDA #$00              
  $C50B: 8D 1A D0  STA VIC_IMR           
  $C50E: A9 0F     LDA #$0F              
  $C510: 8D 19 D0  STA VIC_IRR           
  $C513: 58        CLI                   
  $C514: 60        RTS                   
D_C515:
  $C515:  .byte $19                                    ; |.|
D_C516:
  $C516:  .byte $C5, $38, $C5, $AD, $12, $D0, $C9, $D2 ; |.8......|
  $C51E:  .byte $90, $0C, $A9, $00, $8D, $12, $D0, $A9 ; |........|
  $C526:  .byte $C8, $8D, $16, $D0, $D0, $3D, $A9, $D2 ; |.....=..|
  $C52E:  .byte $8D, $12, $D0, $A9, $D8, $8D, $16, $D0 ; |........|
  $C536:  .byte $D0, $31, $AD, $12, $D0, $C5, $FB, $90 ; |.1......|
  $C53E:  .byte $16, $A9, $00, $8D, $12, $D0, $A9, $1B ; |........|
  $C546:  .byte $8D, $11, $D0, $A9, $8A, $8D, $18, $D0 ; |........|
  $C54E:  .byte $A9, $D8, $8D, $16, $D0, $D0, $14, $A5 ; |........|
  $C556:  .byte $FB, $8D, $12, $D0, $A9, $3B, $8D, $11 ; |.....;..|
  $C55E:  .byte $D0, $A9, $80, $8D, $18, $D0, $A9, $D8 ; |........|
  $C566:  .byte $8D, $16, $D0, $A9, $01, $8D, $19, $D0 ; |........|
  $C56E:  .byte $68, $A8, $68, $AA, $68, $40           ; |h.h.h@|
NG_RLE_DECOMPRESS:
  $C574: 86 06     STX $06               
  $C576: 85 07     STA $07               
  $C578: A0 00     LDY #$00              
  $C57A: B1 06     LDA ($06),Y           
  $C57C: 8D 4C C6  STA D_C64C            
  $C57F: C8        INY                   
  $C580: 18        CLC                   
  $C581: B1 06     LDA ($06),Y           
  $C583: 65 06     ADC $06               
  $C585: 85 04     STA $04               
  $C587: 8D 4F C6  STA D_C64F            
  $C58A: C8        INY                   
  $C58B: B1 06     LDA ($06),Y           
  $C58D: 65 07     ADC $07               
  $C58F: 85 05     STA $05               
  $C591: 8D 50 C6  STA D_C650            
  $C594: C8        INY                   
  $C595: 18        CLC                   
  $C596: B1 06     LDA ($06),Y           
  $C598: 65 06     ADC $06               
  $C59A: 85 02     STA $02               
  $C59C: C8        INY                   
  $C59D: B1 06     LDA ($06),Y           
  $C59F: 65 07     ADC $07               
  $C5A1: 85 03     STA $03               
  $C5A3: A0 00     LDY #$00              
L_C5A5:
  $C5A5: A5 02     LDA $02               
  $C5A7: D0 02     BNE L_C5AB            
  $C5A9: C6 03     DEC $03               
L_C5AB:
  $C5AB: C6 02     DEC $02               
  $C5AD: A5 04     LDA $04               
  $C5AF: D0 02     BNE L_C5B3            
  $C5B1: C6 05     DEC $05               
L_C5B3:
  $C5B3: C6 04     DEC $04               
  $C5B5: B1 02     LDA ($02),Y           
  $C5B7: 91 04     STA ($04),Y           
  $C5B9: A5 03     LDA $03               
  $C5BB: C5 07     CMP $07               
  $C5BD: D0 E6     BNE L_C5A5            
  $C5BF: A5 02     LDA $02               
  $C5C1: C5 06     CMP $06               
  $C5C3: D0 E0     BNE L_C5A5            
  $C5C5: 18        CLC                   
  $C5C6: A5 04     LDA $04               
  $C5C8: 69 05     ADC #$05              
  $C5CA: 85 02     STA $02               
  $C5CC: A5 05     LDA $05               
  $C5CE: 69 00     ADC #$00              
  $C5D0: 85 03     STA $03               
  $C5D2: A5 06     LDA $06               
  $C5D4: 85 04     STA $04               
  $C5D6: A5 07     LDA $07               
  $C5D8: 85 05     STA $05               
L_C5DA:
  $C5DA: 20 26 C6  JSR L_C626            
  $C5DD: CD 4C C6  CMP D_C64C            
  $C5E0: D0 3E     BNE L_C620            
  $C5E2: 20 26 C6  JSR L_C626            
  $C5E5: 8D 4D C6  STA D_C64D            
  $C5E8: 20 26 C6  JSR L_C626            
  $C5EB: 8D 4E C6  STA D_C64E            
  $C5EE: AA        TAX                   
  $C5EF: AD 4D C6  LDA D_C64D            
  $C5F2: 20 31 C6  JSR L_C631            
  $C5F5: 20 31 C6  JSR L_C631            
  $C5F8: 20 31 C6  JSR L_C631            
  $C5FB: 20 31 C6  JSR L_C631            
  $C5FE: 4C 08 C6  JMP L_C608            
L_C601:
  $C601: 20 26 C6  JSR L_C626            
  $C604: 8D 4E C6  STA D_C64E            
  $C607: AA        TAX                   
L_C608:
  $C608: E0 00     CPX #$00              
  $C60A: F0 0A     BEQ L_C616            
  $C60C: AD 4D C6  LDA D_C64D            
  $C60F: 20 31 C6  JSR L_C631            
  $C612: CA        DEX                   
  $C613: 4C 08 C6  JMP L_C608            
L_C616:
  $C616: AD 4E C6  LDA D_C64E            
  $C619: C9 FF     CMP #$FF              
  $C61B: F0 E4     BEQ L_C601            
  $C61D: 4C DA C5  JMP L_C5DA            
L_C620:
  $C620: 20 31 C6  JSR L_C631            
  $C623: 4C DA C5  JMP L_C5DA            
L_C626:
  $C626: A0 00     LDY #$00              
  $C628: B1 02     LDA ($02),Y           
  $C62A: E6 02     INC $02               
  $C62C: D0 02     BNE L_C630            
  $C62E: E6 03     INC $03               
L_C630:
  $C630: 60        RTS                   
L_C631:
  $C631: A0 00     LDY #$00              
  $C633: 91 04     STA ($04),Y           
  $C635: E6 04     INC $04               
  $C637: D0 02     BNE L_C63B            
  $C639: E6 05     INC $05               
L_C63B:
  $C63B: A4 05     LDY $05               
  $C63D: CC 50 C6  CPY D_C650            
  $C640: D0 09     BNE L_C64B            
  $C642: A4 04     LDY $04               
  $C644: CC 4F C6  CPY D_C64F            
  $C647: D0 02     BNE L_C64B            
  $C649: 68        PLA                   
  $C64A: 68        PLA                   
L_C64B:
  $C64B: 60        RTS                   
D_C64C:
  $C64C:  .byte $00                                    ; |.|
D_C64D:
  $C64D:  .byte $00                                    ; |.|
D_C64E:
  $C64E:  .byte $00                                    ; |.|
D_C64F:
  $C64F:  .byte $00                                    ; |.|
D_C650:
  $C650:  .byte $00                                    ; |.|
D_C651:
  $C651:  .byte $00                                    ; |.|
NG_LOAD_FILE_BY_IDX:
  $C652: 8E 51 C6  STX D_C651            
  $C655: 8A        TXA                   
  $C656: 48        PHA                   
  $C657: AE 51 C6  LDX D_C651            
  $C65A: A9 00     LDA #$00              
  $C65C: A2 08     LDX #$08              
  $C65E: A8        TAY                   
  $C65F: 20 BA FF  JSR KERNAL_SETLFS     
  $C662: AE 51 C6  LDX D_C651            
  $C665: BD B6 C6  LDA D_C6B6,X          
  $C668: 48        PHA                   
  $C669: BC AA C6  LDY D_C6AA,X          
  $C66C: BD 9E C6  LDA D_C69E,X          
  $C66F: AA        TAX                   
  $C670: 68        PLA                   
  $C671: 20 BD FF  JSR KERNAL_SETNAM     
  $C674: AE 51 C6  LDX D_C651            
  $C677: BC CE C6  LDY D_C6CE,X          
  $C67A: BD C2 C6  LDA D_C6C2,X          
  $C67D: AA        TAX                   
  $C67E: A9 00     LDA #$00              
  $C680: 20 D5 FF  JSR KERNAL_LOAD       
  $C683: 68        PLA                   
  $C684: AA        TAX                   
  $C685: 60        RTS                   
NG_FILE_NAME_TABLE:
  $C686:  .text "DHTSRCGRGDBDBRZZFLSTR"
NG_RANK_FILE_DIGIT:
  $C69B:  .byte $30, $4C                               ; |0L|
NG_MEDAL_FILE_DIGIT:
  $C69D:  .byte $30                                    ; |0|
D_C69E:
  $C69E:  .byte $86, $88, $8A, $8C, $8E, $90, $92, $94 ; |........|
  $C6A6:  .byte $96, $98, $9A, $9C                     ; |....|
D_C6AA:
  $C6AA:  .byte $C6, $C6, $C6, $C6, $C6, $C6, $C6, $C6 ; |........|
  $C6B2:  .byte $C6, $C6, $C6, $C6                     ; |....|
D_C6B6:
  $C6B6:  .byte $02, $02, $02, $02, $02, $02, $02, $02 ; |........|
  $C6BE:  .byte $02, $02, $02, $02                     ; |....|
D_C6C2:
  $C6C2:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $C6CA:  .byte $00, $00, $00, $00                     ; |....|
D_C6CE:
  $C6CE:  .text "XX@XXX"
  $C6D4:  .byte $0C, $40, $40, $09, $40, $70           ; |.@@.@p|
