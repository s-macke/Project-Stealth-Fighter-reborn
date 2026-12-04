; Module: i (Flight simulator initializer)
; File:   data/extract/i (1992 bytes, PRG header=$2000)
; Base:   $4800-$4FC6 (1990 bytes)
; Symbols: disasm/symbols/side2.json
; Mode:   flow-based recursive descent (group: i, s, m, n, sb, mr)
; Stats:  701 instructions, 1643 B code (82.6%), 347 B data/unreached

SIM_INIT:
  $4800: 38        SEC                   
  $4801: A9 F7     LDA #$F7              
  $4803: 6D BE F1  ADC $F1BE             
  $4806: 8D 0D A9  STA $A90D             
  $4809: 8D 3C A9  STA $A93C             
  $480C: 8D 6B A9  STA $A96B             
  $480F: 8D D6 AA  STA $AAD6             
  $4812: 8D C5 B2  STA $B2C5             
  $4815: A9 1A     LDA #$1A              
  $4817: 69 00     ADC #$00              
  $4819: 8D 0E A9  STA $A90E             
  $481C: 8D 3D A9  STA $A93D             
  $481F: 8D 6C A9  STA $A96C             
  $4822: 8D D7 AA  STA $AAD7             
  $4825: 8D CC B2  STA $B2CC             
  $4828: 38        SEC                   
  $4829: A9 50     LDA #$50               ; 'P'
  $482B: 6D BE F1  ADC $F1BE             
  $482E: 8D 13 A9  STA $A913             
  $4831: 8D 42 A9  STA $A942             
  $4834: 8D 71 A9  STA $A971             
  $4837: 8D E6 AA  STA $AAE6             
  $483A: 8D D4 B2  STA $B2D4             
  $483D: A9 1B     LDA #$1B              
  $483F: 69 00     ADC #$00              
  $4841: 8D 14 A9  STA $A914             
  $4844: 8D 43 A9  STA $A943             
  $4847: 8D 72 A9  STA $A972             
  $484A: 8D E7 AA  STA $AAE7             
  $484D: 8D DB B2  STA $B2DB             
  $4850: 38        SEC                   
  $4851: A9 00     LDA #$00              
  $4853: 6D BE F1  ADC $F1BE             
  $4856: 8D C6 AA  STA $AAC6             
  $4859: 8D 70 B1  STA $B170             
  $485C: A9 0C     LDA #$0C              
  $485E: 69 00     ADC #$00              
  $4860: 8D C7 AA  STA $AAC7             
  $4863: 8D 71 B1  STA $B171             
  $4866: 38        SEC                   
  $4867: A9 59     LDA #$59               ; 'Y'
  $4869: 6D BE F1  ADC $F1BE             
  $486C: 8D E0 AA  STA $AAE0             
  $486F: 8D 8A B1  STA $B18A             
  $4872: A9 0C     LDA #$0C              
  $4874: 69 00     ADC #$00              
  $4876: 8D E1 AA  STA $AAE1             
  $4879: 8D 8B B1  STA $B18B             
  $487C: 38        SEC                   
  $487D: A9 B2     LDA #$B2              
  $487F: 6D BE F1  ADC $F1BE             
  $4882: 8D E9 AA  STA $AAE9             
  $4885: 8D 93 B1  STA $B193             
  $4888: A9 0C     LDA #$0C              
  $488A: 69 00     ADC #$00              
  $488C: 8D EA AA  STA $AAEA             
  $488F: 8D 94 B1  STA $B194             
  $4892: 38        SEC                   
  $4893: A9 0B     LDA #$0B              
  $4895: 6D BE F1  ADC $F1BE             
  $4898: 8D 03 AB  STA $AB03             
  $489B: 8D AD B1  STA $B1AD             
  $489E: A9 0D     LDA #$0D              
  $48A0: 69 00     ADC #$00              
  $48A2: 8D 04 AB  STA $AB04             
  $48A5: 8D AE B1  STA $B1AE             
  $48A8: 38        SEC                   
  $48A9: A9 64     LDA #$64               ; 'd'
  $48AB: 6D BE F1  ADC $F1BE             
  $48AE: 8D 0C AB  STA $AB0C             
  $48B1: 8D B6 B1  STA $B1B6             
  $48B4: A9 0D     LDA #$0D              
  $48B6: 69 00     ADC #$00              
  $48B8: 8D 0D AB  STA $AB0D             
  $48BB: 8D B7 B1  STA $B1B7             
  $48BE: 38        SEC                   
  $48BF: A9 BD     LDA #$BD              
  $48C1: 6D BE F1  ADC $F1BE             
  $48C4: 8D 26 AB  STA $AB26             
  $48C7: 8D D0 B1  STA $B1D0             
  $48CA: A9 0D     LDA #$0D              
  $48CC: 69 00     ADC #$00              
  $48CE: 8D 27 AB  STA $AB27             
  $48D1: 8D D1 B1  STA $B1D1             
  $48D4: AD BE F1  LDA $F1BE             
  $48D7: 8D 33 AB  STA $AB33             
  $48DA: 8D 2A B3  STA $B32A             
  $48DD: 38        SEC                   
  $48DE: A9 A9     LDA #$A9              
  $48E0: 6D BF F1  ADC $F1BF             
  $48E3: 8D 19 A9  STA $A919             
  $48E6: 8D 48 A9  STA $A948             
  $48E9: 8D 77 A9  STA $A977             
  $48EC: 8D F9 AA  STA $AAF9             
  $48EF: 8D E3 B2  STA $B2E3             
  $48F2: A9 1B     LDA #$1B              
  $48F4: 69 00     ADC #$00              
  $48F6: 8D 1A A9  STA $A91A             
  $48F9: 8D 49 A9  STA $A949             
  $48FC: 8D 78 A9  STA $A978             
  $48FF: 8D FA AA  STA $AAFA             
  $4902: 8D EA B2  STA $B2EA             
  $4905: 38        SEC                   
  $4906: A9 05     LDA #$05              
  $4908: 6D BF F1  ADC $F1BF             
  $490B: 8D 1F A9  STA $A91F             
  $490E: 8D 4E A9  STA $A94E             
  $4911: 8D 7D A9  STA $A97D             
  $4914: 8D 09 AB  STA $AB09             
  $4917: 8D F2 B2  STA $B2F2             
  $491A: A9 1C     LDA #$1C              
  $491C: 69 00     ADC #$00              
  $491E: 8D 20 A9  STA $A920             
  $4921: 8D 4F A9  STA $A94F             
  $4924: 8D 7E A9  STA $A97E             
  $4927: 8D 0A AB  STA $AB0A             
  $492A: 8D F9 B2  STA $B2F9             
  $492D: 38        SEC                   
  $492E: A9 16     LDA #$16              
  $4930: 6D BF F1  ADC $F1BF             
  $4933: 8D CA AA  STA $AACA             
  $4936: 8D 74 B1  STA $B174             
  $4939: A9 0E     LDA #$0E              
  $493B: 69 00     ADC #$00              
  $493D: 8D CB AA  STA $AACB             
  $4940: 8D 75 B1  STA $B175             
  $4943: 38        SEC                   
  $4944: A9 72     LDA #$72               ; 'r'
  $4946: 6D BF F1  ADC $F1BF             
  $4949: 8D DC AA  STA $AADC             
  $494C: 8D 86 B1  STA $B186             
  $494F: A9 0E     LDA #$0E              
  $4951: 69 00     ADC #$00              
  $4953: 8D DD AA  STA $AADD             
  $4956: 8D 87 B1  STA $B187             
  $4959: 38        SEC                   
  $495A: A9 CE     LDA #$CE              
  $495C: 6D BF F1  ADC $F1BF             
  $495F: 8D ED AA  STA $AAED             
  $4962: 8D 97 B1  STA $B197             
  $4965: A9 0E     LDA #$0E              
  $4967: 69 00     ADC #$00              
  $4969: 8D EE AA  STA $AAEE             
  $496C: 8D 98 B1  STA $B198             
  $496F: 38        SEC                   
  $4970: A9 2A     LDA #$2A               ; '*'
  $4972: 6D BF F1  ADC $F1BF             
  $4975: 8D FF AA  STA $AAFF             
  $4978: 8D A9 B1  STA $B1A9             
  $497B: A9 0F     LDA #$0F              
  $497D: 69 00     ADC #$00              
  $497F: 8D 00 AB  STA $AB00             
  $4982: 8D AA B1  STA $B1AA             
  $4985: 38        SEC                   
  $4986: A9 86     LDA #$86              
  $4988: 6D BF F1  ADC $F1BF             
  $498B: 8D 10 AB  STA $AB10             
  $498E: 8D BA B1  STA $B1BA             
  $4991: A9 0F     LDA #$0F              
  $4993: 69 00     ADC #$00              
  $4995: 8D 11 AB  STA $AB11             
  $4998: 8D BB B1  STA $B1BB             
  $499B: 38        SEC                   
  $499C: A9 E2     LDA #$E2              
  $499E: 6D BF F1  ADC $F1BF             
  $49A1: 8D 22 AB  STA $AB22             
  $49A4: 8D CC B1  STA $B1CC             
  $49A7: A9 0F     LDA #$0F              
  $49A9: 69 00     ADC #$00              
  $49AB: 8D 23 AB  STA $AB23             
  $49AE: 8D CD B1  STA $B1CD             
  $49B1: AD BF F1  LDA $F1BF             
  $49B4: 8D 3B AB  STA $AB3B             
  $49B7: 8D 2F B3  STA $B32F             
  $49BA: 38        SEC                   
  $49BB: A9 61     LDA #$61               ; 'a'
  $49BD: 6D C0 F1  ADC $F1C0             
  $49C0: 8D 25 A9  STA $A925             
  $49C3: 8D 54 A9  STA $A954             
  $49C6: 8D 83 A9  STA $A983             
  $49C9: 8D 1C AB  STA $AB1C             
  $49CC: 8D 01 B3  STA $B301             
  $49CF: A9 1C     LDA #$1C              
  $49D1: 69 00     ADC #$00              
  $49D3: 8D 26 A9  STA $A926             
  $49D6: 8D 55 A9  STA $A955             
  $49D9: 8D 84 A9  STA $A984             
  $49DC: 8D 1D AB  STA $AB1D             
  $49DF: 8D 08 B3  STA $B308             
  $49E2: 38        SEC                   
  $49E3: A9 A8     LDA #$A8              
  $49E5: 6D C0 F1  ADC $F1C0             
  $49E8: 8D 2B A9  STA $A92B             
  $49EB: 8D 5A A9  STA $A95A             
  $49EE: 8D 89 A9  STA $A989             
  $49F1: 8D 2C AB  STA $AB2C             
  $49F4: 8D 10 B3  STA $B310             
  $49F7: A9 1C     LDA #$1C              
  $49F9: 69 00     ADC #$00              
  $49FB: 8D 2C A9  STA $A92C             
  $49FE: 8D 5B A9  STA $A95B             
  $4A01: 8D 8A A9  STA $A98A             
  $4A04: 8D 2D AB  STA $AB2D             
  $4A07: 8D 17 B3  STA $B317             
  $4A0A: 38        SEC                   
  $4A0B: A9 3E     LDA #$3E               ; '>'
  $4A0D: 6D C0 F1  ADC $F1C0             
  $4A10: 8D D3 AA  STA $AAD3             
  $4A13: 8D 7D B1  STA $B17D             
  $4A16: A9 10     LDA #$10              
  $4A18: 69 00     ADC #$00              
  $4A1A: 8D D4 AA  STA $AAD4             
  $4A1D: 8D 7E B1  STA $B17E             
  $4A20: 38        SEC                   
  $4A21: A9 85     LDA #$85              
  $4A23: 6D C0 F1  ADC $F1C0             
  $4A26: 8D D9 AA  STA $AAD9             
  $4A29: 8D 83 B1  STA $B183             
  $4A2C: A9 10     LDA #$10              
  $4A2E: 69 00     ADC #$00              
  $4A30: 8D DA AA  STA $AADA             
  $4A33: 8D 84 B1  STA $B184             
  $4A36: 38        SEC                   
  $4A37: A9 CC     LDA #$CC              
  $4A39: 6D C0 F1  ADC $F1C0             
  $4A3C: 8D F6 AA  STA $AAF6             
  $4A3F: 8D A0 B1  STA $B1A0             
  $4A42: A9 10     LDA #$10              
  $4A44: 69 00     ADC #$00              
  $4A46: 8D F7 AA  STA $AAF7             
  $4A49: 8D A1 B1  STA $B1A1             
  $4A4C: 38        SEC                   
  $4A4D: A9 13     LDA #$13              
  $4A4F: 6D C0 F1  ADC $F1C0             
  $4A52: 8D FC AA  STA $AAFC             
  $4A55: 8D A6 B1  STA $B1A6             
  $4A58: A9 11     LDA #$11              
  $4A5A: 69 00     ADC #$00              
  $4A5C: 8D FD AA  STA $AAFD             
  $4A5F: 8D A7 B1  STA $B1A7             
  $4A62: 38        SEC                   
  $4A63: A9 5A     LDA #$5A               ; 'Z'
  $4A65: 6D C0 F1  ADC $F1C0             
  $4A68: 8D 19 AB  STA $AB19             
  $4A6B: 8D C3 B1  STA $B1C3             
  $4A6E: A9 11     LDA #$11              
  $4A70: 69 00     ADC #$00              
  $4A72: 8D 1A AB  STA $AB1A             
  $4A75: 8D C4 B1  STA $B1C4             
  $4A78: 38        SEC                   
  $4A79: A9 A1     LDA #$A1              
  $4A7B: 6D C0 F1  ADC $F1C0             
  $4A7E: 8D 1F AB  STA $AB1F             
  $4A81: 8D C9 B1  STA $B1C9             
  $4A84: A9 11     LDA #$11              
  $4A86: 69 00     ADC #$00              
  $4A88: 8D 20 AB  STA $AB20             
  $4A8B: 8D CA B1  STA $B1CA             
  $4A8E: AD C0 F1  LDA $F1C0             
  $4A91: 8D 43 AB  STA $AB43             
  $4A94: 8D 36 B3  STA $B336             
  $4A97: AD C2 F1  LDA $F1C2             
  $4A9A: 8D 4B AB  STA $AB4B             
  $4A9D: AD C3 F1  LDA $F1C3             
  $4AA0: 8D 7F B0  STA $B07F             
  $4AA3: AD C4 F1  LDA $F1C4             
  $4AA6: 8D C7 B0  STA $B0C7             
  $4AA9: 38        SEC                   
  $4AAA: AD C2 F1  LDA $F1C2             
  $4AAD: 6D C3 F1  ADC $F1C3             
  $4AB0: 8D 83 B0  STA $B083             
  $4AB3: 38        SEC                   
  $4AB4: 6D C4 F1  ADC $F1C4             
  $4AB7: 8D CB B0  STA $B0CB             
  $4ABA: 18        CLC                   
  $4ABB: A9 00     LDA #$00              
  $4ABD: 6D C5 F1  ADC $F1C5             
  $4AC0: 8D 80 B1  STA $B180             
  $4AC3: A9 02     LDA #$02              
  $4AC5: 69 00     ADC #$00              
  $4AC7: 8D 81 B1  STA $B181             
  $4ACA: 18        CLC                   
  $4ACB: A9 00     LDA #$00              
  $4ACD: 6D C5 F1  ADC $F1C5             
  $4AD0: 8D 90 B1  STA $B190             
  $4AD3: A9 03     LDA #$03              
  $4AD5: 69 00     ADC #$00              
  $4AD7: 8D 91 B1  STA $B191             
  $4ADA: 18        CLC                   
  $4ADB: A9 00     LDA #$00              
  $4ADD: 6D C5 F1  ADC $F1C5             
  $4AE0: 8D A3 B1  STA $B1A3             
  $4AE3: A9 04     LDA #$04              
  $4AE5: 69 00     ADC #$00              
  $4AE7: 8D A4 B1  STA $B1A4             
  $4AEA: 18        CLC                   
  $4AEB: A9 00     LDA #$00              
  $4AED: 6D C5 F1  ADC $F1C5             
  $4AF0: 8D B3 B1  STA $B1B3             
  $4AF3: A9 05     LDA #$05              
  $4AF5: 69 00     ADC #$00              
  $4AF7: 8D B4 B1  STA $B1B4             
  $4AFA: 18        CLC                   
  $4AFB: A9 00     LDA #$00              
  $4AFD: 6D C5 F1  ADC $F1C5             
  $4B00: 8D C6 B1  STA $B1C6             
  $4B03: A9 06     LDA #$06              
  $4B05: 69 00     ADC #$00              
  $4B07: 8D C7 B1  STA $B1C7             
  $4B0A: 18        CLC                   
  $4B0B: A9 00     LDA #$00              
  $4B0D: 6D C5 F1  ADC $F1C5             
  $4B10: 8D D6 B1  STA $B1D6             
  $4B13: A9 07     LDA #$07              
  $4B15: 69 00     ADC #$00              
  $4B17: 8D D7 B1  STA $B1D7             
  $4B1A: AE C5 F1  LDX $F1C5             
  $4B1D: CA        DEX                   
  $4B1E: 8E 65 B2  STX $B265             
  $4B21: AD C1 F1  LDA $F1C1             
  $4B24: 8D 3C 5B  STA $5B3C             
  $4B27: 18        CLC                   
  $4B28: 69 06     ADC #$06              
  $4B2A: 8D 3B 5B  STA $5B3B             
  $4B2D: 38        SEC                   
  $4B2E: A9 20     LDA #$20               ; ' '
  $4B30: 6D C4 F1  ADC $F1C4             
  $4B33: 8D D1 B0  STA $B0D1             
  $4B36: A9 1E     LDA #$1E              
  $4B38: 69 00     ADC #$00              
  $4B3A: 8D D2 B0  STA $B0D2             
  $4B3D: 60        RTS                   
SIM_INSTALL_NMI_IRQ:
  $4B3E: 78        SEI                   
  $4B3F: A9 F5     LDA #$F5              
  $4B41: 8D FA FF  STA HW_NMI_LO         
  $4B44: 8D 18 03  STA NMI_VEC_LO        
  $4B47: A9 77     LDA #$77               ; 'w'
  $4B49: 8D FB FF  STA HW_NMI_HI         
  $4B4C: 8D 19 03  STA NMI_VEC_HI        
  $4B4F: A9 7F     LDA #$7F              
  $4B51: 8D 0D DD  STA CIA2_ICR          
  $4B54: AD 0D DD  LDA CIA2_ICR          
  $4B57: 78        SEI                   
  $4B58: A9 00     LDA #$00              
  $4B5A: 85 A5     STA $A5               
  $4B5C: 85 A7     STA $A7               
  $4B5E: 85 A9     STA $A9               
  $4B60: A9 40     LDA #$40               ; '@'
  $4B62: 85 A6     STA $A6               
  $4B64: A9 09     LDA #$09              
  $4B66: 85 A8     STA $A8               
  $4B68: A9 03     LDA #$03              
  $4B6A: 85 AA     STA $AA               
  $4B6C: A9 4F     LDA #$4F               ; 'O'
  $4B6E: 48        PHA                   
  $4B6F: 20 00 0D  JSR S_MEMCPY_UNDER_IO 
  $4B72: A9 00     LDA #$00              
  $4B74: 85 A5     STA $A5               
  $4B76: 85 A7     STA $A7               
  $4B78: 85 A9     STA $A9               
  $4B7A: A9 60     LDA #$60               ; '`'
  $4B7C: 85 A6     STA $A6               
  $4B7E: A9 02     LDA #$02              
  $4B80: 85 A8     STA $A8               
  $4B82: A9 06     LDA #$06              
  $4B84: 85 AA     STA $AA               
  $4B86: 20 00 0D  JSR S_MEMCPY_UNDER_IO 
  $4B89: A9 35     LDA #$35               ; '5'
  $4B8B: 85 01     STA CPU_PORT          
  $4B8D: A9 45     LDA #$45               ; 'E'
  $4B8F: 8D FE FF  STA HW_IRQ_LO         
  $4B92: A9 85     LDA #$85              
  $4B94: 8D FF FF  STA HW_IRQ_HI         
  $4B97: A9 7F     LDA #$7F              
  $4B99: 8D 0D DC  STA CIA1_ICR          
  $4B9C: AD 0D DC  LDA CIA1_ICR          
  $4B9F: AD 11 D0  LDA VIC_CTRL1         
  $4BA2: 29 7F     AND #$7F              
  $4BA4: 8D 11 D0  STA VIC_CTRL1         
  $4BA7: A9 00     LDA #$00              
  $4BA9: 8D 12 D0  STA VIC_RASTER        
  $4BAC: AD 19 D0  LDA VIC_IRR           
  $4BAF: A9 01     LDA #$01              
  $4BB1: 8D 1A D0  STA VIC_IMR           
  $4BB4: AD 30 D0  LDA $D030             
  $4BB7: 29 01     AND #$01              
  $4BB9: F0 0F     BEQ L_4BCA            
  $4BBB: A9 FB     LDA #$FB              
  $4BBD: 8D B5 87  STA $87B5             
  $4BC0: A9 87     LDA #$87              
  $4BC2: 8D BA 87  STA $87BA             
  $4BC5: A9 9A     LDA #$9A              
  $4BC7: 8D 55 85  STA $8555             
L_4BCA:
  $4BCA: AE 32 F1  LDX $F132             
  $4BCD: 18        CLC                   
  $4BCE: BD 82 81  LDA $8182,X           
  $4BD1: 69 04     ADC #$04              
  $4BD3: 4A        LSR A                 
  $4BD4: 4A        LSR A                 
  $4BD5: 4A        LSR A                 
  $4BD6: 8D 27 E9  STA $E927             
  $4BD9: 18        CLC                   
  $4BDA: BD DA 81  LDA $81DA,X           
  $4BDD: 69 04     ADC #$04              
  $4BDF: 4A        LSR A                 
  $4BE0: 4A        LSR A                 
  $4BE1: 4A        LSR A                 
  $4BE2: 8D 29 E9  STA $E929             
  $4BE5: A9 61     LDA #$61               ; 'a'
  $4BE7: 48        PHA                   
  $4BE8: 18        CLC                   
  $4BE9: AD C6 F1  LDA $F1C6             
  $4BEC: 69 04     ADC #$04              
  $4BEE: 4A        LSR A                 
  $4BEF: 4A        LSR A                 
  $4BF0: 4A        LSR A                 
  $4BF1: 8D 28 E9  STA $E928             
  $4BF4: 18        CLC                   
  $4BF5: AD C7 F1  LDA $F1C7             
  $4BF8: 69 04     ADC #$04              
  $4BFA: 4A        LSR A                 
  $4BFB: 4A        LSR A                 
  $4BFC: 4A        LSR A                 
  $4BFD: 8D 2A E9  STA $E92A             
  $4C00: AE 32 F1  LDX $F132             
  $4C03: E0 03     CPX #$03              
  $4C05: B0 08     BCS L_4C0F            
  $4C07: BD 6E 82  LDA ENEMY_ACTIVE_FLAGS,X
  $4C0A: 09 40     ORA #$40               ; '@'
  $4C0C: 9D 6E 82  STA ENEMY_ACTIVE_FLAGS,X
L_4C0F:
  $4C0F: AD 02 DD  LDA CIA2_DDRA         
  $4C12: 09 03     ORA #$03              
  $4C14: 8D 02 DD  STA CIA2_DDRA         
  $4C17: AD 00 DD  LDA CIA2_PRA          
  $4C1A: 29 FC     AND #$FC              
  $4C1C: 09 02     ORA #$02              
  $4C1E: 8D 00 DD  STA CIA2_PRA          
  $4C21: A9 18     LDA #$18              
  $4C23: 8D 16 D0  STA VIC_CTRL2         
  $4C26: AD 11 D0  LDA VIC_CTRL1         
  $4C29: 09 20     ORA #$20               ; ' '
  $4C2B: 29 EF     AND #$EF              
  $4C2D: 8D 11 D0  STA VIC_CTRL1         
  $4C30: A2 FF     LDX #$FF              
  $4C32: A9 00     LDA #$00              
L_4C34:
  $4C34: 95 00     STA CPU_DDR,X         
  $4C36: CA        DEX                   
  $4C37: E0 01     CPX #$01              
  $4C39: D0 F9     BNE L_4C34            
  $4C3B: A0 82     LDY #$82              
  $4C3D: AD 30 F1  LDA $F130             
L_4C40:
  $4C40: C0 00     CPY #$00              
  $4C42: F0 10     BEQ L_4C54            
  $4C44: 88        DEY                   
  $4C45: 99 00 D8  STA $D800,Y           
  $4C48: 99 82 D8  STA $D882,Y           
  $4C4B: 99 04 D9  STA $D904,Y           
  $4C4E: 99 86 D9  STA $D986,Y           
  $4C51: 4C 40 4C  JMP L_4C40            
L_4C54:
  $4C54: A9 60     LDA #$60               ; '`'
  $4C56: 85 44     STA $44               
  $4C58: A9 74     LDA #$74               ; 't'
  $4C5A: 85 2E     STA $2E               
  $4C5C: A9 01     LDA #$01              
  $4C5E: 85 85     STA $85               
  $4C60: A9 00     LDA #$00              
  $4C62: 85 38     STA VIEWPORT_BUF_IDX  
  $4C64: 85 6A     STA $6A               
  $4C66: 85 33     STA $33               
  $4C68: 85 84     STA $84               
  $4C6A: 8D 1B D0  STA VIC_SPBGPR        
  $4C6D: 85 89     STA FIRE_TRIGGER      
  $4C6F: 85 9F     STA $9F               
  $4C71: 85 DA     STA FRAME_COUNTER     
  $4C73: 85 DB     STA $DB               
  $4C75: 85 DC     STA AIRBORNE_FLAG     
  $4C77: 85 71     STA VSYNC_WAIT_FLAG   
  $4C79: 85 D6     STA KEY_ACTION_IDX    
  $4C7B: 85 D7     STA VIEW_ANGLE_OFFSET 
  $4C7D: 85 E1     STA $E1               
  $4C7F: 85 E2     STA $E2               
  $4C81: 85 E9     STA $E9               
  $4C83: 85 58     STA $58               
  $4C85: 85 C5     STA $C5               
  $4C87: 85 9E     STA $9E               
  $4C89: 85 AF     STA $AF               
  $4C8B: 85 5A     STA $5A               
  $4C8D: 85 5B     STA $5B               
  $4C8F: 85 5F     STA $5F               
  $4C91: 85 5D     STA $5D               
  $4C93: 85 5E     STA $5E               
  $4C95: 85 F8     STA ECM_STATE         
  $4C97: 85 F9     STA IR_JAMMER_STATE   
  $4C99: 85 FA     STA DECOY_TRIGGER     
  $4C9B: 85 FC     STA $FC               
  $4C9D: 20 44 C7  JSR SID_SILENCE_ALL   
  $4CA0: A9 FF     LDA #$FF              
  $4CA2: 8D 06 DC  STA CIA1_TBLO         
  $4CA5: 85 7D     STA $7D               
  $4CA7: 85 81     STA $81               
  $4CA9: 85 87     STA $87               
  $4CAB: 85 A4     STA $A4               
  $4CAD: 85 C9     STA $C9               
  $4CAF: 85 78     STA $78               
  $4CB1: 85 CE     STA $CE               
  $4CB3: 85 C8     STA $C8               
  $4CB5: 8D 42 5B  STA $5B42             
  $4CB8: 85 82     STA $82               
  $4CBA: 85 A1     STA $A1               
  $4CBC: 8D 4B 5B  STA $5B4B             
  $4CBF: 85 F7     STA $F7               
  $4CC1: 85 A2     STA $A2               
  $4CC3: 85 80     STA $80               
  $4CC5: 8D 04 DD  STA CIA2_TALO         
  $4CC8: 8D 05 DD  STA CIA2_TAHI         
  $4CCB: A9 01     LDA #$01              
  $4CCD: 85 99     STA $99               
  $4CCF: A9 05     LDA #$05              
  $4CD1: 85 88     STA TARGET_MODE_STATE 
  $4CD3: AD 00 F0  LDA $F000             
  $4CD6: 85 67     STA $67               
  $4CD8: AA        TAX                   
  $4CD9: E8        INX                   
  $4CDA: BD A7 4F  LDA D_4FA7,X          
  $4CDD: 30 0C     BMI L_4CEB            
  $4CDF: AA        TAX                   
L_4CE0:
  $4CE0: BD 6E 82  LDA ENEMY_ACTIVE_FLAGS,X
  $4CE3: 29 7F     AND #$7F              
  $4CE5: 9D 6E 82  STA ENEMY_ACTIVE_FLAGS,X
  $4CE8: CA        DEX                   
  $4CE9: 10 F5     BPL L_4CE0            
L_4CEB:
  $4CEB: A9 7F     LDA #$7F              
  $4CED: 8D 07 DC  STA CIA1_TBHI         
  $4CF0: A9 59     LDA #$59               ; 'Y'
  $4CF2: 8D 0F DC  STA CIA1_CRB          
  $4CF5: A9 11     LDA #$11              
  $4CF7: 8D 0E DD  STA CIA2_CRA          
  $4CFA: AD 82 F1  LDA $F182             
  $4CFD: 85 63     STA FUEL_LO           
  $4CFF: AD 83 F1  LDA $F183             
  $4D02: 85 64     STA FUEL_HI           
  $4D04: A2 00     LDX #$00              
  $4D06: A0 41     LDY #$41               ; 'A'
L_4D08:
  $4D08: 98        TYA                   
  $4D09: 9D F8 77  STA $77F8,X           
  $4D0C: 9D F8 57  STA $57F8,X           
  $4D0F: C8        INY                   
  $4D10: E8        INX                   
  $4D11: E0 08     CPX #$08              
  $4D13: D0 F3     BNE L_4D08            
  $4D15: A2 00     LDX #$00              
  $4D17: A0 B0     LDY #$B0              
L_4D19:
  $4D19: 98        TYA                   
  $4D1A: 9D F8 EF  STA $EFF8,X           
  $4D1D: C8        INY                   
  $4D1E: E8        INX                   
  $4D1F: E0 08     CPX #$08              
  $4D21: D0 F6     BNE L_4D19            
  $4D23: A2 3F     LDX #$3F               ; '?'
  $4D25: A9 00     LDA #$00              
L_4D27:
  $4D27: 9D 40 EC  STA $EC40,X           
  $4D2A: CA        DEX                   
  $4D2B: 10 FA     BPL L_4D27            
  $4D2D: A9 01     LDA #$01              
  $4D2F: 85 FF     STA AUTOPILOT_FLAG    
  $4D31: 8D C2 FA  STA $FAC2             
  $4D34: 20 3D 7B  JSR UPDATE_WAYPOINT_MARKER_SPR
  $4D37: A9 00     LDA #$00              
  $4D39: 85 FF     STA AUTOPILOT_FLAG    
  $4D3B: 20 3D 7B  JSR UPDATE_WAYPOINT_MARKER_SPR
  $4D3E: A9 B0     LDA #$B0              
  $4D40: 8D F8 EF  STA $EFF8             
  $4D43: AD 7D F1  LDA $F17D             
  $4D46: 8D 59 81  STA PLAYER_X_LO       
  $4D49: AD 7E F1  LDA $F17E             
  $4D4C: 8D 85 81  STA PLAYER_X_HI       
  $4D4F: AD 7F F1  LDA $F17F             
  $4D52: 8D B1 81  STA PLAYER_Y_LO       
  $4D55: AD 80 F1  LDA $F180             
  $4D58: 8D DD 81  STA PLAYER_Y_HI       
  $4D5B: A9 06     LDA #$06              
  $4D5D: 8D 09 82  STA PLAYER_Z_LO       
  $4D60: A9 00     LDA #$00              
  $4D62: 8D 35 82  STA PLAYER_Z_HI       
  $4D65: A9 18     LDA #$18              
  $4D67: 8D 3D 81  STA $813D             
  $4D6A: A9 00     LDA #$00              
  $4D6C: 8D 41 81  STA $8141             
  $4D6F: A9 00     LDA #$00              
  $4D71: 85 4E     STA $4E               
  $4D73: AD 81 F1  LDA $F181             
  $4D76: 0A        ASL A                 
  $4D77: 26 4E     ROL $4E               
  $4D79: 0A        ASL A                 
  $4D7A: 26 4E     ROL $4E               
  $4D7C: 8D 61 82  STA PLAYER_HDG_LO     
  $4D7F: A5 4E     LDA $4E               
  $4D81: 8D 65 82  STA PLAYER_HDG_HI     
  $4D84: A9 90     LDA #$90              
  $4D86: 85 A5     STA $A5               
  $4D88: A9 4E     LDA #$4E               ; 'N'
  $4D8A: 85 A6     STA $A6               
  $4D8C: A9 40     LDA #$40               ; '@'
  $4D8E: 85 A7     STA $A7               
  $4D90: A9 50     LDA #$50               ; 'P'
  $4D92: 85 A8     STA $A8               
  $4D94: A9 3F     LDA #$3F               ; '?'
  $4D96: 85 A9     STA $A9               
  $4D98: A9 00     LDA #$00              
  $4D9A: 85 AA     STA $AA               
  $4D9C: 20 00 0D  JSR S_MEMCPY_UNDER_IO 
  $4D9F: A9 D8     LDA #$D8              
  $4DA1: 85 A5     STA $A5               
  $4DA3: A9 4D     LDA #$4D               ; 'M'
  $4DA5: 85 A6     STA $A6               
  $4DA7: A9 00     LDA #$00              
  $4DA9: 85 A7     STA $A7               
  $4DAB: A9 01     LDA #$01              
  $4DAD: 85 A8     STA $A8               
  $4DAF: A9 78     LDA #$78               ; 'x'
  $4DB1: 85 A9     STA $A9               
  $4DB3: A9 00     LDA #$00              
  $4DB5: 85 AA     STA $AA               
  $4DB7: 20 00 0D  JSR S_MEMCPY_UNDER_IO 
  $4DBA: A9 50     LDA #$50               ; 'P'
  $4DBC: 85 A5     STA $A5               
  $4DBE: A9 4E     LDA #$4E               ; 'N'
  $4DC0: 85 A6     STA $A6               
  $4DC2: A9 00     LDA #$00              
  $4DC4: 85 A7     STA $A7               
  $4DC6: A9 D0     LDA #$D0              
  $4DC8: 85 A8     STA $A8               
  $4DCA: A9 40     LDA #$40               ; '@'
  $4DCC: 85 A9     STA $A9               
  $4DCE: A9 00     LDA #$00              
  $4DD0: 85 AA     STA $AA               
  $4DD2: 20 00 0D  JSR S_MEMCPY_UNDER_IO 
  $4DD5: 4C CF 4E  JMP L_4ECF            
  $4DD8:  .byte $0B, $0B, $0B, $0B, $0B, $0B, $0B, $0B ; |........|
  $4DE0:  .byte $0B, $0E, $0B, $0B, $0B, $0B, $0B, $0B ; |........|
  $4DE8:  .byte $0B, $0B, $0E, $0E, $0B, $0B, $0B, $0B ; |........|
  $4DF0:  .byte $0B, $0B, $0B, $0E, $0E, $0E, $0B, $0B ; |........|
  $4DF8:  .byte $0B, $0B, $0B, $0B, $07, $07, $07, $07 ; |........|
  $4E00:  .byte $0B, $0B, $0B, $0B, $0B, $07, $07, $07 ; |........|
  $4E08:  .byte $07, $07, $0B, $0B, $0B, $0B, $07, $07 ; |........|
  $4E10:  .byte $07, $07, $07, $07, $0B, $0B, $0B, $08 ; |........|
  $4E18:  .byte $08, $08, $08, $08, $08, $08, $0B, $0B ; |........|
  $4E20:  .byte $08, $08, $08, $08, $08, $08, $08, $08 ; |........|
  $4E28:  .byte $0B, $08, $08, $08, $08, $08, $08, $08 ; |........|
  $4E30:  .byte $08, $08, $08, $08, $08, $08, $08, $08 ; |........|
  $4E38:  .byte $08, $08, $08, $08, $85, $85, $85, $84 ; |........|
  $4E40:  .byte $84, $83, $83, $82, $82, $81, $81, $81 ; |........|
  $4E48:  .byte $80, $80, $81, $81, $82, $83, $84, $85 ; |........|
  $4E50:  .byte $00, $0E, $0D, $0C, $0B, $0A, $09, $08 ; |........|
  $4E58:  .byte $CF, $CE, $CD, $CC, $CB, $CA, $C9      ; |.......|
D_4E5F:
  $4E5F:  .byte $C8, $00, $DC, $DC, $DC, $DC, $DC, $DC ; |........|
  $4E67:  .byte $DC, $DA, $DA, $DA, $DA, $DA, $DA, $DA ; |........|
  $4E6F:  .byte $DA, $00                               ; |..|
  $4E71:  .text "HIJKLMNO"
  $4E79:  .byte $88, $89, $8A, $8B, $8C, $8D, $8E, $00 ; |........|
  $4E81:  .byte $DD, $DD, $DD, $DD, $DD, $DD, $DD, $DD ; |........|
  $4E89:  .byte $DE, $DE, $DE, $DE, $DE, $DE, $DE, $00 ; |........|
  $4E91:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $4E99:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $4EA1:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $4EA9:  .byte $00, $00, $7C, $10, $7C, $02, $28, $80 ; |..|.|.(.|
  $4EB1:  .byte $01, $45, $00, $00, $82, $00, $00, $00 ; |.E......|
  $4EB9:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $4EC1:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $4EC9:  .byte $00, $00, $00, $00, $00, $00           ; |......|
L_4ECF:
  $4ECF: A9 01     LDA #$01              
  $4ED1: 85 83     STA MFD_MODE          
  $4ED3: 8D F5 83  STA $83F5             
  $4ED6: 20 0F CD  JSR UPDATE_MFD_DISPLAY
  $4ED9: 20 5C C3  JSR HUD_SET_TEXT_NORMAL_MODE
  $4EDC: 20 10 B8  JSR CLEAR_MFD_WINDOW  
  $4EDF: A9 8E     LDA #$8E              
  $4EE1: 85 D4     STA HUD_STR_PTR_LO    
  $4EE3: A9 4F     LDA #$4F               ; 'O'
  $4EE5: 85 D5     STA HUD_STR_PTR_HI    
  $4EE7: A9 06     LDA #$06              
  $4EE9: 85 22     STA $22               
  $4EEB: A9 19     LDA #$19              
  $4EED: 85 15     STA $15               
  $4EEF: 20 C4 C2  JSR HUD_PRINT_STR     
  $4EF2: A9 99     LDA #$99              
  $4EF4: 85 D4     STA HUD_STR_PTR_LO    
  $4EF6: A9 4F     LDA #$4F               ; 'O'
  $4EF8: 85 D5     STA HUD_STR_PTR_HI    
  $4EFA: A9 07     LDA #$07              
  $4EFC: 85 22     STA $22               
  $4EFE: A9 19     LDA #$19              
  $4F00: 85 15     STA $15               
  $4F02: 20 C4 C2  JSR HUD_PRINT_STR     
  $4F05: A9 01     LDA #$01              
  $4F07: 8D AA C4  STA $C4AA             
  $4F0A: A2 0F     LDX #$0F              
  $4F0C: 8E F8 83  STX $83F8             
  $4F0F: 20 8A C4  JSR DRAW_COCKPIT_LAMP 
  $4F12: AD D3 F0  LDA $F0D3             
  $4F15: 8D 5B 3F  STA $3F5B             
  $4F18: AD D4 F0  LDA $F0D4             
  $4F1B: A2 09     LDX #$09              
L_4F1D:
  $4F1D: 9D AC EE  STA $EEAC,X           
  $4F20: 9D D4 EE  STA $EED4,X           
  $4F23: 9D FC EE  STA $EEFC,X           
  $4F26: 9D 24 EF  STA $EF24,X           
  $4F29: 9D 4C EF  STA $EF4C,X           
  $4F2C: 9D 74 EF  STA $EF74,X           
  $4F2F: 9D 9C EF  STA $EF9C,X           
  $4F32: CA        DEX                   
  $4F33: 10 E8     BPL L_4F1D            
  $4F35: 18        CLC                   
  $4F36: AE A8 F0  LDX $F0A8             
  $4F39: E8        INX                   
  $4F3A: 8E 20 3D  STX $3D20             
  $4F3D: AE 58 F1  LDX $F158             
  $4F40: BD 8B 4F  LDA D_4F8B,X          
  $4F43: A2 1D     LDX #$1D              
L_4F45:
  $4F45: 9D CC E8  STA $E8CC,X           
  $4F48: CA        DEX                   
  $4F49: 10 FA     BPL L_4F45            
  $4F4B: 8D BC 3E  STA $3EBC             
  $4F4E: A9 7E     LDA #$7E               ; '~'
  $4F50: 85 D4     STA HUD_STR_PTR_LO    
  $4F52: A9 4F     LDA #$4F               ; 'O'
  $4F54: 85 D5     STA HUD_STR_PTR_HI    
  $4F56: A9 04     LDA #$04              
  $4F58: 85 22     STA $22               
  $4F5A: A9 19     LDA #$19              
  $4F5C: 85 15     STA $15               
  $4F5E: 20 C4 C2  JSR HUD_PRINT_STR     
  $4F61: 60        RTS                   
  $4F62:  .byte $A2, $0A, $BD, $53, $68, $DD, $BB, $4F ; |...Sh..O|
  $4F6A:  .byte $D0, $06, $CA, $10, $F5, $4C, $61, $4F ; |.....LaO|
  $4F72:  .byte $A2, $03, $A9, $0F, $9D, $8C, $B7, $CA ; |........|
  $4F7A:  .byte $10, $F8, $30, $F1, $0C                ; |..0..|
  $4F7F:  .text " SQUAWK 0810"
D_4F8B:
  $4F8B:  .byte $04, $06, $08, $0A                     ; |....|
  $4F8F:  .text "  READY TO"
  $4F99:  .byte $0D                                    ; |.|
  $4F9A:  .byte $53                                    ; |S|
  $4F9B:  .byte $54                                    ; |T|
  $4F9C:  .byte $41                                    ; |A|
  $4F9D:  .byte $52                                    ; |R|
  $4F9E:  .byte $54                                    ; |T|
D_4F9F:
  $4F9F:  .text " ENGINES"
D_4FA7:
  $4FA7:  .byte $02, $01, $00, $FF, $30, $03           ; |....0.|
  $4FAD:  .text "qropxoxw`qpzqw :h"
  $4FBE:  .byte $B1, $BB, $20, $8A, $69, $C8, $C6, $B7 ; |.. .i...|
