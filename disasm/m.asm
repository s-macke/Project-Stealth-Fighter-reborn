; Module: m (Flight simulator main loop & 3D core (entry $26B7 + 32-key dispatch $26BE/$26DE))
; File:   data/extract/m (6710 bytes, PRG header=$2000)
; Base:   $2583-$3FB7 (6708 bytes)
; Symbols: disasm/symbols/side2.json
; Mode:   flow-based recursive descent (group: m, s, i, n, sb, mr)
; Stats:  2839 instructions, 6082 B code (90.7%), 626 B data/unreached
; Notice: indirect JMP(s) at $2822

D_2583:
  $2583:  .byte $00, $01, $20, $21, $00, $01, $02, $03 ; |.. !....|
  $258B:  .text " #!\"AB@C`abc"
D_2597:
  $2597:  .byte $01, $01, $00, $00, $00, $00, $00, $00 ; |........|
  $259F:  .byte $00, $00, $00, $00, $00, $00, $00, $01 ; |........|
  $25A7:  .byte $01, $01, $02, $02, $02, $02, $02, $02 ; |........|
  $25AF:  .byte $02, $02, $02, $02, $02, $02, $02, $01 ; |........|
D_25B7:
  $25B7:  .byte $05, $04, $02, $01, $00, $00, $00, $00 ; |........|
  $25BF:  .byte $00, $00, $00, $00, $00, $02, $03, $04 ; |........|
  $25C7:  .byte $06, $07, $09, $0A, $0B, $0B, $0B, $0B ; |........|
  $25CF:  .byte $0B, $0B, $0B, $0B, $0B, $09, $08, $07 ; |........|
D_25D7:
  $25D7:  .byte $00, $00, $00, $00, $00, $02, $03, $04 ; |........|
  $25DF:  .byte $06, $07, $09, $0A, $0B, $0B, $0B, $0B ; |........|
  $25E7:  .byte $0B, $0B, $0B, $0B, $0B, $09, $08, $07 ; |........|
  $25EF:  .byte $05, $04, $02, $01, $00, $00, $00, $00 ; |........|
D_25F7:
  $25F7:  .byte $00, $00, $F8, $F8, $F8, $F8, $F8, $F8 ; |........|
  $25FF:  .byte $F8, $F8, $F8, $F8, $F8, $F8, $F8, $00 ; |........|
  $2607:  .byte $00, $00, $08, $08, $08, $08, $08, $08 ; |........|
  $260F:  .byte $08, $08, $08, $08, $08, $08, $08, $00 ; |........|
  $2617:  .byte $FC, $FC, $F4, $EC, $EC, $EC, $EC, $EC ; |........|
  $261F:  .byte $EC, $EC, $EC, $EC, $EC, $F4, $F4, $FC ; |........|
  $2627:  .byte $04, $04, $0C, $14, $14, $14, $14, $14 ; |........|
  $262F:  .byte $14, $14, $14, $14, $14, $0C, $0C, $04 ; |........|
  $2637:  .byte $FC, $F4, $E4, $DC, $D4, $D4, $D4, $D4 ; |........|
  $263F:  .byte $D4, $D4, $D4, $D4, $D4, $E4, $EC, $F4 ; |........|
  $2647:  .byte $04, $0C, $1C, $24, $2C, $2C, $2C, $2C ; |...$,,,,|
  $264F:  .byte $2C, $2C, $2C, $2C, $2C, $1C, $14, $0C ; |,,,,,...|
D_2657:
  $2657:  .byte $F8, $F8, $F8, $F8, $F8, $F8, $F8, $00 ; |........|
  $265F:  .byte $00, $00, $08, $08, $08, $08, $08, $08 ; |........|
  $2667:  .byte $08, $08, $08, $08, $08, $08, $08, $00 ; |........|
  $266F:  .byte $00, $00, $F8, $F8, $F8, $F8, $F8, $F8 ; |........|
  $2677:  .byte $EC, $EC, $EC, $EC, $EC, $F4, $F4, $FC ; |........|
  $267F:  .byte $04, $04, $0C, $14, $14, $14, $14, $14 ; |........|
  $2687:  .byte $14, $14, $14, $14, $14, $0C, $0C, $04 ; |........|
  $268F:  .byte $FC, $FC, $F4, $EC, $EC, $EC, $EC, $EC ; |........|
  $2697:  .byte $D4, $D4, $D4, $D4, $D4, $E4, $EC, $F4 ; |........|
  $269F:  .byte $04, $0C, $1C, $24, $2C, $2C, $2C, $2C ; |...$,,,,|
  $26A7:  .byte $2C, $2C, $2C, $2C, $2C, $1C, $14, $0C ; |,,,,,...|
  $26AF:  .byte $FC, $F4, $E4, $DC, $D4, $D4, $D4, $D4 ; |........|
SIM_ENTRY:
  $26B7: 20 3E 4B  JSR SIM_INSTALL_NMI_IRQ
  $26BA: 4C FE 26  JMP SIM_MAIN_LOOP     
LAST_KEY_IDX:
  $26BD:  .byte $FF                                    ; |.|
KEY_DISPATCH_LO:
  $26BE:  .byte $25, $68, $78, $97, $F3, $F9, $0E, $14 ; |%hx.....|
  $26C6:  .byte $1A, $20, $7E, $7E, $AF, $B9, $BC, $25 ; |. ~~...%|
  $26CE:  .byte $38, $2A, $D7, $AE, $A5, $B5, $C6, $0A ; |8*......|
  $26D6:  .byte $15, $26, $83, $3A, $32, $54, $70, $FF ; |.&.:2Tp.|
KEY_DISPATCH_HI:
  $26DE:  .byte $28, $28, $28, $28, $28, $28, $29, $29 ; |(((((())|
  $26E6:  .byte $29, $29, $29, $29, $29, $29, $29, $28 ; |)))))))(|
  $26EE:  .byte $2A, $28, $28, $28, $28, $28, $29, $2A ; |*((((()*|
  $26F6:  .byte $2A, $2A, $29, $FD, $2A, $2A, $2A, $28 ; |**).***(|
SIM_MAIN_LOOP:
  $26FE: AD 59 81  LDA PLAYER_X_LO       
  $2701: 8D 31 81  STA CAM_X_LO          
  $2704: AD 85 81  LDA PLAYER_X_HI       
  $2707: 8D 32 81  STA CAM_X_HI          
  $270A: AD B1 81  LDA PLAYER_Y_LO       
  $270D: 8D 33 81  STA CAM_Y_LO          
  $2710: AD DD 81  LDA PLAYER_Y_HI       
  $2713: 8D 34 81  STA CAM_Y_HI          
  $2716: AD 09 82  LDA PLAYER_Z_LO       
  $2719: 8D 35 81  STA CAM_Z_LO          
  $271C: AD 35 82  LDA PLAYER_Z_HI       
  $271F: 8D 36 81  STA CAM_Z_HI          
  $2722: AD F7 83  LDA VIEW_FRONT_FLAG   
  $2725: D0 12     BNE L_2739            
  $2727: AD 6D 82  LDA PLAYER_ROLL       
  $272A: 30 09     BMI L_2735            
  $272C: C9 41     CMP #$41               ; 'A'
  $272E: 90 09     BCC L_2739            
L_2730:
  $2730: 20 AF 29  JSR KEY_VIEW_FRONT    
  $2733: D0 04     BNE L_2739            
L_2735:
  $2735: C9 C0     CMP #$C0              
  $2737: 90 F7     BCC L_2730            
L_2739:
  $2739: A5 D7     LDA VIEW_ANGLE_OFFSET 
  $273B: F0 26     BEQ L_2763            
  $273D: 30 12     BMI L_2751            
  $273F: 38        SEC                   
  $2740: A9 00     LDA #$00              
  $2742: ED 6D 82  SBC PLAYER_ROLL       
  $2745: 8D 38 81  STA CAM_PITCH         
  $2748: AD 69 82  LDA PLAYER_PITCH      
  $274B: 8D 39 81  STA CAM_ROLL          
  $274E: 4C 6F 27  JMP L_276F            
L_2751:
  $2751: 38        SEC                   
  $2752: A9 00     LDA #$00              
  $2754: ED 69 82  SBC PLAYER_PITCH      
  $2757: 8D 39 81  STA CAM_ROLL          
  $275A: AD 6D 82  LDA PLAYER_ROLL       
  $275D: 8D 38 81  STA CAM_PITCH         
  $2760: 4C 6F 27  JMP L_276F            
L_2763:
  $2763: AD 6D 82  LDA PLAYER_ROLL       
  $2766: 8D 39 81  STA CAM_ROLL          
  $2769: AD 69 82  LDA PLAYER_PITCH      
  $276C: 8D 38 81  STA CAM_PITCH         
L_276F:
  $276F: AD 65 82  LDA PLAYER_HDG_HI     
  $2772: 85 50     STA $50               
  $2774: AD 61 82  LDA PLAYER_HDG_LO     
  $2777: 46 50     LSR $50               
  $2779: 6A        ROR A                 
  $277A: 46 50     LSR $50               
  $277C: 6A        ROR A                 
  $277D: 85 A0     STA $A0               
  $277F: 18        CLC                   
  $2780: 65 D7     ADC VIEW_ANGLE_OFFSET 
  $2782: 85 AC     STA $AC               
  $2784: 38        SEC                   
  $2785: A9 00     LDA #$00              
  $2787: E5 AC     SBC $AC               
  $2789: 8D 37 81  STA CAM_YAW           
  $278C: E6 DA     INC FRAME_COUNTER     
L_278E:
  $278E: A5 71     LDA VSYNC_WAIT_FLAG   
  $2790: D0 FC     BNE L_278E            
  $2792: 20 E4 C7  JSR SIM_BLINK_INDICATORS
  $2795: 20 FF F3  JSR MR_FLIGHT_SYSTEMS_TICK
  $2798: 20 1C 85  JSR SIM_FRAME_RENDER_TICK
  $279B: A9 FF     LDA #$FF              
  $279D: 85 D6     STA KEY_ACTION_IDX    
  $279F: A5 FC     LDA $FC               
  $27A1: F0 09     BEQ L_27AC            
  $27A3: 85 D6     STA KEY_ACTION_IDX    
  $27A5: A9 00     LDA #$00              
  $27A7: 85 FC     STA $FC               
  $27A9: 4C F9 27  JMP L_27F9            
L_27AC:
  $27AC: AD FA 83  LDA $83FA             
  $27AF: 29 03     AND #$03              
  $27B1: F0 16     BEQ L_27C9            
  $27B3: C9 03     CMP #$03              
  $27B5: F0 03     BEQ L_27BA            
  $27B7: A9 01     LDA #$01              
  $27B9: 2C        .byte $2C              ; BIT-skip next instruction
L_27BA:
  $27BA: A9 01     LDA #$01              
  $27BC: 25 DA     AND FRAME_COUNTER     
  $27BE: F0 09     BEQ L_27C9            
  $27C0: A9 00     LDA #$00              
  $27C2: 85 61     STA STICK_Y           
  $27C4: 85 62     STA STICK_X           
  $27C6: 4C F9 27  JMP L_27F9            
L_27C9:
  $27C9: AD E8 83  LDA JOY_X_LATCH       
  $27CC: 85 62     STA STICK_X           
  $27CE: CD EA 83  CMP $83EA             
  $27D1: 8D EA 83  STA $83EA             
  $27D4: F0 05     BEQ L_27DB            
  $27D6: A9 00     LDA #$00              
  $27D8: 85 D9     STA STICK_X_HOLD_CNT  
  $27DA: 2C        .byte $2C              ; BIT-skip next instruction
L_27DB:
  $27DB: E6 D9     INC STICK_X_HOLD_CNT  
  $27DD: AD E9 83  LDA JOY_Y_LATCH       
  $27E0: 85 61     STA STICK_Y           
  $27E2: CD EB 83  CMP $83EB             
  $27E5: 8D EB 83  STA $83EB             
  $27E8: F0 05     BEQ L_27EF            
  $27EA: A9 00     LDA #$00              
  $27EC: 85 D8     STA STICK_Y_HOLD_CNT  
  $27EE: 2C        .byte $2C              ; BIT-skip next instruction
L_27EF:
  $27EF: E6 D8     INC STICK_Y_HOLD_CNT  
  $27F1: A9 00     LDA #$00              
  $27F3: 8D E8 83  STA JOY_X_LATCH       
  $27F6: 8D E9 83  STA JOY_Y_LATCH       
L_27F9:
  $27F9: A5 D6     LDA KEY_ACTION_IDX    
  $27FB: C9 FF     CMP #$FF              
  $27FD: D0 06     BNE L_2805            
  $27FF: 8D BD 26  STA LAST_KEY_IDX      
  $2802: 4C 7D 2A  JMP SIM_POST_INPUT    
L_2805:
  $2805: CD BD 26  CMP LAST_KEY_IDX      
  $2808: D0 03     BNE L_280D            
  $280A: 4C 7D 2A  JMP SIM_POST_INPUT    
L_280D:
  $280D: 8D BD 26  STA LAST_KEY_IDX      
  $2810: A6 D6     LDX KEY_ACTION_IDX    
  $2812: BD BE 26  LDA KEY_DISPATCH_LO,X 
  $2815: 85 07     STA $07               
  $2817: BD DE 26  LDA KEY_DISPATCH_HI,X 
  $281A: 85 08     STA $08               
  $281C: A9 2A     LDA #$2A               ; '*'
  $281E: 48        PHA                   
  $281F: A9 7C     LDA #$7C               ; '|'
  $2821: 48        PHA                   
  $2822: 6C 07 00  JMP ($0007)            ; indirect jump
KEY_SET_FLAG_58:
  $2825: A9 01     LDA #$01              
  $2827: 85 58     STA $58               
  $2829: 60        RTS                   
KEY_EJECT:
  $282A: A9 01     LDA #$01              
  $282C: 8D 8C F1  STA $F18C             
  $282F: 20 10 B8  JSR CLEAR_MFD_WINDOW  
  $2832: A9 05     LDA #$05              
  $2834: 85 22     STA $22               
  $2836: A9 19     LDA #$19              
  $2838: 85 15     STA $15               
  $283A: A9 1B     LDA #$1B              
  $283C: 85 D4     STA HUD_STR_PTR_LO    
  $283E: A9 F2     LDA #$F2              
  $2840: 85 D5     STA HUD_STR_PTR_HI    
  $2842: 20 C4 C2  JSR HUD_PRINT_STR     
  $2845: E6 22     INC $22               
  $2847: E6 22     INC $22               
  $2849: A9 28     LDA #$28               ; '('
  $284B: 85 D4     STA HUD_STR_PTR_LO    
  $284D: A9 F2     LDA #$F2              
  $284F: 85 D5     STA HUD_STR_PTR_HI    
  $2851: 20 C4 C2  JSR HUD_PRINT_STR     
  $2854: 20 22 7C  JSR SFX_PLAY_EXPLOSION_RUMBLE
  $2857: A9 78     LDA #$78               ; 'x'
  $2859: 8D 5D 28  STA D_285D            
L_285C:
  $285C: A9 00     LDA #$00              
  $285E: C9 00     CMP #$00              
  $2860: D0 FA     BNE L_285C            
  $2862: 8D 3A F1  STA $F13A             
  $2865: 4C 87 2A  JMP SIM_END_AND_LOAD_END
KEY_CYCLE_MFD:
  $2868: C6 83     DEC MFD_MODE          
  $286A: A5 83     LDA MFD_MODE          
  $286C: C9 FE     CMP #$FE              
  $286E: D0 04     BNE L_2874            
  $2870: A9 01     LDA #$01              
  $2872: 85 83     STA MFD_MODE          
L_2874:
  $2874: 20 0F CD  JSR UPDATE_MFD_DISPLAY
  $2877: 60        RTS                   
KEY_TOGGLE_SPEED_BRAKE:
  $2878: AD 51 81  LDA SPEED_BRAKE_STATE 
  $287B: F0 14     BEQ L_2891            
  $287D: AD 35 82  LDA PLAYER_Z_HI       
  $2880: D0 0C     BNE L_288E            
  $2882: AD 09 82  LDA PLAYER_Z_LO       
  $2885: C9 06     CMP #$06              
  $2887: D0 05     BNE L_288E            
  $2889: AD C8 C5  LDA $C5C8             
  $288C: 10 08     BPL L_2896            
L_288E:
  $288E: A9 00     LDA #$00              
  $2890: 2C        .byte $2C              ; BIT-skip next instruction
L_2891:
  $2891: A9 01     LDA #$01              
  $2893: 8D 51 81  STA SPEED_BRAKE_STATE 
L_2896:
  $2896: 60        RTS                   
KEY_MFD_MAP_ZOOM:
  $2897: AD F6 83  LDA $83F6             
  $289A: D0 08     BNE L_28A4            
  $289C: A9 02     LDA #$02              
  $289E: 8D E5 83  STA $83E5             
  $28A1: 8D F4 83  STA $83F4             
L_28A4:
  $28A4: 60        RTS                   
KEY_TOGGLE_HUD_MODE:
  $28A5: AD FF 04  LDA $04FF             
  $28A8: 49 01     EOR #$01              
  $28AA: 8D FF 04  STA $04FF             
  $28AD: 60        RTS                   
KEY_TOGGLE_FLAPS:
  $28AE: A5 E9     LDA FLAPS_STATE       
  $28B0: 49 04     EOR #$04              
  $28B2: 85 E9     STA FLAPS_STATE       
  $28B4: 60        RTS                   
KEY_TOGGLE_GEAR:
  $28B5: AD 35 82  LDA PLAYER_Z_HI       
  $28B8: D0 07     BNE L_28C1            
  $28BA: AD 09 82  LDA PLAYER_Z_LO       
  $28BD: C9 06     CMP #$06              
  $28BF: F0 15     BEQ L_28D6            
L_28C1:
  $28C1: AD F1 83  LDA LANDING_GEAR_STATE
  $28C4: F0 04     BEQ L_28CA            
  $28C6: A9 00     LDA #$00              
  $28C8: F0 09     BEQ L_28D3            
L_28CA:
  $28CA: AD 55 81  LDA AIRSPEED          
  $28CD: C9 1C     CMP #$1C              
  $28CF: B0 05     BCS L_28D6            
  $28D1: A9 04     LDA #$04              
L_28D3:
  $28D3: 8D F1 83  STA LANDING_GEAR_STATE
L_28D6:
  $28D6: 60        RTS                   
KEY_TOGGLE_TARGET_MODE:
  $28D7: AD EC 83  LDA ACTIVE_WEAPON     
  $28DA: F0 09     BEQ L_28E5            
  $28DC: C9 FF     CMP #$FF              
  $28DE: F0 05     BEQ L_28E5            
  $28E0: 29 20     AND #$20               ; ' '
  $28E2: D0 01     BNE L_28E5            
  $28E4: 60        RTS                   
L_28E5:
  $28E5: A5 88     LDA TARGET_MODE_STATE 
  $28E7: C9 05     CMP #$05              
  $28E9: B0 03     BCS L_28EE            
  $28EB: A9 05     LDA #$05              
  $28ED: 2C        .byte $2C              ; BIT-skip next instruction
L_28EE:
  $28EE: A9 00     LDA #$00              
  $28F0: 85 88     STA TARGET_MODE_STATE 
  $28F2: 60        RTS                   
KEY_TOGGLE_SOUND:
  $28F3: A0 01     LDY #$01              
  $28F5: 8C 32 7A  STY SOUND_MUTED_FLAG  
  $28F8: 60        RTS                   
KEY_REDRAW_HUD:
  $28F9: A9 01     LDA #$01              
  $28FB: 8D ED 83  STA HUD_REDRAW_FLAG   
  $28FE: 60        RTS                   
KEY_SELECT_CANNON:
  $28FF: AD EE 83  LDA CANNON_AMMO_LO    
  $2902: 0D EF 83  ORA CANNON_AMMO_HI    
  $2905: F0 06     BEQ L_290D            
  $2907: AD 01 F0  LDA $F001             
  $290A: 8D EC 83  STA ACTIVE_WEAPON     
L_290D:
  $290D: 60        RTS                   
KEY_SELECT_BAY1:
  $290E: AD 02 F0  LDA $F002             
  $2911: 4C 23 29  JMP SELECT_WEAPON_BAY_COMMON
KEY_SELECT_BAY2:
  $2914: AD 03 F0  LDA $F003             
  $2917: 4C 23 29  JMP SELECT_WEAPON_BAY_COMMON
KEY_SELECT_BAY3:
  $291A: AD 04 F0  LDA $F004             
  $291D: 4C 23 29  JMP SELECT_WEAPON_BAY_COMMON
KEY_SELECT_BAY4:
  $2920: AD 05 F0  LDA $F005             
SELECT_WEAPON_BAY_COMMON:
  $2923: 85 4E     STA $4E               
  $2925: 29 1C     AND #$1C              
  $2927: F0 54     BEQ L_297D            
  $2929: A5 4E     LDA $4E               
  $292B: 29 03     AND #$03              
  $292D: A8        TAY                   
  $292E: 8D 4F 29  STA D_294F            
  $2931: B9 57 F0  LDA $F057,Y           
  $2934: 29 08     AND #$08              
  $2936: F0 27     BEQ L_295F            
  $2938: 18        CLC                   
  $2939: A5 63     LDA FUEL_LO           
  $293B: 69 00     ADC #$00              
  $293D: 85 63     STA FUEL_LO           
  $293F: A5 64     LDA FUEL_HI           
  $2941: 69 18     ADC #$18              
  $2943: 85 64     STA FUEL_HI           
  $2945: AC 04 98  LDY $9804             
  $2948: BE FF 97  LDX $97FF,Y           
  $294B: 20 85 C4  JSR SET_COCKPIT_LAMP_OFF
  $294E: A0 00     LDY #$00              
  $2950: C8        INY                   
  $2951: 8C 04 98  STY $9804             
  $2954: A9 01     LDA #$01              
  $2956: 8D ED 83  STA HUD_REDRAW_FLAG   
  $2959: 20 71 F3  JSR MR_UPDATE_WEAPON_COUNT
  $295C: 4C 30 F3  JMP MR_CHECK_BAY_AMMO 
L_295F:
  $295F: B9 57 F0  LDA $F057,Y           
  $2962: 29 04     AND #$04              
  $2964: F0 05     BEQ L_296B            
  $2966: A9 01     LDA #$01              
  $2968: 8D E0 A7  STA $A7E0             
L_296B:
  $296B: A5 4E     LDA $4E               
  $296D: 4A        LSR A                 
  $296E: 4A        LSR A                 
  $296F: 4A        LSR A                 
  $2970: 4A        LSR A                 
  $2971: 4A        LSR A                 
  $2972: AA        TAX                   
  $2973: BD 62 2B  LDA D_2B62,X          
  $2976: 85 88     STA TARGET_MODE_STATE 
  $2978: A5 4E     LDA $4E               
  $297A: 8D EC 83  STA ACTIVE_WEAPON     
L_297D:
  $297D: 60        RTS                   
KEY_FIRE_WEAPON:
  $297E: A9 01     LDA #$01              
  $2980: 85 89     STA FIRE_TRIGGER      
  $2982: 60        RTS                   
KEY_JETTISON_BAY:
  $2983: AD FA 83  LDA $83FA             
  $2986: 29 0C     AND #$0C              
  $2988: D0 05     BNE L_298F            
  $298A: A9 00     LDA #$00              
  $298C: 8D F0 83  STA BAY_DOOR_STATE    
L_298F:
  $298F: A9 05     LDA #$05              
  $2991: 85 88     STA TARGET_MODE_STATE 
  $2993: AC 04 98  LDY $9804             
L_2996:
  $2996: A9 FF     LDA #$FF              
  $2998: 8D EC 83  STA ACTIVE_WEAPON     
  $299B: 8D 7B 5B  STA $5B7B             
  $299E: 85 A4     STA $A4               
  $29A0: BE FF 97  LDX $97FF,Y           
  $29A3: 20 85 C4  JSR SET_COCKPIT_LAMP_OFF
  $29A6: AE 05 98  LDX $9805             
  $29A9: F0 03     BEQ L_29AE            
  $29AB: 20 85 C4  JSR SET_COCKPIT_LAMP_OFF
L_29AE:
  $29AE: 60        RTS                   
KEY_VIEW_FRONT:
  $29AF: A9 00     LDA #$00              
  $29B1: 85 D7     STA VIEW_ANGLE_OFFSET 
  $29B3: A9 01     LDA #$01              
  $29B5: 8D F7 83  STA VIEW_FRONT_FLAG   
  $29B8: 60        RTS                   
KEY_VIEW_LEFT:
  $29B9: A9 C0     LDA #$C0              
  $29BB: 2C        .byte $2C              ; BIT-skip next instruction
KEY_VIEW_RIGHT:
  $29BC: A9 40     LDA #$40               ; '@'
  $29BE: 85 D7     STA VIEW_ANGLE_OFFSET 
  $29C0: A9 00     LDA #$00              
  $29C2: 8D F7 83  STA VIEW_FRONT_FLAG   
  $29C5: 60        RTS                   
KEY_TOGGLE_ENGINES:
  $29C6: AD 45 81  LDA ENGINE_STATE      
  $29C9: F0 1B     BEQ L_29E6            
  $29CB: A9 00     LDA #$00              
  $29CD: 8D 45 81  STA ENGINE_STATE      
  $29D0: 8D C8 C5  STA $C5C8             
  $29D3: 8D D2 C5  STA $C5D2             
  $29D6: 85 6E     STA $6E               
  $29D8: AD C8 77  LDA THROTTLE_SPR_Y_TBL
  $29DB: 8D 60 88  STA $8860             
  $29DE: 20 D0 C6  JSR SFX_ENGINE_UPDATE_PITCH
  $29E1: F0 26     BEQ L_2A09            
  $29E3: 4C 09 2A  JMP L_2A09            
L_29E6:
  $29E6: A5 63     LDA FUEL_LO           
  $29E8: 05 64     ORA FUEL_HI           
  $29EA: F0 1D     BEQ L_2A09            
  $29EC: A9 00     LDA #$00              
  $29EE: 8D C8 C5  STA $C5C8             
  $29F1: A9 06     LDA #$06              
  $29F3: 8D 45 81  STA ENGINE_STATE      
  $29F6: 8D D2 C5  STA $C5D2             
  $29F9: 20 D3 C5  JSR SFX_ENGINE_START  
  $29FC: 2C 09 2A  BIT L_2A09            
  $29FF: A9 2C     LDA #$2C               ; ','
  $2A01: 8D DF BB  STA $BBDF             
  $2A04: A9 4C     LDA #$4C               ; 'L'
  $2A06: 8D FC 29  STA $29FC             
L_2A09:
  $2A09: 60        RTS                   
KEY_MFD_MODE_A:
  $2A0A: A9 01     LDA #$01              
  $2A0C: 8D F5 83  STA $83F5             
  $2A0F: A9 04     LDA #$04              
  $2A11: 8D E5 83  STA $83E5             
  $2A14: 60        RTS                   
KEY_MFD_MODE_B:
  $2A15: AD F6 83  LDA $83F6             
  $2A18: D0 06     BNE L_2A20            
  $2A1A: 20 0A 2A  JSR KEY_MFD_MODE_A    
  $2A1D: A9 02     LDA #$02              
  $2A1F: 2C        .byte $2C              ; BIT-skip next instruction
L_2A20:
  $2A20: A9 03     LDA #$03              
  $2A22: 8D F6 83  STA $83F6             
  $2A25: 60        RTS                   
KEY_TOGGLE_AUTOPILOT:
  $2A26: A5 FF     LDA AUTOPILOT_FLAG    
  $2A28: D0 03     BNE L_2A2D            
  $2A2A: A9 01     LDA #$01              
  $2A2C: 2C        .byte $2C              ; BIT-skip next instruction
L_2A2D:
  $2A2D: A9 00     LDA #$00              
  $2A2F: 85 FF     STA AUTOPILOT_FLAG    
  $2A31: 60        RTS                   
KEY_PAUSE:
  $2A32: A9 01     LDA #$01              
  $2A34: 8D FB 83  STA PAUSE_FLAG        
  $2A37: 60        RTS                   
KEY_TOGGLE_ECM:
  $2A38: A5 F8     LDA ECM_STATE         
  $2A3A: D0 07     BNE L_2A43            
  $2A3C: A9 01     LDA #$01              
  $2A3E: 85 F8     STA ECM_STATE         
  $2A40: 4C 53 2A  JMP L_2A53            
L_2A43:
  $2A43: C9 04     CMP #$04              
  $2A45: F0 0C     BEQ L_2A53            
  $2A47: A5 5F     LDA $5F               
  $2A49: 85 AD     STA $AD               
  $2A4B: A9 04     LDA #$04              
  $2A4D: 85 F8     STA ECM_STATE         
  $2A4F: A9 00     LDA #$00              
  $2A51: 85 5F     STA $5F               
L_2A53:
  $2A53: 60        RTS                   
KEY_TOGGLE_IR_JAMMER:
  $2A54: A5 F9     LDA IR_JAMMER_STATE   
  $2A56: D0 07     BNE L_2A5F            
  $2A58: A9 01     LDA #$01              
  $2A5A: 85 F9     STA IR_JAMMER_STATE   
  $2A5C: 4C 6F 2A  JMP L_2A6F            
L_2A5F:
  $2A5F: C9 04     CMP #$04              
  $2A61: F0 0C     BEQ L_2A6F            
  $2A63: A5 5D     LDA $5D               
  $2A65: 85 AE     STA $AE               
  $2A67: A9 04     LDA #$04              
  $2A69: 85 F9     STA IR_JAMMER_STATE   
  $2A6B: A9 00     LDA #$00              
  $2A6D: 85 5D     STA $5D               
L_2A6F:
  $2A6F: 60        RTS                   
KEY_DEPLOY_DECOY:
  $2A70: AD 4C 5B  LDA DECOY_COUNT       
  $2A73: F0 07     BEQ L_2A7C            
  $2A75: A9 01     LDA #$01              
  $2A77: 85 FA     STA DECOY_TRIGGER     
  $2A79: CE 4C 5B  DEC DECOY_COUNT       
L_2A7C:
  $2A7C: 60        RTS                   
SIM_POST_INPUT:
  $2A7D: A9 00     LDA #$00              
  $2A7F: F0 03     BEQ L_2A84            
  $2A81: 4C FE 26  JMP SIM_MAIN_LOOP     
L_2A84:
  $2A84: 4C 67 2B  JMP SIM_UPDATE_ENEMIES
SIM_END_AND_LOAD_END:
  $2A87: A9 35     LDA #$35               ; '5'
  $2A89: 85 01     STA CPU_PORT          
  $2A8B: AD 45 5B  LDA $5B45             
  $2A8E: 8D 83 87  STA $8783             
  $2A91: 20 22 7C  JSR SFX_PLAY_EXPLOSION_RUMBLE
L_2A94:
  $2A94: AD 83 87  LDA $8783             
  $2A97: D0 FB     BNE L_2A94            
  $2A99: AD 85 81  LDA PLAYER_X_HI       
  $2A9C: 8D 8D F1  STA $F18D             
  $2A9F: AD DD 81  LDA PLAYER_Y_HI       
  $2AA2: 8D 8E F1  STA $F18E             
  $2AA5: AD 09 82  LDA PLAYER_Z_LO       
  $2AA8: 8D 91 F1  STA $F191             
  $2AAB: AD 35 82  LDA PLAYER_Z_HI       
  $2AAE: 8D 92 F1  STA $F192             
  $2AB1: AD 6D 82  LDA PLAYER_ROLL       
  $2AB4: 8D 8F F1  STA $F18F             
  $2AB7: AD 69 82  LDA PLAYER_PITCH      
  $2ABA: 8D 90 F1  STA $F190             
  $2ABD: A9 00     LDA #$00              
  $2ABF: 8D 30 D0  STA $D030             
  $2AC2: 8D 20 D0  STA VIC_BORDER        
  $2AC5: A9 37     LDA #$37               ; '7'
  $2AC7: 85 01     STA CPU_PORT          
  $2AC9: 78        SEI                   
  $2ACA: 20 44 C7  JSR SID_SILENCE_ALL   
  $2ACD: AD 11 D0  LDA VIC_CTRL1         
  $2AD0: 29 EF     AND #$EF              
  $2AD2: 8D 11 D0  STA VIC_CTRL1         
  $2AD5: A9 00     LDA #$00              
  $2AD7: 8D 1A D0  STA VIC_IMR           
  $2ADA: A9 00     LDA #$00              
  $2ADC: 8D 15 D0  STA VIC_SPENA         
  $2ADF: 20 84 FF  JSR KERNAL_IOINIT     
  $2AE2: 20 87 FF  JSR KERNAL_RAMTAS     
  $2AE5: 20 8A FF  JSR KERNAL_RESTOR     
  $2AE8: 20 81 FF  JSR KERNAL_SCINIT     
  $2AEB: A9 00     LDA #$00              
  $2AED: 8D 20 D0  STA VIC_BORDER        
  $2AF0: A9 00     LDA #$00              
  $2AF2: 8D 21 D0  STA VIC_BG0           
L_2AF5:
  $2AF5: A9 00     LDA #$00              
  $2AF7: 20 90 FF  JSR KERNAL_SETMSG     
  $2AFA: A9 01     LDA #$01              
  $2AFC: A2 08     LDX #$08              
  $2AFE: A0 00     LDY #$00              
  $2B00: 20 BA FF  JSR KERNAL_SETLFS     
  $2B03: A9 03     LDA #$03              
  $2B05: A2 44     LDX #$44               ; 'D'
  $2B07: A0 2B     LDY #$2B               ; '+'
  $2B09: 20 BD FF  JSR KERNAL_SETNAM     
  $2B0C: A9 00     LDA #$00              
  $2B0E: A2 00     LDX #$00              
  $2B10: A0 70     LDY #$70               ; 'p'
  $2B12: 20 D5 FF  JSR KERNAL_LOAD       
  $2B15: 90 2A     BCC L_2B41            
  $2B17: A2 1B     LDX #$1B              
L_2B19:
  $2B19: BD 47 2B  LDA D_2B47,X          
  $2B1C: 9D E6 05  STA $05E6,X           
  $2B1F: CA        DEX                   
  $2B20: 10 F7     BPL L_2B19            
  $2B22: A9 16     LDA #$16              
  $2B24: 8D 18 D0  STA VIC_MEMPTR        
  $2B27: AD 11 D0  LDA VIC_CTRL1         
  $2B2A: 09 10     ORA #$10              
  $2B2C: 8D 11 D0  STA VIC_CTRL1         
L_2B2F:
  $2B2F: AD 00 DC  LDA CIA1_PRA          
  $2B32: 29 10     AND #$10              
  $2B34: D0 F9     BNE L_2B2F            
  $2B36: AD 11 D0  LDA VIC_CTRL1         
  $2B39: 29 EF     AND #$EF              
  $2B3B: 8D 11 D0  STA VIC_CTRL1         
  $2B3E: 4C F5 2A  JMP L_2AF5            
L_2B41:
  $2B41: 4C 00 70  JMP END_LOADER_MAIN   
  $2B44:  .byte $45                                    ; |E|
  $2B45:  .byte $4E                                    ; |N|
  $2B46:  .byte $44                                    ; |D|
D_2B47:
  $2B47:  .text "INSERT SIDE 2, PRESS TRIGGE"
D_2B62:
  $2B62:  .byte $52, $05, $05, $00, $00                ; |R....|
SIM_UPDATE_ENEMIES:
  $2B67: A9 00     LDA #$00              
  $2B69: 85 DD     STA ENTITY_LOOP_IDX   
  $2B6B: A5 DC     LDA AIRBORNE_FLAG     
  $2B6D: F0 13     BEQ L_2B82            
  $2B6F: EE 73 2B  INC D_2B73            
  $2B72: A9 00     LDA #$00              
  $2B74: C9 10     CMP #$10              
  $2B76: D0 0A     BNE L_2B82            
  $2B78: A9 01     LDA #$01              
  $2B7A: 8D ED 83  STA HUD_REDRAW_FLAG   
  $2B7D: A9 D0     LDA #$D0              
  $2B7F: 8D 6D 2B  STA $2B6D             
L_2B82:
  $2B82: A6 DD     LDX ENTITY_LOOP_IDX   
  $2B84: E0 03     CPX #$03              
  $2B86: D0 03     BNE L_2B8B            
  $2B88: 4C CA 2D  JMP UPDATE_PLAYER_FLIGHT
L_2B8B:
  $2B8B: BD 6E 82  LDA ENEMY_ACTIVE_FLAGS,X
  $2B8E: 30 03     BMI L_2B93            
  $2B90: 4C C4 34  JMP L_34C4            
L_2B93:
  $2B93: A5 DA     LDA FRAME_COUNTER     
  $2B95: 29 01     AND #$01              
  $2B97: F0 05     BEQ L_2B9E            
  $2B99: A9 00     LDA #$00              
  $2B9B: 4C 59 2E  JMP L_2E59            
L_2B9E:
  $2B9E: A5 5C     LDA $5C               
  $2BA0: F0 49     BEQ L_2BEB            
  $2BA2: BD 9A 82  LDA $829A,X           
  $2BA5: D0 44     BNE L_2BEB            
  $2BA7: AD 59 81  LDA PLAYER_X_LO       
  $2BAA: 9D 9E 82  STA $829E,X           
  $2BAD: AD 85 81  LDA PLAYER_X_HI       
  $2BB0: 9D A1 82  STA $82A1,X           
  $2BB3: AD B1 81  LDA PLAYER_Y_LO       
  $2BB6: 9D A4 82  STA $82A4,X           
  $2BB9: AD DD 81  LDA PLAYER_Y_HI       
  $2BBC: 9D A7 82  STA $82A7,X           
  $2BBF: AD 09 82  LDA PLAYER_Z_LO       
  $2BC2: 9D AA 82  STA $82AA,X           
  $2BC5: AD 35 82  LDA PLAYER_Z_HI       
  $2BC8: 9D AD 82  STA $82AD,X           
  $2BCB: AD 61 82  LDA PLAYER_HDG_LO     
  $2BCE: 9D B0 82  STA $82B0,X           
  $2BD1: AD 65 82  LDA PLAYER_HDG_HI     
  $2BD4: 9D B3 82  STA $82B3,X           
  $2BD7: AD 69 82  LDA PLAYER_PITCH      
  $2BDA: 9D B6 82  STA $82B6,X           
  $2BDD: AD 6D 82  LDA PLAYER_ROLL       
  $2BE0: 9D B9 82  STA $82B9,X           
  $2BE3: BD 6E 82  LDA ENEMY_ACTIVE_FLAGS,X
  $2BE6: 09 02     ORA #$02              
  $2BE8: 9D 6E 82  STA ENEMY_ACTIVE_FLAGS,X
L_2BEB:
  $2BEB: BD AE 81  LDA $81AE,X           
  $2BEE: 85 A5     STA $A5               
  $2BF0: BD DA 81  LDA $81DA,X           
  $2BF3: 4A        LSR A                 
  $2BF4: 66 A5     ROR $A5               
  $2BF6: 4A        LSR A                 
  $2BF7: 66 A5     ROR $A5               
  $2BF9: 85 4D     STA $4D               
  $2BFB: BD A4 82  LDA $82A4,X           
  $2BFE: 85 4E     STA $4E               
  $2C00: BD A7 82  LDA $82A7,X           
  $2C03: 4A        LSR A                 
  $2C04: 66 4E     ROR $4E               
  $2C06: 4A        LSR A                 
  $2C07: 66 4E     ROR $4E               
  $2C09: 85 50     STA $50               
  $2C0B: 38        SEC                   
  $2C0C: A5 A5     LDA $A5               
  $2C0E: E5 4E     SBC $4E               
  $2C10: 85 A5     STA $A5               
  $2C12: A5 4D     LDA $4D               
  $2C14: E5 50     SBC $50               
  $2C16: 85 4D     STA $4D               
  $2C18: BD 56 81  LDA $8156,X           
  $2C1B: 85 A9     STA $A9               
  $2C1D: BD 82 81  LDA $8182,X           
  $2C20: 4A        LSR A                 
  $2C21: 66 A9     ROR $A9               
  $2C23: 4A        LSR A                 
  $2C24: 66 A9     ROR $A9               
  $2C26: 85 AA     STA $AA               
  $2C28: BD 9E 82  LDA $829E,X           
  $2C2B: 85 4E     STA $4E               
  $2C2D: BD A1 82  LDA $82A1,X           
  $2C30: 4A        LSR A                 
  $2C31: 66 4E     ROR $4E               
  $2C33: 4A        LSR A                 
  $2C34: 66 4E     ROR $4E               
  $2C36: 85 50     STA $50               
  $2C38: 38        SEC                   
  $2C39: A5 A9     LDA $A9               
  $2C3B: E5 4E     SBC $4E               
  $2C3D: 85 A9     STA $A9               
  $2C3F: A5 AA     LDA $AA               
  $2C41: E5 50     SBC $50               
  $2C43: 85 AA     STA $AA               
  $2C45: 20 EB 3A  JSR MATH_ATAN2_16     
  $2C48: A6 DD     LDX ENTITY_LOOP_IDX   
  $2C4A: BD 62 82  LDA $8262,X           
  $2C4D: 85 AC     STA $AC               
  $2C4F: BD 5E 82  LDA $825E,X           
  $2C52: 46 AC     LSR $AC               
  $2C54: 6A        ROR A                 
  $2C55: 46 AC     LSR $AC               
  $2C57: 6A        ROR A                 
  $2C58: 49 80     EOR #$80              
  $2C5A: 38        SEC                   
  $2C5B: E5 3E     SBC $3E               
  $2C5D: 18        CLC                   
  $2C5E: 69 10     ADC #$10              
  $2C60: 4A        LSR A                 
  $2C61: 4A        LSR A                 
  $2C62: 29 38     AND #$38               ; '8'
  $2C64: BC 6A 82  LDY $826A,X           
  $2C67: 30 0A     BMI L_2C73            
  $2C69: C0 30     CPY #$30               ; '0'
  $2C6B: 90 0F     BCC L_2C7C            
  $2C6D: 18        CLC                   
  $2C6E: 69 08     ADC #$08              
  $2C70: 4C 7A 2C  JMP L_2C7A            
L_2C73:
  $2C73: C0 D1     CPY #$D1              
  $2C75: B0 05     BCS L_2C7C            
  $2C77: 38        SEC                   
  $2C78: E9 08     SBC #$08              
L_2C7A:
  $2C7A: 29 38     AND #$38               ; '8'
L_2C7C:
  $2C7C: 85 4E     STA $4E               
  $2C7E: 4A        LSR A                 
  $2C7F: 4A        LSR A                 
  $2C80: 4A        LSR A                 
  $2C81: 9D BC 82  STA $82BC,X           
  $2C84: BD B3 82  LDA $82B3,X           
  $2C87: 85 AC     STA $AC               
  $2C89: BD B0 82  LDA $82B0,X           
  $2C8C: 46 AC     LSR $AC               
  $2C8E: 6A        ROR A                 
  $2C8F: 46 AC     LSR $AC               
  $2C91: 6A        ROR A                 
  $2C92: 8D 99 2C  STA D_2C99            
  $2C95: A5 3E     LDA $3E               
  $2C97: 38        SEC                   
  $2C98: E9 00     SBC #$00              
  $2C9A: 18        CLC                   
  $2C9B: 69 10     ADC #$10              
  $2C9D: 4A        LSR A                 
  $2C9E: 4A        LSR A                 
  $2C9F: 4A        LSR A                 
  $2CA0: 4A        LSR A                 
  $2CA1: 4A        LSR A                 
  $2CA2: 29 07     AND #$07              
  $2CA4: BC B9 82  LDY $82B9,X           
  $2CA7: 30 0A     BMI L_2CB3            
  $2CA9: C0 30     CPY #$30               ; '0'
  $2CAB: 90 0F     BCC L_2CBC            
  $2CAD: 18        CLC                   
  $2CAE: 69 01     ADC #$01              
  $2CB0: 4C BA 2C  JMP L_2CBA            
L_2CB3:
  $2CB3: C0 D1     CPY #$D1              
  $2CB5: B0 05     BCS L_2CBC            
  $2CB7: 38        SEC                   
  $2CB8: E9 01     SBC #$01              
L_2CBA:
  $2CBA: 29 07     AND #$07              
L_2CBC:
  $2CBC: 05 4E     ORA $4E               
  $2CBE: 85 4E     STA $4E               
  $2CC0: BD 6E 82  LDA ENEMY_ACTIVE_FLAGS,X
  $2CC3: 29 02     AND #$02              
  $2CC5: F0 0B     BEQ L_2CD2            
  $2CC7: A9 80     LDA #$80              
  $2CC9: 85 08     STA $08               
  $2CCB: A9 10     LDA #$10              
  $2CCD: 85 07     STA $07               
  $2CCF: 4C DA 2C  JMP L_2CDA            
L_2CD2:
  $2CD2: A9 80     LDA #$80              
  $2CD4: 85 08     STA $08               
  $2CD6: A9 B1     LDA #$B1              
  $2CD8: 85 07     STA $07               
L_2CDA:
  $2CDA: A4 4E     LDY $4E               
  $2CDC: B1 07     LDA ($07),Y           
  $2CDE: 85 E8     STA $E8               
  $2CE0: 18        CLC                   
  $2CE1: A9 40     LDA #$40               ; '@'
  $2CE3: 65 4E     ADC $4E               
  $2CE5: A8        TAY                   
  $2CE6: B1 07     LDA ($07),Y           
  $2CE8: 85 E7     STA $E7               
  $2CEA: A5 E7     LDA $E7               
  $2CEC: D0 45     BNE L_2D33            
  $2CEE: 38        SEC                   
  $2CEF: BD AA 82  LDA $82AA,X           
  $2CF2: FD 06 82  SBC $8206,X           
  $2CF5: 85 4E     STA $4E               
  $2CF7: BD AD 82  LDA $82AD,X           
  $2CFA: FD 32 82  SBC $8232,X           
  $2CFD: 85 50     STA $50               
  $2CFF: 85 03     STA $03               
  $2D01: 30 0D     BMI L_2D10            
  $2D03: 38        SEC                   
  $2D04: A9 00     LDA #$00              
  $2D06: E5 4E     SBC $4E               
  $2D08: 85 4E     STA $4E               
  $2D0A: A9 00     LDA #$00              
  $2D0C: E5 50     SBC $50               
  $2D0E: 85 50     STA $50               
L_2D10:
  $2D10: D0 12     BNE L_2D24            
  $2D12: A5 4E     LDA $4E               
  $2D14: C9 20     CMP #$20               ; ' '
  $2D16: B0 05     BCS L_2D1D            
  $2D18: A9 02     LDA #$02              
  $2D1A: 4C 26 2D  JMP L_2D26            
L_2D1D:
  $2D1D: C9 40     CMP #$40               ; '@'
  $2D1F: B0 03     BCS L_2D24            
  $2D21: A9 06     LDA #$06              
  $2D23: 2C        .byte $2C              ; BIT-skip next instruction
L_2D24:
  $2D24: A9 20     LDA #$20               ; ' '
L_2D26:
  $2D26: 85 E7     STA $E7               
  $2D28: A5 03     LDA $03               
  $2D2A: 10 07     BPL L_2D33            
  $2D2C: 38        SEC                   
  $2D2D: A9 00     LDA #$00              
  $2D2F: E5 E7     SBC $E7               
  $2D31: 85 E7     STA $E7               
L_2D33:
  $2D33: A5 E7     LDA $E7               
  $2D35: 10 2E     BPL L_2D65            
  $2D37: 38        SEC                   
  $2D38: BD 06 82  LDA $8206,X           
  $2D3B: E9 0A     SBC #$0A              
  $2D3D: 85 4E     STA $4E               
  $2D3F: BD 32 82  LDA $8232,X           
  $2D42: E9 00     SBC #$00              
  $2D44: 10 05     BPL L_2D4B            
  $2D46: A9 00     LDA #$00              
  $2D48: 4C 63 2D  JMP L_2D63            
L_2D4B:
  $2D4B: 4A        LSR A                 
  $2D4C: 66 4E     ROR $4E               
  $2D4E: 4A        LSR A                 
  $2D4F: 66 4E     ROR $4E               
  $2D51: C9 00     CMP #$00              
  $2D53: D0 10     BNE L_2D65            
  $2D55: A9 00     LDA #$00              
  $2D57: 38        SEC                   
  $2D58: E5 E7     SBC $E7               
  $2D5A: C5 4E     CMP $4E               
  $2D5C: 90 07     BCC L_2D65            
  $2D5E: 38        SEC                   
  $2D5F: A9 00     LDA #$00              
  $2D61: E5 4E     SBC $4E               
L_2D63:
  $2D63: 85 E7     STA $E7               
L_2D65:
  $2D65: 38        SEC                   
  $2D66: A5 E8     LDA $E8               
  $2D68: FD 6A 82  SBC $826A,X           
  $2D6B: F0 0E     BEQ L_2D7B            
  $2D6D: 30 03     BMI L_2D72            
  $2D6F: A9 08     LDA #$08              
  $2D71: 2C        .byte $2C              ; BIT-skip next instruction
L_2D72:
  $2D72: A9 F8     LDA #$F8              
  $2D74: 18        CLC                   
  $2D75: 7D 6A 82  ADC $826A,X           
  $2D78: 9D 6A 82  STA $826A,X           
L_2D7B:
  $2D7B: BD 6E 82  LDA ENEMY_ACTIVE_FLAGS,X
  $2D7E: 29 02     AND #$02              
  $2D80: D0 05     BNE L_2D87            
  $2D82: AD 06 F0  LDA $F006             
  $2D85: D0 12     BNE L_2D99            
L_2D87:
  $2D87: BD 6A 82  LDA $826A,X           
  $2D8A: 30 13     BMI L_2D9F            
  $2D8C: C9 15     CMP #$15              
  $2D8E: 90 06     BCC L_2D96            
L_2D90:
  $2D90: AD 07 F0  LDA $F007             
  $2D93: 4C 99 2D  JMP L_2D99            
L_2D96:
  $2D96: AD 08 F0  LDA $F008             
L_2D99:
  $2D99: 9D 42 81  STA $8142,X           
  $2D9C: 4C A5 2D  JMP L_2DA5            
L_2D9F:
  $2D9F: C9 EC     CMP #$EC              
  $2DA1: B0 F3     BCS L_2D96            
  $2DA3: 90 EB     BCC L_2D90            
L_2DA5:
  $2DA5: 38        SEC                   
  $2DA6: A5 E7     LDA $E7               
  $2DA8: FD 66 82  SBC $8266,X           
  $2DAB: 85 AC     STA $AC               
  $2DAD: 10 07     BPL L_2DB6            
  $2DAF: 85 50     STA $50               
  $2DB1: 38        SEC                   
  $2DB2: A9 00     LDA #$00              
  $2DB4: E5 50     SBC $50               
L_2DB6:
  $2DB6: C9 04     CMP #$04              
  $2DB8: 90 02     BCC L_2DBC            
  $2DBA: A9 04     LDA #$04              
L_2DBC:
  $2DBC: A4 AC     LDY $AC               
  $2DBE: 10 07     BPL L_2DC7            
  $2DC0: 85 AC     STA $AC               
  $2DC2: 38        SEC                   
  $2DC3: A9 00     LDA #$00              
  $2DC5: E5 AC     SBC $AC               
L_2DC7:
  $2DC7: 4C 59 2E  JMP L_2E59            
UPDATE_PLAYER_FLIGHT:
  $2DCA: A5 61     LDA STICK_Y           
  $2DCC: A5 D8     LDA STICK_Y_HOLD_CNT  
  $2DCE: C9 04     CMP #$04              
  $2DD0: A5 61     LDA STICK_Y           
  $2DD2: 90 02     BCC L_2DD6            
  $2DD4: 0A        ASL A                 
  $2DD5: 0A        ASL A                 
L_2DD6:
  $2DD6: 0A        ASL A                 
  $2DD7: 0A        ASL A                 
  $2DD8: 85 61     STA STICK_Y           
  $2DDA: BD 32 82  LDA $8232,X           
  $2DDD: D0 07     BNE L_2DE6            
  $2DDF: BD 06 82  LDA $8206,X           
  $2DE2: C9 06     CMP #$06              
  $2DE4: F0 39     BEQ L_2E1F            
L_2DE6:
  $2DE6: A9 01     LDA #$01              
  $2DE8: 8D F6 77  STA $77F6             
  $2DEB: 85 DC     STA AIRBORNE_FLAG     
  $2DED: 8D 84 F1  STA $F184             
  $2DF0: A5 61     LDA STICK_Y           
  $2DF2: 18        CLC                   
  $2DF3: 7D 6A 82  ADC $826A,X           
  $2DF6: 9D 6A 82  STA $826A,X           
  $2DF9: AD FA 83  LDA $83FA             
  $2DFC: 29 03     AND #$03              
  $2DFE: C9 03     CMP #$03              
  $2E00: D0 3E     BNE L_2E40            
  $2E02: AD 04 DD  LDA CIA2_TALO         
  $2E05: 4A        LSR A                 
  $2E06: 29 03     AND #$03              
  $2E08: B0 07     BCS L_2E11            
  $2E0A: 18        CLC                   
  $2E0B: 7D 6A 82  ADC $826A,X           
  $2E0E: 4C 19 2E  JMP L_2E19            
L_2E11:
  $2E11: 85 AC     STA $AC               
  $2E13: 38        SEC                   
  $2E14: BD 6A 82  LDA $826A,X           
  $2E17: E5 AC     SBC $AC               
L_2E19:
  $2E19: 9D 6A 82  STA $826A,X           
  $2E1C: 4C 40 2E  JMP L_2E40            
L_2E1F:
  $2E1F: AD 55 81  LDA AIRSPEED          
  $2E22: F0 1C     BEQ L_2E40            
  $2E24: A5 61     LDA STICK_Y           
  $2E26: 30 03     BMI L_2E2B            
  $2E28: A9 00     LDA #$00              
  $2E2A: 2C        .byte $2C              ; BIT-skip next instruction
L_2E2B:
  $2E2B: A9 FF     LDA #$FF              
  $2E2D: 85 4E     STA $4E               
  $2E2F: 18        CLC                   
  $2E30: BD 5E 82  LDA $825E,X           
  $2E33: 65 61     ADC STICK_Y           
  $2E35: 9D 5E 82  STA $825E,X           
  $2E38: BD 62 82  LDA $8262,X           
  $2E3B: 65 4E     ADC $4E               
  $2E3D: 9D 62 82  STA $8262,X           
L_2E40:
  $2E40: A5 62     LDA STICK_X           
  $2E42: A4 D9     LDY STICK_X_HOLD_CNT  
  $2E44: C0 05     CPY #$05              
  $2E46: B0 0F     BCS L_2E57            
  $2E48: C0 03     CPY #$03              
  $2E4A: B0 0C     BCS L_2E58            
  $2E4C: AC 6D 82  LDY PLAYER_ROLL       
  $2E4F: F0 08     BEQ L_2E59            
  $2E51: C0 80     CPY #$80              
  $2E53: D0 03     BNE L_2E58            
  $2E55: F0 02     BEQ L_2E59            
L_2E57:
  $2E57: 0A        ASL A                 
L_2E58:
  $2E58: 0A        ASL A                 
L_2E59:
  $2E59: E0 03     CPX #$03              
  $2E5B: D0 7D     BNE L_2EDA            
  $2E5D: E0 03     CPX #$03              
  $2E5F: D0 79     BNE L_2EDA            
  $2E61: 85 A9     STA $A9               
  $2E63: AC 55 81  LDY AIRSPEED          
  $2E66: C0 18     CPY #$18              
  $2E68: 90 1D     BCC L_2E87            
  $2E6A: AD 35 82  LDA PLAYER_Z_HI       
  $2E6D: D0 18     BNE L_2E87            
  $2E6F: AD 09 82  LDA PLAYER_Z_LO       
  $2E72: C9 06     CMP #$06              
  $2E74: F0 4D     BEQ L_2EC3            
  $2E76: C9 34     CMP #$34               ; '4'
  $2E78: B0 0D     BCS L_2E87            
  $2E7A: C9 20     CMP #$20               ; ' '
  $2E7C: B0 03     BCS L_2E81            
  $2E7E: A9 01     LDA #$01              
  $2E80: 2C        .byte $2C              ; BIT-skip next instruction
L_2E81:
  $2E81: A9 03     LDA #$03              
  $2E83: 25 DA     AND FRAME_COUNTER     
  $2E85: F0 0B     BEQ L_2E92            
L_2E87:
  $2E87: AD FA 83  LDA $83FA             
  $2E8A: 29 03     AND #$03              
  $2E8C: F0 35     BEQ L_2EC3            
  $2E8E: C9 03     CMP #$03              
  $2E90: D0 31     BNE L_2EC3            
L_2E92:
  $2E92: AD 04 DD  LDA CIA2_TALO         
  $2E95: 4A        LSR A                 
  $2E96: 29 01     AND #$01              
  $2E98: B0 06     BCS L_2EA0            
  $2E9A: 18        CLC                   
  $2E9B: 65 A9     ADC $A9               
  $2E9D: 4C A7 2E  JMP L_2EA7            
L_2EA0:
  $2EA0: 85 AC     STA $AC               
  $2EA2: 38        SEC                   
  $2EA3: A5 A9     LDA $A9               
  $2EA5: E5 AC     SBC $AC               
L_2EA7:
  $2EA7: 85 A6     STA $A6               
  $2EA9: AD 6D 82  LDA PLAYER_ROLL       
  $2EAC: 30 07     BMI L_2EB5            
  $2EAE: C9 40     CMP #$40               ; '@'
  $2EB0: B0 07     BCS L_2EB9            
  $2EB2: 4C D8 2E  JMP L_2ED8            
L_2EB5:
  $2EB5: C9 C0     CMP #$C0              
  $2EB7: B0 1F     BCS L_2ED8            
L_2EB9:
  $2EB9: 38        SEC                   
  $2EBA: A9 00     LDA #$00              
  $2EBC: E5 A6     SBC $A6               
  $2EBE: 85 A6     STA $A6               
  $2EC0: 4C D8 2E  JMP L_2ED8            
L_2EC3:
  $2EC3: A5 A9     LDA $A9               
  $2EC5: 30 03     BMI L_2ECA            
  $2EC7: A9 00     LDA #$00              
  $2EC9: 2C        .byte $2C              ; BIT-skip next instruction
L_2ECA:
  $2ECA: A9 FF     LDA #$FF              
  $2ECC: 85 AA     STA $AA               
  $2ECE: AD 6D 82  LDA PLAYER_ROLL       
  $2ED1: 85 A8     STA $A8               
  $2ED3: 20 C2 38  JSR MATH_COS_MUL16    
  $2ED6: A6 DD     LDX ENTITY_LOOP_IDX   
L_2ED8:
  $2ED8: A5 A6     LDA $A6               
L_2EDA:
  $2EDA: 18        CLC                   
  $2EDB: 7D 66 82  ADC $8266,X           
  $2EDE: 30 17     BMI L_2EF7            
  $2EE0: C9 41     CMP #$41               ; 'A'
  $2EE2: B0 06     BCS L_2EEA            
L_2EE4:
  $2EE4: 9D 66 82  STA $8266,X           
  $2EE7: 4C 0E 2F  JMP L_2F0E            
L_2EEA:
  $2EEA: 85 AC     STA $AC               
L_2EEC:
  $2EEC: 38        SEC                   
  $2EED: A9 80     LDA #$80              
  $2EEF: E5 AC     SBC $AC               
  $2EF1: 9D 66 82  STA $8266,X           
  $2EF4: 4C 00 2F  JMP L_2F00            
L_2EF7:
  $2EF7: C9 C0     CMP #$C0              
  $2EF9: B0 E9     BCS L_2EE4            
  $2EFB: 85 AC     STA $AC               
  $2EFD: 4C EC 2E  JMP L_2EEC            
L_2F00:
  $2F00: BD 6A 82  LDA $826A,X           
  $2F03: 49 80     EOR #$80              
  $2F05: 9D 6A 82  STA $826A,X           
  $2F08: FE 62 82  INC $8262,X           
  $2F0B: FE 62 82  INC $8262,X           
L_2F0E:
  $2F0E: BD 32 82  LDA $8232,X           
  $2F11: D0 11     BNE L_2F24            
  $2F13: BD 06 82  LDA $8206,X           
  $2F16: C9 06     CMP #$06              
  $2F18: D0 0A     BNE L_2F24            
  $2F1A: BD 66 82  LDA $8266,X           
  $2F1D: 10 05     BPL L_2F24            
  $2F1F: A9 00     LDA #$00              
  $2F21: 9D 66 82  STA $8266,X           
L_2F24:
  $2F24: A9 90     LDA #$90              
  $2F26: 85 07     STA $07               
  $2F28: A9 80     LDA #$80              
  $2F2A: 85 08     STA $08               
  $2F2C: BD 6A 82  LDA $826A,X           
  $2F2F: 49 80     EOR #$80              
  $2F31: 10 07     BPL L_2F3A            
  $2F33: 85 AC     STA $AC               
  $2F35: 38        SEC                   
  $2F36: A9 00     LDA #$00              
  $2F38: E5 AC     SBC $AC               
L_2F3A:
  $2F3A: 4A        LSR A                 
  $2F3B: 4A        LSR A                 
  $2F3C: 8D 84 2F  STA D_2F84            
  $2F3F: A8        TAY                   
  $2F40: B1 07     LDA ($07),Y           
  $2F42: 48        PHA                   
  $2F43: E0 03     CPX #$03              
  $2F45: D0 01     BNE L_2F48            
  $2F47: 4A        LSR A                 
L_2F48:
  $2F48: 8D BC 30  STA D_30BC            
  $2F4B: 68        PLA                   
  $2F4C: BC 6A 82  LDY $826A,X           
  $2F4F: 10 0E     BPL L_2F5F            
  $2F51: C0 80     CPY #$80              
  $2F53: F0 0A     BEQ L_2F5F            
  $2F55: 85 AC     STA $AC               
  $2F57: 38        SEC                   
  $2F58: A9 00     LDA #$00              
  $2F5A: E5 AC     SBC $AC               
  $2F5C: A0 FF     LDY #$FF              
  $2F5E: 2C        .byte $2C              ; BIT-skip next instruction
L_2F5F:
  $2F5F: A0 00     LDY #$00              
  $2F61: 84 4E     STY $4E               
  $2F63: 18        CLC                   
  $2F64: 7D 5E 82  ADC $825E,X           
  $2F67: 9D 5E 82  STA $825E,X           
  $2F6A: BD 62 82  LDA $8262,X           
  $2F6D: 65 4E     ADC $4E               
  $2F6F: 29 03     AND #$03              
  $2F71: 9D 62 82  STA $8262,X           
  $2F74: E0 03     CPX #$03              
  $2F76: F0 03     BEQ L_2F7B            
  $2F78: 4C 37 30  JMP UPDATE_DRAG_AND_AIRSPEED
L_2F7B:
  $2F7B: A9 CF     LDA #$CF              
  $2F7D: 85 07     STA $07               
  $2F7F: A9 04     LDA #$04              
  $2F81: 85 08     STA $08               
  $2F83: A0 00     LDY #$00              
  $2F85: B1 07     LDA ($07),Y           
  $2F87: 38        SEC                   
  $2F88: E5 E9     SBC FLAPS_STATE       
  $2F8A: 8D 16 BE  STA $BE16             
  $2F8D: CD 55 81  CMP AIRSPEED          
  $2F90: 90 4B     BCC UPDATE_ENGINE_AND_FUEL
  $2F92: AD 6D 82  LDA PLAYER_ROLL       
  $2F95: 30 0F     BMI L_2FA6            
  $2F97: C9 41     CMP #$41               ; 'A'
  $2F99: B0 0F     BCS L_2FAA            
L_2F9B:
  $2F9B: C9 80     CMP #$80              
  $2F9D: 6A        ROR A                 
  $2F9E: 29 FC     AND #$FC              
  $2FA0: 8D 6D 82  STA PLAYER_ROLL       
  $2FA3: 4C BC 2F  JMP L_2FBC            
L_2FA6:
  $2FA6: C9 C0     CMP #$C0              
  $2FA8: B0 F1     BCS L_2F9B            
L_2FAA:
  $2FAA: 38        SEC                   
  $2FAB: A9 80     LDA #$80              
  $2FAD: ED 6D 82  SBC PLAYER_ROLL       
  $2FB0: C9 80     CMP #$80              
  $2FB2: 6A        ROR A                 
  $2FB3: 18        CLC                   
  $2FB4: 6D 6D 82  ADC PLAYER_ROLL       
  $2FB7: 29 FC     AND #$FC              
  $2FB9: 8D 6D 82  STA PLAYER_ROLL       
L_2FBC:
  $2FBC: AD 69 82  LDA PLAYER_PITCH      
  $2FBF: 10 04     BPL L_2FC5            
  $2FC1: C9 D0     CMP #$D0              
  $2FC3: 90 18     BCC UPDATE_ENGINE_AND_FUEL
L_2FC5:
  $2FC5: AD 35 82  LDA PLAYER_Z_HI       
  $2FC8: D0 07     BNE L_2FD1            
  $2FCA: AD 09 82  LDA PLAYER_Z_LO       
  $2FCD: C9 06     CMP #$06              
  $2FCF: F0 07     BEQ L_2FD8            
L_2FD1:
  $2FD1: 38        SEC                   
  $2FD2: AD 69 82  LDA PLAYER_PITCH      
  $2FD5: E9 07     SBC #$07              
  $2FD7: 2C        .byte $2C              ; BIT-skip next instruction
L_2FD8:
  $2FD8: A9 00     LDA #$00              
  $2FDA: 8D 69 82  STA PLAYER_PITCH      
UPDATE_ENGINE_AND_FUEL:
  $2FDD: AD 45 81  LDA ENGINE_STATE      
  $2FE0: C9 23     CMP #$23               ; '#'
  $2FE2: F0 0E     BEQ L_2FF2            
  $2FE4: C9 22     CMP #$22               ; '"'
  $2FE6: F0 07     BEQ L_2FEF            
  $2FE8: C9 21     CMP #$21               ; '!'
  $2FEA: D0 0B     BNE L_2FF7            
  $2FEC: A9 09     LDA #$09              
  $2FEE: 2C        .byte $2C              ; BIT-skip next instruction
L_2FEF:
  $2FEF: A9 0B     LDA #$0B              
  $2FF1: 2C        .byte $2C              ; BIT-skip next instruction
L_2FF2:
  $2FF2: A9 0D     LDA #$0D              
  $2FF4: 4C F9 2F  JMP L_2FF9            
L_2FF7:
  $2FF7: 4A        LSR A                 
  $2FF8: 4A        LSR A                 
L_2FF9:
  $2FF9: 85 AC     STA $AC               
  $2FFB: AD FA 83  LDA $83FA             
  $2FFE: 29 30     AND #$30               ; '0'
  $3000: F0 09     BEQ L_300B            
  $3002: C9 30     CMP #$30               ; '0'
  $3004: F0 03     BEQ L_3009            
  $3006: A9 03     LDA #$03              
  $3008: 2C        .byte $2C              ; BIT-skip next instruction
L_3009:
  $3009: A9 06     LDA #$06              
L_300B:
  $300B: 18        CLC                   
  $300C: 65 AC     ADC $AC               
  $300E: 8D C8 BF  STA $BFC8             
  $3011: AC FF 04  LDY $04FF             
  $3014: F0 02     BEQ L_3018            
  $3016: 0A        ASL A                 
  $3017: 0A        ASL A                 
L_3018:
  $3018: 85 AC     STA $AC               
  $301A: 38        SEC                   
  $301B: A5 63     LDA FUEL_LO           
  $301D: E5 AC     SBC $AC               
  $301F: 85 63     STA FUEL_LO           
  $3021: B0 02     BCS L_3025            
  $3023: C6 64     DEC FUEL_HI           
L_3025:
  $3025: A5 64     LDA FUEL_HI           
  $3027: C9 F8     CMP #$F8              
  $3029: 90 0C     BCC UPDATE_DRAG_AND_AIRSPEED
  $302B: A9 00     LDA #$00              
  $302D: 8D 45 81  STA ENGINE_STATE      
  $3030: 85 63     STA FUEL_LO           
  $3032: 85 64     STA FUEL_HI           
  $3034: 8D C8 BF  STA $BFC8             
UPDATE_DRAG_AND_AIRSPEED:
  $3037: AD 84 F1  LDA $F184             
  $303A: F0 20     BEQ L_305C            
  $303C: AD 51 81  LDA SPEED_BRAKE_STATE 
  $303F: C9 06     CMP #$06              
  $3041: F0 47     BEQ L_308A            
  $3043: A5 DA     LDA FRAME_COUNTER     
  $3045: 29 01     AND #$01              
  $3047: F0 06     BEQ L_304F            
L_3049:
  $3049: BD 52 81  LDA $8152,X           
  $304C: 4C 70 31  JMP INTEGRATE_AIRCRAFT_POS
L_304F:
  $304F: BD 52 81  LDA $8152,X           
  $3052: C9 08     CMP #$08              
  $3054: B0 06     BCS L_305C            
  $3056: A5 DA     LDA FRAME_COUNTER     
  $3058: 29 03     AND #$03              
  $305A: D0 ED     BNE L_3049            
L_305C:
  $305C: E0 03     CPX #$03              
  $305E: 90 2D     BCC L_308D            
  $3060: BD 4E 81  LDA $814E,X           
  $3063: F0 07     BEQ L_306C            
  $3065: BD 52 81  LDA $8152,X           
  $3068: C9 18     CMP #$18              
  $306A: B0 03     BCS L_306F            
L_306C:
  $306C: A9 01     LDA #$01              
  $306E: 2C        .byte $2C              ; BIT-skip next instruction
L_306F:
  $306F: A9 00     LDA #$00              
  $3071: 8D 46 30  STA D_3046            
  $3074: BD 4E 81  LDA $814E,X           
  $3077: F0 0F     BEQ L_3088            
  $3079: BD 32 82  LDA $8232,X           
  $307C: D0 0A     BNE L_3088            
  $307E: BD 06 82  LDA $8206,X           
  $3081: C9 06     CMP #$06              
  $3083: D0 03     BNE L_3088            
  $3085: A9 01     LDA #$01              
  $3087: 2C        .byte $2C              ; BIT-skip next instruction
L_3088:
  $3088: A9 00     LDA #$00              
L_308A:
  $308A: 8D 68 31  STA D_3168            
L_308D:
  $308D: BD 52 81  LDA $8152,X           
  $3090: 4A        LSR A                 
  $3091: 4A        LSR A                 
  $3092: C9 0A     CMP #$0A              
  $3094: B0 02     BCS L_3098            
  $3096: A9 09     LDA #$09              
L_3098:
  $3098: 8D C4 30  STA D_30C4            
  $309B: 18        CLC                   
  $309C: BD 42 81  LDA $8142,X           
  $309F: 4A        LSR A                 
  $30A0: 85 A9     STA $A9               
  $30A2: 7D 42 81  ADC $8142,X           
  $30A5: 85 4E     STA $4E               
  $30A7: A9 00     LDA #$00              
  $30A9: 85 AA     STA $AA               
  $30AB: BD 66 82  LDA $8266,X           
  $30AE: 85 A8     STA $A8               
  $30B0: 20 CB 38  JSR MATH_SIN_MUL16    
  $30B3: A6 DD     LDX ENTITY_LOOP_IDX   
  $30B5: 38        SEC                   
  $30B6: A5 4E     LDA $4E               
  $30B8: E5 A6     SBC $A6               
  $30BA: 38        SEC                   
  $30BB: E9 00     SBC #$00              
  $30BD: BC 4E 81  LDY $814E,X           
  $30C0: F0 03     BEQ L_30C5            
  $30C2: 38        SEC                   
  $30C3: E9 00     SBC #$00              
L_30C5:
  $30C5: A8        TAY                   
  $30C6: 18        CLC                   
  $30C7: BD 66 82  LDA $8266,X           
  $30CA: 69 00     ADC #$00              
  $30CC: C9 80     CMP #$80              
  $30CE: 6A        ROR A                 
  $30CF: 85 4E     STA $4E               
  $30D1: 38        SEC                   
  $30D2: 98        TYA                   
  $30D3: E5 4E     SBC $4E               
  $30D5: 85 4E     STA $4E               
  $30D7: BD 42 81  LDA $8142,X           
  $30DA: F0 1F     BEQ L_30FB            
  $30DC: E0 03     CPX #$03              
  $30DE: 90 0A     BCC L_30EA            
  $30E0: A9 6A     LDA #$6A               ; 'j'
  $30E2: 8D CE 30  STA $30CE             
  $30E5: A9 00     LDA #$00              
  $30E7: 8D CB 30  STA D_30CB            
L_30EA:
  $30EA: BD 32 82  LDA $8232,X           
  $30ED: C9 09     CMP #$09              
  $30EF: 90 02     BCC L_30F3            
  $30F1: A9 08     LDA #$08              
L_30F3:
  $30F3: 18        CLC                   
  $30F4: 65 4E     ADC $4E               
  $30F6: 85 4E     STA $4E               
  $30F8: 4C 18 31  JMP L_3118            
L_30FB:
  $30FB: A9 EA     LDA #$EA              
  $30FD: 8D CE 30  STA $30CE             
  $3100: A9 05     LDA #$05              
  $3102: 8D CB 30  STA D_30CB            
  $3105: BD 32 82  LDA $8232,X           
  $3108: D0 07     BNE L_3111            
  $310A: BD 06 82  LDA $8206,X           
  $310D: C9 06     CMP #$06              
  $310F: F0 07     BEQ L_3118            
L_3111:
  $3111: A9 1C     LDA #$1C              
  $3113: 18        CLC                   
  $3114: 65 4E     ADC $4E               
  $3116: 85 4E     STA $4E               
L_3118:
  $3118: E0 03     CPX #$03              
  $311A: F0 08     BEQ L_3124            
  $311C: 38        SEC                   
  $311D: A5 4E     LDA $4E               
  $311F: E9 0A     SBC #$0A              
  $3121: 4C 55 31  JMP L_3155            
L_3124:
  $3124: A2 00     LDX #$00              
  $3126: A0 03     LDY #$03              
L_3128:
  $3128: B9 02 F0  LDA $F002,Y           
  $312B: 29 1C     AND #$1C              
  $312D: F0 02     BEQ L_3131            
  $312F: E8        INX                   
  $3130: E8        INX                   
L_3131:
  $3131: 88        DEY                   
  $3132: 10 F4     BPL L_3128            
  $3134: 8E 42 31  STX D_3142            
  $3137: A6 DD     LDX ENTITY_LOOP_IDX   
  $3139: A5 64     LDA FUEL_HI           
  $313B: 4A        LSR A                 
  $313C: 4A        LSR A                 
  $313D: 4A        LSR A                 
  $313E: 4A        LSR A                 
  $313F: 4A        LSR A                 
  $3140: 18        CLC                   
  $3141: 69 00     ADC #$00              
  $3143: 18        CLC                   
  $3144: 65 E9     ADC FLAPS_STATE       
  $3146: 18        CLC                   
  $3147: 6D F1 83  ADC LANDING_GEAR_STATE
  $314A: 18        CLC                   
  $314B: 6D F0 83  ADC BAY_DOOR_STATE    
  $314E: 85 50     STA $50               
  $3150: 38        SEC                   
  $3151: A5 4E     LDA $4E               
  $3153: E5 50     SBC $50               
L_3155:
  $3155: 38        SEC                   
  $3156: FD 52 81  SBC $8152,X           
  $3159: F0 07     BEQ L_3162            
  $315B: 30 03     BMI L_3160            
  $315D: A9 01     LDA #$01              
  $315F: 2C        .byte $2C              ; BIT-skip next instruction
L_3160:
  $3160: A9 FF     LDA #$FF              
L_3162:
  $3162: 18        CLC                   
  $3163: 7D 52 81  ADC $8152,X           
  $3166: 38        SEC                   
  $3167: E9 00     SBC #$00              
  $3169: 10 02     BPL L_316D            
  $316B: A9 00     LDA #$00              
L_316D:
  $316D: 9D 52 81  STA $8152,X           
INTEGRATE_AIRCRAFT_POS:
  $3170: 0A        ASL A                 
  $3171: 85 AC     STA $AC               
  $3173: A0 00     LDY #$00              
  $3175: 84 AA     STY $AA               
  $3177: 0A        ASL A                 
  $3178: 26 AA     ROL $AA               
  $317A: 18        CLC                   
  $317B: 65 AC     ADC $AC               
  $317D: 90 02     BCC L_3181            
  $317F: E6 AA     INC $AA               
L_3181:
  $3181: 85 A9     STA $A9               
  $3183: AD FF 04  LDA $04FF             
  $3186: F0 08     BEQ L_3190            
  $3188: 06 A9     ASL $A9               
  $318A: 26 AA     ROL $AA               
  $318C: 06 A9     ASL $A9               
  $318E: 26 AA     ROL $AA               
L_3190:
  $3190: BD 66 82  LDA $8266,X           
  $3193: 85 A8     STA $A8               
  $3195: 20 C2 38  JSR MATH_COS_MUL16    
  $3198: A6 DD     LDX ENTITY_LOOP_IDX   
  $319A: A5 A6     LDA $A6               
  $319C: 85 4E     STA $4E               
  $319E: 85 A9     STA $A9               
  $31A0: 8D 98 FC  STA $FC98             
  $31A3: A5 A7     LDA $A7               
  $31A5: 85 50     STA $50               
  $31A7: 85 AA     STA $AA               
  $31A9: 8D 9C FC  STA $FC9C             
  $31AC: BD 62 82  LDA $8262,X           
  $31AF: 85 AC     STA $AC               
  $31B1: BD 5E 82  LDA $825E,X           
  $31B4: 46 AC     LSR $AC               
  $31B6: 6A        ROR A                 
  $31B7: 46 AC     LSR $AC               
  $31B9: 6A        ROR A                 
  $31BA: 85 A8     STA $A8               
  $31BC: 8D 27 32  STA D_3227            
  $31BF: 20 C2 38  JSR MATH_COS_MUL16    
  $31C2: A6 DD     LDX ENTITY_LOOP_IDX   
  $31C4: A5 A6     LDA $A6               
  $31C6: 85 E5     STA $E5               
  $31C8: A5 A7     LDA $A7               
  $31CA: 85 E6     STA $E6               
  $31CC: A9 00     LDA #$00              
  $31CE: 85 E4     STA $E4               
  $31D0: A5 E6     LDA $E6               
  $31D2: A0 03     LDY #$03              
L_31D4:
  $31D4: C9 80     CMP #$80              
  $31D6: 6A        ROR A                 
  $31D7: 66 E5     ROR $E5               
  $31D9: 66 E4     ROR $E4               
  $31DB: 88        DEY                   
  $31DC: 10 F6     BPL L_31D4            
  $31DE: 85 E6     STA $E6               
  $31E0: 18        CLC                   
  $31E1: A5 E4     LDA $E4               
  $31E3: 7D 4A 81  ADC $814A,X           
  $31E6: 9D 4A 81  STA $814A,X           
  $31E9: A5 E5     LDA $E5               
  $31EB: 7D AE 81  ADC $81AE,X           
  $31EE: 9D AE 81  STA $81AE,X           
  $31F1: A5 E6     LDA $E6               
  $31F3: 7D DA 81  ADC $81DA,X           
  $31F6: 9D DA 81  STA $81DA,X           
  $31F9: C9 2C     CMP #$2C               ; ','
  $31FB: B0 10     BCS L_320D            
  $31FD: A9 00     LDA #$00              
  $31FF: 9D 4A 81  STA $814A,X           
  $3202: 9D AE 81  STA $81AE,X           
  $3205: A9 2C     LDA #$2C               ; ','
  $3207: 9D DA 81  STA $81DA,X           
  $320A: 4C 1E 32  JMP L_321E            
L_320D:
  $320D: C9 CC     CMP #$CC              
  $320F: 90 0D     BCC L_321E            
  $3211: A9 FF     LDA #$FF              
  $3213: 9D 4A 81  STA $814A,X           
  $3216: 9D AE 81  STA $81AE,X           
  $3219: A9 CB     LDA #$CB              
  $321B: 9D DA 81  STA $81DA,X           
L_321E:
  $321E: A5 4E     LDA $4E               
  $3220: 85 A9     STA $A9               
  $3222: A5 50     LDA $50               
  $3224: 85 AA     STA $AA               
  $3226: A9 00     LDA #$00              
  $3228: 85 A8     STA $A8               
  $322A: 20 CB 38  JSR MATH_SIN_MUL16    
  $322D: A6 DD     LDX ENTITY_LOOP_IDX   
  $322F: A5 A6     LDA $A6               
  $3231: 85 DF     STA $DF               
  $3233: A5 A7     LDA $A7               
  $3235: 85 E0     STA $E0               
  $3237: A9 00     LDA #$00              
  $3239: 85 DE     STA $DE               
  $323B: A5 E0     LDA $E0               
  $323D: A0 03     LDY #$03              
L_323F:
  $323F: C9 80     CMP #$80              
  $3241: 6A        ROR A                 
  $3242: 66 DF     ROR $DF               
  $3244: 66 DE     ROR $DE               
  $3246: 88        DEY                   
  $3247: 10 F6     BPL L_323F            
  $3249: 85 E0     STA $E0               
  $324B: 18        CLC                   
  $324C: A5 DE     LDA $DE               
  $324E: 7D 46 81  ADC $8146,X           
  $3251: 9D 46 81  STA $8146,X           
  $3254: A5 DF     LDA $DF               
  $3256: 7D 56 81  ADC $8156,X           
  $3259: 9D 56 81  STA $8156,X           
  $325C: A5 E0     LDA $E0               
  $325E: 7D 82 81  ADC $8182,X           
  $3261: 9D 82 81  STA $8182,X           
  $3264: C9 2C     CMP #$2C               ; ','
  $3266: B0 10     BCS L_3278            
  $3268: A9 00     LDA #$00              
  $326A: 9D 46 81  STA $8146,X           
  $326D: 9D 56 81  STA $8156,X           
  $3270: A9 2C     LDA #$2C               ; ','
  $3272: 9D 82 81  STA $8182,X           
  $3275: 4C 89 32  JMP L_3289            
L_3278:
  $3278: C9 CC     CMP #$CC              
  $327A: 90 0D     BCC L_3289            
  $327C: A9 FF     LDA #$FF              
  $327E: 9D 46 81  STA $8146,X           
  $3281: 9D 56 81  STA $8156,X           
  $3284: A9 CB     LDA #$CB              
  $3286: 9D 82 81  STA $8182,X           
L_3289:
  $3289: BD 52 81  LDA $8152,X           
  $328C: BC 42 81  LDY $8142,X           
  $328F: D0 01     BNE L_3292            
  $3291: 0A        ASL A                 
L_3292:
  $3292: 0A        ASL A                 
  $3293: 85 A9     STA $A9               
  $3295: A9 00     LDA #$00              
  $3297: 85 AA     STA $AA               
  $3299: BD 66 82  LDA $8266,X           
  $329C: C0 00     CPY #$00              
  $329E: D0 06     BNE L_32A6            
  $32A0: C9 FB     CMP #$FB              
  $32A2: 90 02     BCC L_32A6            
  $32A4: A9 00     LDA #$00              
L_32A6:
  $32A6: 85 A8     STA $A8               
  $32A8: 20 CB 38  JSR MATH_SIN_MUL16    
  $32AB: A6 DD     LDX ENTITY_LOOP_IDX   
  $32AD: 18        CLC                   
  $32AE: A5 A6     LDA $A6               
  $32B0: 85 E1     STA $E1               
  $32B2: 7D 3A 81  ADC $813A,X           
  $32B5: 9D 3A 81  STA $813A,X           
  $32B8: A5 A7     LDA $A7               
  $32BA: 85 E2     STA $E2               
  $32BC: 7D 3E 81  ADC $813E,X           
  $32BF: 9D 3E 81  STA $813E,X           
  $32C2: E0 03     CPX #$03              
  $32C4: F0 03     BEQ UPDATE_GROUND_ROLL_AND_ALT
  $32C6: 4C 56 33  JMP L_3356            
UPDATE_GROUND_ROLL_AND_ALT:
  $32C9: AD 45 81  LDA ENGINE_STATE      
  $32CC: F0 06     BEQ L_32D4            
  $32CE: 38        SEC                   
  $32CF: E9 1E     SBC #$1E              
  $32D1: 4C D6 32  JMP L_32D6            
L_32D4:
  $32D4: A9 F8     LDA #$F8              
L_32D6:
  $32D6: 85 4E     STA $4E               
  $32D8: 30 03     BMI L_32DD            
  $32DA: A9 00     LDA #$00              
  $32DC: 2C        .byte $2C              ; BIT-skip next instruction
L_32DD:
  $32DD: A9 FF     LDA #$FF              
  $32DF: 85 50     STA $50               
  $32E1: AD F0 83  LDA BAY_DOOR_STATE    
  $32E4: F0 0B     BEQ L_32F1            
  $32E6: 38        SEC                   
  $32E7: A5 4E     LDA $4E               
  $32E9: E9 02     SBC #$02              
  $32EB: 85 4E     STA $4E               
  $32ED: B0 02     BCS L_32F1            
  $32EF: C6 50     DEC $50               
L_32F1:
  $32F1: 18        CLC                   
  $32F2: A5 4E     LDA $4E               
  $32F4: 65 E9     ADC FLAPS_STATE       
  $32F6: 85 4E     STA $4E               
  $32F8: 90 02     BCC L_32FC            
  $32FA: E6 50     INC $50               
L_32FC:
  $32FC: AD 3A F1  LDA $F13A             
  $32FF: F0 0B     BEQ L_330C            
  $3301: 38        SEC                   
  $3302: A5 4E     LDA $4E               
  $3304: E9 1E     SBC #$1E              
  $3306: 85 4E     STA $4E               
  $3308: B0 02     BCS L_330C            
  $330A: C6 50     DEC $50               
L_330C:
  $330C: 38        SEC                   
  $330D: A9 17     LDA #$17              
  $330F: ED 69 82  SBC PLAYER_PITCH      
  $3312: ED 55 81  SBC AIRSPEED          
  $3315: 10 02     BPL L_3319            
  $3317: A9 00     LDA #$00              
L_3319:
  $3319: 85 AC     STA $AC               
  $331B: 38        SEC                   
  $331C: A5 4E     LDA $4E               
  $331E: E5 AC     SBC $AC               
  $3320: 85 4E     STA $4E               
  $3322: B0 02     BCS L_3326            
  $3324: C6 50     DEC $50               
L_3326:
  $3326: 18        CLC                   
  $3327: AD 3D 81  LDA $813D             
  $332A: 65 4E     ADC $4E               
  $332C: 8D 3D 81  STA $813D             
  $332F: AD 41 81  LDA $8141             
  $3332: 65 50     ADC $50               
  $3334: 8D 41 81  STA $8141             
  $3337: 18        CLC                   
  $3338: A5 E1     LDA $E1               
  $333A: 65 4E     ADC $4E               
  $333C: 85 E1     STA $E1               
  $333E: A5 E2     LDA $E2               
  $3340: 65 50     ADC $50               
  $3342: 85 E2     STA $E2               
  $3344: AD 35 82  LDA PLAYER_Z_HI       
  $3347: D0 0D     BNE L_3356            
  $3349: AD 09 82  LDA PLAYER_Z_LO       
  $334C: C9 06     CMP #$06              
  $334E: D0 06     BNE L_3356            
  $3350: A9 00     LDA #$00              
  $3352: 85 E1     STA $E1               
  $3354: 85 E2     STA $E2               
L_3356:
  $3356: BD 3E 81  LDA $813E,X           
  $3359: 30 09     BMI L_3364            
  $335B: D0 13     BNE L_3370            
  $335D: BD 3A 81  LDA $813A,X           
  $3360: C9 18     CMP #$18              
  $3362: B0 25     BCS L_3389            
L_3364:
  $3364: A9 18     LDA #$18              
  $3366: 9D 3A 81  STA $813A,X           
  $3369: A9 00     LDA #$00              
  $336B: 9D 3E 81  STA $813E,X           
  $336E: F0 19     BEQ L_3389            
L_3370:
  $3370: C9 3F     CMP #$3F               ; '?'
  $3372: 90 15     BCC L_3389            
  $3374: F0 02     BEQ L_3378            
  $3376: B0 07     BCS L_337F            
L_3378:
  $3378: BD 3A 81  LDA $813A,X           
  $337B: C9 20     CMP #$20               ; ' '
  $337D: 90 0A     BCC L_3389            
L_337F:
  $337F: A9 20     LDA #$20               ; ' '
  $3381: 9D 3A 81  STA $813A,X           
  $3384: A9 3F     LDA #$3F               ; '?'
  $3386: 9D 3E 81  STA $813E,X           
L_3389:
  $3389: BD 3A 81  LDA $813A,X           
  $338C: 9D 06 82  STA $8206,X           
  $338F: BD 3E 81  LDA $813E,X           
  $3392: 4A        LSR A                 
  $3393: 7E 06 82  ROR $8206,X           
  $3396: 4A        LSR A                 
  $3397: 7E 06 82  ROR $8206,X           
  $339A: 9D 32 82  STA $8232,X           
  $339D: E0 03     CPX #$03              
  $339F: F0 03     BEQ L_33A4            
L_33A1:
  $33A1: 4C C4 34  JMP L_34C4            
L_33A4:
  $33A4: A9 00     LDA #$00              
  $33A6: 8D 39 8C  STA $8C39             
  $33A9: AD 35 82  LDA PLAYER_Z_HI       
  $33AC: D0 F3     BNE L_33A1            
  $33AE: AD 09 82  LDA PLAYER_Z_LO       
  $33B1: C9 06     CMP #$06              
  $33B3: D0 EC     BNE L_33A1            
CHECK_RUNWAY_LANDING:
  $33B5: A9 0B     LDA #$0B              
  $33B7: 85 3D     STA $3D               
L_33B9:
  $33B9: A6 3D     LDX $3D               
  $33BB: BD A1 83  LDA RUNWAY_FLAGS,X    
  $33BE: 8D A1 34  STA D_34A1            
  $33C1: 29 03     AND #$03              
  $33C3: A8        TAY                   
  $33C4: AD 59 81  LDA PLAYER_X_LO       
  $33C7: 85 40     STA $40               
  $33C9: AD 85 81  LDA PLAYER_X_HI       
  $33CC: 85 68     STA $68               
  $33CE: 20 3C 35  JSR CHECK_COORD_IN_RUNWAY_BOUNDS
  $33D1: F0 19     BEQ L_33EC            
  $33D3: 8A        TXA                   
  $33D4: 18        CLC                   
  $33D5: 69 0C     ADC #$0C              
  $33D7: AA        TAX                   
  $33D8: 98        TYA                   
  $33D9: 18        CLC                   
  $33DA: 69 04     ADC #$04              
  $33DC: A8        TAY                   
  $33DD: AD B1 81  LDA PLAYER_Y_LO       
  $33E0: 85 40     STA $40               
  $33E2: AD DD 81  LDA PLAYER_Y_HI       
  $33E5: 85 68     STA $68               
  $33E7: 20 3C 35  JSR CHECK_COORD_IN_RUNWAY_BOUNDS
  $33EA: D0 58     BNE L_3444            
L_33EC:
  $33EC: C6 3D     DEC $3D               
  $33EE: 10 C9     BPL L_33B9            
  $33F0: AC 5A F1  LDY $F15A             
  $33F3: D0 2A     BNE L_341F            
  $33F5: 20 86 35  JSR TOUCHDOWN_LEVEL_AIRCRAFT
  $33F8: AD 55 81  LDA AIRSPEED          
  $33FB: D0 1B     BNE L_3418            
L_33FD:
  $33FD: AD FA 83  LDA $83FA             
  $3400: C9 FF     CMP #$FF              
  $3402: F0 0C     BEQ L_3410            
  $3404: A5 63     LDA FUEL_LO           
  $3406: 05 64     ORA FUEL_HI           
  $3408: D0 03     BNE L_340D            
  $340A: A9 02     LDA #$02              
  $340C: 2C        .byte $2C              ; BIT-skip next instruction
L_340D:
  $340D: A9 01     LDA #$01              
  $340F: 2C        .byte $2C              ; BIT-skip next instruction
L_3410:
  $3410: A9 03     LDA #$03              
  $3412: 8D 3A F1  STA $F13A             
  $3415: 4C 87 2A  JMP SIM_END_AND_LOAD_END
L_3418:
  $3418: A9 02     LDA #$02              
  $341A: 8D 39 8C  STA $8C39             
  $341D: D0 82     BNE L_33A1            
L_341F:
  $341F: AE FC 83  LDX CURRENT_TILE_ID   
  $3422: BD DF 84  LDA TILE_WATER_CRASH_TBL,X
  $3425: D0 08     BNE L_342F            
  $3427: AD 55 81  LDA AIRSPEED          
  $342A: D9 A5 35  CMP L_35A5,Y          
  $342D: 90 E9     BCC L_3418            
L_342F:
  $342F: A9 5A     LDA #$5A               ; 'Z'
  $3431: 8D 45 5B  STA $5B45             
  $3434: 4C FD 33  JMP L_33FD            
L_3437:
  $3437: A9 5A     LDA #$5A               ; 'Z'
  $3439: 8D 45 5B  STA $5B45             
  $343C: A9 04     LDA #$04              
  $343E: 8D 3A F1  STA $F13A             
  $3441: 4C 87 2A  JMP SIM_END_AND_LOAD_END
L_3444:
  $3444: AD F6 77  LDA $77F6             
  $3447: F0 7B     BEQ L_34C4            
  $3449: A5 DC     LDA AIRBORNE_FLAG     
  $344B: F0 53     BEQ L_34A0            
  $344D: AC 5A F1  LDY $F15A             
  $3450: D0 06     BNE L_3458            
  $3452: 20 86 35  JSR TOUCHDOWN_LEVEL_AIRCRAFT
  $3455: 4C A0 34  JMP L_34A0            
L_3458:
  $3458: AD F1 83  LDA LANDING_GEAR_STATE
  $345B: F0 DA     BEQ L_3437            
  $345D: AD 55 81  LDA AIRSPEED          
  $3460: D9 B1 35  CMP D_35B1,Y          
  $3463: B0 D2     BCS L_3437            
  $3465: A5 E2     LDA $E2               
  $3467: C9 FF     CMP #$FF              
  $3469: D0 CC     BNE L_3437            
  $346B: A5 E1     LDA $E1               
  $346D: D9 AF 35  CMP D_35AF,Y          
  $3470: 90 C5     BCC L_3437            
  $3472: AD 69 82  LDA PLAYER_PITCH      
  $3475: 10 07     BPL L_347E            
  $3477: D9 A9 35  CMP D_35A9,Y          
  $347A: 90 BB     BCC L_3437            
  $347C: B0 05     BCS L_3483            
L_347E:
  $347E: D9 A7 35  CMP D_35A7,Y          
  $3481: B0 B4     BCS L_3437            
L_3483:
  $3483: AD 6D 82  LDA PLAYER_ROLL       
  $3486: 30 07     BMI L_348F            
  $3488: D9 AB 35  CMP D_35AB,Y          
  $348B: B0 AA     BCS L_3437            
  $348D: 90 05     BCC L_3494            
L_348F:
  $348F: D9 AD 35  CMP D_35AD,Y          
  $3492: 90 A3     BCC L_3437            
L_3494:
  $3494: A9 00     LDA #$00              
  $3496: 8D 6D 82  STA PLAYER_ROLL       
  $3499: 85 DC     STA AIRBORNE_FLAG     
  $349B: A9 01     LDA #$01              
  $349D: 8D 2D 8C  STA $8C2D             
L_34A0:
  $34A0: A9 00     LDA #$00              
  $34A2: 10 05     BPL L_34A9            
  $34A4: A9 06     LDA #$06              
  $34A6: 8D 51 81  STA SPEED_BRAKE_STATE 
L_34A9:
  $34A9: AD 55 81  LDA AIRSPEED          
  $34AC: D0 16     BNE L_34C4            
  $34AE: A9 01     LDA #$01              
  $34B0: 8D F7 77  STA $77F7             
  $34B3: AD 45 81  LDA ENGINE_STATE      
  $34B6: D0 0C     BNE L_34C4            
  $34B8: A9 FF     LDA #$FF              
  $34BA: 8D BE 34  STA D_34BE            
L_34BD:
  $34BD: A9 00     LDA #$00              
  $34BF: D0 FC     BNE L_34BD            
  $34C1: 4C 87 2A  JMP SIM_END_AND_LOAD_END
L_34C4:
  $34C4: E6 DD     INC ENTITY_LOOP_IDX   
  $34C6: A5 DD     LDA ENTITY_LOOP_IDX   
  $34C8: C9 04     CMP #$04              
  $34CA: F0 03     BEQ L_34CF            
  $34CC: 4C 82 2B  JMP L_2B82            
L_34CF:
  $34CF: A5 58     LDA $58               
  $34D1: D0 1A     BNE L_34ED            
  $34D3: A9 00     LDA #$00              
  $34D5: D0 13     BNE L_34EA            
  $34D7: AD 11 D0  LDA VIC_CTRL1         
  $34DA: 09 10     ORA #$10              
  $34DC: 8D 11 D0  STA VIC_CTRL1         
  $34DF: A9 01     LDA #$01              
  $34E1: 8D 19 D0  STA VIC_IRR           
  $34E4: 58        CLI                   
  $34E5: A9 01     LDA #$01              
  $34E7: 8D D4 34  STA D_34D4            
L_34EA:
  $34EA: 4C FE 26  JMP SIM_MAIN_LOOP     
L_34ED:
  $34ED: A9 60     LDA #$60               ; '`'
  $34EF: 8D F0 C5  STA SFX_IRQ_TICK      
  $34F2: AD 18 D4  LDA SID_MODVOL        
  $34F5: 85 AC     STA $AC               
  $34F7: A9 70     LDA #$70               ; 'p'
  $34F9: 8D 18 D4  STA SID_MODVOL        
L_34FC:
  $34FC: A5 71     LDA VSYNC_WAIT_FLAG   
  $34FE: D0 FC     BNE L_34FC            
  $3500: A9 0D     LDA #$0D              
  $3502: 85 15     STA $15               
  $3504: A9 08     LDA #$08              
  $3506: 85 22     STA $22               
  $3508: A9 09     LDA #$09              
  $350A: 85 D4     STA HUD_STR_PTR_LO    
  $350C: A9 C5     LDA #$C5              
  $350E: 85 D5     STA HUD_STR_PTR_HI    
  $3510: A5 44     LDA $44               
  $3512: 49 20     EOR #$20               ; ' '
  $3514: 85 44     STA $44               
  $3516: 20 4C C3  JSR HUD_SET_TEXT_INVERT_MODE
  $3519: 20 DB C2  JSR VIEWPORT_PRINT_STR
  $351C: 20 5C C3  JSR HUD_SET_TEXT_NORMAL_MODE
  $351F: A5 44     LDA $44               
  $3521: 49 20     EOR #$20               ; ' '
  $3523: 85 44     STA $44               
L_3525:
  $3525: A5 FC     LDA $FC               
  $3527: C9 0F     CMP #$0F              
  $3529: D0 FA     BNE L_3525            
  $352B: A5 AC     LDA $AC               
  $352D: 8D 18 D4  STA SID_MODVOL        
  $3530: A9 AD     LDA #$AD              
  $3532: 8D F0 C5  STA SFX_IRQ_TICK      
  $3535: A9 00     LDA #$00              
  $3537: 85 58     STA $58               
  $3539: 4C FE 26  JMP SIM_MAIN_LOOP     
CHECK_COORD_IN_RUNWAY_BOUNDS:
  $353C: BD C5 83  LDA RUNWAY_COORD_HI,X 
  $353F: 85 50     STA $50               
  $3541: 18        CLC                   
  $3542: BD AD 83  LDA RUNWAY_COORD_LO,X 
  $3545: 79 DD 83  ADC RUNWAY_HALF_SIZES,Y
  $3548: 85 4E     STA $4E               
  $354A: 90 02     BCC L_354E            
  $354C: E6 50     INC $50               
L_354E:
  $354E: A5 50     LDA $50               
  $3550: C5 68     CMP $68               
  $3552: F0 04     BEQ L_3558            
  $3554: B0 08     BCS L_355E            
  $3556: 90 20     BCC L_3578            
L_3558:
  $3558: A5 4E     LDA $4E               
  $355A: C5 40     CMP $40               
  $355C: 90 1A     BCC L_3578            
L_355E:
  $355E: BD C5 83  LDA RUNWAY_COORD_HI,X 
  $3561: 85 50     STA $50               
  $3563: 38        SEC                   
  $3564: BD AD 83  LDA RUNWAY_COORD_LO,X 
  $3567: F9 DD 83  SBC RUNWAY_HALF_SIZES,Y
  $356A: 85 4E     STA $4E               
  $356C: B0 02     BCS L_3570            
  $356E: C6 50     DEC $50               
L_3570:
  $3570: A5 50     LDA $50               
  $3572: C5 68     CMP $68               
  $3574: 90 05     BCC L_357B            
  $3576: F0 06     BEQ L_357E            
L_3578:
  $3578: A9 00     LDA #$00              
  $357A: 2C        .byte $2C              ; BIT-skip next instruction
L_357B:
  $357B: A9 01     LDA #$01              
  $357D: 60        RTS                   
L_357E:
  $357E: A5 4E     LDA $4E               
  $3580: C5 40     CMP $40               
  $3582: B0 F4     BCS L_3578            
  $3584: 90 F5     BCC L_357B            
TOUCHDOWN_LEVEL_AIRCRAFT:
  $3586: A5 DC     LDA AIRBORNE_FLAG     
  $3588: F0 0A     BEQ L_3594            
  $358A: AD F1 83  LDA LANDING_GEAR_STATE
  $358D: F0 05     BEQ L_3594            
  $358F: A9 01     LDA #$01              
  $3591: 8D 2D 8C  STA $8C2D             
L_3594:
  $3594: A9 00     LDA #$00              
  $3596: 8D 6D 82  STA PLAYER_ROLL       
  $3599: 85 DC     STA AIRBORNE_FLAG     
  $359B: AD 69 82  LDA PLAYER_PITCH      
  $359E: 10 05     BPL L_35A5            
  $35A0: A9 00     LDA #$00              
  $35A2: 8D 69 82  STA PLAYER_PITCH      
L_35A5:
  $35A5: 60        RTS                   
  $35A6:  .byte $03                                    ; |.|
D_35A7:
  $35A7:  .byte $05, $20                               ; |. |
D_35A9:
  $35A9:  .byte $11, $F9                               ; |..|
D_35AB:
  $35AB:  .byte $FF, $21                               ; |.!|
D_35AD:
  $35AD:  .byte $0D, $E0                               ; |..|
D_35AF:
  $35AF:  .byte $F4, $E9                               ; |..|
D_35B1:
  $35B1:  .byte $F9, $19, $13                          ; |...|
L_35B4:
  $35B4: 4C E8 35  JMP L_35E8            
CLIP_AND_DRAW_LINE_2D:
  $35B7: A0 00     LDY #$00              
  $35B9: 84 4E     STY $4E               
  $35BB: 8E EC 35  STX D_35EC            
  $35BE: A2 00     LDX #$00              
  $35C0: 20 ED 36  JSR CLIP_COMPUTE_OUTCODE
  $35C3: 85 02     STA $02               
  $35C5: 90 02     BCC L_35C9            
  $35C7: E6 4E     INC $4E               
L_35C9:
  $35C9: A2 04     LDX #$04              
  $35CB: 20 ED 36  JSR CLIP_COMPUTE_OUTCODE
  $35CE: 85 06     STA $06               
  $35D0: 90 04     BCC L_35D6            
  $35D2: E6 4E     INC $4E               
  $35D4: E6 4E     INC $4E               
L_35D6:
  $35D6: A4 4E     LDY $4E               
  $35D8: F0 14     BEQ CLIP_BOTH_OUTSIDE_BISECT
  $35DA: 88        DEY                   
  $35DB: F0 08     BEQ L_35E5            
  $35DD: 88        DEY                   
  $35DE: F0 02     BEQ L_35E2            
  $35E0: D0 06     BNE L_35E8            
L_35E2:
  $35E2: 20 32 37  JSR CLIP_SWAP_ENDPOINTS
L_35E5:
  $35E5: 20 4F 37  JSR CLIP_ONE_ENDPOINT 
L_35E8:
  $35E8: 20 7C 7C  JSR DRAW_LINE_OR_DOT  
L_35EB:
  $35EB: A2 00     LDX #$00              
  $35ED: 60        RTS                   
CLIP_BOTH_OUTSIDE_BISECT:
  $35EE: A5 02     LDA $02               
  $35F0: 25 06     AND $06               
  $35F2: F0 06     BEQ L_35FA            
  $35F4: A9 FF     LDA #$FF              
  $35F6: 85 03     STA $03               
  $35F8: D0 F1     BNE L_35EB            
L_35FA:
  $35FA: A5 07     LDA $07               
  $35FC: 85 19     STA $19               
  $35FE: A5 08     LDA $08               
  $3600: 85 1A     STA $1A               
  $3602: A5 09     LDA $09               
  $3604: 85 1B     STA $1B               
  $3606: A5 0A     LDA $0A               
  $3608: 85 1C     STA $1C               
  $360A: A5 0B     LDA $0B               
  $360C: 85 1E     STA $1E               
  $360E: A5 0C     LDA $0C               
  $3610: 85 1F     STA $1F               
  $3612: A5 0D     LDA $0D               
  $3614: 85 20     STA $20               
  $3616: A5 0E     LDA $0E               
  $3618: 85 21     STA $21               
  $361A: A0 0A     LDY #$0A              
L_361C:
  $361C: 18        CLC                   
  $361D: A5 07     LDA $07               
  $361F: 65 0B     ADC $0B               
  $3621: 85 13     STA $13               
  $3623: A5 08     LDA $08               
  $3625: 65 0C     ADC $0C               
  $3627: C9 80     CMP #$80              
  $3629: 6A        ROR A                 
  $362A: 85 14     STA $14               
  $362C: 66 13     ROR $13               
  $362E: 18        CLC                   
  $362F: A5 09     LDA $09               
  $3631: 65 0D     ADC $0D               
  $3633: 85 15     STA $15               
  $3635: A5 0A     LDA $0A               
  $3637: 65 0E     ADC $0E               
  $3639: C9 80     CMP #$80              
  $363B: 6A        ROR A                 
  $363C: 85 16     STA $16               
  $363E: 66 15     ROR $15               
  $3640: A2 0C     LDX #$0C              
  $3642: 20 ED 36  JSR CLIP_COMPUTE_OUTCODE
  $3645: 85 03     STA $03               
  $3647: F0 3B     BEQ L_3684            
  $3649: 25 02     AND $02               
  $364B: F0 20     BEQ L_366D            
  $364D: A5 13     LDA $13               
  $364F: 85 07     STA $07               
  $3651: A5 14     LDA $14               
  $3653: 85 08     STA $08               
  $3655: A5 15     LDA $15               
  $3657: 85 09     STA $09               
  $3659: A5 16     LDA $16               
  $365B: 85 0A     STA $0A               
  $365D: A5 03     LDA $03               
  $365F: 85 02     STA $02               
L_3661:
  $3661: 88        DEY                   
  $3662: F0 87     BEQ L_35EB            
  $3664: A5 02     LDA $02               
  $3666: 25 06     AND $06               
  $3668: F0 B2     BEQ L_361C            
  $366A: 4C EB 35  JMP L_35EB            
L_366D:
  $366D: A5 13     LDA $13               
  $366F: 85 0B     STA $0B               
  $3671: A5 14     LDA $14               
  $3673: 85 0C     STA $0C               
  $3675: A5 15     LDA $15               
  $3677: 85 0D     STA $0D               
  $3679: A5 16     LDA $16               
  $367B: 85 0E     STA $0E               
  $367D: A5 03     LDA $03               
  $367F: 85 06     STA $06               
  $3681: 4C 61 36  JMP L_3661            
L_3684:
  $3684: A5 06     LDA $06               
  $3686: 85 1D     STA $1D               
  $3688: A5 02     LDA $02               
  $368A: 85 06     STA $06               
  $368C: A5 03     LDA $03               
  $368E: 85 02     STA $02               
  $3690: A5 13     LDA $13               
  $3692: 85 07     STA $07               
  $3694: A5 14     LDA $14               
  $3696: 85 08     STA $08               
  $3698: A5 15     LDA $15               
  $369A: 85 09     STA $09               
  $369C: A5 16     LDA $16               
  $369E: 85 0A     STA $0A               
  $36A0: A5 19     LDA $19               
  $36A2: 85 0B     STA $0B               
  $36A4: A5 1A     LDA $1A               
  $36A6: 85 0C     STA $0C               
  $36A8: A5 1B     LDA $1B               
  $36AA: 85 0D     STA $0D               
  $36AC: A5 1C     LDA $1C               
  $36AE: 85 0E     STA $0E               
  $36B0: 20 4F 37  JSR CLIP_ONE_ENDPOINT 
  $36B3: A5 0B     LDA $0B               
  $36B5: 85 19     STA $19               
  $36B7: A5 0C     LDA $0C               
  $36B9: 85 1A     STA $1A               
  $36BB: A5 0D     LDA $0D               
  $36BD: 85 1B     STA $1B               
  $36BF: A5 0E     LDA $0E               
  $36C1: 85 1C     STA $1C               
  $36C3: A5 1D     LDA $1D               
  $36C5: 85 06     STA $06               
  $36C7: A5 1E     LDA $1E               
  $36C9: 85 0B     STA $0B               
  $36CB: A5 1F     LDA $1F               
  $36CD: 85 0C     STA $0C               
  $36CF: A5 20     LDA $20               
  $36D1: 85 0D     STA $0D               
  $36D3: A5 21     LDA $21               
  $36D5: 85 0E     STA $0E               
  $36D7: 20 4F 37  JSR CLIP_ONE_ENDPOINT 
  $36DA: A5 19     LDA $19               
  $36DC: 85 07     STA $07               
  $36DE: A5 1A     LDA $1A               
  $36E0: 85 08     STA $08               
  $36E2: A5 1B     LDA $1B               
  $36E4: 85 09     STA $09               
  $36E6: A5 1C     LDA $1C               
  $36E8: 85 0A     STA $0A               
  $36EA: 4C B4 35  JMP L_35B4            
CLIP_COMPUTE_OUTCODE:
  $36ED: A9 00     LDA #$00              
  $36EF: 85 03     STA $03               
  $36F1: B5 08     LDA $08,X             
  $36F3: 10 06     BPL L_36FB            
  $36F5: A9 08     LDA #$08              
  $36F7: 85 03     STA $03               
  $36F9: D0 12     BNE L_370D            
L_36FB:
  $36FB: F0 06     BEQ L_3703            
  $36FD: A9 01     LDA #$01              
  $36FF: 85 03     STA $03               
  $3701: D0 0A     BNE L_370D            
L_3703:
  $3703: A9 9F     LDA #$9F              
  $3705: D5 07     CMP $07,X             
  $3707: B0 04     BCS L_370D            
  $3709: A9 01     LDA #$01              
  $370B: 85 03     STA $03               
L_370D:
  $370D: B5 0A     LDA $0A,X             
  $370F: 10 06     BPL L_3717            
  $3711: A9 04     LDA #$04              
  $3713: 05 03     ORA $03               
  $3715: D0 12     BNE L_3729            
L_3717:
  $3717: F0 06     BEQ L_371F            
  $3719: A9 02     LDA #$02              
  $371B: 05 03     ORA $03               
  $371D: D0 0A     BNE L_3729            
L_371F:
  $371F: A9 67     LDA #$67               ; 'g'
  $3721: D5 09     CMP $09,X             
  $3723: B0 06     BCS L_372B            
  $3725: A9 02     LDA #$02              
  $3727: 05 03     ORA $03               
L_3729:
  $3729: 18        CLC                   
  $372A: 60        RTS                   
L_372B:
  $372B: A5 03     LDA $03               
  $372D: 38        SEC                   
  $372E: F0 01     BEQ L_3731            
  $3730: 18        CLC                   
L_3731:
  $3731: 60        RTS                   
CLIP_SWAP_ENDPOINTS:
  $3732: A2 03     LDX #$03              
L_3734:
  $3734: B5 07     LDA $07,X             
  $3736: B4 0B     LDY $0B,X             
  $3738: 95 0B     STA $0B,X             
  $373A: 98        TYA                   
  $373B: 95 07     STA $07,X             
  $373D: CA        DEX                   
  $373E: 10 F4     BPL L_3734            
  $3740: A5 02     LDA $02               
  $3742: A4 06     LDY $06               
  $3744: 85 06     STA $06               
  $3746: 84 02     STY $02               
  $3748: 60        RTS                   
D_3749:
  $3749:  .byte $EA, $1F, $41                          ; |..A|
D_374C:
  $374C:  .byte $37, $38, $38                          ; |788|
CLIP_ONE_ENDPOINT:
  $374F: A5 07     LDA $07               
  $3751: 85 04     STA $04               
  $3753: A5 08     LDA $08               
  $3755: 85 05     STA $05               
  $3757: A5 09     LDA $09               
  $3759: 85 17     STA $17               
  $375B: A5 0A     LDA $0A               
  $375D: 85 18     STA $18               
  $375F: A9 02     LDA #$02              
  $3761: 25 06     AND $06               
  $3763: F0 1A     BEQ L_377F            
  $3765: 38        SEC                   
  $3766: A9 67     LDA #$67               ; 'g'
  $3768: E5 09     SBC $09               
  $376A: 85 09     STA $09               
  $376C: A9 00     LDA #$00              
  $376E: E5 0A     SBC $0A               
  $3770: 85 0A     STA $0A               
  $3772: 38        SEC                   
  $3773: A9 67     LDA #$67               ; 'g'
  $3775: E5 0D     SBC $0D               
  $3777: 85 0D     STA $0D               
  $3779: A9 00     LDA #$00              
  $377B: E5 0E     SBC $0E               
  $377D: 85 0E     STA $0E               
L_377F:
  $377F: A9 01     LDA #$01              
  $3781: 25 06     AND $06               
  $3783: F0 1A     BEQ L_379F            
  $3785: 38        SEC                   
  $3786: A9 9F     LDA #$9F              
  $3788: E5 07     SBC $07               
  $378A: 85 07     STA $07               
  $378C: A9 00     LDA #$00              
  $378E: E5 08     SBC $08               
  $3790: 85 08     STA $08               
  $3792: 38        SEC                   
  $3793: A9 9F     LDA #$9F              
  $3795: E5 0B     SBC $0B               
  $3797: 85 0B     STA $0B               
  $3799: A9 00     LDA #$00              
  $379B: E5 0C     SBC $0C               
  $379D: 85 0C     STA $0C               
L_379F:
  $379F: A0 00     LDY #$00              
  $37A1: A5 0E     LDA $0E               
  $37A3: 10 06     BPL L_37AB            
  $37A5: C8        INY                   
  $37A6: A5 0C     LDA $0C               
  $37A8: 10 01     BPL L_37AB            
  $37AA: C8        INY                   
L_37AB:
  $37AB: B9 49 37  LDA D_3749,Y          
  $37AE: 8D E8 37  STA D_37E8            
  $37B1: B9 4C 37  LDA D_374C,Y          
  $37B4: 8D E9 37  STA D_37E9            
  $37B7: A5 07     LDA $07               
  $37B9: D0 02     BNE L_37BD            
  $37BB: E6 07     INC $07               
L_37BD:
  $37BD: A5 09     LDA $09               
  $37BF: D0 02     BNE L_37C3            
  $37C1: E6 09     INC $09               
L_37C3:
  $37C3: 18        CLC                   
  $37C4: A5 07     LDA $07               
  $37C6: 65 0B     ADC $0B               
  $37C8: 85 13     STA $13               
  $37CA: A5 08     LDA $08               
  $37CC: 65 0C     ADC $0C               
  $37CE: C9 80     CMP #$80              
  $37D0: 6A        ROR A                 
  $37D1: 85 14     STA $14               
  $37D3: 66 13     ROR $13               
  $37D5: 18        CLC                   
  $37D6: A5 09     LDA $09               
  $37D8: 65 0D     ADC $0D               
  $37DA: 85 15     STA $15               
  $37DC: A5 0A     LDA $0A               
  $37DE: 65 0E     ADC $0E               
  $37E0: C9 80     CMP #$80              
  $37E2: 6A        ROR A                 
  $37E3: 85 16     STA $16               
  $37E5: 66 15     ROR $15               
  $37E7: 4C FF FF  JMP HW_IRQ_HI         
  $37EA:  .byte $A5, $14, $30, $17, $A5, $13, $C9, $03 ; |..0.....|
  $37F2:  .byte $90, $24, $85, $07, $A5, $14, $85, $08 ; |.$......|
  $37FA:  .byte $A5, $15, $85, $09, $A5, $16, $85, $0A ; |........|
  $3802:  .byte $4C, $C3, $37, $A5, $13, $85, $0B, $A5 ; |L.7.....|
  $380A:  .byte $14, $85, $0C, $A5, $15, $85, $0D, $A5 ; |........|
  $3812:  .byte $16, $85, $0E, $4C, $C3, $37, $A9, $00 ; |...L.7..|
  $381A:  .byte $85, $13, $4C, $6C, $38, $A5, $16, $30 ; |..Ll8..0|
  $3822:  .byte $E2, $A5, $15, $C9, $03, $90, $11, $85 ; |........|
  $382A:  .byte $09, $A5, $16, $85, $0A, $A5, $13, $85 ; |........|
  $3832:  .byte $07, $A5, $14, $85, $08, $4C, $C3, $37 ; |.....L.7|
  $383A:  .byte $A9, $00, $85, $15, $4C, $6C, $38, $A2 ; |....Ll8.|
  $3842:  .byte $00, $A5, $14, $30, $BE, $A5, $13, $C9 ; |...0....|
  $384A:  .byte $03, $B0, $02, $A2, $01, $A5, $16, $30 ; |.......0|
  $3852:  .byte $B2, $A5, $15, $C9, $03, $90, $0B, $E0 ; |........|
  $385A:  .byte $00, $F0, $CC, $A9, $00, $85, $13, $4C ; |.......L|
  $3862:  .byte $6C, $38, $A9, $00, $85, $15, $E0, $00 ; |l8......|
  $386A:  .byte $D0, $F3, $A5, $13, $85, $0B, $A5, $15 ; |........|
  $3872:  .byte $85, $0D, $A5, $04, $85, $07, $A5, $17 ; |........|
  $387A:  .byte $85, $09, $A9, $02, $25, $06, $F0, $07 ; |....%...|
  $3882:  .byte $38, $A9, $67, $E5, $0D, $85, $0D, $A9 ; |8.g.....|
  $388A:  .byte $01, $25, $06, $F0, $07, $38, $A9, $9F ; |.%...8..|
  $3892:  .byte $E5, $0B, $85, $0B, $60                ; |....`|
MATH_TAN_MUL16:
  $3897: A5 A8     LDA $A8               
  $3899: 29 3F     AND #$3F               ; '?'
  $389B: D0 05     BNE L_38A2            
  $389D: 85 A6     STA $A6               
  $389F: 85 A7     STA $A7               
  $38A1: 60        RTS                   
L_38A2:
  $38A2: A8        TAY                   
  $38A3: B9 88 77  LDA TAN_TABLE,Y       
  $38A6: C0 20     CPY #$20               ; ' '
  $38A8: 90 34     BCC MATH_MUL16X8_SIGNED
  $38AA: 20 DE 38  JSR MATH_MUL16X8_SIGNED
  $38AD: A5 A6     LDA $A6               
  $38AF: 85 A7     STA $A7               
  $38B1: A9 00     LDA #$00              
  $38B3: 85 A6     STA $A6               
  $38B5: 60        RTS                   
MATH_TRIG_MUL16:
  $38B6: F0 26     BEQ MATH_MUL16X8_SIGNED
  $38B8: A5 A8     LDA $A8               
  $38BA: 30 03     BMI L_38BF            
  $38BC: 4C A2 39  JMP L_39A2            
L_38BF:
  $38BF: 4C AB 39  JMP L_39AB            
MATH_COS_MUL16:
  $38C2: A5 A8     LDA $A8               
  $38C4: 18        CLC                   
  $38C5: 69 40     ADC #$40               ; '@'
  $38C7: 85 A8     STA $A8               
  $38C9: A8        TAY                   
  $38CA: 2C        .byte $2C              ; BIT-skip next instruction
MATH_SIN_MUL16:
  $38CB: A4 A8     LDY $A8               
  $38CD: C0 40     CPY #$40               ; '@'
  $38CF: D0 03     BNE L_38D4            
  $38D1: 4C A2 39  JMP L_39A2            
L_38D4:
  $38D4: C0 C0     CPY #$C0              
  $38D6: D0 03     BNE L_38DB            
  $38D8: 4C AB 39  JMP L_39AB            
L_38DB:
  $38DB: B9 88 76  LDA ABS_SIN_TABLE,Y   
MATH_MUL16X8_SIGNED:
  $38DE: C9 00     CMP #$00              
  $38E0: D0 03     BNE L_38E5            
  $38E2: 4C B9 39  JMP L_39B9            
L_38E5:
  $38E5: 85 A5     STA $A5               
  $38E7: 85 A6     STA $A6               
  $38E9: A4 A9     LDY $A9               
  $38EB: A6 AA     LDX $AA               
  $38ED: 10 0B     BPL L_38FA            
  $38EF: 38        SEC                   
  $38F0: A9 00     LDA #$00              
  $38F2: E5 A9     SBC $A9               
  $38F4: A8        TAY                   
  $38F5: A9 00     LDA #$00              
  $38F7: E5 AA     SBC $AA               
  $38F9: AA        TAX                   
L_38FA:
  $38FA: D0 03     BNE L_38FF            
  $38FC: 4C C8 39  JMP MATH_MUL8X8_HI    
L_38FF:
  $38FF: A9 00     LDA #$00              
  $3901: 88        DEY                   
  $3902: 84 A7     STY $A7               
  $3904: C0 FF     CPY #$FF              
  $3906: F0 38     BEQ L_3940            
  $3908: 46 A5     LSR $A5               
  $390A: 90 02     BCC L_390E            
  $390C: 65 A7     ADC $A7               
L_390E:
  $390E: 6A        ROR A                 
  $390F: 66 A5     ROR $A5               
  $3911: 90 02     BCC L_3915            
  $3913: 65 A7     ADC $A7               
L_3915:
  $3915: 6A        ROR A                 
  $3916: 66 A5     ROR $A5               
  $3918: 90 02     BCC L_391C            
  $391A: 65 A7     ADC $A7               
L_391C:
  $391C: 6A        ROR A                 
  $391D: 66 A5     ROR $A5               
  $391F: 90 02     BCC L_3923            
  $3921: 65 A7     ADC $A7               
L_3923:
  $3923: 6A        ROR A                 
  $3924: 66 A5     ROR $A5               
  $3926: 90 02     BCC L_392A            
  $3928: 65 A7     ADC $A7               
L_392A:
  $392A: 6A        ROR A                 
  $392B: 66 A5     ROR $A5               
  $392D: 90 02     BCC L_3931            
  $392F: 65 A7     ADC $A7               
L_3931:
  $3931: 6A        ROR A                 
  $3932: 66 A5     ROR $A5               
  $3934: 90 02     BCC L_3938            
  $3936: 65 A7     ADC $A7               
L_3938:
  $3938: 6A        ROR A                 
  $3939: 66 A5     ROR $A5               
  $393B: 90 02     BCC L_393F            
  $393D: 65 A7     ADC $A7               
L_393F:
  $393F: 6A        ROR A                 
L_3940:
  $3940: 8D 87 39  STA D_3987            
  $3943: CA        DEX                   
  $3944: 86 A7     STX $A7               
  $3946: A9 00     LDA #$00              
  $3948: 46 A6     LSR $A6               
  $394A: 90 02     BCC L_394E            
  $394C: 65 A7     ADC $A7               
L_394E:
  $394E: 6A        ROR A                 
  $394F: 66 A6     ROR $A6               
  $3951: 90 02     BCC L_3955            
  $3953: 65 A7     ADC $A7               
L_3955:
  $3955: 6A        ROR A                 
  $3956: 66 A6     ROR $A6               
  $3958: 90 02     BCC L_395C            
  $395A: 65 A7     ADC $A7               
L_395C:
  $395C: 6A        ROR A                 
  $395D: 66 A6     ROR $A6               
  $395F: 90 02     BCC L_3963            
  $3961: 65 A7     ADC $A7               
L_3963:
  $3963: 6A        ROR A                 
  $3964: 66 A6     ROR $A6               
  $3966: 90 02     BCC L_396A            
  $3968: 65 A7     ADC $A7               
L_396A:
  $396A: 6A        ROR A                 
  $396B: 66 A6     ROR $A6               
  $396D: 90 02     BCC L_3971            
  $396F: 65 A7     ADC $A7               
L_3971:
  $3971: 6A        ROR A                 
  $3972: 66 A6     ROR $A6               
  $3974: 90 02     BCC L_3978            
  $3976: 65 A7     ADC $A7               
L_3978:
  $3978: 6A        ROR A                 
  $3979: 66 A6     ROR $A6               
  $397B: 90 02     BCC L_397F            
  $397D: 65 A7     ADC $A7               
L_397F:
  $397F: 6A        ROR A                 
  $3980: 85 A7     STA $A7               
  $3982: A5 A6     LDA $A6               
  $3984: 6A        ROR A                 
  $3985: 18        CLC                   
  $3986: 69 00     ADC #$00              
  $3988: 85 A6     STA $A6               
  $398A: 90 02     BCC L_398E            
  $398C: E6 A7     INC $A7               
L_398E:
  $398E: A5 AA     LDA $AA               
  $3990: 45 A8     EOR $A8               
  $3992: 10 0D     BPL L_39A1            
  $3994: A9 00     LDA #$00              
  $3996: 38        SEC                   
  $3997: E5 A6     SBC $A6               
  $3999: 85 A6     STA $A6               
  $399B: A9 00     LDA #$00              
  $399D: E5 A7     SBC $A7               
  $399F: 85 A7     STA $A7               
L_39A1:
  $39A1: 60        RTS                   
L_39A2:
  $39A2: A5 A9     LDA $A9               
  $39A4: 85 A6     STA $A6               
  $39A6: A5 AA     LDA $AA               
  $39A8: 85 A7     STA $A7               
  $39AA: 60        RTS                   
L_39AB:
  $39AB: A9 00     LDA #$00              
  $39AD: 38        SEC                   
  $39AE: E5 A9     SBC $A9               
  $39B0: 85 A6     STA $A6               
  $39B2: A9 00     LDA #$00              
  $39B4: E5 AA     SBC $AA               
  $39B6: 85 A7     STA $A7               
  $39B8: 60        RTS                   
L_39B9:
  $39B9: A9 00     LDA #$00              
  $39BB: 85 A6     STA $A6               
  $39BD: 85 A7     STA $A7               
  $39BF: 60        RTS                   
MATH_ROT_MUL_CHECK:
  $39C0: A5 1C     LDA $1C               
  $39C2: D0 4F     BNE L_3A13            
  $39C4: A5 1B     LDA $1B               
  $39C6: D0 4E     BNE L_3A16            
MATH_MUL8X8_HI:
  $39C8: 86 A7     STX $A7               
MATH_MUL8X8_CORE:
  $39CA: 8A        TXA                   
  $39CB: C5 A5     CMP $A5               
  $39CD: F0 3F     BEQ L_3A0E            
  $39CF: 88        DEY                   
  $39D0: 84 A6     STY $A6               
  $39D2: C0 FF     CPY #$FF              
  $39D4: F0 38     BEQ L_3A0E            
  $39D6: 46 A5     LSR $A5               
  $39D8: 90 02     BCC L_39DC            
  $39DA: 65 A6     ADC $A6               
L_39DC:
  $39DC: 6A        ROR A                 
  $39DD: 46 A5     LSR $A5               
  $39DF: 90 02     BCC L_39E3            
  $39E1: 65 A6     ADC $A6               
L_39E3:
  $39E3: 6A        ROR A                 
  $39E4: 46 A5     LSR $A5               
  $39E6: 90 02     BCC L_39EA            
  $39E8: 65 A6     ADC $A6               
L_39EA:
  $39EA: 6A        ROR A                 
  $39EB: 46 A5     LSR $A5               
  $39ED: 90 02     BCC L_39F1            
  $39EF: 65 A6     ADC $A6               
L_39F1:
  $39F1: 6A        ROR A                 
  $39F2: 46 A5     LSR $A5               
  $39F4: 90 02     BCC L_39F8            
  $39F6: 65 A6     ADC $A6               
L_39F8:
  $39F8: 6A        ROR A                 
  $39F9: 46 A5     LSR $A5               
  $39FB: 90 02     BCC L_39FF            
  $39FD: 65 A6     ADC $A6               
L_39FF:
  $39FF: 6A        ROR A                 
  $3A00: 46 A5     LSR $A5               
  $3A02: 90 02     BCC L_3A06            
  $3A04: 65 A6     ADC $A6               
L_3A06:
  $3A06: 6A        ROR A                 
  $3A07: 46 A5     LSR $A5               
  $3A09: 90 02     BCC L_3A0D            
  $3A0B: 65 A6     ADC $A6               
L_3A0D:
  $3A0D: 6A        ROR A                 
L_3A0E:
  $3A0E: 85 A6     STA $A6               
  $3A10: 4C 8E 39  JMP L_398E            
L_3A13:
  $3A13: A5 A5     LDA $A5               
  $3A15: 60        RTS                   
L_3A16:
  $3A16: 98        TYA                   
  $3A17: 60        RTS                   
MATH_DIV16_SIGNED:
  $3A18: A5 AA     LDA $AA               
  $3A1A: 85 A8     STA $A8               
  $3A1C: 10 0D     BPL MATH_DIV16_UNSIGNED
  $3A1E: 38        SEC                   
  $3A1F: A9 00     LDA #$00              
  $3A21: E5 A9     SBC $A9               
  $3A23: 85 A9     STA $A9               
  $3A25: A9 00     LDA #$00              
  $3A27: E5 AA     SBC $AA               
  $3A29: 85 AA     STA $AA               
MATH_DIV16_UNSIGNED:
  $3A2B: A2 08     LDX #$08              
  $3A2D: A5 4D     LDA $4D               
  $3A2F: F0 08     BEQ L_3A39            
L_3A31:
  $3A31: 4A        LSR A                 
  $3A32: 66 A5     ROR $A5               
  $3A34: CA        DEX                   
  $3A35: C9 00     CMP #$00              
  $3A37: D0 F8     BNE L_3A31            
L_3A39:
  $3A39: 8E A7 3A  STX D_3AA7            
  $3A3C: A6 A5     LDX $A5               
  $3A3E: A4 AA     LDY $AA               
  $3A40: F0 1B     BEQ L_3A5D            
  $3A42: 38        SEC                   
  $3A43: B9 00 09  LDA LOG2_TABLE,Y      
  $3A46: FD 00 09  SBC LOG2_TABLE,X      
  $3A49: A8        TAY                   
  $3A4A: 90 19     BCC L_3A65            
  $3A4C: B9 00 0B  LDA EXP2_TABLE_HI,Y   
  $3A4F: 85 A7     STA $A7               
  $3A51: B9 00 0A  LDA EXP2_TABLE_LO,Y   
  $3A54: 85 A6     STA $A6               
  $3A56: A9 00     LDA #$00              
  $3A58: 85 3E     STA $3E               
  $3A5A: 4C 74 3A  JMP L_3A74            
L_3A5D:
  $3A5D: 84 A7     STY $A7               
  $3A5F: 84 A6     STY $A6               
  $3A61: 84 3E     STY $3E               
  $3A63: F0 0E     BEQ L_3A73            
L_3A65:
  $3A65: A9 00     LDA #$00              
  $3A67: 85 A7     STA $A7               
  $3A69: B9 00 0B  LDA EXP2_TABLE_HI,Y   
  $3A6C: 85 A6     STA $A6               
  $3A6E: B9 00 0A  LDA EXP2_TABLE_LO,Y   
  $3A71: 85 3E     STA $3E               
L_3A73:
  $3A73: 38        SEC                   
L_3A74:
  $3A74: A4 A9     LDY $A9               
  $3A76: F0 2E     BEQ L_3AA6            
  $3A78: B9 00 09  LDA LOG2_TABLE,Y      
  $3A7B: FD 00 09  SBC LOG2_TABLE,X      
  $3A7E: A8        TAY                   
  $3A7F: 90 16     BCC L_3A97            
  $3A81: 18        CLC                   
  $3A82: B9 00 0A  LDA EXP2_TABLE_LO,Y   
  $3A85: 65 3E     ADC $3E               
  $3A87: 85 3E     STA $3E               
  $3A89: A5 A6     LDA $A6               
  $3A8B: 79 00 0B  ADC EXP2_TABLE_HI,Y   
  $3A8E: 85 A6     STA $A6               
  $3A90: 90 14     BCC L_3AA6            
  $3A92: E6 A7     INC $A7               
  $3A94: 4C A6 3A  JMP L_3AA6            
L_3A97:
  $3A97: B9 00 0B  LDA EXP2_TABLE_HI,Y   
  $3A9A: 65 3E     ADC $3E               
  $3A9C: 85 3E     STA $3E               
  $3A9E: 90 06     BCC L_3AA6            
  $3AA0: E6 A6     INC $A6               
  $3AA2: D0 02     BNE L_3AA6            
  $3AA4: E6 A7     INC $A7               
L_3AA6:
  $3AA6: A2 00     LDX #$00              
  $3AA8: F0 33     BEQ L_3ADD            
  $3AAA: CA        DEX                   
  $3AAB: CA        DEX                   
  $3AAC: 30 11     BMI L_3ABF            
  $3AAE: A5 A7     LDA $A7               
  $3AB0: DD E4 3A  CMP D_3AE4,X          
  $3AB3: B0 1D     BCS L_3AD2            
  $3AB5: A5 3E     LDA $3E               
L_3AB7:
  $3AB7: 0A        ASL A                 
  $3AB8: 26 A6     ROL $A6               
  $3ABA: 26 A7     ROL $A7               
  $3ABC: CA        DEX                   
  $3ABD: 10 F8     BPL L_3AB7            
L_3ABF:
  $3ABF: A5 A8     LDA $A8               
  $3AC1: 30 01     BMI L_3AC4            
  $3AC3: 60        RTS                   
L_3AC4:
  $3AC4: 38        SEC                   
  $3AC5: A9 00     LDA #$00              
  $3AC7: E5 A6     SBC $A6               
  $3AC9: 85 A6     STA $A6               
  $3ACB: A9 00     LDA #$00              
  $3ACD: E5 A7     SBC $A7               
  $3ACF: 85 A7     STA $A7               
  $3AD1: 60        RTS                   
L_3AD2:
  $3AD2: A9 7F     LDA #$7F              
  $3AD4: 85 A7     STA $A7               
  $3AD6: A9 00     LDA #$00              
  $3AD8: 85 A6     STA $A6               
  $3ADA: 4C BF 3A  JMP L_3ABF            
L_3ADD:
  $3ADD: 46 A7     LSR $A7               
  $3ADF: 66 A6     ROR $A6               
  $3AE1: 4C BF 3A  JMP L_3ABF            
D_3AE4:
  $3AE4:  .byte $40, $20, $10, $08, $04, $02, $01      ; |@ .....|
MATH_ATAN2_16:
  $3AEB: A9 00     LDA #$00              
  $3AED: 85 03     STA $03               
  $3AEF: A5 4D     LDA $4D               
  $3AF1: 10 11     BPL L_3B04            
  $3AF3: 38        SEC                   
  $3AF4: A9 00     LDA #$00              
  $3AF6: E5 A5     SBC $A5               
  $3AF8: 85 A5     STA $A5               
  $3AFA: A9 00     LDA #$00              
  $3AFC: E5 4D     SBC $4D               
  $3AFE: 85 4D     STA $4D               
  $3B00: A9 80     LDA #$80              
  $3B02: 85 03     STA $03               
L_3B04:
  $3B04: A5 AA     LDA $AA               
  $3B06: 10 13     BPL L_3B1B            
  $3B08: 38        SEC                   
  $3B09: A9 00     LDA #$00              
  $3B0B: E5 A9     SBC $A9               
  $3B0D: 85 A9     STA $A9               
  $3B0F: A9 00     LDA #$00              
  $3B11: E5 AA     SBC $AA               
  $3B13: 85 AA     STA $AA               
  $3B15: A9 40     LDA #$40               ; '@'
  $3B17: 45 03     EOR $03               
  $3B19: 85 03     STA $03               
L_3B1B:
  $3B1B: 38        SEC                   
  $3B1C: A5 A9     LDA $A9               
  $3B1E: E5 A5     SBC $A5               
  $3B20: A5 AA     LDA $AA               
  $3B22: E5 4D     SBC $4D               
  $3B24: 10 12     BPL L_3B38            
  $3B26: A5 A9     LDA $A9               
  $3B28: A4 A5     LDY $A5               
  $3B2A: 84 A9     STY $A9               
  $3B2C: 85 A5     STA $A5               
  $3B2E: A5 AA     LDA $AA               
  $3B30: A4 4D     LDY $4D               
  $3B32: 84 AA     STY $AA               
  $3B34: 85 4D     STA $4D               
  $3B36: E6 03     INC $03               
L_3B38:
  $3B38: A9 60     LDA #$60               ; '`'
  $3B3A: 8D A8 3A  STA $3AA8             
  $3B3D: 20 2B 3A  JSR MATH_DIV16_UNSIGNED
  $3B40: A9 F0     LDA #$F0              
  $3B42: 8D A8 3A  STA $3AA8             
  $3B45: E0 05     CPX #$05              
  $3B47: F0 1D     BEQ MATH_ATAN2_OCTANT 
  $3B49: 90 0F     BCC L_3B5A            
  $3B4B: A5 3E     LDA $3E               
L_3B4D:
  $3B4D: 0A        ASL A                 
  $3B4E: 26 A6     ROL $A6               
  $3B50: 26 A7     ROL $A7               
  $3B52: CA        DEX                   
  $3B53: E0 05     CPX #$05              
  $3B55: D0 F6     BNE L_3B4D            
  $3B57: 4C 66 3B  JMP MATH_ATAN2_OCTANT 
L_3B5A:
  $3B5A: A5 A7     LDA $A7               
L_3B5C:
  $3B5C: 4A        LSR A                 
  $3B5D: 66 A6     ROR $A6               
  $3B5F: E8        INX                   
  $3B60: E0 05     CPX #$05              
  $3B62: D0 F8     BNE L_3B5C            
  $3B64: 85 A7     STA $A7               
MATH_ATAN2_OCTANT:
  $3B66: A0 0D     LDY #$0D              
  $3B68: 18        CLC                   
  $3B69: A5 A6     LDA $A6               
L_3B6B:
  $3B6B: B0 06     BCS L_3B73            
  $3B6D: 0A        ASL A                 
  $3B6E: 26 A7     ROL $A7               
  $3B70: 88        DEY                   
  $3B71: D0 F8     BNE L_3B6B            
L_3B73:
  $3B73: 85 A6     STA $A6               
  $3B75: 8C 81 3B  STY D_3B81            
  $3B78: A5 A7     LDA $A7               
  $3B7A: 4A        LSR A                 
  $3B7B: 4A        LSR A                 
  $3B7C: 4A        LSR A                 
  $3B7D: 4A        LSR A                 
  $3B7E: 85 3E     STA $3E               
  $3B80: A9 00     LDA #$00              
  $3B82: 0A        ASL A                 
  $3B83: 0A        ASL A                 
  $3B84: 0A        ASL A                 
  $3B85: 0A        ASL A                 
  $3B86: 18        CLC                   
  $3B87: 65 3E     ADC $3E               
  $3B89: A8        TAY                   
  $3B8A: C0 7E     CPY #$7E               ; '~'
  $3B8C: 30 02     BMI L_3B90            
  $3B8E: A0 7F     LDY #$7F              
L_3B90:
  $3B90: B9 08 76  LDA ATAN_TABLE,Y      
  $3B93: 85 3E     STA $3E               
  $3B95: A0 00     LDY #$00              
  $3B97: A9 01     LDA #$01              
  $3B99: 24 03     BIT $03               
  $3B9B: F0 07     BEQ L_3BA4            
  $3B9D: 38        SEC                   
  $3B9E: A9 80     LDA #$80              
  $3BA0: E5 3E     SBC $3E               
  $3BA2: 85 3E     STA $3E               
L_3BA4:
  $3BA4: 24 03     BIT $03               
  $3BA6: 50 0A     BVC L_3BB2            
  $3BA8: 38        SEC                   
  $3BA9: A9 00     LDA #$00              
  $3BAB: E5 3E     SBC $3E               
  $3BAD: 85 3E     STA $3E               
  $3BAF: F0 01     BEQ L_3BB2            
  $3BB1: C8        INY                   
L_3BB2:
  $3BB2: 24 03     BIT $03               
  $3BB4: 10 0B     BPL L_3BC1            
  $3BB6: 38        SEC                   
  $3BB7: A9 00     LDA #$00              
  $3BB9: E5 3E     SBC $3E               
  $3BBB: 85 3E     STA $3E               
  $3BBD: 30 02     BMI L_3BC1            
  $3BBF: A0 01     LDY #$01              
L_3BC1:
  $3BC1: 98        TYA                   
  $3BC2: 4A        LSR A                 
  $3BC3: 66 3E     ROR $3E               
  $3BC5: 60        RTS                   
L_3BC6:
  $3BC6: AD FF 04  LDA $04FF             
  $3BC9: D0 03     BNE L_3BCE            
  $3BCB: A9 07     LDA #$07              
  $3BCD: 2C        .byte $2C              ; BIT-skip next instruction
L_3BCE:
  $3BCE: A9 01     LDA #$01              
  $3BD0: 25 DA     AND FRAME_COUNTER     
  $3BD2: F0 03     BEQ UPDATE_RADAR_AND_SAMS
L_3BD4:
  $3BD4: 4C 32 B8  JMP UPDATE_COCKPIT_INSTRUMENTS
UPDATE_RADAR_AND_SAMS:
  $3BD7: AD FF 04  LDA $04FF             
  $3BDA: D0 03     BNE L_3BDF            
  $3BDC: A9 1F     LDA #$1F              
  $3BDE: 2C        .byte $2C              ; BIT-skip next instruction
L_3BDF:
  $3BDF: A9 07     LDA #$07              
  $3BE1: 25 DA     AND FRAME_COUNTER     
  $3BE3: D0 06     BNE L_3BEB            
  $3BE5: AD 04 DD  LDA CIA2_TALO         
  $3BE8: 8D 69 3D  STA D_3D69            
L_3BEB:
  $3BEB: AD 59 81  LDA PLAYER_X_LO       
  $3BEE: 85 4E     STA $4E               
  $3BF0: AD 85 81  LDA PLAYER_X_HI       
  $3BF3: 4A        LSR A                 
  $3BF4: 66 4E     ROR $4E               
  $3BF6: 4A        LSR A                 
  $3BF7: 66 4E     ROR $4E               
  $3BF9: 8D 9C 3C  STA D_3C9C            
  $3BFC: A5 4E     LDA $4E               
  $3BFE: 8D 94 3C  STA D_3C94            
  $3C01: AD B1 81  LDA PLAYER_Y_LO       
  $3C04: 85 4E     STA $4E               
  $3C06: AD DD 81  LDA PLAYER_Y_HI       
  $3C09: 4A        LSR A                 
  $3C0A: 66 4E     ROR $4E               
  $3C0C: 4A        LSR A                 
  $3C0D: 66 4E     ROR $4E               
  $3C0F: 8D B9 3C  STA D_3CB9            
  $3C12: A5 4E     LDA $4E               
  $3C14: 8D B1 3C  STA D_3CB1            
  $3C17: A9 2C     LDA #$2C               ; ','
  $3C19: 8D F7 FB  STA $FBF7             
  $3C1C: AE 6B F0  LDX $F06B             
  $3C1F: CA        DEX                   
  $3C20: A9 FF     LDA #$FF              
L_3C22:
  $3C22: 9D D0 0E  STA $0ED0,X           
  $3C25: CA        DEX                   
  $3C26: 10 FA     BPL L_3C22            
  $3C28: AD 09 56  LDA $5609             
  $3C2B: 30 03     BMI L_3C30            
  $3C2D: CE 09 56  DEC $5609             
L_3C30:
  $3C30: AD 7D 5B  LDA $5B7D             
  $3C33: 29 F2     AND #$F2              
  $3C35: 8D 7D 5B  STA $5B7D             
  $3C38: A9 00     LDA #$00              
  $3C3A: 85 3D     STA $3D               
  $3C3C: 85 02     STA $02               
  $3C3E: 85 5C     STA $5C               
  $3C40: AD FF 03  LDA IN_FRIENDLY_AIRSPACE
  $3C43: F0 06     BEQ L_3C4B            
  $3C45: 4C C3 3E  JMP L_3EC3            
L_3C48:
  $3C48: 4C AD 3E  JMP L_3EAD            
L_3C4B:
  $3C4B: A6 3D     LDX $3D               
L_3C4D:
  $3C4D: BC 6C F0  LDY $F06C,X           
  $3C50: 84 0F     STY $0F               
  $3C52: B9 6E 82  LDA ENEMY_ACTIVE_FLAGS,Y
  $3C55: 10 F1     BPL L_3C48            
  $3C57: E0 03     CPX #$03              
  $3C59: 90 27     BCC L_3C82            
  $3C5B: BC E6 F0  LDY $F0E6,X           
  $3C5E: 30 22     BMI L_3C82            
  $3C60: AD 35 82  LDA PLAYER_Z_HI       
  $3C63: D9 24 F1  CMP $F124,Y           
  $3C66: B0 1A     BCS L_3C82            
  $3C68: AD 85 81  LDA PLAYER_X_HI       
  $3C6B: D9 04 F1  CMP $F104,Y           
  $3C6E: 90 D8     BCC L_3C48            
  $3C70: D9 0C F1  CMP $F10C,Y           
  $3C73: B0 D3     BCS L_3C48            
  $3C75: AD DD 81  LDA PLAYER_Y_HI       
  $3C78: D9 14 F1  CMP $F114,Y           
  $3C7B: 90 CB     BCC L_3C48            
  $3C7D: D9 1C F1  CMP $F11C,Y           
  $3C80: B0 C6     BCS L_3C48            
L_3C82:
  $3C82: A4 0F     LDY $0F               
  $3C84: B9 82 81  LDA $8182,Y           
  $3C87: 85 50     STA $50               
  $3C89: B9 56 81  LDA $8156,Y           
  $3C8C: 46 50     LSR $50               
  $3C8E: 6A        ROR A                 
  $3C8F: 46 50     LSR $50               
  $3C91: 6A        ROR A                 
  $3C92: 38        SEC                   
  $3C93: E9 00     SBC #$00              
  $3C95: 85 EE     STA $EE               
  $3C97: 85 A9     STA $A9               
  $3C99: A5 50     LDA $50               
  $3C9B: E9 00     SBC #$00              
  $3C9D: 85 EF     STA $EF               
  $3C9F: 85 AA     STA $AA               
  $3CA1: B9 DA 81  LDA $81DA,Y           
  $3CA4: 85 50     STA $50               
  $3CA6: B9 AE 81  LDA $81AE,Y           
  $3CA9: 46 50     LSR $50               
  $3CAB: 6A        ROR A                 
  $3CAC: 46 50     LSR $50               
  $3CAE: 6A        ROR A                 
  $3CAF: 38        SEC                   
  $3CB0: E9 00     SBC #$00              
  $3CB2: 85 F0     STA $F0               
  $3CB4: 85 A5     STA $A5               
  $3CB6: A5 50     LDA $50               
  $3CB8: E9 00     SBC #$00              
  $3CBA: 85 F1     STA $F1               
  $3CBC: 85 4D     STA $4D               
  $3CBE: AD 09 82  LDA PLAYER_Z_LO       
  $3CC1: 85 F2     STA $F2               
  $3CC3: AD 35 82  LDA PLAYER_Z_HI       
  $3CC6: 85 F3     STA $F3               
  $3CC8: 20 AA FB  JSR MATH_NORM_ABS16_VEC
  $3CCB: A6 3D     LDX $3D               
  $3CCD: A5 F5     LDA $F5               
  $3CCF: 9D D0 0E  STA $0ED0,X           
  $3CD2: E0 03     CPX #$03              
  $3CD4: 90 09     BCC L_3CDF            
  $3CD6: A4 0F     LDY $0F               
  $3CD8: B9 6E 82  LDA ENEMY_ACTIVE_FLAGS,Y
  $3CDB: 29 01     AND #$01              
  $3CDD: D0 0F     BNE L_3CEE            
L_3CDF:
  $3CDF: BD 8A F0  LDA $F08A,X           
  $3CE2: 85 04     STA $04               
  $3CE4: 29 07     AND #$07              
  $3CE6: A8        TAY                   
  $3CE7: B9 B3 F0  LDA $F0B3,Y           
  $3CEA: C5 F5     CMP $F5               
  $3CEC: B0 03     BCS L_3CF1            
L_3CEE:
  $3CEE: 4C AD 3E  JMP L_3EAD            
L_3CF1:
  $3CF1: EE 36 F1  INC $F136             
  $3CF4: D0 03     BNE L_3CF9            
  $3CF6: EE 37 F1  INC $F137             
L_3CF9:
  $3CF9: AD 7D 5B  LDA $5B7D             
  $3CFC: 09 08     ORA #$08              
  $3CFE: 8D 7D 5B  STA $5B7D             
  $3D01: A5 04     LDA $04               
  $3D03: 29 38     AND #$38               ; '8'
  $3D05: 4A        LSR A                 
  $3D06: 4A        LSR A                 
  $3D07: 4A        LSR A                 
  $3D08: 8D 23 3D  STA D_3D23            
  $3D0B: A9 00     LDA #$00              
  $3D0D: F0 0C     BEQ L_3D1B            
  $3D0F: E0 03     CPX #$03              
  $3D11: B0 03     BCS L_3D16            
  $3D13: A9 06     LDA #$06              
  $3D15: 2C        .byte $2C              ; BIT-skip next instruction
L_3D16:
  $3D16: A9 08     LDA #$08              
  $3D18: 9D CC E8  STA $E8CC,X           
L_3D1B:
  $3D1B: BD CC E8  LDA $E8CC,X           
  $3D1E: AA        TAX                   
  $3D1F: A9 00     LDA #$00              
  $3D21: 18        CLC                   
  $3D22: 69 00     ADC #$00              
  $3D24: A8        TAY                   
  $3D25: 18        CLC                   
  $3D26: BD 00 09  LDA LOG2_TABLE,X      
  $3D29: 79 00 09  ADC LOG2_TABLE,Y      
  $3D2C: A4 C6     LDY $C6               
  $3D2E: BE 9E 3F  LDX D_3F9E,Y          
  $3D31: 7D 00 09  ADC LOG2_TABLE,X      
  $3D34: A8        TAY                   
  $3D35: B0 07     BCS L_3D3E            
  $3D37: B9 00 0B  LDA EXP2_TABLE_HI,Y   
  $3D3A: A2 00     LDX #$00              
  $3D3C: F0 06     BEQ L_3D44            
L_3D3E:
  $3D3E: B9 00 0A  LDA EXP2_TABLE_LO,Y   
  $3D41: BE 00 0B  LDX EXP2_TABLE_HI,Y   
L_3D44:
  $3D44: 86 50     STX $50               
  $3D46: 46 50     LSR $50               
  $3D48: 6A        ROR A                 
  $3D49: 46 50     LSR $50               
  $3D4B: D0 22     BNE L_3D6F            
  $3D4D: 6A        ROR A                 
  $3D4E: 46 50     LSR $50               
  $3D50: 6A        ROR A                 
  $3D51: 46 50     LSR $50               
  $3D53: 6A        ROR A                 
  $3D54: A8        TAY                   
  $3D55: A6 F5     LDX $F5               
  $3D57: BD A8 3F  LDA D_3FA8,X          
  $3D5A: AA        TAX                   
  $3D5B: 18        CLC                   
  $3D5C: BD 00 09  LDA LOG2_TABLE,X      
  $3D5F: 79 00 09  ADC LOG2_TABLE,Y      
  $3D62: A8        TAY                   
  $3D63: B0 0A     BCS L_3D6F            
  $3D65: B9 00 0B  LDA EXP2_TABLE_HI,Y   
  $3D68: C9 00     CMP #$00              
  $3D6A: B0 03     BCS L_3D6F            
  $3D6C: 4C AD 3E  JMP L_3EAD            
L_3D6F:
  $3D6F: A6 3D     LDX $3D               
  $3D71: EE 38 F1  INC $F138             
  $3D74: D0 03     BNE L_3D79            
  $3D76: EE 39 F1  INC $F139             
L_3D79:
  $3D79: AD 7D 5B  LDA $5B7D             
  $3D7C: 09 04     ORA #$04              
  $3D7E: 8D 7D 5B  STA $5B7D             
  $3D81: BC EA E8  LDY $E8EA,X           
  $3D84: D0 0E     BNE L_3D94            
  $3D86: E6 AF     INC $AF               
  $3D88: E0 03     CPX #$03              
  $3D8A: B0 03     BCS L_3D8F            
  $3D8C: A9 06     LDA #$06              
  $3D8E: 2C        .byte $2C              ; BIT-skip next instruction
L_3D8F:
  $3D8F: A9 08     LDA #$08              
  $3D91: 9D CC E8  STA $E8CC,X           
L_3D94:
  $3D94: CC AD F0  CPY $F0AD             
  $3D97: B0 03     BCS L_3D9C            
  $3D99: FE EA E8  INC $E8EA,X           
L_3D9C:
  $3D9C: BD EA E8  LDA $E8EA,X           
  $3D9F: CD AE F0  CMP $F0AE             
  $3DA2: B0 03     BCS L_3DA7            
  $3DA4: 4C A1 3E  JMP L_3EA1            
L_3DA7:
  $3DA7: A9 01     LDA #$01              
  $3DA9: 85 5C     STA $5C               
  $3DAB: A5 9E     LDA $9E               
  $3DAD: D0 02     BNE L_3DB1            
  $3DAF: E6 9E     INC $9E               
L_3DB1:
  $3DB1: BD EA E8  LDA $E8EA,X           
  $3DB4: CD AF F0  CMP $F0AF             
  $3DB7: B0 03     BCS L_3DBC            
L_3DB9:
  $3DB9: 4C A1 3E  JMP L_3EA1            
L_3DBC:
  $3DBC: A4 0F     LDY $0F               
  $3DBE: B9 6E 82  LDA ENEMY_ACTIVE_FLAGS,Y
  $3DC1: 29 1C     AND #$1C              
  $3DC3: F0 F4     BEQ L_3DB9            
  $3DC5: A5 04     LDA $04               
  $3DC7: 29 07     AND #$07              
  $3DC9: A8        TAY                   
  $3DCA: B9 BB F0  LDA $F0BB,Y           
  $3DCD: 29 07     AND #$07              
  $3DCF: A8        TAY                   
  $3DD0: B9 C3 F0  LDA $F0C3,Y           
  $3DD3: C5 F5     CMP $F5               
  $3DD5: 90 56     BCC L_3E2D            
  $3DD7: B9 CB F0  LDA $F0CB,Y           
  $3DDA: CD 35 82  CMP PLAYER_Z_HI       
  $3DDD: 90 4E     BCC L_3E2D            
  $3DDF: AD 09 56  LDA $5609             
  $3DE2: 10 3E     BPL L_3E22            
  $3DE4: AD 0C F2  LDA $F20C             
  $3DE7: CD A9 F0  CMP $F0A9             
  $3DEA: B0 36     BCS L_3E22            
  $3DEC: E0 03     CPX #$03              
  $3DEE: B0 2A     BCS L_3E1A            
  $3DF0: BD BC 82  LDA $82BC,X           
  $3DF3: D0 38     BNE L_3E2D            
  $3DF5: 38        SEC                   
  $3DF6: AD 09 82  LDA PLAYER_Z_LO       
  $3DF9: FD 06 82  SBC $8206,X           
  $3DFC: 85 4E     STA $4E               
  $3DFE: AD 35 82  LDA PLAYER_Z_HI       
  $3E01: FD 32 82  SBC $8232,X           
  $3E04: F0 06     BEQ L_3E0C            
  $3E06: C9 FF     CMP #$FF              
  $3E08: F0 0A     BEQ L_3E14            
  $3E0A: D0 21     BNE L_3E2D            
L_3E0C:
  $3E0C: A5 4E     LDA $4E               
  $3E0E: C9 00     CMP #$00              
  $3E10: B0 1B     BCS L_3E2D            
  $3E12: 90 06     BCC L_3E1A            
L_3E14:
  $3E14: A5 4E     LDA $4E               
  $3E16: C9 00     CMP #$00              
  $3E18: 90 13     BCC L_3E2D            
L_3E1A:
  $3E1A: BD EA E8  LDA $E8EA,X           
  $3E1D: CD AD F0  CMP $F0AD             
  $3E20: B0 1B     BCS L_3E3D            
L_3E22:
  $3E22: AD 7D 5B  LDA $5B7D             
  $3E25: 09 01     ORA #$01              
  $3E27: 8D 7D 5B  STA $5B7D             
L_3E2A:
  $3E2A: 4C A1 3E  JMP L_3EA1            
L_3E2D:
  $3E2D: BD EA E8  LDA $E8EA,X           
  $3E30: CD AF F0  CMP $F0AF             
  $3E33: 90 F5     BCC L_3E2A            
  $3E35: AD AF F0  LDA $F0AF             
  $3E38: 9D EA E8  STA $E8EA,X           
  $3E3B: D0 ED     BNE L_3E2A            
L_3E3D:
  $3E3D: E0 03     CPX #$03              
  $3E3F: B0 11     BCS L_3E52            
  $3E41: AD AB F0  LDA $F0AB             
  $3E44: C5 F5     CMP $F5               
  $3E46: 90 05     BCC L_3E4D            
  $3E48: A2 08     LDX #$08              
  $3E4A: 4C 6F 3E  JMP L_3E6F            
L_3E4D:
  $3E4D: A2 09     LDX #$09              
  $3E4F: 4C 7F 3E  JMP L_3E7F            
L_3E52:
  $3E52: 20 EB 3A  JSR MATH_ATAN2_16     
  $3E55: A5 3E     LDA $3E               
  $3E57: 49 80     EOR #$80              
  $3E59: 8D FE 03  STA $03FE             
  $3E5C: A5 04     LDA $04               
  $3E5E: 29 07     AND #$07              
  $3E60: A8        TAY                   
  $3E61: B9 BB F0  LDA $F0BB,Y           
  $3E64: 4A        LSR A                 
  $3E65: 4A        LSR A                 
  $3E66: 4A        LSR A                 
  $3E67: AA        TAX                   
  $3E68: BD 57 F0  LDA $F057,X           
  $3E6B: 29 20     AND #$20               ; ' '
  $3E6D: F0 10     BEQ L_3E7F            
L_3E6F:
  $3E6F: A9 01     LDA #$01              
  $3E71: 8D 7E 5B  STA $5B7E             
  $3E74: 0D 7D 5B  ORA $5B7D             
  $3E77: 8D 7D 5B  STA $5B7D             
  $3E7A: EE 34 F2  INC $F234             
  $3E7D: D0 0B     BNE L_3E8A            
L_3E7F:
  $3E7F: A9 03     LDA #$03              
  $3E81: 0D 7D 5B  ORA $5B7D             
  $3E84: 8D 7D 5B  STA $5B7D             
  $3E87: EE 33 F2  INC $F233             
L_3E8A:
  $3E8A: 86 A6     STX $A6               
  $3E8C: A5 0F     LDA $0F               
  $3E8E: 85 A5     STA $A5               
  $3E90: EE 0C F2  INC $F20C             
  $3E93: 20 51 F2  JSR MR_RECORD_HIT     
  $3E96: 20 CF 7B  JSR SFX_PLAY_SAM_ALERT
  $3E99: A6 3D     LDX $3D               
  $3E9B: AD AC F0  LDA $F0AC             
  $3E9E: 8D 09 56  STA $5609             
L_3EA1:
  $3EA1: E6 3D     INC $3D               
  $3EA3: A6 3D     LDX $3D               
  $3EA5: EC 6B F0  CPX $F06B             
  $3EA8: B0 19     BCS L_3EC3            
  $3EAA: 4C 4D 3C  JMP L_3C4D            
L_3EAD:
  $3EAD: A6 3D     LDX $3D               
  $3EAF: BD EA E8  LDA $E8EA,X           
  $3EB2: F0 ED     BEQ L_3EA1            
  $3EB4: C6 AF     DEC $AF               
  $3EB6: A9 00     LDA #$00              
  $3EB8: 9D EA E8  STA $E8EA,X           
  $3EBB: A9 00     LDA #$00              
  $3EBD: 9D CC E8  STA $E8CC,X           
  $3EC0: 4C A1 3E  JMP L_3EA1            
L_3EC3:
  $3EC3: A5 AF     LDA $AF               
  $3EC5: D0 1A     BNE L_3EE1            
  $3EC7: AD 1B C5  LDA $C51B             
  $3ECA: CD B1 F0  CMP $F0B1             
  $3ECD: B0 05     BCS L_3ED4            
  $3ECF: EE 1B C5  INC $C51B             
  $3ED2: D0 12     BNE L_3EE6            
L_3ED4:
  $3ED4: A5 9E     LDA $9E               
  $3ED6: F0 17     BEQ CHECK_AIRSPACE_AND_SPAWN_AI
  $3ED8: A5 7D     LDA $7D               
  $3EDA: 10 13     BPL CHECK_AIRSPACE_AND_SPAWN_AI
  $3EDC: E6 9E     INC $9E               
  $3EDE: 4C 9C 3F  JMP L_3F9C            
L_3EE1:
  $3EE1: A9 00     LDA #$00              
  $3EE3: 8D 1B C5  STA $C51B             
L_3EE6:
  $3EE6: A5 9E     LDA $9E               
  $3EE8: C9 01     CMP #$01              
  $3EEA: D0 03     BNE CHECK_AIRSPACE_AND_SPAWN_AI
  $3EEC: 4C 5A 3F  JMP L_3F5A            
CHECK_AIRSPACE_AND_SPAWN_AI:
  $3EEF: A9 00     LDA #$00              
  $3EF1: 8D 0C 3D  STA D_3D0C            
  $3EF4: A9 00     LDA #$00              
  $3EF6: 8D FF 03  STA IN_FRIENDLY_AIRSPACE
  $3EF9: AC D5 F0  LDY $F0D5             
L_3EFC:
  $3EFC: AD 85 81  LDA PLAYER_X_HI       
  $3EFF: D9 D6 F0  CMP $F0D6,Y           
  $3F02: 90 1A     BCC L_3F1E            
  $3F04: D9 DA F0  CMP $F0DA,Y           
  $3F07: B0 15     BCS L_3F1E            
  $3F09: AD DD 81  LDA PLAYER_Y_HI       
  $3F0C: D9 DE F0  CMP $F0DE,Y           
  $3F0F: 90 0D     BCC L_3F1E            
  $3F11: D9 E2 F0  CMP $F0E2,Y           
  $3F14: B0 08     BCS L_3F1E            
  $3F16: A9 01     LDA #$01              
  $3F18: 8D FF 03  STA IN_FRIENDLY_AIRSPACE
  $3F1B: 4C D4 3B  JMP L_3BD4            
L_3F1E:
  $3F1E: 88        DEY                   
  $3F1F: 10 DB     BPL L_3EFC            
  $3F21: AD 08 56  LDA $5608             
  $3F24: F0 06     BEQ L_3F2C            
  $3F26: CE 08 56  DEC $5608             
  $3F29: 4C 57 3F  JMP L_3F57            
L_3F2C:
  $3F2C: A5 C5     LDA $C5               
  $3F2E: F0 27     BEQ L_3F57            
  $3F30: C6 C5     DEC $C5               
  $3F32: AD B0 F0  LDA $F0B0             
  $3F35: 4A        LSR A                 
  $3F36: 8D 08 56  STA $5608             
  $3F39: 20 B2 C7  JSR FIND_NEAREST_AIRBASE
  $3F3C: A4 0A     LDY $0A               
  $3F3E: C0 FF     CPY #$FF              
  $3F40: F0 15     BEQ L_3F57            
  $3F42: BE 6C F0  LDX $F06C,Y           
  $3F45: A0 02     LDY #$02              
L_3F47:
  $3F47: B9 6E 82  LDA ENEMY_ACTIVE_FLAGS,Y
  $3F4A: 30 08     BMI L_3F54            
  $3F4C: 20 6F C7  JSR SPAWN_ENEMY_AIRCRAFT
  $3F4F: E6 67     INC $67               
  $3F51: 4C D4 3B  JMP L_3BD4            
L_3F54:
  $3F54: 88        DEY                   
  $3F55: 10 F0     BPL L_3F47            
L_3F57:
  $3F57: 4C D4 3B  JMP L_3BD4            
L_3F5A:
  $3F5A: A9 00     LDA #$00              
  $3F5C: 4C 5F 3F  JMP L_3F5F            
L_3F5F:
  $3F5F: A9 00     LDA #$00              
  $3F61: 85 9E     STA $9E               
  $3F63: 4C EF 3E  JMP CHECK_AIRSPACE_AND_SPAWN_AI
  $3F66:  .byte $A6, $08, $E0, $03, $B0, $0A, $C6, $0D ; |........|
  $3F6E:  .byte $BD, $6E, $82, $09, $01, $9D, $6E, $82 ; |.n....n.|
  $3F76:  .byte $A5, $0D, $F0, $1B, $A9, $01, $85, $5C ; |.......\|
  $3F7E:  .byte $A4, $08, $BE, $6C, $F0, $A0, $02, $C4 ; |...l....|
  $3F86:  .byte $08, $F0, $03, $20, $6F, $C7, $88, $C6 ; |... o...|
  $3F8E:  .byte $0D, $D0, $F4, $A9, $00, $85, $67, $A9 ; |......g.|
  $3F96:  .byte $FF, $85, $9E, $4C, $EF, $3E           ; |...L.>|
L_3F9C:
  $3F9C: 4C EF 3E  JMP CHECK_AIRSPACE_AND_SPAWN_AI
  $3F9F:  .byte $01, $02, $03, $05, $07, $09, $0B, $0D ; |........|
  $3FA7:  .byte $0F                                    ; |.|
D_3FA8:
  $3FA8:  .byte $11, $1B, $11, $0D, $0A, $08, $06, $04 ; |........|
  $3FB0:  .byte $03, $02, $01, $01, $01, $01, $01      ; |.......|
