; Module: f6 (DSD-patched fastloader stub ($6800))
; File:   data/extract/f6 (1018 bytes, PRG header=$6800)
; Base:   $6800-$6BF8 (1016 bytes)
; Mode:   flow-based recursive descent (group: f6)
; Stats:  91 instructions, 200 B code (19.7%), 816 B data/unreached

L_6800:
  $6800: 60        RTS                   
  $6801:  .byte $60, $60                               ; |``|
L_6803:
  $6803: A2 00     LDX #$00              
  $6805: A0 6B     LDY #$6B               ; 'k'
  $6807: 86 FE     STX $FE               
  $6809: 84 FF     STY $FF               
  $680B: A9 06     LDA #$06              
  $680D: 85 FD     STA $FD               
  $680F: A9 00     LDA #$00              
  $6811: 85 FC     STA $FC               
  $6813: A9 01     LDA #$01              
  $6815: 85 FB     STA $FB               
L_6817:
  $6817: A9 08     LDA #$08              
  $6819: 85 FA     STA $FA               
L_681B:
  $681B: A9 08     LDA #$08              
  $681D: 20 B1 FF  JSR KERNAL_LISTEN     
  $6820: A9 6F     LDA #$6F               ; 'o'
  $6822: 20 93 FF  JSR KERNAL_SECOND     
  $6825: A9 4D     LDA #$4D               ; 'M'
  $6827: 20 A8 FF  JSR KERNAL_CIOUT      
  $682A: A9 2D     LDA #$2D               ; '-'
  $682C: 20 A8 FF  JSR KERNAL_CIOUT      
  $682F: A9 57     LDA #$57               ; 'W'
  $6831: 20 A8 FF  JSR KERNAL_CIOUT      
  $6834: A5 FC     LDA $FC               
  $6836: 20 A8 FF  JSR KERNAL_CIOUT      
  $6839: A5 FD     LDA $FD               
  $683B: 20 A8 FF  JSR KERNAL_CIOUT      
  $683E: A9 20     LDA #$20               ; ' '
  $6840: 20 A8 FF  JSR KERNAL_CIOUT      
  $6843: A0 00     LDY #$00              
L_6845:
  $6845: B1 FE     LDA ($FE),Y           
  $6847: 20 A8 FF  JSR KERNAL_CIOUT      
  $684A: C8        INY                   
  $684B: C0 20     CPY #$20               ; ' '
  $684D: D0 F6     BNE L_6845            
  $684F: 20 AE FF  JSR KERNAL_UNLSN      
  $6852: 98        TYA                   
  $6853: 65 FE     ADC $FE               
  $6855: 85 FE     STA $FE               
  $6857: 90 02     BCC L_685B            
  $6859: E6 FF     INC $FF               
L_685B:
  $685B: 98        TYA                   
  $685C: 18        CLC                   
  $685D: 65 FC     ADC $FC               
  $685F: 85 FC     STA $FC               
  $6861: 90 02     BCC L_6865            
  $6863: E6 FD     INC $FD               
L_6865:
  $6865: C6 FA     DEC $FA               
  $6867: D0 B2     BNE L_681B            
  $6869: C6 FB     DEC $FB               
  $686B: D0 AA     BNE L_6817            
  $686D: A9 08     LDA #$08              
  $686F: 20 B1 FF  JSR KERNAL_LISTEN     
  $6872: A9 6F     LDA #$6F               ; 'o'
  $6874: 20 93 FF  JSR KERNAL_SECOND     
  $6877: A9 4D     LDA #$4D               ; 'M'
  $6879: 20 A8 FF  JSR KERNAL_CIOUT      
  $687C: A9 2D     LDA #$2D               ; '-'
  $687E: 20 A8 FF  JSR KERNAL_CIOUT      
  $6881: A9 45     LDA #$45               ; 'E'
  $6883: 20 A8 FF  JSR KERNAL_CIOUT      
  $6886: A9 00     LDA #$00              
  $6888: 20 A8 FF  JSR KERNAL_CIOUT      
  $688B: A9 06     LDA #$06              
  $688D: 20 A8 FF  JSR KERNAL_CIOUT      
  $6890: 20 AE FF  JSR KERNAL_UNLSN      
  $6893: A9 0F     LDA #$0F              
  $6895: A2 08     LDX #$08              
  $6897: A8        TAY                   
  $6898: 20 BA FF  JSR KERNAL_SETLFS     
  $689B: A9 06     LDA #$06              
  $689D: A2 F0     LDX #$F0              
  $689F: A0 6B     LDY #$6B               ; 'k'
  $68A1: 20 BD FF  JSR KERNAL_SETNAM     
  $68A4: 20 C0 FF  JSR KERNAL_OPEN       
  $68A7: A2 0F     LDX #$0F              
  $68A9: 20 C6 FF  JSR KERNAL_CHKIN      
  $68AC: 20 CF FF  JSR KERNAL_CHRIN      
  $68AF: 48        PHA                   
  $68B0: A9 0F     LDA #$0F              
  $68B2: 20 C3 FF  JSR KERNAL_CLOSE      
  $68B5: 20 CC FF  JSR KERNAL_CLRCHN     
  $68B8: 68        PLA                   
  $68B9: A2 CA     LDX #$CA              
  $68BB: C9 03     CMP #$03              
  $68BD: F0 02     BEQ L_68C1            
  $68BF: A2 CF     LDX #$CF              
L_68C1:
  $68C1: A0 68     LDY #$68               ; 'h'
  $68C3: 8E 30 03  STX LOAD_VEC_LO       
  $68C6: 8C 31 03  STY LOAD_VEC_HI       
  $68C9: 60        RTS                   
  $68CA:  .byte $20, $00, $69, $58, $60, $20, $00, $6A ; | .iX` .j|
  $68D2:  .byte $58, $60, $00, $00, $00, $00, $00, $00 ; |X`......|
  $68DA:  .byte $00, $00, $00, $00, $00, $00           ; |......|
  $68E0:  .text "dsd rules the commodore"
  $68F7:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $68FF:  .byte $00, $A5, $BA, $20, $B1, $FF, $A9, $6F ; |... ...o|
  $6907:  .byte $20, $93, $FF, $A0, $00, $B9, $F4, $69 ; | ......i|
  $690F:  .byte $20, $A8, $FF, $C8, $C0, $05, $D0, $F5 ; | .......|
  $6917:  .byte $A0, $00, $B1, $BB, $20, $A8, $FF, $C8 ; |.... ...|
  $691F:  .byte $C4, $B7, $90, $F6, $A9, $00, $20, $A8 ; |...... .|
  $6927:  .byte $FF, $20, $AE, $FF, $AD, $11, $D0, $29 ; |. .....)|
  $692F:  .byte $07, $18, $69, $2E, $85, $26, $AD, $00 ; |..i..&..|
  $6937:  .byte $DD, $29, $07, $85, $2A, $48, $4A, $4A ; |.)..*HJJ|
  $693F:  .byte $85, $B4, $68, $49, $FF, $45, $B4, $85 ; |..hI.E..|
  $6947:  .byte $B4, $78, $AD, $00, $DD, $29, $03, $09 ; |.x...)..|
  $694F:  .byte $14, $8D, $00, $DD, $A2, $05, $A0, $00 ; |........|
  $6957:  .byte $88, $D0, $FD, $CA, $D0, $FA, $A9, $00 ; |........|
  $695F:  .byte $8D, $0E, $DC, $20, $BD, $69, $F0, $06 ; |... .i..|
  $6967:  .byte $EE, $0E, $DC, $4C, $04, $F7, $20, $BD ; |...L.. .|
  $696F:  .byte $69, $38, $E9, $02, $85, $C2, $A4, $B9 ; |i8......|
  $6977:  .byte $20, $BD, $69, $85, $AE, $20, $BD, $69 ; | .i.. .i|
  $697F:  .byte $85, $AF, $98, $D0, $08, $A5, $C3, $85 ; |........|
  $6987:  .byte $AE, $A5, $C4, $85, $AF, $20, $D2, $F5 ; |..... ..|
  $698F:  .byte $4C, $9E, $69, $20, $BD, $69, $D0, $05 ; |L.i .i..|
  $6997:  .byte $EE, $0E, $DC, $18, $60, $85, $C2, $A0 ; |....`...|
  $699F:  .byte $00, $20, $BD, $69, $91, $AE, $C8, $C4 ; |. .i....|
  $69A7:  .byte $C2, $B0, $06, $20, $C2, $69, $4C, $A3 ; |... .iL.|
  $69AF:  .byte $69, $98, $18, $65, $AE, $85, $AE, $90 ; |i..e....|
  $69B7:  .byte $DA, $E6, $AF, $4C, $92, $69, $A5, $2A ; |...L.i.*|
  $69BF:  .byte $09, $10, $AA, $2C, $00, $DD, $10, $FB ; |...,....|
  $69C7:  .byte $38, $AD, $12, $D0, $E5, $26, $90, $06 ; |8....&..|
  $69CF:  .byte $29, $07, $C9, $02, $90, $F2, $A5, $2A ; |)......*|
  $69D7:  .byte $8D, $00, $DD, $48, $68, $AD, $00, $DD ; |...Hh...|
  $69DF:  .byte $4A, $4A, $4D, $00, $DD, $4A, $4A, $4D ; |JJM..JJM|
  $69E7:  .byte $00, $DD, $4A, $4A, $4D, $00, $DD, $45 ; |..JJM..E|
  $69EF:  .byte $B4, $8E, $00, $DD, $60, $4D, $2D, $45 ; |....`M-E|
  $69F7:  .byte $00, $03, $00, $00, $00, $00, $00, $00 ; |........|
  $69FF:  .byte $00, $85, $AF, $85, $90, $A5, $BA, $20 ; |....... |
  $6A07:  .byte $B1, $FF, $A9, $FF, $20, $93, $FF, $A4 ; |.... ...|
  $6A0F:  .byte $90, $10, $03, $4C, $07, $F7, $B9, $C7 ; |...L....|
  $6A17:  .byte $6A, $20, $A8, $FF, $C8, $C0, $05, $90 ; |j ......|
  $6A1F:  .byte $F5, $20, $F6, $F3, $AD, $11, $D0, $29 ; |. .....)|
  $6A27:  .byte $07, $69, $2F, $8D, $7B, $6A, $AD, $00 ; |.i/.{j..|
  $6A2F:  .byte $DD, $29, $07, $8D, $00, $DD, $09, $20 ; |.)..... |
  $6A37:  .byte $85, $94, $4A, $4A, $45, $94, $29, $07 ; |..JJE.).|
  $6A3F:  .byte $8D, $9D, $6A, $AD, $15, $D0, $85, $A5 ; |..j.....|
  $6A47:  .byte $A9, $00, $8D, $15, $D0, $2C, $00, $DD ; |.....,..|
  $6A4F:  .byte $70, $FB, $20, $69, $6A, $A8, $20, $69 ; |p. ij. i|
  $6A57:  .byte $6A, $A6, $B9, $D0, $04, $A4, $C3, $A5 ; |j.......|
  $6A5F:  .byte $C4, $84, $AE, $85, $AF, $A0, $00, $A9 ; |........|
  $6A67:  .byte $91, $2C, $A9, $60, $8D, $A2, $6A, $A6 ; |.,.`..j.|
  $6A6F:  .byte $94, $38, $2C, $00, $DD, $50, $36, $78 ; |.8,..P6x|
  $6A77:  .byte $AD, $12, $D0, $E9, $20, $90, $04, $29 ; |.... ..)|
  $6A7F:  .byte $07, $F0, $F5, $8E, $00, $DD, $24, $80 ; |......$.|
  $6A87:  .byte $8A, $29, $07, $8D, $00, $DD, $AD, $00 ; |.)......|
  $6A8F:  .byte $DD, $4A, $4A, $4D, $00, $DD, $4A, $4A ; |.JJM..JJ|
  $6A97:  .byte $4D, $00, $DD, $4A, $4A, $49, $00, $4D ; |M..JJI.M|
  $6A9F:  .byte $00, $DD, $EA, $91, $AE, $C8, $D0, $C9 ; |........|
  $6AA7:  .byte $E6, $AF, $4C, $70, $6A, $2C, $00, $DD ; |..Lpj,..|
  $6AAF:  .byte $50, $FB, $EA, $EA, $EA, $30, $BA, $A6 ; |P....0..|
  $6AB7:  .byte $A5, $8E, $15, $D0, $58, $A4, $AF, $F0 ; |....X...|
  $6ABF:  .byte $02, $18, $60, $68, $68, $4C, $04, $F7 ; |..`hhL..|
  $6AC7:  .byte $4D, $2D, $45, $2C, $05, $00, $00, $00 ; |M-E,....|
  $6ACF:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $6AD7:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $6ADF:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $6AE7:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $6AEF:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $6AF7:  .byte $00, $00, $00, $00, $00, $00, $00, $00 ; |........|
  $6AFF:  .byte $00, $AD, $FE, $FF, $C9, $03, $F0, $0C ; |........|
  $6B07:  .byte $A9, $4F, $A2, $12, $A0, $01, $20, $1F ; |.O.... .|
  $6B0F:  .byte $06, $4C, $B5, $06, $A9, $50, $A2, $28 ; |.L...P.(|
  $6B17:  .byte $A0, $03, $20, $1F, $06, $4C, $B5, $06 ; |.. ..L..|
  $6B1F:  .byte $8D, $FF, $06, $20, $68, $06, $A2, $00 ; |... h...|
  $6B27:  .byte $A0, $07, $86, $F0, $84, $F1, $A0, $02 ; |........|
  $6B2F:  .byte $B1, $F0, $29, $8F, $C9, $82, $D0, $09 ; |..).....|
  $6B37:  .byte $A0, $05, $AD, $FF, $06, $D1, $F0, $F0 ; |........|
  $6B3F:  .byte $17, $18, $A5, $F0, $69, $20, $85, $F0 ; |....i ..|
  $6B47:  .byte $90, $E4, $AE, $00, $07, $F0, $06, $AC ; |........|
  $6B4F:  .byte $01, $07, $4C, $22, $06, $6C, $FC, $FF ; |..L".l..|
  $6B57:  .byte $C8, $B1, $F0, $C9, $A0, $D0, $E2, $A0 ; |........|
  $6B5F:  .byte $03, $B1, $F0, $AA, $C8, $B1, $F0, $A8 ; |........|
  $6B67:  .byte $60, $AD, $FF, $06, $C9, $50, $F0, $1F ; |`....P..|
  $6B6F:  .byte $A9, $08, $8D, $00, $18, $4D, $00, $1C ; |.....M..|
  $6B77:  .byte $8D, $00, $1C, $86, $0E, $84, $0F, $A9 ; |........|
  $6B7F:  .byte $80, $A2, $04, $20, $AE, $06, $A9, $08 ; |... ....|
  $6B87:  .byte $4D, $00, $1C, $8D, $00, $1C, $60, $86 ; |M.....`.|
  $6B8F:  .byte $0B, $84, $0C, $A2, $02, $A9, $94, $20 ; |....... |
  $6B97:  .byte $AE, $06, $A9, $AA, $20, $AE, $06, $A9 ; |.... ...|
  $6B9F:  .byte $96, $20, $AE, $06, $A0, $00, $B1, $4A ; |. .....J|
  $6BA7:  .byte $99, $00, $07, $C8, $D0, $F8, $60, $95 ; |......`.|
  $6BAF:  .byte $00, $B5, $00, $30, $FC, $60, $20, $68 ; |...0.` h|
  $6BB7:  .byte $06, $A9, $00, $A2, $03, $85, $F0, $85 ; |........|
  $6BBF:  .byte $F1, $86, $F2, $A0, $00, $A2, $02, $BD ; |........|
  $6BC7:  .byte $00, $07, $91, $F1, $E6, $F1, $D0, $02 ; |........|
  $6BCF:  .byte $E6, $F2, $E8, $D0, $F2, $E6, $F0, $A5 ; |........|
  $6BD7:  .byte $F0, $C9, $03, $F0, $10, $E8, $BD, $00 ; |........|
  $6BDF:  .byte $07, $A8, $CA, $BD, $00, $07, $AA, $20 ; |....... |
  $6BE7:  .byte $68, $06, $4C, $C2, $06, $60, $00, $00 ; |h.L..`..|
  $6BEF:  .byte $00, $4D, $2D, $52, $FE, $FF, $01, $00 ; |.M-R....|
  $6BF7:  .byte $00                                    ; |.|
