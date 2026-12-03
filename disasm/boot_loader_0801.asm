; File:   build/unpacked/boot_loader_0801.prg (PRG header=$0801, base=$0801-$2000)
; Mode:   flow-based recursive descent (group: boot_loader_0801.prg)
; Stats:  27 instructions, 65 B code (1.1%), 6078 B data/unreached

L_0801:
  $0801: 0E 08 C6  ASL $C608             
  $0804:  .byte $07, $9E, $20, $28, $32, $30, $36, $34 ; |.. (2064|
  $080C:  .byte $29, $00, $00, $00                     ; |)...|
L_0810:
  $0810: A9 00     LDA #$00              
  $0812: 8D 20 D0  STA VIC_BORDER        
  $0815: 8D 21 D0  STA VIC_BG0           
  $0818: A9 0B     LDA #$0B              
  $081A: 8D 11 D0  STA VIC_CTRL1         
  $081D: 20 84 FF  JSR KERNAL_IOINIT     
  $0820: AD 30 03  LDA LOAD_VEC_LO       
  $0823: 85 52     STA $52               
  $0825: AD 31 03  LDA LOAD_VEC_HI       
  $0828: 85 53     STA $53               
  $082A: A9 00     LDA #$00              
  $082C: A6 BA     LDX $BA               
  $082E: A8        TAY                   
  $082F: 20 BA FF  JSR KERNAL_SETLFS     
  $0832: A9 01     LDA #$01              
  $0834: A2 46     LDX #$46               ; 'F'
  $0836: 86 46     STX $46               
  $0838: A0 00     LDY #$00              
  $083A: 20 BD FF  JSR KERNAL_SETNAM     
  $083D: A9 00     LDA #$00              
  $083F: 85 9D     STA $9D               
  $0841: A2 00     LDX #$00              
  $0843: A0 04     LDY #$04              
  $0845: 20 D5 FF  JSR KERNAL_LOAD       
  $0848: 20 03 04  JSR $0403             
  $084B: 4C 00 C0  JMP $C000             
