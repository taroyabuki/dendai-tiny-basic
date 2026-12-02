CPU 6800
*=$0100

MON_0004 equ $0004
MON_0013 equ $0013
MON_0014 equ $0014
MON_0015 equ $0015
MON_00B8 equ $00B8
MON_8004 equ $8004
MON_E1AC equ $E1AC
MON_E1D1 equ $E1D1

ENTRY jsr L01B3
 jmp L01CB
L0106 bsr L0170
 cmpa #$02
 bne L0106
 bra L012C
L010E ldaa $12
 bne L0106
 ldaa $13
 beq L0127
 ldaa #$0A
 clrb
 ldx #$0008
 jsr L0493
 jsr L0401
 jsr L07EA
 bra L012F
L0127 ldaa #$23
 jsr L043F
L012C ldx #$0030
L012F eora $06
 staa $06
 bsr L0170
 cmpa #$0D
 bne L0148
 clr $00,x
 stx $10
 ldaa $12
 bne L0144
L0141 jsr L083C
L0144 ldx #$0030
 rts
L0148 cmpa #$18
 bne L0150
 bsr L0141
 bra L012F
L0150 cmpa #$0F
 bne L0161
 ldaa #$5F
 jsr L043F
 cpx #$0030
 beq L012F
 dex
 bra L012F
L0161 cpx #$0076
 beq L016B
 staa $00,x
 inx
 bra L012F
L016B ldab #$64
 jmp L0859
L0170 jsr L0940
 anda #$7F
 beq L0170
 cmpa #$7F
 beq L0170
 cmpa #$03
 bne L018A
 bra L01CB
L0181 psha
 ldaa MON_8004
 bmi L0189
 bsr L0170
L0189 pula
L018A rts
L018B ldx $B6
 tpa
 staa $00,x
 inx
 staa $00,x
 stx $B8
 rts
L0196 bsr L018B
 staa $12
 bra L01DC
L019C tpa
 staa $13
 jsr L069E
 suba #$0A
 sbcb #$00
L01A6 staa $09
 stab $08
 rts
L01AB jsr L032C
 jsr L067B
 bra L01D0
L01B3 ldx #$0980
 stx $B6
 ldaa #$AA
L01BA inx
 ldab $01,x
 staa $01,x
 ldaa $01,x
 stab $01,x
 cmpa #$AA
 beq L01BA
 stx $BA
L01C9 bsr L018B
L01CB lds #$A047
 bsr L024F
L01D0 jsr L083C
 ldx #READY_MSG
 jsr L0853
 tpa
 staa $0E
L01DC lds #$A047
 jsr L010E
 jsr L04FD
 bcc L0264
 bsr L01A6
 bsr L01ED
 bra L01DC
L01ED stx $0A
 sts $0C
 bsr L022A
 stx $04
 bcs L0209
 bsr L026B
 inx
 txs
 ldx $04
L01FD aslb
 pulb
 stab $00,x
 inx
 bpl L01FD
 bcc L01FD
 dex
 stx $B8
L0209 ldx $0A
 ldaa $00,x
 beq L024C
 ldaa $11
 suba $0B
 adda #$03
 ldx $B8
 adda $B9
 staa $B9
 bcc L0220
 inc MON_00B8
L0220 bsr L029F
 bcc L0233
 stx $B8
L0226 ldab #$6E
 bra L0289
L022A ldaa $12
 beq L027A
 ldx $B8
 dex
 sec
 rts
L0233 lds $B8
 inx
L0236 dex
 ldaa $00,x
 psha
 cpx $04
 bne L0236
 lds $08
 sts $00,x
 inx
 lds $0A
 des
L0246 inx
 pula
 staa $00,x
 bne L0246
L024C lds $0C
 rts
L024F ldx #$0000
 stx $12
 ldx #ENTRY
 stx $BE
 ldx #$A080
 stx $BC
 ldx #$0080
 stx $80
 rts
L0264 stx $0A
 ldx #L087C
 bra L02C2
L026B inx
L026C inx
L026D tst $00,x
 bne L026C
 rts
L0272 ldx $0E
 bmi L027A
 bsr L027C
 bcc L0293
L027A ldx $B6
L027C ldaa $09
 ldab $08
 bmi L0287
 bne L028F
 tsta
 bne L028F
L0287 ldab #$78
L0289 jmp L0859
L028C bsr L026B
 inx
L028F bsr L02FC
 bhi L028C
L0293 rts
L0294 jsr L069E
 tstb
 bne L02BA
 tsta
 beq L026D
 bra L02BA
L029F ldaa $BB
 ldab $BA
 suba $B9
 sbcb $B8
 rts
L02A8 jmp L01D0
L02AB bsr L024F
 ldx $B6
L02AF stx $0E
 ldaa $00,x
 asla
 ldaa $0E
 bls L02A8
 inx
 inx
L02BA jsr L0181
 stx $0A
 ldx #L089C
L02C2 lds #$A047
 jsr L0577
L02C8 jsr L0456
 bne L02C8
 inx
 bcc L02AF
 bra L02BA
L02D2 clrb
 stab $04
 bsr L02ED
 bcc L029F
L02D9 rola
 asla
 asla
 asla
 asla
L02DE rol MON_0004
 rolb
 asla
 bne L02DE
 inx
 bsr L02ED
 bcs L02D9
 ldaa $04
 rts
L02ED jsr L0525
 bcs L02FB
 suba #$07
 cmpa #$3A
 clc
 blt L02FB
 cmpa #$40
L02FB rts
L02FC cmpb $00,x
 bne L0302
 cmpa $01,x
L0302 rts
L0303 stx $0A
 ldx #L090C
L0308 sts $0C
L030A lds $0A
 des
 inx
L030E inx
L030F pula
 cmpa #$20
 beq L030F
 suba $00,x
 asla
 bne L0322
 bcc L030E
 inx
 ins
 sts $0A
L031F lds $0C
 rts
L0322 ldaa $00,x
 inx
 bpl L0322
 coma
 bne L030A
 bra L031F
L032C bsr L0350
 beq L0353
L0330 bsr L0372
 beq L033C
 stx $0A
 ldx #L0916
 jsr L0577
L033C bsr L0350
 beq L0353
 cmpa #$3B
 beq L034A
 cmpa #$2C
 bne L0391
 bsr L0359
L034A inx
 bsr L0350
 bne L0330
 rts
L0350 jmp L0456
L0353 jmp L083C
L0356 jsr L07EA
L0359 ldaa $14
 bita #$07
 bne L0356
 rts
L0360 bsr L038B
L0362 jmp L043F
L0365 bsr L038B
 tab
 bra L036D
L036A jsr L07EA
L036D cmpb $14
 bhi L036A
 rts
L0372 bsr L0350
 cmpa #$22
 beq L037C
 cmpa #$27
 bne L038A
L037C tab
 inx
 bra L0382
L0380 bsr L0362
L0382 ldaa $00,x
 beq L0391
 inx
 cba
 bne L0380
L038A rts
L038B jsr L05B8
 jmp L06A0
L0391 ldab #$82
 bra L0397
L0395 ldab #$8C
L0397 jmp L0859
L039A ldaa $00,x
 oraa $01,x
 beq L0395
 bsr L03E2
 bsr L03D0
 rola
 nega
 tab
 bsr L03D5
 rola
 eora #$01
 rora
 bsr L03CB
 jsr L02FC
 bne L03BC
 clra
 tab
 inc $03,x
 bne L03BC
 inc $02,x
L03BC inx
 inx
 rts
L03BF bsr L03E2
L03C1 bsr L03D0
 rola
 rolb
 suba $01,x
 sbcb $00,x
 bsr L03D5
L03CB dec MON_0015
 bne L03C1
L03D0 rol $03,x
 rol $02,x
 rts
L03D5 pshb
 eorb $00,x
 pulb
 sec
 bpl L03E1
 adda $01,x
 adcb $00,x
 clc
L03E1 rts
L03E2 ldaa #$10
 staa $15
 clra
 tab
 rts
L03E9 bsr L03E2
L03EB asla
 rolb
 rol $01,x
 rol $00,x
 bcc L03F7
 adda $03,x
 adcb $02,x
L03F7 dec MON_0015
 bne L03EB
 inx
 inx
 jmp L0497
L0401 ldx $00,x
 stx $02
 ldx #$0002
 bsr L0448
 bcc L0410
 ldaa #$2D
 bsr L043F
L0410 dex
 dex
 ldab #$0A
 stab $01,x
 clr $00,x
 asrb
L0419 pshb
 bsr L03BF
 pulb
 psha
 decb
 bne L0419
 ldx #$0030
 ldab #$04
L0426 ldaa $15
 pula
 bne L042F
 staa $15
 beq L0431
L042F bsr L0435
L0431 decb
 bne L0426
 pula
L0435 adda #$30
 tst MON_0013
 beq L043F
 staa $00,x
 inx
L043F inc MON_0014
 jsr L0181
 jmp MON_E1D1
L0448 tst $00,x
 bpl L0454
L044C neg $01,x
 bne L0452
 dec $00,x
L0452 com $00,x
L0454 rts
L0455 inx
L0456 ldaa $00,x
 cmpa #$20
 beq L0455
 tsta
 beq L0462
 cmpa #$3A
 sec
L0462 rts
L0463 bsr L0456
 cmpa #$2D
 bne L046D
 bsr L048A
 bra L0474
L046D cmpa #$2B
 beq L0472
 dex
L0472 bsr L04D0
L0474 ldx $0A
 bsr L0456
 cmpa #$2B
 bne L0482
 bsr L04D0
L047E bsr L048E
 bra L0474
L0482 cmpa #$2D
 bne L049B
 bsr L048A
 bra L047E
L048A bsr L04D0
 bra L044C
L048E jsr L06A0
 inx
 inx
L0493 adda $01,x
 adcb $00,x
L0497 staa $01,x
 stab $00,x
L049B rts
L049C jsr L05B8
 bsr L04D2
 bsr L0448
 ldx $0A
 rts
L04A6 bsr L0456
 cmpa #$3D
 bne L04C1
 ins
 ins
 incb
 bra L04BE
L04B1 clrb
 bsr L04A6
 bsr L04C8
 bne L04C2
 bsr L04A6
L04BA cmpa #$3E
 bne L04C1
L04BE incb
L04BF inx
 clra
L04C1 rts
L04C2 bsr L04BA
 bne L04C1
 bsr L04A6
L04C8 cmpa #$3C
 bne L04C1
 addb #$04
 bra L04BF
L04D0 bsr L0530
L04D2 stx $0A
 ldx $80
 rts
L04D7 bsr L0463
 bsr L04B1
 tstb
 beq L04C1
 pshb
 bsr L0463
 jsr L06A0
 ldx $80
 suba $01,x
 sbcb $00,x
 pulb
 blt L04F4
 bgt L04F2
 tsta
 beq L04F3
L04F2 asrb
L04F3 asrb
L04F4 andb #$01
 stab $01,x
 clr $00,x
 ldx $04
 rts
L04FD bsr L0525
 bcc L0524
 clrb
 stab $05
L0504 stab $04
 anda #$0F
 staa $15
 ldaa $05
 asla
 rolb
 asla
 rolb
 adda $05
 adcb $04
 asla
 rolb
 adda $15
 staa $05
 adcb #$00
 inx
 bsr L0525
 bcs L0504
 ldaa $05
 sec
L0524 rts
L0525 jsr L05AA
 cmpa #$30
 clc
 blt L052F
 cmpa #$3A
L052F rts
L0530 bsr L0565
L0532 bsr L05AA
 cmpa #$2A
 bne L0543
 bsr L054E
 jsr L03E9
L053D stx $80
 ldx $0A
 bra L0532
L0543 cmpa #$2F
 bne L052F
 bsr L054E
 jsr L039A
 bra L053D
L054E bsr L0565
 jmp L04D2
L0553 inx
 jsr L02D2
 bra L058B
L0559 bsr L0565
 jsr L06A0
 bsr L05C3
 ldaa $00,x
 clrb
 bra L0589
L0565 inx
 bsr L04FD
 bcs L058B
 cmpa #$23
 beq L0559
 cmpa #$24
 beq L0553
 stx $0A
 ldx #L08F1
L0577 jsr L0308
 ldaa $01,x
 psha
 ldaa $00,x
 psha
 ldx $0A
 rts
L0583 bsr L05C3
 ldaa $01,x
 ldab $00,x
L0589 ldx $0A
L058B stx $04
 ldx $80
 dex
 dex
 cpx $10
 ble L059D
L0595 jsr L0497
 stx $80
 ldx $04
 rts
L059D ldab #$96
L059F jmp L0859
L05A2 ldab #$A0
 bra L059F
L05A6 ldab #$AA
 bra L059F
L05AA jmp L0456
L05AD bsr L0617
 bcc L0583
 ldaa $00,x
 cmpa #$28
 bne L05A2
 inx
L05B8 jsr L04D7
L05BB ldaa $00,x
 cmpa #$29
 bne L05A2
 inx
 rts
L05C3 stx $0A
 staa $05
 stab $04
 ldx $04
 rts
L05CC jsr L04D7
 ldaa $00,x
 cmpa #$2C
 bne L05A6
 inx
L05D6 bsr L05B8
 stx $04
 ldx $80
 jsr L039A
 bra L0595
L05E1 ldaa $07
 ldab $06
 addb $07
 adca #$95
 adcb #$AB
 stab $07
 staa $06
 bsr L058B
 bra L05D6
L05F3 bsr L05F7
 bra L0589
L05F7 bsr L0611
 psha
 pshb
 bsr L060A
 psha
 pshb
 bsr L060A
 psha
 pshb
 tpa
 psha
 bsr L05BB
 stx $0A
 rti
L060A ldaa $00,x
 cmpa #$2C
 bne L0614
 inx
L0611 jmp L069E
L0614 clra
 clrb
 rts
L0617 bsr L05AA
 cmpa #$40
 beq L0629
 cmpa #$41
 bcs L0647
 cmpa #$5A
 bhi L0647
 asla
 clrb
 inx
 rts
L0629 jsr L0565
 jsr L06A0
 bitb #$C0
 bne L0644
 sec
 rola
 rolb
 adda $B9
 adcb $B8
 cmpb $BA
 bne L0640
 cmpa $BB
L0640 bcc L0644
 clc
 rts
L0644 jmp L0226
L0647 sec
 rts
L0649 jsr L04A6
L064C ldab #$B4
L064E jmp L0859
L0651 jsr L0617
 bcs L064C
L0656 staa $03
 stab $02
 bsr L0649
 bsr L069E
 stx $0A
 ldx $02
 rts
L0663 ldab #$BE
 bra L064E
L0667 clrb
 pshb
 jsr L04FD
 bcs L06BD
 jmp L02BA
L0671 jsr L0565
 bsr L06A0
 bsr L0656
 tab
 bra L06DE
L067B sts $0C
 txs
 ldx $BC
 cpx #$A04A
 beq L0663
 dex
 dex
 sts $00,x
L0689 stx $BC
 tsx
 lds $0C
 rts
L068F ldx $BC
 cpx #$A080
 beq L0663
 sts $0C
 lds $00,x
 inx
 inx
 bra L0689
L069E bsr L06B6
L06A0 stx $04
 ldx $80
 cpx #$0080
 beq L064C
 ldaa $01,x
 ldab $00,x
 inx
 inx
 stx $80
 ldx $04
 rts
L06B4 ldx $0A
L06B6 jmp L04D7
L06B9 clra
L06BA psha
 bsr L069E
L06BD jsr L01A6
 pula
 tsta
 beq L06C6
 bsr L067B
L06C6 jsr L0272
 bcc L06CF
 ldab #$C8
 bra L0729
L06CF jmp L02AF
L06D2 jsr L0456
 cmpa #$23
 beq L0671
L06D9 jsr L0651
 staa $01,x
L06DE stab $00,x
 ldx $0A
 rts
L06E3 bsr L06D9
 ldaa $03
 ldab $02
 jsr L058B
 jsr L0303
 cpx #L0910
 bne L0727
 bsr L06B4
 jsr L0303
 cpx #L0916
 beq L0706
 ldaa #$01
 clrb
 jsr L0589
 bra L070A
L0706 bsr L06B4
 stx $0A
L070A ldaa $0B
 ldab $0A
 jsr L058B
 ldaa $03
 ldab $02
 ldx $BE
 cpx #ENTRY
 beq L072E
 bsr L0732
 bcc L072C
 ldx $BE
 cpx #$00C0
 bne L072E
L0727 ldab #$D2
L0729 jmp L0859
L072C bsr L0786
L072E bsr L0740
 bra L0781
L0732 jsr L02FC
 beq L073F
 bsr L0786
L0739 cpx #ENTRY
 bne L0732
 sec
L073F rts
L0740 bsr L0742
L0742 bsr L0744
L0744 jsr L06A0
 dex
 dex
 jmp L0497
L074C ldab #$DC
 bra L0729
L0750 jsr L0617
 stx $0A
 ldx $BE
 bcc L075D
 ldaa $01,x
 ldab $00,x
L075D bsr L0739
 bcs L074C
 stx $BE
 ldaa $05,x
 ldab $04,x
 ldx $00,x
 jsr L0493
 ldx $BE
 cmpb $02,x
 sec
 blt L077A
 clc
 bgt L077A
 cmpa $03,x
 beq L078D
L077A rora
 eora $04,x
 bmi L078D
 bsr L0786
L0781 stx $BE
 ldx $0A
 rts
L0786 bsr L0788
L0788 inx
 inx
 inx
 inx
 rts
L078D ldx $06,x
 rts
L0790 stx $02
 ldaa $02
 beq L07D7
 ldx $10
 stx $00
 ldx $02
 jsr L0372
 bne L07A3
 bsr L07DA
L07A3 jsr L0617
 bcs L07D7
 psha
 pshb
 stx $02
 ldx $00
 bsr L07E7
 bne L07BB
 ldaa #$3F
 bsr L07EC
 bsr L07EA
 jsr L012C
L07BB jsr L069E
 bsr L07DA
 stx $00
 tsx
 ldx $00,x
 ins
 ins
 jsr L0497
 ldx $02
 bsr L07E7
 beq L07DF
 cmpa #$2C
 bne L07D7
 inx
 bra L07A3
L07D7 jmp L016B
L07DA bsr L07E0
 bne L07DF
 inx
L07DF rts
L07E0 psha
 bsr L07E7
 cmpa #$2C
 pula
 rts
L07E7 jmp L0456
L07EA ldaa #$20
L07EC jmp L043F
L07EF clrb
 ldaa #$01
 jsr L01A6
 ldab #$7F
 ldaa #$FF
 psha
 bsr L07E7
 pula
 beq L080D
 jsr L069E
 jsr L01A6
 bsr L07E0
 bne L080D
 inx
 jsr L069E
L080D staa $0D
 stab $0C
 ldx $0C
 bgt L081A
 ldx #$7FFF
 stx $0C
L081A jsr L027A
 bra L0821
L081F bsr L0831
L0821 ldaa $0D
 ldab $0C
 jsr L02FC
 bcc L081F
 ldaa #$03
 bsr L07EC
L082E jmp L01CB
L0831 ldaa #$02
 bsr L07EC
 bsr L0849
 inx
 ldaa #$20
 bsr L0850
L083C stx $04
 ldx #L0933
 bsr L0853
 clr MON_0014
L0846 ldx $04
 rts
L0849 stx $04
L084B jsr L0401
 bra L0846
L0850 bsr L07EC
 inx
L0853 ldaa $00,x
 bne L0850
 inx
 rts
L0859 lds #$A047
 bsr L083C
 ldx #ERROR_MSG
 bsr L0853
 tba
 clrb
 bsr L0874
 ldx $0E
 bmi L082E
 bsr L083C
 bsr L0831
 bra L082E
L0871 jsr L069E
L0874 psha
 pshb
 stx $04
 tsx
 bsr L084B
 pulb
L087C pula
 rts
KEYWORD_TABLE db $4C

 db $49,$53,$D4,$07,$EF,$4C,$4F,$41
 db $C4,$01,$96,$52,$55,$CE,$02,$AB
 db $45,$D8,$E0,$D0,$41,$55,$54,$CF
 db $01,$9C,$4E,$45,$D7
L089C db $01
 db $C9,$4C,$45,$D4,$06,$D2,$49,$C6
 db $02,$94,$47,$4F,$54,$CF,$06,$B9
 db $47,$4F,$53,$55,$C2,$06,$BA,$52
 db $45,$D4,$06,$8F,$4E,$45,$58,$D4
 db $07,$50,$46,$4F,$D2,$06,$E3,$54
 db $48,$45,$CE,$06,$67,$52,$45,$CD
 db $02,$6D,$50,$52,$49,$4E,$D4,$03
 db $2C,$49,$4E,$50,$55,$D4,$07,$90
 db $50,$D2,$03,$2C,$49,$CE,$07,$90
 db $53,$54,$4F,$D0,$01,$AB,$45,$4E
 db $C4,$01,$CB,$FF
L08F1 db $06
 db $D2,$52,$4E,$44,$A8,$05,$E1,$41
 db $42,$53,$A8,$04,$9C,$4D,$4F,$44
 db $A8,$05,$CC,$55,$53,$52,$A8,$05
 db $F3,$FF
L090C db $05
 db $AD,$54,$CF
L0910 db $12
 db $34,$53,$54,$45,$D0
L0916 db $AB
 db $CD,$43,$48,$52,$A8,$03,$60,$54
 db $41,$42,$A8,$03,$65,$FF,$08,$71
ERROR_MSG db $45
 db $52,$52,$4F,$52,$20,$00
READY_MSG db $52
 db $45,$41,$44,$59
L0933 db $0D
 db $0A,$FF,$FF,$FF,$FF,$FF,$00,$05
 db $CE,$3D,$17,$DF
L0940 jsr MON_E1AC
 cmpa #$60
 bcs L0949
 suba #$20
L0949 cmpa #$25
 bne L094F
 ldaa #$40
L094F rts
