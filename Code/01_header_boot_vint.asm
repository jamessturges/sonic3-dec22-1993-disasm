; ============================================================================
; Vectors, Header, Boot (Special Stage default=3), 3-entry GameModes, VInt, Pause, VDP, Decompressors
; ROM Range: $000000 - $0034FE
; ============================================================================


StartOfROM:	; $000000
	dc.l $00000000
	dc.l $00000206
	dc.l $00000200
	dc.l $00000200
	dc.l $00000200
	dc.l $00000200
	dc.l $00000200
	dc.l $00000200
	dc.l $00000200
	dc.l $00000200
	dc.l $00000200
	dc.l $00000200
	dc.l $00000200
	dc.l $00000200
	dc.l $00000200
	dc.l $00000200
	dc.l $00000200
	dc.l $00000200
	dc.l $00000200
	dc.l $00000200
	dc.l $00000200
	dc.l $00000200
	dc.l $00000200
	dc.l $00000200
	dc.l $00000200
	dc.l $00000200
	dc.l $00000200
	dc.l $00000200
	dc.l $00000F3C
	dc.l $00000200
	dc.l $000007B2
	dc.l $00000200
	dc.l $00000200
	dc.l $00000200
	dc.l $00000200
	dc.l $00000200
	dc.l $00000200
	dc.l $00000200
	dc.l $00000200
	dc.l $00000200
	dc.l $00000200
	dc.l $00000200
	dc.l $00000200
	dc.l $00000200
	dc.l $00000200
	dc.l $00000200
	dc.l $00000200
	dc.l $00000200
	dc.l $00000200
	dc.l $00000200
	dc.l $00000200
	dc.l $00000200
	dc.l $00000200
	dc.l $00000200
	dc.l $00000200
	dc.l $00000200
	dc.l $00000200
	dc.l $00000200
	dc.l $00000200
	dc.l $00000200
	dc.l $00000200
	dc.l $00000200
	dc.l $00000200
	dc.l $00000200
	dc.b $53,$45,$47,$41,$20,$47,$45,$4E,$45,$53,$49,$53,$20,$20,$20,$20	; SEGA GENESIS    
	dc.b $28,$43,$29,$53,$45,$47,$41,$20,$31,$39,$39,$33,$2E,$4E,$4F,$56	; (C)SEGA 1993.NOV
	dc.b $53,$4F,$4E,$49,$43,$20,$54,$48,$45,$20,$20,$20,$20,$20,$20,$20	; SONIC THE       
	dc.b $20,$20,$20,$20,$20,$20,$48,$45,$44,$47,$45,$48,$4F,$47,$20,$33	;       HEDGEHOG 3
	dc.b $20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20	;                 
	dc.b $53,$4F,$4E,$49,$43,$20,$54,$48,$45,$20,$20,$20,$20,$20,$20,$20	; SONIC THE       
	dc.b $20,$20,$20,$20,$20,$20,$48,$45,$44,$47,$45,$48,$4F,$47,$20,$33	;       HEDGEHOG 3
	dc.b $20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20	;                 
	dc.b $47,$4D,$20,$4D,$4B,$2D,$31,$30,$37,$39,$20,$2D,$30,$30,$12,$21	; GM MK-1079 -00.!
	dc.b $4A,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20	; J               
	dc.b $00,$00,$00,$00,$00,$0F,$FF,$FF,$00,$FF,$00,$00,$00,$FF,$FF,$FF	; ................
	dc.b $52,$41,$F8,$20,$00,$20,$00,$01,$00,$20,$03,$FF,$20,$20,$20,$20	; RA. . ... ..    
	dc.b $20,$20,$20,$20,$20,$20,$20,$20,$00,$01,$20,$20,$20,$20,$20,$20	;         ..      
	dc.b $00,$20,$00,$00,$00,$3F,$FF,$FF,$00,$20,$00,$01,$00,$20,$03,$FF	; . ...?... ... ..
	dc.b $20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20	;                 
	dc.b $4A,$55,$45,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20	; JUE             

rrorTrap:	; $000200
	dc.w $4E71,$4E71,$60FA

EntryPoint:	; $000206
	lea        ($FFFFFE00).w, sp
	tst.l      ($a10008).l
	bne.s      loc_000218
	tst.w      ($a1000c).l

loc_000218:	; $000218
	bne.s      Init_SkipPowerOn
	lea        $298(pc), a5
	movem.w    (a5)+, d5-d7
	movem.l    (a5)+, a0-a4
	move.b     -$10ff(a1), d0
	andi.b     #$f, d0
	beq.s      SkipSecurity
	move.l     #$53454741, $2f00(a1)

SkipSecurity:	; $000238
	move.w     (a4), d0
	moveq      #$0, d0
	movea.l    d0, a6
	move       a6, usp
	moveq      #$17, d1

Init_VDPRegs:	; $000242
	move.b     (a5)+, d5
	move.w     d5, (a4)
	add.w      d7, d5
	dbf        d1, Init_VDPRegs
	move.l     (a5)+, (a4)
	move.w     d0, (a3)
	move.w     d7, (a1)
	move.w     d7, (a2)

WaitForZ80:	; $000254
	btst       d0, (a1)
	bne.s      WaitForZ80
	moveq      #$25, d2

Init_SoundRAM:	; $00025A
	move.b     (a5)+, (a0)+
	dbf        d2, Init_SoundRAM
	move.w     d0, (a2)
	move.w     d0, (a1)
	move.w     d7, (a2)

Init_ClearRAM:	; $000266
	move.l     d0, -(a6)
	dbf        d6, Init_ClearRAM
	move.l     (a5)+, (a4)
	move.l     (a5)+, (a4)
	moveq      #$1f, d3

Init_ClearCRAM:	; $000272
	move.l     d0, (a3)
	dbf        d3, Init_ClearCRAM
	move.l     (a5)+, (a4)
	moveq      #$13, d4

Init_ClearVSRAM:	; $00027C
	move.l     d0, (a3)
	dbf        d4, Init_ClearVSRAM
	moveq      #$3, d5

Init_InputPSG:	; $000284
	move.b     (a5)+, $11(a3)
	dbf        d5, Init_InputPSG
	move.w     d0, (a2)
	movem.l    (a6), d0-d7/a0-a6
	move       #$2700, sr

Init_SkipPowerOn:	; $000296
	bra.s      PSGInitValues_End

SetupValues:	; $000298
	dc.w $8000,$3FFF,$0100,$00A0,$0000,$00A1,$1100,$00A1
	dc.w $1200,$00C0,$0000,$00C0,$0004

VDPInitValues:	; $0002B2
	dc.w $0414,$303C,$076C,$0000,$0000,$FF00,$8137,$0001
	dc.w $0100,$00FF,$FF00,$0080

VDPInitValues_End:	; $0002CA
	dc.w $4000,$0080

Z80StartupCodeBegin:	; $0002CE
	dc.w $AF01,$D91F,$1127,$0021,$2600,$F977,$EDB0,$DDE1
	dc.w $FDE1,$ED47,$ED4F,$D1E1,$F108,$D9C1,$D1E1,$F1F9
	dc.w $F3ED,$5636,$E9E9

Z80StartupCodeEnd:	; $0002F4
	dc.w $8104,$8F02,$C000,$0000,$4000,$0010

PSGInitValues:	; $000300
	dc.w $9FBF,$DFFF

PSGInitValues_End:	; $000304
	tst.w      ($c00004).l

heckVDP:	; $00030A
	clr.l      d0
	move.b     ($a10001).l, d0
	lsr.b      #$6, d0
	andi.b     #$3, d0
	lea        $440(pc), a0
	move.b     (a0, d0.w), d0
	tst.b      d0
	beq.w      TrapCheckVDP
	lea        ($1f0).l, a0
	move.w     #$f, d1

heckCountry:	; $000330
	cmp.b      (a0), d0
	beq.w      ndCheckVDP
	addq.l     #$1, a0
	dbf        d1, heckCountry
	lea        ($c00000).l, a4
	lea        ($c00004).l, a5
	move.w     #$8164, (a5)
	move.w     #$8230, (a5)
	move.w     #$8c81, (a5)
	move.w     #$8f02, (a5)
	move.w     #$9001, (a5)
	move.l     #$c0020000, (a5)
	move.w     #$eee, (a4)
	move.l     #$40000000, (a5)
	lea        $4c2(pc), a0
	move.w     #$3a, d0
	move.l     #$10000000, d2

WriteCharSet:	; $00037A
	move.w     #$7, d6

WriteChar:	; $00037E
	move.b     (a0)+, d1
	move.l     #$0, d4
	move.w     #$7, d5

WritePix:	; $00038A
	rol.l      #$4, d2
	ror.b      #$1, d1
	bcc.s      NextPix
	or.l       d2, d4

NextPix:	; $000392
	dbf        d5, WritePix

WritePixRow:	; $000396
	move.l     d4, (a4)
	dbf        d6, WriteChar
	dbf        d0, WriteCharSet
	move.b     #$8, d1
	lea        $458(pc), a0
	move.b     (a0)+, d0
	bsr.w      WriteString
	lea        ($1f0).l, a1

heckID:	; $0003B4
	cmpi.b     #$20, (a1)
	beq.s      heckIDDone
	lea        $444(pc), a2

heckMsg:	; $0003BE
	move.w     (a2)+, d4
	tst.b      d4
	beq.s      NextID
	cmp.b      (a1), d4
	bne.s      NoPrint
	cmpi.b     #$20, $1(a1)
	bne.s      PrintMsg
	cmpa.l     #$1f0, a1
	beq.s      PrintMsg
	lea        $475(pc), a0
	move.b     (a0)+, d0
	addq.w     #$1, d1
	bsr.w      WriteString

PrintMsg:	; $0003E4
	lea        $440(pc), a0
	adda.l     (a2)+, a0
	move.b     (a0)+, d0
	addq.w     #$1, d1
	bsr.w      WriteString
	bra.s      NextID

NoPrint:	; $0003F4
	addq.l     #$4, a2
	bra.s      heckMsg

NextID:	; $0003F8
	addq.l     #$1, a1
	bra.s      heckID

heckIDDone:	; $0003FC
	lea        $478(pc), a0
	move.b     (a0)+, d0
	addq.w     #$1, d1
	bsr.w      WriteString

TrapCheckVDP:	; $000408
	bra.s      TrapCheckVDP

WriteString:	; $00040A
	move.b     d1, d2
	andi.l     #$ff, d2
	swap       d2
	lsl.l      #$7, d2
	move.b     d0, d3
	andi.l     #$ff, d3
	swap       d3
	asl.l      #$1, d3
	add.l      d3, d2
	addi.l     #$40000003, d2
	move.l     d2, (a5)

ws01:	; $00042C
	tst.b      (a0)
	beq.s      ws99
	move.b     (a0)+, d2
	subi.b     #$20, d2
	andi.w     #$ff, d2
	move.w     d2, (a4)
	bra.s      ws01

ws99:	; $00043E
	rts

MessageData:	; $000440
	dc.w $4A00,$5545

MsgPtrs:	; $000444
	dc.w $004A,$0000,$0042,$0055,$0000,$0053,$0045,$0000
	dc.w $0061,$0000

MsgDevelopedFor:	; $000458
	dc.w $0644,$4556,$454C,$4F50,$4544,$2046,$4F52,$2055
	dc.b $53,$45,$20,$4F,$4E,$4C,$59,$20,$57,$49,$54,$48,$00

MsgAnd:	; $000475
	dc.b $12,$26,$00

MsgSystems:	; $000478
	dc.w $0F53,$5953,$5445,$4D53,$2E00

MsgJapan:	; $000482
	dc.w $0C4E,$5453,$4320,$4D45,$4741,$2044,$5249,$5645
	dc.b $00

MsgUSA:	; $000493
	dc.b $0D,$4E,$54,$53,$43,$20,$47,$45,$4E,$45,$53,$49,$53,$00

MsgEurope:	; $0004A1
	dc.b $04,$50,$41,$4C,$20,$41,$4E,$44,$20,$46,$52,$45,$4E,$43,$48,$20
	dc.b $53,$45,$43,$41,$4D,$20,$4D,$45,$47,$41,$20,$44,$52,$49,$56,$45
	dc.b $00

SCIIchars:	; $0004C2
	dc.w $0000,$0000,$0000,$0000,$1818,$1818,$0018,$1800
	dc.w $3636,$4800,$0000,$0000,$1212,$7F12,$7F24,$2400
	dc.w $083F,$483E,$097E,$0800,$7152,$7408,$1725,$4700
	dc.w $1824,$1829,$4546,$3900,$3030,$4000,$0000,$0000
	dc.w $0C10,$2020,$2010,$0C00,$3008,$0404,$0408,$3000
	dc.w $0008,$2A1C,$2A08,$0000,$0808,$087F,$0808,$0800
	dc.w $0000,$0000,$0030,$3040,$0000,$007F,$0000,$0000
	dc.w $0000,$0000,$0030,$3000,$0102,$0408,$1020,$4000
	dc.w $1E33,$3333,$3333,$1E00,$1838,$1818,$1818,$3C00
	dc.w $3E63,$630E,$3860,$7F00,$3E63,$031E,$0363,$3E00
	dc.w $060E,$1E36,$667F,$0600,$7E60,$7E63,$0363,$3E00
	dc.w $3E63,$607E,$6363,$3E00,$3F63,$0606,$0C0C,$1800
	dc.w $3E63,$633E,$6363,$3E00,$3E63,$633F,$0363,$3E00
	dc.w $0018,$1800,$0018,$1800,$0018,$1800,$0018,$1820
	dc.w $030C,$3040,$300C,$0300,$0000,$7F00,$7F00,$0000
	dc.w $6018,$0601,$0618,$6000,$3E63,$031E,$1800,$1800
	dc.w $3C42,$3949,$4949,$3600,$1C1C,$3636,$7F63,$6300
	dc.w $7E63,$637E,$6363,$7E00,$3E73,$6060,$6073,$3E00
	dc.w $7E63,$6363,$6363,$7E00,$3F30,$303E,$3030,$3F00
	dc.w $3F30,$303E,$3030,$3000,$3E73,$6067,$6373,$3E00
	dc.w $6666,$667E,$6666,$6600,$1818,$1818,$1818,$1800
	dc.w $0C0C,$0C0C,$CCCC,$7800,$6366,$6C78,$6C66,$6300
	dc.w $6060,$6060,$6060,$7F00,$6377,$7F6B,$6B63,$6300
	dc.w $6373,$7B7F,$6F67,$6300,$3E63,$6363,$6363,$3E00
	dc.w $7E63,$637E,$6060,$6000,$3E63,$6363,$6F63,$3F00
	dc.w $7E63,$637E,$6866,$6700,$3E63,$703E,$0763,$3E00
	dc.w $7E18,$1818,$1818,$1800,$6666,$6666,$6666,$3C00
	dc.w $6363,$6336,$361C,$1C00,$6B6B,$6B6B,$6B7F,$3600
	dc.w $6363,$361C,$3663,$6300,$6666,$663C,$1818,$1800
	dc.w $7F07,$0E1C,$3870,$7F00

ndCheckVDP:	; $00069A
	move.w     ($c00004).l, d1
	btst       #$1, d1
	bne.s      ndCheckVDP
	btst       #$6, ($a1000d).l
	beq.s      loc_0006BC
	cmpi.l     #$696e6974, ($FFFFFFFC).w
	beq.w      loc_00070C

loc_0006BC:	; $0006BC
	movea.l    #$200, a0
	movea.l    #$1a4, a1
	move.l     (a1), d0
	moveq      #$0, d1

hecksumLoop:	; $0006CC
	add.w      (a0)+, d1
	cmp.l      a0, d0
	nop
	nop
	movea.l    #$18e, a1
	cmp.w      (a1), d1
	nop
	nop
	lea        ($FFFFFE00).w, a6
	moveq      #$0, d7
	move.w     #$7f, d6

loc_0006EA:	; $0006EA
	move.l     d7, (a6)+
	dbf        d6, loc_0006EA
	move.b     ($a10001).l, d0
	andi.b     #$c0, d0
	move.b     d0, ($FFFFFFF8).w

Init_DemoSpecialStageDefault:	; $0006FE
	move.b     #$3, ($FFFFFE16).w
	move.l     #$696e6974, ($FFFFFFFC).w

loc_00070C:	; $00070C
	bsr.w      tectPAL
	lea        ($ff0000).l, a6
	moveq      #$0, d7
	move.w     #$3f7f, d6

loc_00071C:	; $00071C
	move.l     d7, (a6)+
	dbf        d6, loc_00071C
	bsr.w      Init_VDP
	bsr.w      SndDrvInit
	bsr.w      Init_Controllers
	move.b     #$0, ($FFFFF600).w

loc_000734:	; $000734
	move.b     ($FFFFF600).w, d0
	andi.w     #$7c, d0
	movea.l    $744(pc, d0.w), a0
	jsr        (a0)
	bra.s      loc_000734

GameModes:	; $000744
	dc.l $000034FE,$00004810,$000095EA

hecksumError2:	; $000750
	move.l     d1, -(sp)
	bsr.w      Init_VDP
	move.l     (sp)+, d1

hecksumError2_Loop:	; $000758
	dc.w $23FC,$C000,$0000,$00C0,$0004	; move.l     #$c0000000, ($c00004).l
	move.w     d7, ($c00000).l
	addq.w     #$1, d7
	bra.s      hecksumError2_Loop

hecksumError:	; $00076C
	dc.w $23FC,$C000,$0000,$00C0,$0004	; move.l     #$c0000000, ($c00004).l
	moveq      #$3f, d7

loc_000778:	; $000778
	move.w     #$e, ($c00000).l
	dbf        d7, loc_000778

hecksumError_Loop:	; $000784
	bra.s      hecksumError_Loop

tectPAL:	; $000786
	lea        ($c00004).l, a5
	move.w     #$8174, (a5)
	moveq      #$0, d0

loc_000792:	; $000792
	move.w     (a5), d1
	andi.w     #$8, d1
	beq.s      loc_000792

loc_00079A:	; $00079A
	move.w     (a5), d1
	andi.w     #$8, d1
	bne.s      loc_00079A

loc_0007A2:	; $0007A2
	addq.w     #$1, d0
	move.w     (a5), d1
	andi.w     #$8, d1
	beq.s      loc_0007A2
	move.w     d0, ($FFFFFFF6).w
	rts

VInt:	; $0007B2
	nop
	movem.l    d0-d7/a0-a6, -(sp)
	tst.b      ($FFFFF62A).w
	beq.w      VInt_0_Main

loc_0007C0:	; $0007C0
	move.w     ($c00004).l, d0
	andi.w     #$8, d0
	beq.s      loc_0007C0
	dc.w $23FC,$4000,$0010,$00C0,$0004	; move.l     #$40000010, ($c00004).l
	move.l     ($FFFFF616).w, ($c00000).l
	btst       #$6, ($FFFFFFF8).w
	beq.s      loc_0007EE
	move.w     #$700, d0

loc_0007EA:	; $0007EA
	dbf        d0, loc_0007EA

loc_0007EE:	; $0007EE
	move.b     ($FFFFF62A).w, d0
	move.b     #$0, ($FFFFF62A).w
	move.w     #$1, ($FFFFF644).w
	andi.w     #$3e, d0
	move.w     $814(pc, d0.w), d0
	jsr        $814(pc, d0.w)

VInt_Done:	; $00080A
	addq.l     #$1, ($FFFFFE0C).w
	movem.l    (sp)+, d0-d7/a0-a6
	rte

VInt_Table:	; $000814
	dc.w $0020,$01AE,$021A,$023A,$024A,$0398,$0398,$04AE
	dc.w $0240,$04BA,$01E4,$0586,$04C6,$062A,$0638,$0656

VInt_0:	; $000834
	addq.w     #$4, sp

VInt_0_Main:	; $000836
	addq.w     #$1, ($FFFFF628).w
	cmpi.b     #$80, ($FFFFF600).w
	beq.s      VInt_0_Level
	cmpi.b     #$80, ($FFFFF600).w
	beq.s      VInt_0_Level
	cmpi.b     #$0, ($FFFFF600).w
	beq.s      VInt_0_Level
	cmpi.b     #$0, ($FFFFF600).w
	beq.s      VInt_0_Level
	move.w     #$100, ($a11100).l

loc_000862:	; $000862
	btst       #$0, ($a11100).l
	bne.s      loc_000862
	bsr.w      sndDriverInput
	move.w     #$0, ($a11100).l
	bra.s      VInt_Done

VInt_0_Level:	; $00087A
	tst.b      ($FFFFF730).w
	beq.w      VInt_0_NoWater
	move.w     ($c00004).l, d0
	btst       #$6, ($FFFFFFF8).w
	beq.s      loc_000898
	move.w     #$700, d0

loc_000894:	; $000894
	dbf        d0, loc_000894

loc_000898:	; $000898
	move.w     #$1, ($FFFFF644).w
	move.w     #$100, ($a11100).l

loc_0008A6:	; $0008A6
	btst       #$0, ($a11100).l
	bne.s      loc_0008A6
	tst.b      ($FFFFF64E).w
	bne.s      VInt_0_FullyUnderwater
	lea        ($c00004).l, a5
	move.l     #$94009340, (a5)
	move.l     #$96fe9500, (a5)
	move.w     #$977f, (a5)
	move.w     #$c000, (a5)
	move.w     #$80, ($FFFFF640).w
	move.w     ($FFFFF640).w, (a5)
	bra.s      VInt_0_Water_Cont

VInt_0_FullyUnderwater:	; $0008DC
	lea        ($c00004).l, a5
	move.l     #$94009340, (a5)
	move.l     #$96f89540, (a5)
	move.w     #$977f, (a5)
	move.w     #$c000, (a5)
	move.w     #$80, ($FFFFF640).w
	move.w     ($FFFFF640).w, (a5)

VInt_0_Water_Cont:	; $000900
	move.w     ($FFFFF624).w, (a5)
	bsr.w      sndDriverInput
	move.w     #$0, ($a11100).l
	bra.w      VInt_Done

VInt_0_NoWater:	; $000914
	move.w     ($c00004).l, d0
	btst       #$6, ($FFFFFFF8).w
	beq.s      loc_00092A
	move.w     #$700, d0

loc_000926:	; $000926
	dbf        d0, loc_000926

loc_00092A:	; $00092A
	move.w     #$1, ($FFFFF644).w
	move.w     ($FFFFF624).w, ($c00004).l
	move.w     #$100, ($a11100).l

loc_000940:	; $000940
	btst       #$0, ($a11100).l
	bne.s      loc_000940
	tst.w      ($FFFFFFD8).w
	beq.s      VInt_0_Done
	dc.w $23FC,$4000,$0010,$00C0,$0004	; move.l     #$40000010, ($c00004).l
	move.l     ($FFFFF616).w, ($c00000).l
	tst.w      ($FFFFEF3C).w
	beq.s      loc_00098E
	lea        ($c00004).l, a5
	move.l     #$94019340, (a5)
	move.l     #$96fc9500, (a5)
	move.w     #$977f, (a5)
	move.w     #$7800, (a5)
	move.w     #$83, ($FFFFF640).w
	move.w     ($FFFFF640).w, (a5)
	bra.s      VInt_0_Done

loc_00098E:	; $00098E
	lea        ($c00004).l, a5
	move.l     #$94019340, (a5)
	move.l     #$96bc9540, (a5)
	move.w     #$977f, (a5)
	move.w     #$7800, (a5)
	move.w     #$83, ($FFFFF640).w
	move.w     ($FFFFF640).w, (a5)

VInt_0_Done:	; $0009B2
	bsr.w      sndDriverInput
	move.w     #$0, ($a11100).l
	bra.w      VInt_Done

VInt_2:	; $0009C2
	bsr.w      o_ControllerPal
	lea        ($c00004).l, a5
	move.l     #$940193c0, (a5)
	move.l     #$96f09500, (a5)
	move.w     #$977f, (a5)
	move.w     #$7000, (a5)
	move.w     #$83, ($FFFFF640).w
	move.w     ($FFFFF640).w, (a5)
	tst.w      ($FFFFF614).w
	beq.w      loc_0009F6
	subq.w     #$1, ($FFFFF614).w

loc_0009F6:	; $0009F6
	rts

VInt_14:	; $0009F8
	move.b     ($FFFFFE0F).w, d0
	andi.w     #$f, d0
	bne.s      loc_000A20
	move.w     #$100, ($a11100).l

loc_000A0A:	; $000A0A
	btst       #$0, ($a11100).l
	bne.s      loc_000A0A
	bsr.w      Poll_Controllers
	move.w     #$0, ($a11100).l

loc_000A20:	; $000A20
	tst.w      ($FFFFF614).w
	beq.w      loc_000A2C
	subq.w     #$1, ($FFFFF614).w

loc_000A2C:	; $000A2C
	rts

VInt_4:	; $000A2E
	bsr.w      $39a2
	bsr.w      o_ControllerPal
	move.w     ($FFFFF604).w, ($FFFFF748).w
	bsr.w      Process_Nem_Queue
	tst.w      ($FFFFF614).w
	beq.w      loc_000A4C
	subq.w     #$1, ($FFFFF614).w

loc_000A4C:	; $000A4C
	rts

VInt_6:	; $000A4E
	bsr.w      o_ControllerPal
	rts

VInt_10:	; $000A54
	cmpi.b     #$4, ($FFFFF600).w
	beq.w      VInt_1C

VInt_8:	; $000A5E
	move.w     #$100, ($a11100).l

loc_000A66:	; $000A66
	btst       #$0, ($a11100).l
	bne.s      loc_000A66
	bsr.w      Poll_Controllers
	tst.b      ($FFFFF64E).w
	bne.s      loc_000AA0
	lea        ($c00004).l, a5
	move.l     #$94009340, (a5)
	move.l     #$96fe9500, (a5)
	move.w     #$977f, (a5)
	move.w     #$c000, (a5)
	move.w     #$80, ($FFFFF640).w
	move.w     ($FFFFF640).w, (a5)
	bra.s      loc_000AC4

loc_000AA0:	; $000AA0
	lea        ($c00004).l, a5
	move.l     #$94009340, (a5)
	move.l     #$96f89540, (a5)
	move.w     #$977f, (a5)
	move.w     #$c000, (a5)
	move.w     #$80, ($FFFFF640).w
	move.w     ($FFFFF640).w, (a5)

loc_000AC4:	; $000AC4
	move.w     ($FFFFF624).w, (a5)
	lea        ($c00004).l, a5
	move.l     #$940193c0, (a5)
	move.l     #$96f09500, (a5)
	move.w     #$977f, (a5)
	move.w     #$7000, (a5)
	move.w     #$83, ($FFFFF640).w
	move.w     ($FFFFF640).w, (a5)
	tst.w      ($FFFFFFD8).w
	beq.s      loc_000B2E
	tst.w      ($FFFFEF3E).w
	beq.s      loc_000B02
	clr.w      ($FFFFEF3E).w
	eori.w     #$ffff, ($FFFFEF3C).w

loc_000B02:	; $000B02
	tst.w      ($FFFFEF3C).w
	bne.s      loc_000B2E
	lea        ($c00004).l, a5
	move.l     #$94019340, (a5)
	move.l     #$96bc9540, (a5)
	move.w     #$977f, (a5)
	move.w     #$7800, (a5)
	move.w     #$83, ($FFFFF640).w
	move.w     ($FFFFF640).w, (a5)
	bra.s      loc_000B52

loc_000B2E:	; $000B2E
	lea        ($c00004).l, a5
	move.l     #$94019340, (a5)
	move.l     #$96fc9500, (a5)
	move.w     #$977f, (a5)
	move.w     #$7800, (a5)
	move.w     #$83, ($FFFFF640).w
	move.w     ($FFFFF640).w, (a5)

loc_000B52:	; $000B52
	bsr.w      Process_DMA_Queue
	move.l     ($FFFFF61E).w, ($FFFFEE3A).w
	dc.w $6100,$0780
	move.w     #$0, ($a11100).l
	move       #$2300, sr
	tst.b      ($FFFFF730).w
	beq.s      loc_000B86
	cmpi.b     #$5c, ($FFFFF625).w
	bcc.s      loc_000B86
	move.b     #$1, ($FFFFF64F).w
	jmp        ($1e18).l

loc_000B86:	; $000B86
	bsr.s      o_Updates
	jmp        ($1e18).l

o_Updates:	; $000B8E
	jsr        ($a672).l
	move.w     #$0, ($FFFFF628).w
	bsr.w      Process_Nem_Queue_2
	tst.w      ($FFFFF614).w
	beq.w      loc_000BAA
	subq.w     #$1, ($FFFFF614).w

loc_000BAA:	; $000BAA
	rts

VInt_A_C:	; $000BAC
	move.w     #$100, ($a11100).l

loc_000BB4:	; $000BB4
	btst       #$0, ($a11100).l
	bne.s      loc_000BB4
	bsr.w      Poll_Controllers
	tst.b      ($FFFFF64E).w
	bne.s      loc_000BEE
	lea        ($c00004).l, a5
	move.l     #$94009340, (a5)
	move.l     #$96fe9500, (a5)
	move.w     #$977f, (a5)
	move.w     #$c000, (a5)
	move.w     #$80, ($FFFFF640).w
	move.w     ($FFFFF640).w, (a5)
	bra.s      loc_000C12

loc_000BEE:	; $000BEE
	lea        ($c00004).l, a5
	move.l     #$94009340, (a5)
	move.l     #$96f89540, (a5)
	move.w     #$977f, (a5)
	move.w     #$c000, (a5)
	move.w     #$80, ($FFFFF640).w
	move.w     ($FFFFF640).w, (a5)

loc_000C12:	; $000C12
	move.w     ($FFFFF624).w, (a5)
	lea        ($c00004).l, a5
	move.l     #$940193c0, (a5)
	move.l     #$96f09500, (a5)
	move.w     #$977f, (a5)
	move.w     #$7000, (a5)
	move.w     #$83, ($FFFFF640).w
	move.w     ($FFFFF640).w, (a5)
	tst.w      ($FFFFFFD8).w
	beq.s      loc_000C7C
	tst.w      ($FFFFEF3E).w
	beq.s      loc_000C50
	clr.w      ($FFFFEF3E).w
	eori.w     #$ffff, ($FFFFEF3C).w

loc_000C50:	; $000C50
	tst.w      ($FFFFEF3C).w
	bne.s      loc_000C7C
	lea        ($c00004).l, a5
	move.l     #$94019340, (a5)
	move.l     #$96bc9540, (a5)
	move.w     #$977f, (a5)
	move.w     #$7800, (a5)
	move.w     #$83, ($FFFFF640).w
	move.w     ($FFFFF640).w, (a5)
	bra.s      loc_000CA0

loc_000C7C:	; $000C7C
	lea        ($c00004).l, a5
	move.l     #$94019340, (a5)
	move.l     #$96fc9500, (a5)
	move.w     #$977f, (a5)
	move.w     #$7800, (a5)
	move.w     #$83, ($FFFFF640).w
	move.w     ($FFFFF640).w, (a5)

loc_000CA0:	; $000CA0
	bsr.w      Process_DMA_Queue
	move.l     ($FFFFF61E).w, ($FFFFEE3A).w
	jsr        ($12de).l
	move.w     #$0, ($a11100).l
	bsr.w      Process_Nem_Queue
	jmp        ($1e18).l

VInt_E:	; $000CC2
	bsr.w      o_ControllerPal
	move.b     #$e, ($FFFFF62A).w
	rts

VInt_12:	; $000CCE
	bsr.w      o_ControllerPal
	move.w     ($FFFFF624).w, (a5)
	bra.w      Process_Nem_Queue

VInt_18:	; $000CDA
	move.w     #$100, ($a11100).l

loc_000CE2:	; $000CE2
	btst       #$0, ($a11100).l
	bne.s      loc_000CE2
	bsr.w      Poll_Controllers
	lea        ($c00004).l, a5
	move.l     #$94009340, (a5)
	move.l     #$96fe9500, (a5)
	move.w     #$977f, (a5)
	move.w     #$c000, (a5)
	move.w     #$80, ($FFFFF640).w
	move.w     ($FFFFF640).w, (a5)
	lea        ($c00004).l, a5
	move.l     #$94019340, (a5)
	move.l     #$96fc9500, (a5)
	move.w     #$977f, (a5)
	move.w     #$7800, (a5)
	move.w     #$83, ($FFFFF640).w
	move.w     ($FFFFF640).w, (a5)
	lea        ($c00004).l, a5
	move.l     #$940193c0, (a5)
	move.l     #$96f09500, (a5)
	move.w     #$977f, (a5)
	move.w     #$7000, (a5)
	move.w     #$83, ($FFFFF640).w
	move.w     ($FFFFF640).w, (a5)
	bclr       #$0, ($FFFFFA88).w
	beq.s      loc_000D88
	lea        ($c00004).l, a5
	move.l     #$94109300, (a5)
	move.l     #$96909500, (a5)
	move.w     #$977f, (a5)
	move.w     #$4000, (a5)
	move.w     #$83, ($FFFFF640).w
	move.w     ($FFFFF640).w, (a5)

loc_000D88:	; $000D88
	bsr.w      Process_DMA_Queue
	bsr.w      sndDriverInput
	move.w     #$0, ($a11100).l
	rts

VInt_16:	; $000D9A
	move.w     #$100, ($a11100).l

loc_000DA2:	; $000DA2
	btst       #$0, ($a11100).l
	bne.s      loc_000DA2
	bsr.w      Poll_Controllers
	lea        ($c00004).l, a5
	move.l     #$94009340, (a5)
	move.l     #$96fe9500, (a5)
	move.w     #$977f, (a5)
	move.w     #$c000, (a5)
	move.w     #$80, ($FFFFF640).w
	move.w     ($FFFFF640).w, (a5)
	lea        ($c00004).l, a5
	move.l     #$94019340, (a5)
	move.l     #$96fc9500, (a5)
	move.w     #$977f, (a5)
	move.w     #$7800, (a5)
	move.w     #$83, ($FFFFF640).w
	move.w     ($FFFFF640).w, (a5)
	lea        ($c00004).l, a5
	move.l     #$940193c0, (a5)
	move.l     #$96f09500, (a5)
	move.w     #$977f, (a5)
	move.w     #$7000, (a5)
	move.w     #$83, ($FFFFF640).w
	move.w     ($FFFFF640).w, (a5)
	bsr.w      Process_DMA_Queue
	bsr.w      sndDriverInput
	move.w     #$0, ($a11100).l
	bsr.w      Process_Nem_Queue
	tst.w      ($FFFFF614).w
	beq.w      loc_000E3C
	subq.w     #$1, ($FFFFF614).w

loc_000E3C:	; $000E3C
	rts

VInt_1A:	; $000E3E
	bsr.w      o_ControllerPal
	bsr.w      Process_Nem_Queue
	jmp        ($1e18).l

VInt_1C:	; $000E4C
	bsr.w      Rotate_SSPal
	bsr.w      o_ControllerPal
	bsr.w      Update_SSMap
	tst.w      ($FFFFF614).w
	beq.w      loc_000E64
	subq.w     #$1, ($FFFFF614).w

loc_000E64:	; $000E64
	jmp        ($1e18).l

VInt_1E:	; $000E6A
	bsr.s      o_ControllerPal
	movea.l    ($FFFFEF44).w, a0
	jsr        (a0)
	bsr.w      Process_Nem_Queue_2
	jmp        ($1e18).l

o_ControllerPal:	; $000E7C
	move.w     #$100, ($a11100).l

loc_000E84:	; $000E84
	btst       #$0, ($a11100).l
	bne.s      loc_000E84
	bsr.w      Poll_Controllers
	tst.b      ($FFFFF64E).w
	bne.s      loc_000EBE
	lea        ($c00004).l, a5
	move.l     #$94009340, (a5)
	move.l     #$96fe9500, (a5)
	move.w     #$977f, (a5)
	move.w     #$c000, (a5)
	move.w     #$80, ($FFFFF640).w
	move.w     ($FFFFF640).w, (a5)
	bra.s      loc_000EE2

loc_000EBE:	; $000EBE
	lea        ($c00004).l, a5
	move.l     #$94009340, (a5)
	move.l     #$96f89540, (a5)
	move.w     #$977f, (a5)
	move.w     #$c000, (a5)
	move.w     #$80, ($FFFFF640).w
	move.w     ($FFFFF640).w, (a5)

loc_000EE2:	; $000EE2
	lea        ($c00004).l, a5
	move.l     #$94019340, (a5)
	move.l     #$96fc9500, (a5)
	move.w     #$977f, (a5)
	move.w     #$7800, (a5)
	move.w     #$83, ($FFFFF640).w
	move.w     ($FFFFF640).w, (a5)
	lea        ($c00004).l, a5
	move.l     #$940193c0, (a5)
	move.l     #$96f09500, (a5)
	move.w     #$977f, (a5)
	move.w     #$7000, (a5)
	move.w     #$83, ($FFFFF640).w
	move.w     ($FFFFF640).w, (a5)
	bsr.w      Process_DMA_Queue
	bsr.w      sndDriverInput
	move.w     #$0, ($a11100).l
	rts

JmpTo_HInt:	; $000F3C
	jmp        ($FFFFF608).w

HInt:	; $000F40
	tst.w      ($FFFFF644).w
	beq.w      HInt_Done
	move.w     #$0, ($FFFFF644).w
	move.l     a5, -(sp)
	move.l     d0, -(sp)

loc_000F52:	; $000F52
	move.w     ($c00004).l, d0
	andi.w     #$4, d0
	beq.s      loc_000F52
	move.w     ($FFFFF60E).w, d0
	andi.b     #$bf, d0
	move.w     d0, ($c00004).l
	dc.w $23FC,$4000,$0010,$00C0,$0004	; move.l     #$40000010, ($c00004).l
	move.l     ($FFFFEE3A).w, ($c00000).l
	move.w     #$100, ($a11100).l

loc_000F86:	; $000F86
	btst       #$0, ($a11100).l
	bne.s      loc_000F86
	tst.w      ($FFFFEF3C).w
	beq.s      loc_000FBC
	lea        ($c00004).l, a5
	move.l     #$94019340, (a5)
	move.l     #$96bd9580, (a5)
	move.w     #$977f, (a5)
	move.w     #$7800, (a5)
	move.w     #$83, ($FFFFF640).w
	move.w     ($FFFFF640).w, (a5)
	bra.s      loc_000FE0

loc_000FBC:	; $000FBC
	lea        ($c00004).l, a5
	move.l     #$94019340, (a5)
	move.l     #$96be95c0, (a5)
	move.w     #$977f, (a5)
	move.w     #$7800, (a5)
	move.w     #$83, ($FFFFF640).w
	move.w     ($FFFFF640).w, (a5)

loc_000FE0:	; $000FE0
	move.w     #$0, ($a11100).l

loc_000FE8:	; $000FE8
	move.w     ($c00004).l, d0
	andi.w     #$4, d0
	beq.s      loc_000FE8
	move.w     ($FFFFF60E).w, d0
	ori.b      #$40, d0
	move.w     d0, ($c00004).l
	move.l     (sp)+, d0
	movea.l    (sp)+, a5

HInt_Done:	; $001006
	rte

HInt3:	; $001008
	tst.w      ($FFFFF644).w
	beq.s      HInt3_Done
	move.w     #$0, ($FFFFF644).w
	movem.l    d0-d1/a0-a2, -(sp)
	lea        ($c00000).l, a1
	move.w     #$8aff, $4(a1)
	move.w     #$100, ($a11100).l

loc_00102C:	; $00102C
	btst       #$0, ($a11100).l
	bne.s      loc_00102C
	movea.l    ($FFFFF62E).w, a2
	moveq      #$c, d0

loc_00103C:	; $00103C
	dbf        d0, loc_00103C
	move.w     (a2)+, d1
	move.b     ($FFFFF625).w, d0
	subi.b     #$c8, d0
	bcs.s      loc_001050
	sub.b      d0, d1
	bcs.s      loc_001074

loc_001050:	; $001050
	move.w     (a2)+, d0
	lea        ($FFFFF080).w, a0
	adda.w     d0, a0
	addi.w     #$c000, d0
	swap       d0
	move.l     d0, $4(a1)
	move.l     (a0)+, (a1)
	move.w     (a0)+, (a1)
	nop
	nop
	moveq      #$24, d0

loc_00106C:	; $00106C
	dbf        d0, loc_00106C
	dbf        d1, loc_001050

loc_001074:	; $001074
	move.w     #$0, ($a11100).l
	movem.l    (sp)+, d0-d1/a0-a2
	tst.b      ($FFFFF64F).w
	bne.s      HInt3_Do_Updates

HInt3_Done:	; $001086
	rte

HInt3_Do_Updates:	; $001088
	clr.b      ($FFFFF64F).w
	movem.l    d0-d7/a0-a6, -(sp)
	jsr        ($b8e).l
	movem.l    (sp)+, d0-d7/a0-a6
	rte

HInt5:	; $00109C
	tst.w      ($FFFFF644).w
	beq.s      HInt5_Done
	move.w     #$0, ($FFFFF644).w
	movem.l    d0-d1/a0-a2, -(sp)
	lea        ($c00000).l, a1
	move.w     #$8aff, $4(a1)
	move.w     #$100, ($a11100).l

loc_0010C0:	; $0010C0
	btst       #$0, ($a11100).l
	bne.s      loc_0010C0
	movea.l    ($FFFFF62E).w, a2
	moveq      #$c, d0

loc_0010D0:	; $0010D0
	dbf        d0, loc_0010D0
	move.w     (a2)+, d1
	move.b     ($FFFFF625).w, d0
	subi.b     #$c8, d0
	bcs.s      loc_0010E4
	sub.b      d0, d1
	bcs.s      loc_001108

loc_0010E4:	; $0010E4
	move.w     (a2)+, d0
	lea        ($FFFFFC00).w, a0
	adda.w     d0, a0
	addi.w     #$c000, d0
	swap       d0
	move.l     d0, $4(a1)
	move.l     (a0)+, (a1)
	move.w     (a0)+, (a1)
	nop
	nop
	moveq      #$24, d0

loc_001100:	; $001100
	dbf        d0, loc_001100
	dbf        d1, loc_0010E4

loc_001108:	; $001108
	move.w     #$0, ($a11100).l
	movem.l    (sp)+, d0-d1/a0-a2
	tst.b      ($FFFFF64F).w
	bne.s      HInt5_Do_Updates

HInt5_Done:	; $00111A
	rte

HInt5_Do_Updates:	; $00111C
	clr.b      ($FFFFF64F).w
	movem.l    d0-d7/a0-a6, -(sp)
	jsr        ($b8e).l
	movem.l    (sp)+, d0-d7/a0-a6
	rte

HInt4:	; $001130
	tst.w      ($FFFFF644).w
	beq.s      Hint4_Done
	move.w     #$0, ($FFFFF644).w
	movem.l    d0-d1/a0-a2, -(sp)
	lea        ($c00000).l, a1
	move.w     #$8aff, $4(a1)
	move.w     #$100, ($a11100).l

loc_001154:	; $001154
	btst       #$0, ($a11100).l
	bne.s      loc_001154
	movea.l    ($FFFFF62E).w, a2
	moveq      #$1b, d0

loc_001164:	; $001164
	dbf        d0, loc_001164
	move.w     (a2)+, d1
	move.b     ($FFFFF625).w, d0
	subi.b     #$c8, d0
	bcs.s      loc_001178
	sub.b      d0, d1
	bcs.s      loc_00119A

loc_001178:	; $001178
	move.w     (a2)+, d0
	lea        ($FFFFF080).w, a0
	adda.w     d0, a0
	addi.w     #$c000, d0
	swap       d0
	move.l     d0, $4(a1)
	move.l     (a0)+, (a1)
	move.w     (a0)+, (a1)
	nop
	moveq      #$33, d0

loc_001192:	; $001192
	dbf        d0, loc_001192
	dbf        d1, loc_001178

loc_00119A:	; $00119A
	move.w     #$0, ($a11100).l
	movem.l    (sp)+, d0-d1/a0-a2
	tst.b      ($FFFFF64F).w
	bne.s      HInt4_Do_Updates

Hint4_Done:	; $0011AC
	rte

HInt4_Do_Updates:	; $0011AE
	clr.b      ($FFFFF64F).w
	movem.l    d0-d7/a0-a6, -(sp)
	jsr        ($b8e).l
	movem.l    (sp)+, d0-d7/a0-a6
	rte

HInt6:	; $0011C2
	tst.w      ($FFFFF644).w
	beq.s      HInt6_Done
	move.w     #$0, ($FFFFF644).w
	movem.l    d0-d1/a0-a2, -(sp)
	lea        ($c00000).l, a1
	move.w     #$8aff, $4(a1)
	move.w     #$100, ($a11100).l

loc_0011E6:	; $0011E6
	btst       #$0, ($a11100).l
	bne.s      loc_0011E6
	movea.l    ($FFFFF62E).w, a2
	moveq      #$1b, d0

loc_0011F6:	; $0011F6
	dbf        d0, loc_0011F6
	move.w     (a2)+, d1
	move.b     ($FFFFF625).w, d0
	subi.b     #$c8, d0
	bcs.s      loc_00120A
	sub.b      d0, d1
	bcs.s      loc_00122C

loc_00120A:	; $00120A
	move.w     (a2)+, d0
	lea        ($FFFFFC00).w, a0
	adda.w     d0, a0
	addi.w     #$c000, d0
	swap       d0
	move.l     d0, $4(a1)
	move.l     (a0)+, (a1)
	move.w     (a0)+, (a1)
	nop
	moveq      #$33, d0

loc_001224:	; $001224
	dbf        d0, loc_001224
	dbf        d1, loc_00120A

loc_00122C:	; $00122C
	move.w     #$0, ($a11100).l
	movem.l    (sp)+, d0-d1/a0-a2
	tst.b      ($FFFFF64F).w
	bne.s      HInt6_Do_Updates

HInt6_Done:	; $00123E
	rte

HInt6_Do_Updates:	; $001240
	clr.b      ($FFFFF64F).w
	movem.l    d0-d7/a0-a6, -(sp)
	jsr        ($b8e).l
	movem.l    (sp)+, d0-d7/a0-a6
	rte

HInt2:	; $001254
	move       #$2700, sr
	tst.w      ($FFFFF644).w
	beq.s      HInt2_Done
	move.w     #$0, ($FFFFF644).w
	movem.l    a0-a1, -(sp)
	lea        ($c00000).l, a1
	move.w     #$8adf, $4(a1)
	lea        ($FFFFF080).w, a0
	move.l     #$c0000000, $4(a1)
	move.l     (a0)+, (a1)
	move.l     (a0)+, (a1)
	move.l     (a0)+, (a1)
	move.l     (a0)+, (a1)
	move.l     (a0)+, (a1)
	move.l     (a0)+, (a1)
	move.l     (a0)+, (a1)
	move.l     (a0)+, (a1)
	move.l     (a0)+, (a1)
	move.l     (a0)+, (a1)
	move.l     (a0)+, (a1)
	move.l     (a0)+, (a1)
	move.l     (a0)+, (a1)
	move.l     (a0)+, (a1)
	move.l     (a0)+, (a1)
	move.l     (a0)+, (a1)
	move.l     (a0)+, (a1)
	move.l     (a0)+, (a1)
	move.l     (a0)+, (a1)
	move.l     (a0)+, (a1)
	move.l     (a0)+, (a1)
	move.l     (a0)+, (a1)
	move.l     (a0)+, (a1)
	move.l     (a0)+, (a1)
	move.l     (a0)+, (a1)
	move.l     (a0)+, (a1)
	move.l     (a0)+, (a1)
	move.l     (a0)+, (a1)
	move.l     (a0)+, (a1)
	move.l     (a0)+, (a1)
	move.l     (a0)+, (a1)
	move.l     (a0)+, (a1)
	movem.l    (sp)+, a0-a1
	tst.b      ($FFFFF64F).w
	bne.s      HInt2_Do_Updates

HInt2_Done:	; $0012CA
	rte

HInt2_Do_Updates:	; $0012CC
	clr.b      ($FFFFF64F).w
	movem.l    d0-d7/a0-a6, -(sp)
	bsr.w      o_Updates
	movem.l    (sp)+, d0-d7/a0-a6
	rte

sndDriverInput:	; $0012DE
	rts

Init_Controllers:	; $0012E0
	move.w     #$100, ($a11100).l

loc_0012E8:	; $0012E8
	btst       #$0, ($a11100).l
	bne.s      loc_0012E8
	moveq      #$40, d0
	move.b     d0, ($a10009).l
	move.b     d0, ($a1000b).l
	move.b     d0, ($a1000d).l
	move.w     #$0, ($a11100).l
	rts

Poll_Controllers:	; $001310
	lea        ($FFFFF604).w, a0
	lea        ($a10003).l, a1
	bsr.s      Poll_Controller
	addq.w     #$2, a1

Poll_Controller:	; $00131E
	move.b     #$0, (a1)
	nop
	nop
	move.b     (a1), d0
	lsl.b      #$2, d0
	andi.b     #$c0, d0
	move.b     #$40, (a1)
	nop
	nop
	move.b     (a1), d1
	andi.b     #$3f, d1
	or.b       d1, d0
	not.b      d0
	move.b     (a0), d1
	eor.b      d0, d1
	move.b     d0, (a0)+
	and.b      d0, d1
	move.b     d1, (a0)+
	rts

Init_VDP:	; $00134C
	lea        ($c00004).l, a0
	lea        ($c00000).l, a1
	lea        ($13d6).l, a2
	moveq      #$12, d7

loc_001360:	; $001360
	move.w     (a2)+, (a0)
	dbf        d7, loc_001360
	move.w     ($13d8).l, d0
	move.w     d0, ($FFFFF60E).w
	move.w     #$8adf, ($FFFFF624).w
	moveq      #$0, d0
	dc.w $23FC,$4000,$0010,$00C0,$0004	; move.l     #$40000010, ($c00004).l
	move.w     d0, (a1)
	move.w     d0, (a1)
	dc.w $23FC,$C000,$0000,$00C0,$0004	; move.l     #$c0000000, ($c00004).l
	move.w     #$3f, d7

loc_001394:	; $001394
	move.w     d0, (a1)
	dbf        d7, loc_001394
	clr.l      ($FFFFF616).w
	clr.l      ($FFFFF61A).w
	move.l     d1, -(sp)
	lea        ($c00004).l, a5
	move.w     #$8f01, (a5)
	move.l     #$94ff93ff, (a5)
	move.w     #$9780, (a5)
	move.l     #$40000080, (a5)
	move.w     #$0, ($c00000).l

loc_0013C6:	; $0013C6
	move.w     (a5), d1
	btst       #$1, d1
	bne.s      loc_0013C6
	move.w     #$8f02, (a5)
	move.l     (sp)+, d1
	rts

VDP_register_values:	; $0013D6
	dc.w $8004,$8134,$8230,$8320,$8407,$857C,$8600,$8700
	dc.w $8800,$8900,$8A00,$8B00,$8C81,$8D3C,$8E00,$8F02
	dc.w $9001,$9100,$9200

lear_DisplayData:	; $0013FC
	move.w     #$100, ($a11100).l

loc_001404:	; $001404
	btst       #$0, ($a11100).l
	bne.s      loc_001404
	lea        ($c00004).l, a5
	move.w     #$8f01, (a5)
	move.l     #$9400933f, (a5)
	move.w     #$9780, (a5)
	move.l     #$40000080, (a5)
	move.w     #$0, ($c00000).l

loc_001430:	; $001430
	move.w     (a5), d1
	btst       #$1, d1
	bne.s      loc_001430
	move.w     #$8f02, (a5)
	tst.w      ($FFFFFFD8).w
	beq.s      lear_DisplayData_No2P
	lea        ($c00004).l, a5
	move.w     #$8f01, (a5)
	move.l     #$943f93ff, (a5)
	move.w     #$9780, (a5)
	move.l     #$40000082, (a5)
	move.w     #$0, ($c00000).l

loc_001464:	; $001464
	move.w     (a5), d1
	btst       #$1, d1
	bne.s      loc_001464
	move.w     #$8f02, (a5)
	bra.s      lear_DisplayData_Cont

lear_DisplayData_No2P:	; $001472
	lea        ($c00004).l, a5
	move.w     #$8f01, (a5)
	move.l     #$940f93ff, (a5)
	move.w     #$9780, (a5)
	move.l     #$40000083, (a5)
	move.w     #$0, ($c00000).l

loc_001494:	; $001494
	move.w     (a5), d1
	btst       #$1, d1
	bne.s      loc_001494
	move.w     #$8f02, (a5)
	lea        ($c00004).l, a5
	move.w     #$8f01, (a5)
	move.l     #$940f93ff, (a5)
	move.w     #$9780, (a5)
	move.l     #$60000083, (a5)
	move.w     #$0, ($c00000).l

loc_0014C2:	; $0014C2
	move.w     (a5), d1
	btst       #$1, d1
	bne.s      loc_0014C2
	move.w     #$8f02, (a5)

lear_DisplayData_Cont:	; $0014CE
	clr.l      ($FFFFF616).w
	clr.l      ($FFFFF61A).w
	lea        ($FFFFF800).w, a1
	moveq      #$0, d0
	move.w     #$a0, d1

loc_0014E0:	; $0014E0
	move.l     d0, (a1)+
	dbf        d1, loc_0014E0
	lea        ($FFFFE000).w, a1
	moveq      #$0, d0
	move.w     #$100, d1

loc_0014F0:	; $0014F0
	move.l     d0, (a1)+
	dbf        d1, loc_0014F0
	move.w     #$0, ($a11100).l
	rts

SndDrvInit:	; $001500
	nop
	move.w     #$100, ($a11100).l
	move.w     #$100, ($a11200).l
	lea        ($e6000).l, a0
	lea        ($a00000).l, a1
	move.w     #$1bfe, d0

loc_001522:	; $001522
	move.b     (a0)+, (a1)+
	dbf        d0, loc_001522
	lea        ($1570).l, a0
	lea        ($a01c00).l, a1
	move.w     #$f, d0

loc_001538:	; $001538
	move.b     (a0)+, (a1)+
	dbf        d0, loc_001538
	btst       #$6, ($FFFFFFF8).w
	beq.s      loc_00154E
	move.b     #$1, ($a01c02).l

loc_00154E:	; $00154E
	move.w     #$0, ($a11200).l
	nop
	nop
	nop
	nop
	move.w     #$100, ($a11200).l
	move.w     #$0, ($a11100).l
	rts

Z80_DefaultVariables:	; $001570
	dc.w $0000,$0000,$0000,$0000,$0000,$0000,$0000,$0000

Z80_DefaultVariables_end:	; $001580
	move.w     #$100, ($a11100).l

loc_001588:	; $001588
	btst       #$0, ($a11100).l
	bne.s      loc_001588
	move.b     d0, ($a01c0a).l
	move.w     #$0, ($a11100).l
	rts

Play_SFX_Local:	; $0015A2
	tst.b      $4(a0)
	bpl.s      Play_SFX_Done

Play_SFX:	; $0015A8
	move.w     #$100, ($a11100).l

loc_0015B0:	; $0015B0
	btst       #$0, ($a11100).l
	bne.s      loc_0015B0
	cmp.b      ($a01c0b).l, d0
	beq.s      loc_0015E0
	tst.b      ($a01c0b).l
	bne.s      loc_0015DA
	move.b     d0, ($a01c0b).l
	move.w     #$0, ($a11100).l
	rts

loc_0015DA:	; $0015DA
	move.b     d0, ($a01c0c).l

loc_0015E0:	; $0015E0
	move.w     #$0, ($a11100).l

Play_SFX_Done:	; $0015E8
	rts

hange_Music_Tempo:	; $0015EA
	move.w     #$100, ($a11100).l

loc_0015F2:	; $0015F2
	btst       #$0, ($a11100).l
	bne.s      loc_0015F2
	move.b     d0, ($a01c08).l
	move.w     #$0, ($a11100).l
	rts

Pause_Game:	; $00160C
	nop
	tst.b      ($FFFFFE12).w
	beq.w      Pause_Unpause
	tst.w      ($FFFFF63A).w
	bne.s      loc_00162C
	move.b     ($FFFFF605).w, d0
	or.b       ($FFFFF607).w, d0
	andi.b     #$80, d0
	beq.w      Pause_NoPause

loc_00162C:	; $00162C
	move.w     #$1, ($FFFFF63A).w
	move.w     #$100, ($a11100).l

loc_00163A:	; $00163A
	btst       #$0, ($a11100).l
	bne.s      loc_00163A
	move.b     #$1, ($a01c10).l
	move.w     #$0, ($a11100).l

Pause_Loop:	; $001654
	move.b     #$10, ($FFFFF62A).w
	bsr.w      Wait_VSync
	tst.b      ($FFFFFFD1).w
	beq.s      Pause_NoSlowMo
	btst       #$6, ($FFFFF605).w
	beq.s      Pause_ChkFrameAdvance
	move.b     #$0, ($FFFFF600).w
	nop
	bra.s      Pause_ResumeMusic

Pause_ChkFrameAdvance:	; $001676
	btst       #$4, ($FFFFF604).w
	bne.s      Pause_FrameAdvance
	btst       #$5, ($FFFFF605).w
	bne.s      Pause_FrameAdvance

Pause_NoSlowMo:	; $001686
	cmpi.b     #$e, ($FFFFFE10).w
	bcs.s      Pause_ChkStart
	cmpi.b     #$12, ($FFFFFE10).w
	bhi.s      Pause_ChkStart
	tst.b      ($FFFFFF8B).w
	bpl.s      Pause_ChkStart
	btst       #$4, ($FFFFF605).w
	beq.s      Pause_ChkStart
	move.b     #$80, ($FFFFF600).w
	bra.s      Pause_ResumeMusic

Pause_ChkStart:	; $0016AC
	move.b     ($FFFFF605).w, d0
	or.b       ($FFFFF607).w, d0
	andi.b     #$80, d0
	beq.s      Pause_Loop

Pause_ResumeMusic:	; $0016BA
	move.w     #$100, ($a11100).l

loc_0016C2:	; $0016C2
	btst       #$0, ($a11100).l
	bne.s      loc_0016C2
	move.b     #$80, ($a01c10).l
	move.w     #$0, ($a11100).l

Pause_Unpause:	; $0016DC
	move.w     #$0, ($FFFFF63A).w

Pause_NoPause:	; $0016E2
	rts

Pause_FrameAdvance:	; $0016E4
	move.w     #$1, ($FFFFF63A).w
	move.w     #$100, ($a11100).l

loc_0016F2:	; $0016F2
	btst       #$0, ($a11100).l
	bne.s      loc_0016F2
	move.b     #$80, ($a01c10).l
	move.w     #$0, ($a11100).l
	rts

Plane_Map_To_VRAM:	; $00170E
	lea        ($c00000).l, a6
	move.l     #$800000, d4

loc_00171A:	; $00171A
	move.l     d0, $4(a6)
	move.w     d1, d3

loc_001720:	; $001720
	move.w     (a1)+, (a6)
	dbf        d3, loc_001720
	add.l      d4, d0
	dbf        d2, loc_00171A
	rts

Plane_Map_To_VRAM_2:	; $00172E
	lea        ($c00000).l, a6
	move.l     #$1000000, d4

loc_00173A:	; $00173A
	move.l     d0, $4(a6)
	move.w     d1, d3

loc_001740:	; $001740
	move.w     (a1)+, (a6)
	dbf        d3, loc_001740
	add.l      d4, d0
	dbf        d2, loc_00173A
	rts

_To_DMA_Queue:	; $00174E
	movea.l    ($FFFFFBFC).w, a1
	cmpa.w     #$fbfc, a1
	beq.s      _To_DMA_Queue_Done
	move.w     #$9300, d0
	move.b     d3, d0
	move.w     d0, (a1)+
	move.w     #$9400, d0
	lsr.w      #$8, d3
	move.b     d3, d0
	move.w     d0, (a1)+
	move.w     #$9500, d0
	lsr.l      #$1, d1
	move.b     d1, d0
	move.w     d0, (a1)+
	move.w     #$9600, d0
	lsr.l      #$8, d1
	move.b     d1, d0
	move.w     d0, (a1)+
	move.w     #$9700, d0
	lsr.l      #$8, d1
	andi.b     #$7f, d1
	move.b     d1, d0
	move.w     d0, (a1)+
	andi.l     #$ffff, d2
	lsl.l      #$2, d2
	lsr.w      #$2, d2
	swap       d2
	ori.l      #$40000080, d2
	move.l     d2, (a1)+
	move.l     a1, ($FFFFFBFC).w
	cmpa.w     #$fbfc, a1
	beq.s      _To_DMA_Queue_Done
	move.w     #$0, (a1)

_To_DMA_Queue_Done:	; $0017AE
	rts

Process_DMA_Queue:	; $0017B0
	lea        ($c00004).l, a5
	lea        ($FFFFFB00).w, a1

loc_0017BA:	; $0017BA
	move.w     (a1)+, d0
	beq.s      loc_0017D2
	move.w     d0, (a5)
	move.w     (a1)+, (a5)
	move.w     (a1)+, (a5)
	move.w     (a1)+, (a5)
	move.w     (a1)+, (a5)
	move.w     (a1)+, (a5)
	move.w     (a1)+, (a5)
	cmpa.w     #$fbfc, a1
	bne.s      loc_0017BA

loc_0017D2:	; $0017D2
	move.w     #$0, ($FFFFFB00).w
	move.l     #$fffffb00, ($FFFFFBFC).w
	rts

Nem_Decomp:	; $0017E2
	movem.l    d0-d7/a0-a1/a3-a5, -(sp)
	lea        ($18a4).l, a3
	lea        ($c00000).l, a4
	bra.s      Nem_Decomp_Main

Nem_Decomp_To_RAM:	; $0017F4
	movem.l    d0-d7/a0-a1/a3-a5, -(sp)
	lea        ($18ba).l, a3

Nem_Decomp_Main:	; $0017FE
	lea        ($FFFFAA00).w, a1
	move.w     (a0)+, d2
	lsl.w      #$1, d2
	bcc.s      loc_00180C
	adda.w     #$a, a3

loc_00180C:	; $00180C
	lsl.w      #$2, d2
	movea.w    d2, a5
	moveq      #$8, d3
	moveq      #$0, d2
	moveq      #$0, d4
	bsr.w      Nem_Build_Code_Table
	move.b     (a0)+, d5
	asl.w      #$8, d5
	move.b     (a0)+, d5
	move.w     #$10, d6
	bsr.s      Nem_Process_Compressed_Data
	movem.l    (sp)+, d0-d7/a0-a1/a3-a5
	rts

Nem_Process_Compressed_Data:	; $00182C
	move.w     d6, d7
	subq.w     #$8, d7
	move.w     d5, d1
	lsr.w      d7, d1
	cmpi.b     #$fc, d1
	bcc.s      Nem_PCD_InlineData
	andi.w     #$ff, d1
	add.w      d1, d1
	move.b     (a1, d1.w), d0
	ext.w      d0
	sub.w      d0, d6
	cmpi.w     #$9, d6
	bcc.s      loc_001854
	addq.w     #$8, d6
	asl.w      #$8, d5
	move.b     (a0)+, d5

loc_001854:	; $001854
	move.b     $1(a1, d1.w), d1
	move.w     d1, d0
	andi.w     #$f, d1
	andi.w     #$f0, d0

Nem_PCD_GetRepeatCount:	; $001862
	lsr.w      #$4, d0

Nem_PCD_WritePixel:	; $001864
	lsl.l      #$4, d4
	or.b       d1, d4
	subq.w     #$1, d3
	bne.s      Nem_PCD_WritePixel_Loop
	jmp        (a3)

Nem_PCD_NewRow:	; $00186E
	moveq      #$0, d4
	moveq      #$8, d3

Nem_PCD_WritePixel_Loop:	; $001872
	dbf        d0, Nem_PCD_WritePixel
	bra.s      Nem_Process_Compressed_Data

Nem_PCD_InlineData:	; $001878
	subq.w     #$6, d6
	cmpi.w     #$9, d6
	bcc.s      loc_001886
	addq.w     #$8, d6
	asl.w      #$8, d5
	move.b     (a0)+, d5

loc_001886:	; $001886
	subq.w     #$7, d6
	move.w     d5, d1
	lsr.w      d6, d1
	move.w     d1, d0
	andi.w     #$f, d1
	andi.w     #$70, d0
	cmpi.w     #$9, d6
	bcc.s      Nem_PCD_GetRepeatCount
	addq.w     #$8, d6
	asl.w      #$8, d5
	move.b     (a0)+, d5
	bra.s      Nem_PCD_GetRepeatCount

Nem_PCD_WriteRowToVDP:	; $0018A4
	move.l     d4, (a4)
	subq.w     #$1, a5
	move.w     a5, d4
	bne.s      Nem_PCD_NewRow
	rts

Nem_PCD_WriteRowToVDP_XOR:	; $0018AE
	eor.l      d4, d2
	move.l     d2, (a4)
	subq.w     #$1, a5
	move.w     a5, d4
	bne.s      Nem_PCD_NewRow
	rts

Nem_PCD_WriteRowToRAM:	; $0018BA
	move.l     d4, (a4)+
	subq.w     #$1, a5
	move.w     a5, d4
	bne.s      Nem_PCD_NewRow
	rts

Nem_PCD_WriteRowToRAM_XOR:	; $0018C4
	eor.l      d4, d2
	move.l     d2, (a4)+
	subq.w     #$1, a5
	move.w     a5, d4
	bne.s      Nem_PCD_NewRow
	rts

Nem_Build_Code_Table:	; $0018D0
	move.b     (a0)+, d0

Nem_BCT_ChkEnd:	; $0018D2
	cmpi.b     #$ff, d0
	bne.s      Nem_BCT_NewPalIndex
	rts

Nem_BCT_NewPalIndex:	; $0018DA
	move.w     d0, d7

Nem_BCT_Loop:	; $0018DC
	move.b     (a0)+, d0
	cmpi.b     #$80, d0
	bcc.s      Nem_BCT_ChkEnd
	move.b     d0, d1
	andi.w     #$f, d7
	andi.w     #$70, d1
	or.w       d1, d7
	andi.w     #$f, d0
	move.b     d0, d1
	lsl.w      #$8, d1
	or.w       d1, d7
	moveq      #$8, d1
	sub.w      d0, d1
	bne.s      Nem_BCT_ShortCode
	move.b     (a0)+, d0
	add.w      d0, d0
	move.w     d7, (a1, d0.w)
	bra.s      Nem_BCT_Loop

Nem_BCT_ShortCode:	; $00190A
	move.b     (a0)+, d0
	lsl.w      d1, d0
	add.w      d0, d0
	moveq      #$1, d5
	lsl.w      d1, d5
	subq.w     #$1, d5

Nem_BCT_ShortCode_Loop:	; $001916
	move.w     d7, (a1, d0.w)
	addq.w     #$2, d0
	dbf        d5, Nem_BCT_ShortCode_Loop
	bra.s      Nem_BCT_Loop

Load_PLC:	; $001922
	movem.l    a1-a2, -(sp)
	lea        ($12e0).l, a1
	add.w      d0, d0
	move.w     (a1, d0.w), d0
	lea        (a1, d0.w), a1
	lea        ($FFFFF680).w, a2

loc_00193A:	; $00193A
	tst.l      (a2)
	beq.s      loc_001942
	addq.w     #$6, a2
	bra.s      loc_00193A

loc_001942:	; $001942
	move.w     (a1)+, d0
	bmi.s      loc_00194E

loc_001946:	; $001946
	move.l     (a1)+, (a2)+
	move.w     (a1)+, (a2)+
	dbf        d0, loc_001946

loc_00194E:	; $00194E
	movem.l    (sp)+, a1-a2
	rts

Load_PLC_Raw:	; $001954
	lea        ($FFFFF680).w, a2

loc_001958:	; $001958
	tst.l      (a2)
	beq.s      loc_001960
	addq.w     #$6, a2
	bra.s      loc_001958

loc_001960:	; $001960
	move.w     (a1)+, d0
	bmi.s      loc_00196C

loc_001964:	; $001964
	move.l     (a1)+, (a2)+
	move.w     (a1)+, (a2)+
	dbf        d0, loc_001964

loc_00196C:	; $00196C
	rts

Load_PLC_2:	; $00196E
	movem.l    a1-a2, -(sp)
	lea        ($12e0).l, a1
	add.w      d0, d0
	move.w     (a1, d0.w), d0
	lea        (a1, d0.w), a1
	bsr.s      lear_Nem_Queue
	lea        ($FFFFF680).w, a2
	move.w     (a1)+, d0
	bmi.s      loc_001994

loc_00198C:	; $00198C
	move.l     (a1)+, (a2)+
	move.w     (a1)+, (a2)+
	dbf        d0, loc_00198C

loc_001994:	; $001994
	movem.l    (sp)+, a1-a2
	rts

lear_Nem_Queue:	; $00199A
	lea        ($FFFFF680).w, a2
	moveq      #$1f, d0

loc_0019A0:	; $0019A0
	clr.l      (a2)+
	dbf        d0, loc_0019A0
	rts

Process_Nem_Queue_Init:	; $0019A8
	tst.l      ($FFFFF680).w
	beq.s      loc_0019FE
	tst.w      ($FFFFF6F8).w
	bne.s      loc_0019FE
	movea.l    ($FFFFF680).w, a0
	lea        ($18a4).l, a3
	nop
	lea        ($FFFFAA00).w, a1
	move.w     (a0)+, d2
	bpl.s      loc_0019CC
	adda.w     #$a, a3

loc_0019CC:	; $0019CC
	andi.w     #$7fff, d2
	bsr.w      Nem_Build_Code_Table
	move.b     (a0)+, d5
	asl.w      #$8, d5
	move.b     (a0)+, d5
	moveq      #$10, d6
	moveq      #$0, d0
	move.l     a0, ($FFFFF680).w
	move.l     a3, ($FFFFF6E0).w
	move.l     d0, ($FFFFF6E4).w
	move.l     d0, ($FFFFF6E8).w
	move.l     d0, ($FFFFF6EC).w
	move.l     d5, ($FFFFF6F0).w
	move.l     d6, ($FFFFF6F4).w
	move.w     d2, ($FFFFF6F8).w

loc_0019FE:	; $0019FE
	rts

Process_Nem_Queue:	; $001A00
	tst.w      ($FFFFF6F8).w
	beq.w      Process_Nem_Queue_Done
	move.w     #$6, ($FFFFF6FA).w
	moveq      #$0, d0
	move.w     ($FFFFF684).w, d0
	addi.w     #$c0, ($FFFFF684).w
	bra.s      Process_Nem_Queue_Main

Process_Nem_Queue_2:	; $001A1C
	tst.w      ($FFFFF6F8).w
	beq.s      Process_Nem_Queue_Done
	move.w     #$3, ($FFFFF6FA).w
	moveq      #$0, d0
	move.w     ($FFFFF684).w, d0
	addi.w     #$60, ($FFFFF684).w

Process_Nem_Queue_Main:	; $001A34
	lea        ($c00004).l, a4
	lsl.l      #$2, d0
	lsr.w      #$2, d0
	ori.w      #$4000, d0
	swap       d0
	move.l     d0, (a4)
	subq.w     #$4, a4
	movea.l    ($FFFFF680).w, a0
	movea.l    ($FFFFF6E0).w, a3
	move.l     ($FFFFF6E4).w, d0
	move.l     ($FFFFF6E8).w, d1
	move.l     ($FFFFF6EC).w, d2
	move.l     ($FFFFF6F0).w, d5
	move.l     ($FFFFF6F4).w, d6
	lea        ($FFFFAA00).w, a1

Process_Nem_Queue_Loop:	; $001A68
	movea.w    #$8, a5
	bsr.w      Nem_PCD_NewRow
	subq.w     #$1, ($FFFFF6F8).w
	beq.s      Process_Nem_Queue_ShiftUp
	subq.w     #$1, ($FFFFF6FA).w
	bne.s      Process_Nem_Queue_Loop
	move.l     a0, ($FFFFF680).w
	move.l     a3, ($FFFFF6E0).w
	move.l     d0, ($FFFFF6E4).w
	move.l     d1, ($FFFFF6E8).w
	move.l     d2, ($FFFFF6EC).w
	move.l     d5, ($FFFFF6F0).w
	move.l     d6, ($FFFFF6F4).w

Process_Nem_Queue_Done:	; $001A98
	rts

Process_Nem_Queue_ShiftUp:	; $001A9A
	lea        ($FFFFF680).w, a0
	moveq      #$15, d0

loc_001AA0:	; $001AA0
	move.l     $6(a0), (a0)+
	dbf        d0, loc_001AA0
	rts
	lea        ($12e0).l, a1
	add.w      d0, d0
	move.w     (a1, d0.w), d0
	lea        (a1, d0.w), a1
	move.w     (a1)+, d1

Load_PLC_Immediate:	; $001ABC
	movea.l    (a1)+, a0
	moveq      #$0, d0
	move.w     (a1)+, d0
	lsl.l      #$2, d0
	lsr.w      #$2, d0
	ori.w      #$4000, d0
	swap       d0
	move.l     d0, ($c00004).l
	bsr.w      Nem_Decomp
	dbf        d1, Load_PLC_Immediate
	rts

ni_Decomp:	; $001ADC
	movem.l    d0-d7/a1-a5, -(sp)
	movea.w    d0, a3
	move.b     (a0)+, d0
	ext.w      d0
	movea.w    d0, a5
	move.b     (a0)+, d4
	lsl.b      #$3, d4
	movea.w    (a0)+, a2
	adda.w     a3, a2
	movea.w    (a0)+, a4
	adda.w     a3, a4
	move.b     (a0)+, d5
	asl.w      #$8, d5
	move.b     (a0)+, d5
	moveq      #$10, d6

ni_Decomp_Loop:	; $001AFC
	moveq      #$7, d0
	move.w     d6, d7
	sub.w      d0, d7
	move.w     d5, d1
	lsr.w      d7, d1
	andi.w     #$7f, d1
	move.w     d1, d2
	cmpi.w     #$40, d1
	bcc.s      loc_001B16
	moveq      #$6, d0
	lsr.w      #$1, d2

loc_001B16:	; $001B16
	bsr.w      ni_Decomp_FetchByte
	andi.w     #$f, d2
	lsr.w      #$4, d1
	add.w      d1, d1
	jmp        $1b72(pc, d1.w)

ni_Decomp_00:	; $001B26
	move.w     a2, (a1)+
	addq.w     #$1, a2
	dbf        d2, ni_Decomp_00
	bra.s      ni_Decomp_Loop

ni_Decomp_01:	; $001B30
	move.w     a4, (a1)+
	dbf        d2, ni_Decomp_01
	bra.s      ni_Decomp_Loop

ni_Decomp_100:	; $001B38
	bsr.w      ni_Decomp_FetchInlineValue

loc_001B3C:	; $001B3C
	move.w     d1, (a1)+
	dbf        d2, loc_001B3C
	bra.s      ni_Decomp_Loop

ni_Decomp_101:	; $001B44
	bsr.w      ni_Decomp_FetchInlineValue

loc_001B48:	; $001B48
	move.w     d1, (a1)+
	addq.w     #$1, d1
	dbf        d2, loc_001B48
	bra.s      ni_Decomp_Loop

ni_Decomp_110:	; $001B52
	bsr.w      ni_Decomp_FetchInlineValue

loc_001B56:	; $001B56
	move.w     d1, (a1)+
	subq.w     #$1, d1
	dbf        d2, loc_001B56
	bra.s      ni_Decomp_Loop

ni_Decomp_111:	; $001B60
	cmpi.w     #$f, d2
	beq.s      ni_Decomp_Done

loc_001B66:	; $001B66
	bsr.w      ni_Decomp_FetchInlineValue
	move.w     d1, (a1)+
	dbf        d2, loc_001B66
	bra.s      ni_Decomp_Loop

ni_Decomp_Index:	; $001B72
	bra.s      ni_Decomp_00
	bra.s      ni_Decomp_00
	bra.s      ni_Decomp_01
	bra.s      ni_Decomp_01
	bra.s      ni_Decomp_100
	bra.s      ni_Decomp_101
	bra.s      ni_Decomp_110
	bra.s      ni_Decomp_111

ni_Decomp_Done:	; $001B82
	subq.w     #$1, a0
	cmpi.w     #$10, d6
	bne.s      loc_001B8C
	subq.w     #$1, a0

loc_001B8C:	; $001B8C
	move.w     a0, d0
	lsr.w      #$1, d0
	bcc.s      loc_001B94
	addq.w     #$1, a0

loc_001B94:	; $001B94
	movem.l    (sp)+, d0-d7/a1-a5
	rts

ni_Decomp_FetchInlineValue:	; $001B9A
	move.w     a3, d3
	move.b     d4, d1
	add.b      d1, d1
	bcc.s      loc_001BAC
	subq.w     #$1, d6
	btst       d6, d5
	beq.s      loc_001BAC
	ori.w      #$8000, d3

loc_001BAC:	; $001BAC
	add.b      d1, d1
	bcc.s      loc_001BBA
	subq.w     #$1, d6
	btst       d6, d5
	beq.s      loc_001BBA
	addi.w     #$4000, d3

loc_001BBA:	; $001BBA
	add.b      d1, d1
	bcc.s      loc_001BC8
	subq.w     #$1, d6
	btst       d6, d5
	beq.s      loc_001BC8
	addi.w     #$2000, d3

loc_001BC8:	; $001BC8
	add.b      d1, d1
	bcc.s      loc_001BD6
	subq.w     #$1, d6
	btst       d6, d5
	beq.s      loc_001BD6
	ori.w      #$1000, d3

loc_001BD6:	; $001BD6
	add.b      d1, d1
	bcc.s      loc_001BE4
	subq.w     #$1, d6
	btst       d6, d5
	beq.s      loc_001BE4
	ori.w      #$800, d3

loc_001BE4:	; $001BE4
	move.w     d5, d1
	move.w     d6, d7
	sub.w      a5, d7
	bcc.s      loc_001C14
	move.w     d7, d6
	addi.w     #$10, d6
	neg.w      d7
	lsl.w      d7, d1
	move.b     (a0), d5
	rol.b      d7, d5
	add.w      d7, d7
	and.w      $1c28(pc, d7.w), d5
	add.w      d5, d1

loc_001C02:	; $001C02
	move.w     a5, d0
	add.w      d0, d0
	and.w      $1c28(pc, d0.w), d1
	add.w      d3, d1
	move.b     (a0)+, d5
	lsl.w      #$8, d5
	move.b     (a0)+, d5
	rts

loc_001C14:	; $001C14
	beq.s      loc_001C26
	lsr.w      d7, d1
	move.w     a5, d0
	add.w      d0, d0
	and.w      $1c28(pc, d0.w), d1
	add.w      d3, d1
	move.w     a5, d0
	bra.s      ni_Decomp_FetchByte

loc_001C26:	; $001C26
	moveq      #$10, d6
	bra.s      loc_001C02

ni_Decomp_Masks:	; $001C2A
	dc.w $0001,$0003,$0007,$000F,$001F,$003F,$007F,$00FF
	dc.w $01FF,$03FF,$07FF,$0FFF,$1FFF,$3FFF,$7FFF,$FFFF

ni_Decomp_FetchByte:	; $001C4A
	sub.w      d0, d6
	cmpi.w     #$9, d6
	bcc.s      loc_001C58
	addq.w     #$8, d6
	asl.w      #$8, d5
	move.b     (a0)+, d5

loc_001C58:	; $001C58
	rts

Kos_Decomp:	; $001C5A
	subq.l     #$2, sp
	move.b     (a0)+, $1(sp)
	move.b     (a0)+, (sp)
	move.w     (sp), d5
	moveq      #$f, d4

Kos_Decomp_Loop:	; $001C66
	lsr.w      #$1, d5
	move       sr, d6
	dbf        d4, Kos_Decomp_ChkBit
	move.b     (a0)+, $1(sp)
	move.b     (a0)+, (sp)
	move.w     (sp), d5
	moveq      #$f, d4

Kos_Decomp_ChkBit:	; $001C78
	move       d6, ccr
	bcc.s      Kos_Decomp_Match
	move.b     (a0)+, (a1)+
	bra.s      Kos_Decomp_Loop

Kos_Decomp_Match:	; $001C80
	moveq      #$0, d3
	lsr.w      #$1, d5
	move       sr, d6
	dbf        d4, Kos_Decomp_ChkBit2
	move.b     (a0)+, $1(sp)
	move.b     (a0)+, (sp)
	move.w     (sp), d5
	moveq      #$f, d4

Kos_Decomp_ChkBit2:	; $001C94
	move       d6, ccr
	bcs.s      Kos_Decomp_FullMatch
	lsr.w      #$1, d5
	dbf        d4, loc_001CA8
	move.b     (a0)+, $1(sp)
	move.b     (a0)+, (sp)
	move.w     (sp), d5
	moveq      #$f, d4

loc_001CA8:	; $001CA8
	roxl.w     #$1, d3
	lsr.w      #$1, d5
	dbf        d4, loc_001CBA
	move.b     (a0)+, $1(sp)
	move.b     (a0)+, (sp)
	move.w     (sp), d5
	moveq      #$f, d4

loc_001CBA:	; $001CBA
	roxl.w     #$1, d3
	addq.w     #$1, d3
	moveq      #-1, d2
	move.b     (a0)+, d2
	bra.s      Kos_Decomp_MatchLoop

Kos_Decomp_FullMatch:	; $001CC4
	move.b     (a0)+, d0
	move.b     (a0)+, d1
	moveq      #-1, d2
	move.b     d1, d2
	lsl.w      #$5, d2
	move.b     d0, d2
	andi.w     #$7, d1
	beq.s      Kos_Decomp_FullMatch2
	move.b     d1, d3
	addq.w     #$1, d3

Kos_Decomp_MatchLoop:	; $001CDA
	move.b     (a1, d2.w), d0
	move.b     d0, (a1)+
	dbf        d3, Kos_Decomp_MatchLoop
	bra.s      Kos_Decomp_Loop

Kos_Decomp_FullMatch2:	; $001CE6
	move.b     (a0)+, d1
	beq.s      Kos_Decomp_Done
	cmpi.b     #$1, d1
	beq.w      Kos_Decomp_Loop
	move.b     d1, d3
	bra.s      Kos_Decomp_MatchLoop

Kos_Decomp_Done:	; $001CF6
	addq.l     #$2, sp
	rts

Queue_Kos_Module:	; $001CFA
	lea        ($FFFFFF64).w, a2
	tst.l      (a2)
	beq.s      Process_Kos_Module_Queue_Init
	addq.w     #$6, a2

loc_001D04:	; $001D04
	tst.l      (a2)
	beq.s      loc_001D0C
	addq.w     #$6, a2
	bra.s      loc_001D04

loc_001D0C:	; $001D0C
	move.l     a1, (a2)+
	move.w     d2, (a2)+
	rts

Process_Kos_Module_Queue_Init:	; $001D12
	move.w     (a1)+, d3
	cmpi.w     #$a000, d3
	bne.s      loc_001D1E
	move.w     #$8000, d3

loc_001D1E:	; $001D1E
	lsr.w      #$1, d3
	move.w     d3, d0
	rol.w      #$5, d0
	andi.w     #$1f, d0
	move.b     d0, ($FFFFFF60).w
	andi.l     #$7ff, d3
	bne.s      loc_001D3E
	subq.b     #$1, ($FFFFFF60).w
	move.l     #$800, d3

loc_001D3E:	; $001D3E
	move.w     d3, ($FFFFFF62).w
	move.w     d2, ($FFFFFF68).w
	move.l     a1, ($FFFFFF64).w
	addq.b     #$1, ($FFFFFF60).w
	rts

Process_Kos_Module_Queue:	; $001D50
	tst.b      ($FFFFFF60).w
	bne.s      loc_001D58

loc_001D56:	; $001D56
	rts

loc_001D58:	; $001D58
	bmi.s      loc_001D76
	cmpi.w     #$4, ($FFFFFF0E).w
	bcc.s      loc_001D56
	movea.l    ($FFFFFF64).w, a1
	lea        ($FFFFD000).w, a2
	bsr.w      Queue_Kos
	ori.b      #$80, ($FFFFFF60).w
	rts

loc_001D76:	; $001D76
	tst.w      ($FFFFFF0E).w
	bne.s      loc_001D56
	andi.b     #$7f, ($FFFFFF60).w
	move.l     #$800, d3
	subq.b     #$1, ($FFFFFF60).w
	bne.s      loc_001D92
	move.w     ($FFFFFF62).w, d3

loc_001D92:	; $001D92
	move.w     ($FFFFFF68).w, d2
	move.w     d2, d0
	add.w      d3, d0
	add.w      d3, d0
	move.w     d0, ($FFFFFF68).w
	move.l     ($FFFFFF64).w, d0
	move.l     ($FFFFFF40).w, d1
	sub.l      d1, d0
	andi.l     #$f, d0
	add.l      d0, d1
	move.l     d1, ($FFFFFF64).w
	move.l     #$ffffd000, d1
	andi.l     #$ffffff, d1
	jsr        ($174e).l
	tst.b      ($FFFFFF60).w
	bne.s      loc_001DFE
	lea        ($FFFFFF64).w, a0
	lea        ($FFFFFF6A).w, a1
	move.l     (a1)+, (a0)+
	move.w     (a1)+, (a0)+
	move.l     (a1)+, (a0)+
	move.w     (a1)+, (a0)+
	move.l     (a1)+, (a0)+
	move.w     (a1)+, (a0)+
	move.l     #$0, (a0)+
	move.w     #$0, (a0)+
	move.l     ($FFFFFF64).w, d0
	beq.s      loc_001DFE
	movea.l    d0, a1
	move.w     ($FFFFFF68).w, d2
	jmp        ($1d12).l

loc_001DFE:	; $001DFE
	rts

Queue_Kos:	; $001E00
	move.w     ($FFFFFF0E).w, d0
	lsl.w      #$3, d0
	lea        ($FFFFFF40).w, a3
	move.l     a1, (a3, d0.w)
	move.l     a2, $4(a3, d0.w)
	addq.w     #$1, ($FFFFFF0E).w
	rts

Set_Kos_Bookmark:	; $001E18
	tst.w      ($FFFFFF0E).w
	bpl.s      loc_001E40
	move.l     $42(sp), d0
	cmpi.l     #$1e4e, d0
	bcs.s      loc_001E40
	cmpi.l     #$1f22, d0
	bcc.s      loc_001E40
	move.l     $42(sp), ($FFFFFF3A).w
	move.l     #$1f34, $42(sp)

loc_001E40:	; $001E40
	rts

Process_Kos_Queue:	; $001E42
	tst.w      ($FFFFFF0E).w
	beq.w      Process_Kos_Queue_Done
	bmi.w      Restore_Kos_Bookmark

Process_Kos_Queue_Main:	; $001E4E
	ori.w      #$8000, ($FFFFFF0E).w
	movea.l    ($FFFFFF40).w, a0
	movea.l    ($FFFFFF44).w, a1
	lea        ($FFFFFF3E).w, a2
	move.b     (a0)+, $1(a2)
	move.b     (a0)+, (a2)
	move.w     (a2), d5
	moveq      #$f, d4

Process_Kos_Queue_Loop:	; $001E6A
	lsr.w      #$1, d5
	move       sr, d6
	dbf        d4, Process_Kos_Queue_ChkBit
	move.b     (a0)+, $1(a2)
	move.b     (a0)+, (a2)
	move.w     (a2), d5
	moveq      #$f, d4

Process_Kos_Queue_ChkBit:	; $001E7C
	move       d6, ccr
	bcc.s      Process_Kos_Queue_RLE
	move.b     (a0)+, (a1)+
	bra.s      Process_Kos_Queue_Loop

Process_Kos_Queue_RLE:	; $001E84
	moveq      #$0, d3
	lsr.w      #$1, d5
	move       sr, d6
	dbf        d4, Process_Kos_Queue_ChkBit2
	move.b     (a0)+, $1(a2)
	move.b     (a0)+, (a2)
	move.w     (a2), d5
	moveq      #$f, d4

Process_Kos_Queue_ChkBit2:	; $001E98
	move       d6, ccr
	bcs.s      Process_Kos_Queue_SeparateRLE
	lsr.w      #$1, d5
	dbf        d4, loc_001EAC
	move.b     (a0)+, $1(a2)
	move.b     (a0)+, (a2)
	move.w     (a2), d5
	moveq      #$f, d4

loc_001EAC:	; $001EAC
	roxl.w     #$1, d3
	lsr.w      #$1, d5
	dbf        d4, loc_001EBE
	move.b     (a0)+, $1(a2)
	move.b     (a0)+, (a2)
	move.w     (a2), d5
	moveq      #$f, d4

loc_001EBE:	; $001EBE
	roxl.w     #$1, d3
	addq.w     #$1, d3
	moveq      #-1, d2
	move.b     (a0)+, d2
	bra.s      Process_Kos_Queue_RLELoop

Process_Kos_Queue_SeparateRLE:	; $001EC8
	move.b     (a0)+, d0
	move.b     (a0)+, d1
	moveq      #-1, d2
	move.b     d1, d2
	lsl.w      #$5, d2
	move.b     d0, d2
	andi.w     #$7, d1
	beq.s      Process_Kos_Queue_SeparateRLE2
	move.b     d1, d3
	addq.w     #$1, d3

Process_Kos_Queue_RLELoop:	; $001EDE
	move.b     (a1, d2.w), d0
	move.b     d0, (a1)+
	dbf        d3, Process_Kos_Queue_RLELoop
	bra.s      Process_Kos_Queue_Loop

Process_Kos_Queue_SeparateRLE2:	; $001EEA
	move.b     (a0)+, d1
	beq.s      Process_Kos_Queue_EndReached
	cmpi.b     #$1, d1
	beq.w      Process_Kos_Queue_Loop
	move.b     d1, d3
	bra.s      Process_Kos_Queue_RLELoop

Process_Kos_Queue_EndReached:	; $001EFA
	move.l     a0, ($FFFFFF40).w
	move.l     a1, ($FFFFFF44).w
	andi.w     #$7fff, ($FFFFFF0E).w
	subq.w     #$1, ($FFFFFF0E).w
	beq.s      Process_Kos_Queue_Done
	lea        ($FFFFFF40).w, a0
	lea        ($FFFFFF48).w, a1
	move.l     (a1)+, (a0)+
	move.l     (a1)+, (a0)+
	move.l     (a1)+, (a0)+
	move.l     (a1)+, (a0)+
	move.l     (a1)+, (a0)+
	move.l     (a1)+, (a0)+

Process_Kos_Queue_Done:	; $001F22
	rts

Restore_Kos_Bookmark:	; $001F24
	movem.l    ($FFFFFF10).w, d0-d6/a0-a2
	move.l     ($FFFFFF3A).w, -(sp)
	move.w     ($FFFFFF38).w, -(sp)
	rte

kup_Kos_Registers:	; $001F34
	move       sr, ($FFFFFF38).w
	movem.l    d0-d6/a0-a2, ($FFFFFF10).w
	rts

Wait_VSync:	; $001F40
	move       #$2300, sr

loc_001F44:	; $001F44
	tst.b      ($FFFFF62A).w
	bne.s      loc_001F44
	rts

Random_Number:	; $001F4C
	move.l     ($FFFFF636).w, d1
	bne.s      loc_001F58
	move.l     #$2a6d365a, d1

loc_001F58:	; $001F58
	move.l     d1, d0
	asl.l      #$2, d1
	add.l      d0, d1
	asl.l      #$3, d1
	add.l      d0, d1
	move.w     d1, d0
	swap       d1
	add.w      d1, d0
	move.w     d0, d1
	swap       d1
	move.l     d1, ($FFFFF636).w
	rts

GetSineCosine:	; $001F72
	andi.w     #$ff, d0
	add.w      d0, d0
	addi.w     #$80, d0
	move.w     $1f8a(pc, d0.w), d1
	subi.w     #$80, d0
	move.w     $1f8a(pc, d0.w), d0
	rts

SineTable:	; $001F8A
	dc.w $0000,$0006,$000C,$0012,$0019,$001F,$0025,$002B
	dc.w $0031,$0038,$003E,$0044,$004A,$0050,$0056,$005C
	dc.w $0061,$0067,$006D,$0073,$0078,$007E,$0083,$0088
	dc.w $008E,$0093,$0098,$009D,$00A2,$00A7,$00AB,$00B0
	dc.w $00B5,$00B9,$00BD,$00C1,$00C5,$00C9,$00CD,$00D1
	dc.w $00D4,$00D8,$00DB,$00DE,$00E1,$00E4,$00E7,$00EA
	dc.w $00EC,$00EE,$00F1,$00F3,$00F4,$00F6,$00F8,$00F9
	dc.w $00FB,$00FC,$00FD,$00FE,$00FE,$00FF,$00FF,$00FF
	dc.w $0100,$00FF,$00FF,$00FF,$00FE,$00FE,$00FD,$00FC
	dc.w $00FB,$00F9,$00F8,$00F6,$00F4,$00F3,$00F1,$00EE
	dc.w $00EC,$00EA,$00E7,$00E4,$00E1,$00DE,$00DB,$00D8
	dc.w $00D4,$00D1,$00CD,$00C9,$00C5,$00C1,$00BD,$00B9
	dc.w $00B5,$00B0,$00AB,$00A7,$00A2,$009D,$0098,$0093
	dc.w $008E,$0088,$0083,$007E,$0078,$0073,$006D,$0067
	dc.w $0061,$005C,$0056,$0050,$004A,$0044,$003E,$0038
	dc.w $0031,$002B,$0025,$001F,$0019,$0012,$000C,$0006
	dc.w $0000,$FFFA,$FFF4,$FFEE,$FFE7,$FFE1,$FFDB,$FFD5
	dc.w $FFCF,$FFC8,$FFC2,$FFBC,$FFB6,$FFB0,$FFAA,$FFA4
	dc.w $FF9F,$FF99,$FF93,$FF8B,$FF88,$FF82,$FF7D,$FF78
	dc.w $FF72,$FF6D,$FF68,$FF63,$FF5E,$FF59,$FF55,$FF50
	dc.w $FF4B,$FF47,$FF43,$FF3F,$FF3B,$FF37,$FF33,$FF2F
	dc.w $FF2C,$FF28,$FF25,$FF22,$FF1F,$FF1C,$FF19,$FF16
	dc.w $FF14,$FF12,$FF0F,$FF0D,$FF0C,$FF0A,$FF08,$FF07
	dc.w $FF05,$FF04,$FF03,$FF02,$FF02,$FF01,$FF01,$FF01
	dc.w $FF00,$FF01,$FF01,$FF01,$FF02,$FF02,$FF03,$FF04
	dc.w $FF05,$FF07,$FF08,$FF0A,$FF0C,$FF0D,$FF0F,$FF12
	dc.w $FF14,$FF16,$FF19,$FF1C,$FF1F,$FF22,$FF25,$FF28
	dc.w $FF2C,$FF2F,$FF33,$FF37,$FF3B,$FF3F,$FF43,$FF47
	dc.w $FF4B,$FF50,$FF55,$FF59,$FF5E,$FF63,$FF68,$FF6D
	dc.w $FF72,$FF78,$FF7D,$FF82,$FF88,$FF8B,$FF93,$FF99
	dc.w $FF9F,$FFA4,$FFAA,$FFB0,$FFB6,$FFBC,$FFC2,$FFC8
	dc.w $FFCF,$FFD5,$FFDB,$FFE1,$FFE7,$FFEE,$FFF4,$FFFA
	dc.w $0000,$0006,$000C,$0012,$0019,$001F,$0025,$002B
	dc.w $0031,$0038,$003E,$0044,$004A,$0050,$0056,$005C
	dc.w $0061,$0067,$006D,$0073,$0078,$007E,$0083,$0088
	dc.w $008E,$0093,$0098,$009D,$00A2,$00A7,$00AB,$00B0
	dc.w $00B5,$00B9,$00BD,$00C1,$00C5,$00C9,$00CD,$00D1
	dc.w $00D4,$00D8,$00DB,$00DE,$00E1,$00E4,$00E7,$00EA
	dc.w $00EC,$00EE,$00F1,$00F3,$00F4,$00F6,$00F8,$00F9
	dc.w $00FB,$00FC,$00FD,$00FE,$00FE,$00FF,$00FF,$00FF

GetArcTan:	; $00220A
	movem.l    d3-d4, -(sp)
	moveq      #$0, d3
	moveq      #$0, d4
	move.w     d1, d3
	move.w     d2, d4
	or.w       d3, d4
	beq.s      GetArcTan_Zero
	move.w     d2, d4
	tst.w      d3
	bpl.s      loc_002222
	neg.w      d3

loc_002222:	; $002222
	tst.w      d4
	bpl.s      loc_002228
	neg.w      d4

loc_002228:	; $002228
	cmp.w      d3, d4
	bcc.s      loc_002238
	lsl.l      #$8, d4
	divu.w     d3, d4
	moveq      #$0, d0
	move.b     $2266(pc, d4.w), d0
	bra.s      loc_002242

loc_002238:	; $002238
	lsl.l      #$8, d3
	divu.w     d4, d3
	moveq      #$40, d0
	sub.b      $2266(pc, d3.w), d0

loc_002242:	; $002242
	tst.w      d1
	bpl.s      loc_00224C
	neg.w      d0
	addi.w     #$80, d0

loc_00224C:	; $00224C
	tst.w      d2
	bpl.s      loc_002256
	neg.w      d0
	addi.w     #$100, d0

loc_002256:	; $002256
	movem.l    (sp)+, d3-d4
	rts

GetArcTan_Zero:	; $00225C
	move.w     #$40, d0
	movem.l    (sp)+, d3-d4
	rts

rcTanTable:	; $002266
	dc.w $0000,$0000,$0101,$0101,$0101,$0202,$0202,$0202
	dc.w $0303,$0303,$0303,$0304,$0404,$0404,$0405,$0505
	dc.w $0505,$0506,$0606,$0606,$0606,$0707,$0707,$0707
	dc.w $0808,$0808,$0808,$0809,$0909,$0909,$090A,$0A0A
	dc.w $0A0A,$0A0A,$0B0B,$0B0B,$0B0B,$0B0C,$0C0C,$0C0C
	dc.w $0C0C,$0D0D,$0D0D,$0D0D,$0D0E,$0E0E,$0E0E,$0E0E
	dc.w $0F0F,$0F0F,$0F0F,$0F10,$1010,$1010,$1010,$1111
	dc.w $1111,$1111,$1111,$1212,$1212,$1212,$1213,$1313
	dc.w $1313,$1313,$1314,$1414,$1414,$1414,$1415,$1515
	dc.w $1515,$1515,$1515,$1616,$1616,$1616,$1616,$1717
	dc.w $1717,$1717,$1717,$1718,$1818,$1818,$1818,$1818
	dc.w $1919,$1919,$1919,$1919,$1919,$1A1A,$1A1A,$1A1A
	dc.w $1A1A,$1A1B,$1B1B,$1B1B,$1B1B,$1B1B,$1B1C,$1C1C
	dc.w $1C1C,$1C1C,$1C1C,$1C1C,$1D1D,$1D1D,$1D1D,$1D1D
	dc.w $1D1D,$1D1E,$1E1E,$1E1E,$1E1E,$1E1E,$1E1E,$1F1F
	dc.w $1F1F,$1F1F,$1F1F,$1F1F,$1F1F,$2020,$2020,$2020
	dc.w $2000

nPal_Load:	; $002368
	bsr.w      SuperSonic_PalCycle
	moveq      #$0, d2
	moveq      #$0, d0
	move.w     ($FFFFFE10).w, d0
	ror.b      #$1, d0
	lsr.w      #$6, d0
	move.w     $2382(pc, d0.w), d0
	jmp        $2382(pc, d0.w)
	rts

OffsAnPal:	; $002382
	dc.w $0062,$0120,$01D8,$0226,$0060,$0060,$0228,$0228
	dc.w $02E4,$02E4,$02E6,$02E6,$03A0,$03A8,$0060,$0060
	dc.w $0060,$0060,$03DE,$0436,$0060,$0060,$0060,$0060
	dc.w $0060,$0060,$0060,$0060,$0060,$0060,$0438,$0438
	dc.w $0060,$0060,$04A2,$04A2,$04D8,$04D8,$0060,$0060
	dc.w $0060,$0060,$0060,$0060,$0060,$0060,$0060,$0060

nPal_None:	; $0023E2
	rts

nPal_AIZ1:	; $0023E4
	move.b     ($FFFFF72E).w, d0
	bne.s      loc_002444
	subq.w     #$1, ($FFFFF634).w
	bpl.s      loc_002442
	move.w     #$7, ($FFFFF634).w
	move.w     ($FFFFF632).w, d0
	addq.w     #$8, ($FFFFF632).w
	andi.w     #$18, d0
	lea        ($28b8).l, a0
	move.l     (a0, d0.w), ($FFFFFC56).w
	move.l     $4(a0, d0.w), ($FFFFFC5A).w
	tst.b      ($FFFFF650).w
	bne.s      loc_002442
	move.w     ($FFFFF652).w, d0
	addq.w     #$6, ($FFFFF652).w
	cmpi.w     #$30, ($FFFFF652).w
	bcs.s      loc_002430
	move.w     #$0, ($FFFFF652).w

loc_002430:	; $002430
	lea        ($29b8).l, a0
	move.l     (a0, d0.w), ($FFFFFC78).w
	move.w     $4(a0, d0.w), ($FFFFFC7C).w

loc_002442:	; $002442
	rts

loc_002444:	; $002444
	subq.w     #$1, ($FFFFF634).w
	bpl.s      loc_0024A0
	move.w     #$9, ($FFFFF634).w
	move.w     ($FFFFF632).w, d0
	addq.w     #$8, ($FFFFF632).w
	cmpi.w     #$50, ($FFFFF632).w
	bcs.s      loc_002466
	move.w     #$0, ($FFFFF632).w

loc_002466:	; $002466
	lea        ($28d8).l, a0
	move.l     (a0, d0.w), ($FFFFFC64).w
	move.l     $4(a0, d0.w), ($FFFFFC68).w
	move.w     ($FFFFF652).w, d0
	addq.w     #$6, ($FFFFF652).w
	cmpi.w     #$3c, ($FFFFF652).w
	bcs.s      loc_00248E
	move.w     #$0, ($FFFFF652).w

loc_00248E:	; $00248E
	lea        ($2958).l, a0
	move.l     (a0, d0.w), ($FFFFFC7A).w
	move.w     $4(a0, d0.w), ($FFFFFC7E).w

loc_0024A0:	; $0024A0
	rts

nPal_AIZ2:	; $0024A2
	subq.w     #$1, ($FFFFF634).w
	bpl.s      loc_00251C
	move.w     #$5, ($FFFFF634).w
	move.w     ($FFFFF632).w, d0
	addq.w     #$8, ($FFFFF632).w
	andi.w     #$18, d0
	lea        ($29e8).l, a0
	move.l     (a0, d0.w), ($FFFFFC78).w
	move.l     $4(a0, d0.w), ($FFFFFC7C).w
	move.w     ($FFFFF652).w, d0
	addq.w     #$6, ($FFFFF652).w
	cmpi.w     #$30, ($FFFFF652).w
	bcs.s      loc_0024E2
	move.w     #$0, ($FFFFF652).w

loc_0024E2:	; $0024E2
	lea        ($2a08).l, a0
	cmpi.w     #$3800, ($FFFFEE78).w
	bcs.s      loc_0024F6
	lea        ($2a38).l, a0

loc_0024F6:	; $0024F6
	move.w     (a0, d0.w), ($FFFFFC48).w
	move.w     $2(a0, d0.w), ($FFFFFC50).w
	move.w     $4(a0, d0.w), ($FFFFFC76).w
	move.w     #$a0e, ($FFFFFC5C).w
	cmpi.w     #$1c0, ($FFFFEE78).w
	bcc.s      loc_00251C
	move.w     $4(a0, d0.w), ($FFFFFC5C).w

loc_00251C:	; $00251C
	subq.w     #$1, ($FFFFF658).w
	bpl.s      loc_002558
	move.w     #$1, ($FFFFF658).w
	move.w     ($FFFFF654).w, d0
	addq.w     #$2, ($FFFFF654).w
	cmpi.w     #$34, ($FFFFF654).w
	bcs.s      loc_00253E
	move.w     #$0, ($FFFFF654).w

loc_00253E:	; $00253E
	lea        ($2a68).l, a0
	cmpi.w     #$3800, ($FFFFEE78).w
	bcs.s      loc_002552
	lea        ($2a9c).l, a0

loc_002552:	; $002552
	move.w     (a0, d0.w), ($FFFFFC62).w

loc_002558:	; $002558
	rts

nPal_HCZ1:	; $00255A
	subq.w     #$1, ($FFFFF634).w
	bpl.s      loc_0025A6
	move.w     #$7, ($FFFFF634).w
	tst.b      ($FFFFF650).w
	beq.s      loc_002572
	move.w     #$0, ($FFFFF634).w

loc_002572:	; $002572
	lea        ($2ad0).l, a0
	move.w     ($FFFFF632).w, d0
	addq.w     #$8, ($FFFFF632).w
	cmpi.w     #$20, ($FFFFF632).w
	bcs.s      loc_00258E
	move.w     #$0, ($FFFFF632).w

loc_00258E:	; $00258E
	move.l     (a0, d0.w), ($FFFFFC46).w
	move.l     $4(a0, d0.w), ($FFFFFC4A).w
	move.l     (a0, d0.w), ($FFFFF0C6).w
	move.l     $4(a0, d0.w), ($FFFFF0CA).w

loc_0025A6:	; $0025A6
	rts

nPal_HCZ2:	; $0025A8
	rts

nPal_CNZ:	; $0025AA
	subq.w     #$1, ($FFFFF634).w
	bpl.s      loc_0025F0
	move.w     #$3, ($FFFFF634).w
	lea        ($2af0).l, a0
	move.w     ($FFFFF632).w, d0
	addq.w     #$6, ($FFFFF632).w
	cmpi.w     #$60, ($FFFFF632).w
	bcs.s      loc_0025D2
	move.w     #$0, ($FFFFF632).w

loc_0025D2:	; $0025D2
	move.l     (a0, d0.w), ($FFFFFC72).w
	move.w     $4(a0, d0.w), ($FFFFFC76).w
	lea        ($2c44).l, a0
	move.l     (a0, d0.w), ($FFFFF0F2).w
	move.w     $4(a0, d0.w), ($FFFFF0F6).w

loc_0025F0:	; $0025F0
	lea        ($2b50).l, a0
	move.w     ($FFFFF652).w, d0
	addq.w     #$6, ($FFFFF652).w
	cmpi.w     #$b4, ($FFFFF652).w
	bcs.s      loc_00260C
	move.w     #$0, ($FFFFF652).w

loc_00260C:	; $00260C
	move.l     (a0, d0.w), ($FFFFFC52).w
	move.w     $4(a0, d0.w), ($FFFFFC56).w
	lea        ($2ca4).l, a0
	move.l     (a0, d0.w), ($FFFFF0D2).w
	move.w     $4(a0, d0.w), ($FFFFF0D6).w
	subq.w     #$1, ($FFFFF658).w
	bpl.s      loc_002664
	move.w     #$2, ($FFFFF658).w
	lea        ($2c04).l, a0
	move.w     ($FFFFF654).w, d0
	addq.w     #$4, ($FFFFF654).w
	cmpi.w     #$40, ($FFFFF654).w
	bcs.s      loc_002652
	move.w     #$0, ($FFFFF654).w

loc_002652:	; $002652
	move.l     (a0, d0.w), ($FFFFFC4E).w
	lea        ($2c04).l, a0
	move.l     (a0, d0.w), ($FFFFF0CE).w

loc_002664:	; $002664
	rts

nPal_FBZ:	; $002666
	rts

nPal_ICZ:	; $002668
	subq.w     #$1, ($FFFFF634).w
	bpl.s      loc_002696
	move.w     #$5, ($FFFFF634).w
	lea        ($2d98).l, a0
	move.w     ($FFFFF632).w, d0
	addq.w     #$4, ($FFFFF632).w
	cmpi.w     #$40, ($FFFFF632).w
	bcs.s      loc_002690
	move.w     #$0, ($FFFFF632).w

loc_002690:	; $002690
	move.l     (a0, d0.w), ($FFFFFC5C).w

loc_002696:	; $002696
	subq.w     #$1, ($FFFFF658).w
	bpl.s      loc_0026CA
	move.w     #$9, ($FFFFF658).w
	lea        ($2dd8).l, a0
	move.w     ($FFFFF652).w, d0
	addq.w     #$4, ($FFFFF652).w
	cmpi.w     #$48, ($FFFFF652).w
	bcs.s      loc_0026BE
	move.w     #$0, ($FFFFF652).w

loc_0026BE:	; $0026BE
	tst.w      ($FFFFEEE8).w
	beq.s      loc_0026CA
	move.l     (a0, d0.w), ($FFFFFC7C).w

loc_0026CA:	; $0026CA
	subq.w     #$1, ($FFFFF65A).w
	bpl.s      loc_002720
	move.w     #$7, ($FFFFF65A).w
	lea        ($2e20).l, a0
	move.w     ($FFFFF654).w, d0
	addq.w     #$4, ($FFFFF654).w
	cmpi.w     #$18, ($FFFFF654).w
	bcs.s      loc_0026F2
	move.w     #$0, ($FFFFF654).w

loc_0026F2:	; $0026F2
	tst.w      ($FFFFEEE8).w
	beq.s      loc_0026FE
	move.l     (a0, d0.w), ($FFFFFC78).w

loc_0026FE:	; $0026FE
	lea        ($2e38).l, a0
	move.w     ($FFFFF656).w, d0
	addq.w     #$4, ($FFFFF656).w
	cmpi.w     #$40, ($FFFFF656).w
	bcs.s      loc_00271A
	move.w     #$0, ($FFFFF656).w

loc_00271A:	; $00271A
	move.l     (a0, d0.w), ($FFFFFC58).w

loc_002720:	; $002720
	rts

nPal_LBZ1:	; $002722
	lea        ($2e78).l, a0
	bra.s      loc_002730

nPal_LBZ2:	; $00272A
	lea        ($2e8a).l, a0

loc_002730:	; $002730
	subq.w     #$1, ($FFFFF634).w
	bpl.s      loc_00275E
	move.w     #$3, ($FFFFF634).w
	move.w     ($FFFFF632).w, d0
	addq.w     #$6, ($FFFFF632).w
	cmpi.w     #$12, ($FFFFF632).w
	bcs.s      loc_002752
	move.w     #$0, ($FFFFF632).w

loc_002752:	; $002752
	move.l     (a0, d0.w), ($FFFFFC50).w
	move.w     $4(a0, d0.w), ($FFFFFC54).w

loc_00275E:	; $00275E
	rts

nPal_LRZ1:	; $002760
	subq.w     #$1, ($FFFFF634).w
	bpl.s      loc_0027B6
	move.w     #$f, ($FFFFF634).w
	move.w     ($FFFFF632).w, d0
	addq.w     #$8, ($FFFFF632).w
	cmpi.w     #$80, ($FFFFF632).w
	bcs.s      loc_002782
	move.w     #$0, ($FFFFF632).w

loc_002782:	; $002782
	lea        ($2e9c).l, a0
	move.l     (a0, d0.w), ($FFFFFC42).w
	move.l     $4(a0, d0.w), ($FFFFFC46).w
	move.w     ($FFFFF652).w, d0
	addq.w     #$4, ($FFFFF652).w
	cmpi.w     #$1c, ($FFFFF652).w
	bcs.s      loc_0027AA
	move.w     #$0, ($FFFFF652).w

loc_0027AA:	; $0027AA
	lea        ($2f1c).l, a0
	move.l     (a0, d0.w), ($FFFFFC62).w

loc_0027B6:	; $0027B6
	rts

nPal_LRZ2:	; $0027B8
	rts

nPal_BPZ:	; $0027BA
	subq.w     #$1, ($FFFFF634).w
	bpl.s      loc_0027EE
	move.w     #$7, ($FFFFF634).w
	lea        ($2f40).l, a0
	move.w     ($FFFFF632).w, d0
	addq.w     #$6, ($FFFFF632).w
	cmpi.w     #$12, ($FFFFF632).w
	bcs.s      loc_0027E2
	move.w     #$0, ($FFFFF632).w

loc_0027E2:	; $0027E2
	move.l     (a0, d0.w), ($FFFFFC5A).w
	move.w     $4(a0, d0.w), ($FFFFFC5E).w

loc_0027EE:	; $0027EE
	subq.w     #$1, ($FFFFF658).w
	bpl.s      loc_002822
	move.w     #$11, ($FFFFF658).w
	lea        ($2f52).l, a0
	move.w     ($FFFFF652).w, d0
	addq.w     #$6, ($FFFFF652).w
	cmpi.w     #$7e, ($FFFFF652).w
	bcs.s      loc_002816
	move.w     #$0, ($FFFFF652).w

loc_002816:	; $002816
	move.l     (a0, d0.w), ($FFFFFC64).w
	move.w     $4(a0, d0.w), ($FFFFFC68).w

loc_002822:	; $002822
	rts

nPal_CGZ:	; $002824
	subq.w     #$1, ($FFFFF634).w
	bpl.s      loc_002858
	move.w     #$9, ($FFFFF634).w
	lea        ($2fd0).l, a0
	move.w     ($FFFFF632).w, d0
	addq.w     #$8, ($FFFFF632).w
	cmpi.w     #$50, ($FFFFF632).w
	bcs.s      loc_00284C
	move.w     #$0, ($FFFFF632).w

loc_00284C:	; $00284C
	move.l     (a0, d0.w), ($FFFFFC44).w
	move.l     $4(a0, d0.w), ($FFFFFC48).w

loc_002858:	; $002858
	rts

nPal_EMZ:	; $00285A
	subq.w     #$1, ($FFFFF634).w
	bpl.s      loc_002888
	move.w     #$7, ($FFFFF634).w
	lea        ($3020).l, a0
	move.w     ($FFFFF632).w, d0
	addq.w     #$2, ($FFFFF632).w
	cmpi.w     #$3c, ($FFFFF632).w
	bcs.s      loc_002882
	move.w     #$0, ($FFFFF632).w

loc_002882:	; $002882
	move.w     $4(a0, d0.w), ($FFFFFC5C).w

loc_002888:	; $002888
	subq.w     #$1, ($FFFFF658).w
	bpl.s      loc_0028B6
	move.w     #$1f, ($FFFFF658).w
	lea        ($305c).l, a0
	move.w     ($FFFFF652).w, d0
	addq.w     #$4, ($FFFFF652).w
	cmpi.w     #$34, ($FFFFF652).w
	bcs.s      loc_0028B0
	move.w     #$0, ($FFFFF652).w

loc_0028B0:	; $0028B0
	move.l     (a0, d0.w), ($FFFFFC72).w

loc_0028B6:	; $0028B6
	rts

nPal_PalAIZ1_1:	; $0028B8
	dc.w $0EE8,$0EE2,$0EA4,$0E64,$0EE2,$0EA4,$0E64,$0EE8
	dc.w $0EA4,$0E64,$0EE8,$0EE2,$0E64,$0EE8,$0EE2,$0EA4

nPal_PalAIZ1_3:	; $0028D8
	dc.w $0EEC,$0EEE,$0EE8,$0E40,$0EEC,$0EE8,$0EE8,$0EEE
	dc.w $0EEA,$0E86,$0EE8,$0EE8,$0EE8,$0E40,$0EE8,$0E86
	dc.w $0EE6,$0EEE,$0EE8,$0E40,$0EEA,$0EE8,$0EE8,$0EEE
	dc.w $0EE8,$0E86,$0EE8,$0EE8,$0EE8,$0E40,$0EE8,$0E86
	dc.w $0EE6,$0EEE,$0EE8,$0E40,$0EE8,$0EE8,$0EE8,$0EEE
	dc.w $0EEA,$0E86,$0EE8,$0EE8,$0EEC,$0E40,$0EE8,$0E86
	dc.w $0EEC,$0EEE,$0EE8,$0E40,$0EEC,$0EE8,$0EE8,$0EEE
	dc.w $0EEC,$0E86,$0EE8,$0EE8,$0EEC,$0E40,$0EE8,$0E86

nPal_PalAIZ1_4:	; $002958
	dc.w $0CEC,$0CEE,$0EEE,$0CEE,$0EEE,$0EEE,$0EEE,$0EEE
	dc.w $0EEE,$0EEE,$0EEE,$0EEE,$0EEE,$0EEE,$0EEE,$0EEE
	dc.w $0EEE,$0EEE,$0EEE,$0EEE,$0EEE,$0EE8,$0EEE,$0EEE
	dc.w $0EE8,$0EE8,$0EEE,$0EE8,$0EE8,$0EE8,$0EE8,$0EE8
	dc.w $0EE8,$0EE8,$0EE8,$0EE8,$0EE8,$0EE8,$0EE8,$0EE8
	dc.w $0EE8,$0AEC,$0EE8,$0AEC,$0CEC,$0AEC,$0CEC,$0CEC

nPal_PalAIZ1_2:	; $0029B8
	dc.w $0EA4,$0E60,$0EE2,$0EA4,$0EE8,$0EA4,$0E60,$0EE8
	dc.w $0EEE,$0E60,$0EE2,$0EE2,$0EE8,$0EA4,$0EA4,$0EE2
	dc.w $0E60,$0E60,$0EE2,$0E60,$0EEE,$0EE2,$0E60,$0EE8

nPal_PalAIZ2_1:	; $0029E8
	dc.w $0EE8,$0EE2,$0EC4,$0EA4,$0EE2,$0EC4,$0EA4,$0EE8
	dc.w $0EC4,$0EA4,$0EE8,$0EE2,$0EA4,$0EE8,$0EE2,$0EC4

nPal_PalAIZ2_2:	; $002A08
	dc.w $0024,$0044,$008E,$0026,$0046,$00AE,$0024,$0048
	dc.w $008E,$0026,$004A,$00AE,$0024,$004C,$008E,$0026
	dc.w $004A,$00AE,$0024,$0048,$008E,$0024,$0046,$008E

nPal_PalAIZ2_3:	; $002A38
	dc.w $0024,$0044,$000C,$0026,$0046,$000E,$0024,$0048
	dc.w $000C,$0026,$004A,$000E,$0024,$004C,$000C,$0026
	dc.w $004A,$000E,$0024,$0048,$000C,$0024,$0046,$000C

nPal_PalAIZ2_4:	; $002A68
	dc.w $006E,$006E,$006E,$006E,$028E,$04AE,$06AE,$08CE
	dc.w $08EE,$0AEE,$0AEE,$0AEE,$0AEE,$0AEE,$08EE,$08EE
	dc.w $08EE,$08EE,$08CE,$08CE,$08CE,$06AE,$06AE,$04AE
	dc.w $04AE,$028E

nPal_PalAIZ2_5:	; $002A9C
	dc.w $000C,$000C,$000C,$000C,$002C,$000E,$002E,$004E
	dc.w $006E,$008E,$008E,$008E,$008E,$008E,$006E,$004E
	dc.w $004E,$004E,$002E,$002E,$002E,$000E,$000E,$002C
	dc.w $002C,$002C

nPal_PalHCZ1:	; $002AD0
	dc.w $0EC8,$0EC0,$0EA0,$0E80,$0EC0,$0EA0,$0E80,$0EC8
	dc.w $0EA0,$0E80,$0EC8,$0EC0,$0E80,$0EC8,$0EC0,$0EA0

nPal_PalCNZ_1:	; $002AF0
	dc.w $0000,$0066,$00EE,$0022,$0044,$00CC,$0044,$0022
	dc.w $00AA,$0066,$0000,$0088,$0088,$0000,$0066,$00AA
	dc.w $0022,$0044,$00CC,$0044,$0022,$00EE,$0066,$0000
	dc.w $00EE,$0088,$0000,$00CC,$00AA,$0022,$00AA,$00CC
	dc.w $0044,$0088,$00EE,$0066,$0066,$00EE,$0088,$0044
	dc.w $00CC,$00AA,$0022,$00AA,$00CC,$0000,$0088,$00EE

nPal_PalCNZ_3:	; $002B50
	dc.w $0E20,$008A,$0C0E,$0C42,$006C,$0E0E,$0A64,$004C
	dc.w $0E0C,$0884,$002E,$0E0A,$06A6,$000E,$0E08,$04C6
	dc.w $020E,$0E06,$02E8,$040E,$0E04,$00E8,$060E,$0E02
	dc.w $00C8,$080E,$0E00,$00AA,$0A0E,$0E00,$008A,$0C0E
	dc.w $0E20,$006C,$0E0E,$0C42,$004C,$0E0C,$0A64,$002E
	dc.w $0E0A,$0884,$000E,$0E08,$06A6,$020E,$0E06,$04C6
	dc.w $040E,$0E04,$02E8,$060E,$0E02,$00E8,$080E,$0E00
	dc.w $00C8,$0A0E,$0E00,$00AA,$0C0E,$0E20,$008A,$0E0E
	dc.w $0C42,$006C,$0E0C,$0A64,$004C,$0E0A,$0884,$002E
	dc.w $0E08,$06A6,$000E,$0E06,$04C6,$020E,$0E04,$02E8
	dc.w $040E,$0E02,$00E8,$060E,$0E00,$00C8,$080E,$0E00
	dc.w $00AA,$0A0E

nPal_PalCNZ_5:	; $002C04
	dc.w $02E0,$0ECE,$04E2,$0EAC,$06E4,$0E8A,$08E6,$0E68
	dc.w $0AE8,$0E46,$0CEA,$0E24,$0EEC,$0E02,$0EEE,$0E00
	dc.w $0EEC,$0E02,$0CEA,$0E24,$0AE8,$0E46,$08E6,$0E68
	dc.w $06E4,$0E8A,$04E2,$0EAC,$02E0,$0ECE,$00E0,$0EEE

nPal_PalCNZ_2:	; $002C44
	dc.w $0800,$0800,$0886,$0800,$0800,$0864,$0800,$0800
	dc.w $0842,$0800,$0800,$0820,$0820,$0800,$0800,$0842
	dc.w $0800,$0800,$0864,$0800,$0800,$0886,$0800,$0800
	dc.w $0886,$0820,$0800,$0864,$0842,$0800,$0842,$0864
	dc.w $0800,$0820,$0886,$0800,$0800,$0886,$0820,$0800
	dc.w $0864,$0842,$0800,$0842,$0864,$0800,$0820,$0886

nPal_PalCNZ_4:	; $002CA4
	dc.w $0E20,$0E8A,$0E0A,$0E42,$0E6A,$0E0A,$0E64,$0E4A
	dc.w $0E0A,$0E84,$0E2A,$0E0A,$0EA6,$0E0A,$0E08,$0EC6
	dc.w $0E0A,$0E06,$0EE8,$0E0A,$0E04,$0EE8,$0E0A,$0E02
	dc.w $0EC8,$0E0A,$0E00,$0EAA,$0E0A,$0E00,$0E8A,$0E0A
	dc.w $0E20,$0E6A,$0E0A,$0C42,$0E4A,$0E0A,$0E64,$0E2A
	dc.w $0E0A,$0E84,$0E0A,$0E08,$0EA6,$0E0A,$0E06,$0EC6
	dc.w $0E0A,$0E04,$0EE8,$0E0A,$0E02,$0EE8,$0E0A,$0E00
	dc.w $0EC8,$0E0A,$0E00,$0EAA,$0E0A,$0E20,$0E8A,$0E0A
	dc.w $0E42,$0E6A,$0E0A,$0E64,$0E4A,$0E0A,$0E84,$0E2A
	dc.w $0E08,$0EA6,$0E0A,$0E06,$0EC6,$0E0A,$0E04,$0EE8
	dc.w $0E0A,$0E02,$0EE8,$0E0A,$0E00,$0EC8,$0E0A,$0E00
	dc.w $0EAA,$0E0A,$0840,$0ECA,$0862,$0EAA,$0884,$0E88
	dc.w $08A6,$0E66,$0AE8,$0E44,$0CEA,$0E22,$0EEC,$0E00
	dc.w $0EEC,$0E00,$0EEC,$0E00,$0CEA,$0E22,$0AE8,$0E44
	dc.w $08A6,$0E66,$0884,$0E88,$0862,$0EAA,$0840,$0ECA
	dc.w $0822,$0ECA

nPal_PalICZ_1:	; $002D98
	dc.w $0E62,$0E20,$0E44,$0E20,$0E44,$0E00,$0E42,$0E00
	dc.w $0E62,$0C00,$0E82,$0A00,$0EA2,$0C00,$0EC0,$0E00
	dc.w $0EE0,$0E20,$0EE4,$0E00,$0EE4,$0C00,$0EE4,$0A00
	dc.w $0EE0,$0800,$0EC2,$0A00,$0EA2,$0C00,$0E82,$0E20

nPal_PalICZ_2:	; $002DD8
	dc.w $0E06,$0E08,$0E04,$0E06,$0C04,$0E04,$0C02,$0C04
	dc.w $0A02,$0C02,$0A00,$0A02,$0800,$0A00,$0600,$0800
	dc.w $0600,$0800,$0600,$0800,$0600,$0800,$0800,$0A00
	dc.w $0A00,$0A02,$0A02,$0C02,$0C02,$0C04,$0C04,$0E04
	dc.w $0E04,$0E06,$0E06,$0E08

nPal_PalICZ_3:	; $002E20
	dc.w $0840,$0EEA,$0860,$0EE0,$0A80,$0EC0,$0EC0,$0A80
	dc.w $0A80,$0EC0,$0860,$0EE0

nPal_PalICZ_4:	; $002E38
	dc.w $00E8,$0CEC,$00C8,$0AEA,$00C8,$0AEA,$00A6,$06E8
	dc.w $00A6,$06E8,$0084,$00E8,$0084,$00E8,$0082,$00C8
	dc.w $0064,$00A6,$0064,$00A6,$0082,$00C8,$0084,$00E8
	dc.w $00A6,$06E8,$00C8,$0AEA,$00E8,$0CEC,$00E8,$0CEC

nPal_PalLBZ1:	; $002E78
	dc.w $08E0,$00C0,$0080,$00C0,$0080,$08E0,$0080,$08E0
	dc.w $00C0

nPal_PalLBZ2:	; $002E8A
	dc.w $0EEA,$0EA4,$0C62,$0EA4,$0C62,$0EEA,$0C62,$0EEA
	dc.w $0EA4

nPal_PalLRZ1_1:	; $002E9C
	dc.w $00EE,$00AE,$006E,$000E,$00AE,$006E,$000E,$00EE
	dc.w $006E,$000E,$00EE,$02CE,$002E,$08EE,$04EE,$006E
	dc.w $0AEE,$06EE,$008E,$004E,$04EE,$006E,$002E,$08EE
	dc.w $006E,$000E,$00EE,$02CE,$000E,$00EE,$02CE,$006E
	dc.w $00EE,$00AE,$006E,$000E,$008E,$004E,$000C,$00CE
	dc.w $002E,$000A,$00AC,$006E,$0008,$008E,$004C,$000C
	dc.w $00AC,$006E,$002E,$000A,$008E,$004E,$000C,$00CE
	dc.w $006E,$000E,$00EE,$00AE,$000E,$00EE,$00AE,$006E

nPal_PalLRZ1_2:	; $002F1C
	dc.w $0224,$0224,$0224,$0424,$0224,$0426,$0426,$0224
	dc.w $0424,$0224,$0224,$0224,$0224,$0224,$0224,$0422
	dc.w $0422,$0422

nPal_PalBPZ_1:	; $002F40
	dc.w $00EE,$00AE,$006C,$00AE,$006E,$00EE,$006E,$00EE
	dc.w $00AE

nPal_PalBPZ_2:	; $002F52
	dc.w $0EE0,$0E0E,$00EE,$0EA0,$0A0E,$00EA,$0E60,$060E
	dc.w $00E6,$0E20,$020E,$00E2,$0E02,$002E,$02E0,$0E06
	dc.w $006E,$06E0,$0E0A,$00AE,$0AE0,$0E0E,$00EE,$0EE0
	dc.w $0A0E,$00EA,$0EA0,$060E,$00E6,$0E60,$020E,$00E2
	dc.w $0E20,$002E,$02E0,$0E02,$006E,$06E0,$0E06,$00AE
	dc.w $0AE0,$0E0A,$00EE,$0EE0,$0E0E,$00EA,$0EA0,$0A0E
	dc.w $00E6,$0E60,$060E,$00E2,$0E20,$020E,$02E0,$0E02
	dc.w $002E,$06E0,$0E06,$006E,$0AE0,$0E0A,$00AE

nPal_PalCGZ:	; $002FD0
	dc.w $000E,$0008,$0004,$0EEE,$000C,$0006,$0002,$0CCE
	dc.w $000A,$0004,$0000,$0AAE,$0008,$0002,$0000,$088E
	dc.w $0006,$0000,$0000,$066E,$0004,$0000,$0000,$044E
	dc.w $0006,$0000,$0000,$066E,$0008,$0002,$0000,$088E
	dc.w $000A,$0004,$0002,$0AAE,$000C,$0006,$0004,$0CCE

nPal_PalEMZ_1:	; $003020
	dc.w $0006,$0008,$000A,$000C,$000E,$000E,$000E,$000E
	dc.w $000C,$000A,$0008,$0006,$0006,$0006,$0006,$0008
	dc.w $000A,$000C,$000E,$000E,$000E,$000C,$000A,$0008
	dc.w $0006,$0008,$000A,$000A,$000A,$0008

nPal_PalEMZ_2:	; $00305C
	dc.w $0000,$000E,$0002,$000C,$0004,$000A,$0006,$0008
	dc.w $0008,$0006,$000A,$0004,$000C,$0002,$000E,$0000
	dc.w $000C,$0002,$000A,$0004,$0008,$0006,$0006,$0008
	dc.w $0004,$000A,$0002,$000C

SuperSonic_PalCycle:	; $003094
	move.b     ($FFFFF65F).w, d0
	beq.s      loc_003108
	bmi.w      SuperSonic_PalCycle_Normal
	subq.b     #$1, d0
	bne.s      SuperSonic_PalCycle_Revert
	subq.b     #$1, ($FFFFF65E).w
	bpl.s      loc_003108
	move.b     #$1, ($FFFFF65E).w
	lea        ($3160).l, a0
	move.w     ($FFFFF65C).w, d0
	addq.w     #$6, ($FFFFF65C).w
	cmpi.w     #$24, ($FFFFF65C).w
	bcs.s      SuperSonic_PalCycle_SonicApply
	move.b     #$ff, ($FFFFF65F).w
	move.b     #$0, ($FFFFB02E).w

SuperSonic_PalCycle_SonicApply:	; $0030D0
	lea        ($FFFFFC04).w, a1
	move.l     (a0, d0.w), (a1)+
	move.w     $4(a0, d0.w), (a1)
	tst.b      ($FFFFF730).w
	beq.s      loc_003108
	lea        ($319c).l, a0
	tst.b      ($FFFFFE10).w
	beq.s      SuperSonic_PalCycle_ApplyUnderwater
	cmpi.b     #$5, ($FFFFFE10).w
	beq.s      SuperSonic_PalCycle_ApplyUnderwater
	lea        ($31d8).l, a0

SuperSonic_PalCycle_ApplyUnderwater:	; $0030FC
	lea        ($FFFFF084).w, a1
	move.l     (a0, d0.w), (a1)+
	move.w     $4(a0, d0.w), (a1)

loc_003108:	; $003108
	rts

SuperSonic_PalCycle_Revert:	; $00310A
	subq.b     #$1, ($FFFFF65E).w
	bpl.s      loc_003108
	move.b     #$3, ($FFFFF65E).w
	lea        ($3160).l, a0
	move.w     ($FFFFF65C).w, d0
	subq.w     #$6, ($FFFFF65C).w
	bcc.s      loc_003132
	move.b     #$0, ($FFFFF65C).w
	move.b     #$0, ($FFFFF65F).w

loc_003132:	; $003132
	bra.s      SuperSonic_PalCycle_SonicApply

SuperSonic_PalCycle_Normal:	; $003134
	subq.b     #$1, ($FFFFF65E).w
	bpl.s      loc_003108
	move.b     #$6, ($FFFFF65E).w
	lea        ($3160).l, a0
	move.w     ($FFFFF65C).w, d0
	addq.w     #$6, ($FFFFF65C).w
	cmpi.w     #$36, ($FFFFF65C).w
	bcs.s      loc_00315C
	move.w     #$24, ($FFFFF65C).w

loc_00315C:	; $00315C
	bra.w      SuperSonic_PalCycle_SonicApply

PalCycle_SuperSonic:	; $003160
	dc.w $0E66,$0C42,$0822,$0E88,$0C66,$0844,$0EAA,$0C88
	dc.w $0A66,$0ECC,$0EAA,$0C88,$0EEE,$0ECC,$0EAA,$0EEE
	dc.w $0EEE,$0EEE,$0CEE,$0CEE,$0AEE,$0AEE,$08EE,$06CC
	dc.w $08EE,$00EE,$00AA,$0AEE,$08EE,$06CC

PalCycle_SuperSonicUnderwaterAIZICZ:	; $00319C
	dc.w $0A82,$0860,$0640,$0E88,$0C66,$0844,$0EAA,$0C88
	dc.w $0A66,$0ECC,$0EAA,$0C88,$0EEE,$0ECC,$0EAA,$0EEE
	dc.w $0EEE,$0EEE,$0CEE,$0CEC,$0AEC,$0AEC,$08EC,$06CA
	dc.w $08EC,$04EA,$04A8,$0CEE,$0CEC,$0AEC

PalCycle_SuperSonicUnderwaterHCZCNZLBZ:	; $0031D8
	dc.w $0C66,$0A44,$0624,$0E88,$0C66,$0844,$0EAA,$0C88
	dc.w $0A66,$0ECC,$0EAA,$0C88,$0EEE,$0ECC,$0EAA,$0EEE
	dc.w $0EEE,$0EEE,$0CEE,$0CEC,$0AEC,$0AEC,$08EC,$06CA
	dc.w $08EC,$04EA,$04A8,$0CEE,$0CEC,$0AEC

Pal_FadeFromBlack:	; $003214
	move.w     #$3f, ($FFFFF626).w
	jsr        $32a4(pc)
	move.w     #$15, d4

loc_003222:	; $003222
	move.b     #$12, ($FFFFF62A).w
	bsr.w      Wait_VSync
	bsr.s      Pal_FromBlack
	bsr.w      Process_Nem_Queue_Init
	dbf        d4, loc_003222
	rts

Pal_FromBlack:	; $003238
	moveq      #$0, d0
	lea        ($FFFFFC00).w, a0
	lea        ($FFFFFC80).w, a1
	move.b     ($FFFFF626).w, d0
	adda.w     d0, a0
	adda.w     d0, a1
	move.b     ($FFFFF627).w, d0

loc_00324E:	; $00324E
	bsr.s      Pal_AddColor
	dbf        d0, loc_00324E
	tst.b      ($FFFFF730).w
	beq.s      loc_003276
	moveq      #$0, d0
	lea        ($FFFFF080).w, a0
	lea        ($FFFFF000).w, a1
	move.b     ($FFFFF626).w, d0
	adda.w     d0, a0
	adda.w     d0, a1
	move.b     ($FFFFF627).w, d0

loc_003270:	; $003270
	bsr.s      Pal_AddColor
	dbf        d0, loc_003270

loc_003276:	; $003276
	rts

Pal_AddColor:	; $003278
	move.w     (a1)+, d2
	move.w     (a0), d3
	cmp.w      d2, d3
	beq.s      loc_0032A0
	move.w     d3, d1
	addi.w     #$200, d1
	cmp.w      d2, d1
	bhi.s      loc_00328E
	move.w     d1, (a0)+
	rts

loc_00328E:	; $00328E
	move.w     d3, d1
	addi.w     #$20, d1
	cmp.w      d2, d1
	bhi.s      loc_00329C
	move.w     d1, (a0)+
	rts

loc_00329C:	; $00329C
	addq.w     #$2, (a0)+
	rts

loc_0032A0:	; $0032A0
	addq.w     #$2, a0
	rts

Pal_FillBlack:	; $0032A4
	moveq      #$0, d0
	lea        ($FFFFFC00).w, a0
	move.b     ($FFFFF626).w, d0
	adda.w     d0, a0
	moveq      #$0, d1
	move.b     ($FFFFF627).w, d0

loc_0032B6:	; $0032B6
	move.w     d1, (a0)+
	tst.b      ($FFFFF730).w
	beq.s      loc_0032C2
	move.w     d1, -$b82(a0)

loc_0032C2:	; $0032C2
	dbf        d0, loc_0032B6
	rts

nimate_Palette:	; $0032C8
	tst.w      ($FFFFEE50).w
	beq.s      loc_0032D6
	subq.w     #$1, ($FFFFEE50).w
	bra.w      Pal_FromBlack

loc_0032D6:	; $0032D6
	jmp        ($2368).l

Pal_FadeToBlack:	; $0032DC
	move.w     #$3f, ($FFFFF626).w
	move.w     #$15, d4

loc_0032E6:	; $0032E6
	move.b     #$12, ($FFFFF62A).w
	bsr.w      Wait_VSync
	bsr.s      Pal_ToBlack
	bsr.w      Process_Nem_Queue_Init
	dbf        d4, loc_0032E6
	rts

Pal_ToBlack:	; $0032FC
	moveq      #$0, d0
	lea        ($FFFFFC00).w, a0
	move.b     ($FFFFF626).w, d0
	adda.w     d0, a0
	move.b     ($FFFFF627).w, d0

loc_00330C:	; $00330C
	bsr.s      Pal_DecColor
	dbf        d0, loc_00330C
	moveq      #$0, d0
	lea        ($FFFFF080).w, a0
	move.b     ($FFFFF626).w, d0
	adda.w     d0, a0
	move.b     ($FFFFF627).w, d0

loc_003322:	; $003322
	bsr.s      Pal_DecColor
	dbf        d0, loc_003322
	rts

Pal_DecColor:	; $00332A
	move.w     (a0), d2
	beq.s      loc_003356
	move.w     d2, d1
	andi.w     #$e, d1
	beq.s      loc_00333A
	subq.w     #$2, (a0)+
	rts

loc_00333A:	; $00333A
	move.w     d2, d1
	andi.w     #$e0, d1
	beq.s      loc_003348
	subi.w     #$20, (a0)+
	rts

loc_003348:	; $003348
	move.w     d2, d1
	andi.w     #$e00, d1
	beq.s      loc_003356
	subi.w     #$200, (a0)+
	rts

loc_003356:	; $003356
	addq.w     #$2, a0
	rts

Pal_FadeFromWhite:	; $00335A
	move.w     #$3f, ($FFFFF626).w
	moveq      #$0, d0
	lea        ($FFFFFC00).w, a0
	move.b     ($FFFFF626).w, d0
	adda.w     d0, a0
	move.w     #$eee, d1
	move.b     ($FFFFF627).w, d0

loc_003374:	; $003374
	move.w     d1, (a0)+
	dbf        d0, loc_003374
	move.w     #$15, d4

loc_00337E:	; $00337E
	move.b     #$12, ($FFFFF62A).w
	bsr.w      Wait_VSync
	bsr.s      Pal_FromWhite
	bsr.w      Process_Nem_Queue_Init
	dbf        d4, loc_00337E
	rts

Pal_FromWhite:	; $003394
	moveq      #$0, d0
	lea        ($FFFFFC00).w, a0
	lea        ($FFFFFC80).w, a1
	move.b     ($FFFFF626).w, d0
	adda.w     d0, a0
	adda.w     d0, a1
	move.b     ($FFFFF627).w, d0

loc_0033AA:	; $0033AA
	bsr.s      Pal_DecColor2
	dbf        d0, loc_0033AA
	tst.b      ($FFFFF730).w
	beq.s      loc_0033D2
	moveq      #$0, d0
	lea        ($FFFFF080).w, a0
	lea        ($FFFFF000).w, a1
	move.b     ($FFFFF626).w, d0
	adda.w     d0, a0
	adda.w     d0, a1
	move.b     ($FFFFF627).w, d0

loc_0033CC:	; $0033CC
	bsr.s      Pal_DecColor2
	dbf        d0, loc_0033CC

loc_0033D2:	; $0033D2
	rts

Pal_DecColor2:	; $0033D4
	move.w     (a1)+, d2
	move.w     (a0), d3
	cmp.w      d2, d3
	beq.s      loc_003400
	move.w     d3, d1
	subi.w     #$200, d1
	bcs.s      loc_0033EC
	cmp.w      d2, d1
	bcs.s      loc_0033EC
	move.w     d1, (a0)+
	rts

loc_0033EC:	; $0033EC
	move.w     d3, d1
	subi.w     #$20, d1
	bcs.s      loc_0033FC
	cmp.w      d2, d1
	bcs.s      loc_0033FC
	move.w     d1, (a0)+
	rts

loc_0033FC:	; $0033FC
	subq.w     #$2, (a0)+
	rts

loc_003400:	; $003400
	addq.w     #$2, a0
	rts

Pal_FadeToWhite:	; $003404
	move.w     #$3f, ($FFFFF626).w
	move.w     #$15, d4

loc_00340E:	; $00340E
	move.b     #$12, ($FFFFF62A).w
	bsr.w      Wait_VSync
	bsr.s      Pal_ToWhite
	bsr.w      Process_Nem_Queue_Init
	dbf        d4, loc_00340E
	rts

Pal_ToWhite:	; $003424
	moveq      #$0, d0
	lea        ($FFFFFC00).w, a0
	move.b     ($FFFFF626).w, d0
	adda.w     d0, a0
	move.b     ($FFFFF627).w, d0

loc_003434:	; $003434
	bsr.s      Pal_AddColor2
	dbf        d0, loc_003434
	moveq      #$0, d0
	lea        ($FFFFF080).w, a0
	move.b     ($FFFFF626).w, d0
	adda.w     d0, a0
	move.b     ($FFFFF627).w, d0

loc_00344A:	; $00344A
	bsr.s      Pal_AddColor2
	dbf        d0, loc_00344A
	rts

Pal_AddColor2:	; $003452
	move.w     (a0), d2
	cmpi.w     #$eee, d2
	beq.s      loc_00348E
	move.w     d2, d1
	andi.w     #$e, d1
	cmpi.w     #$e, d1
	beq.s      loc_00346A
	addq.w     #$2, (a0)+
	rts

loc_00346A:	; $00346A
	move.w     d2, d1
	andi.w     #$e0, d1
	cmpi.w     #$e0, d1
	beq.s      loc_00347C
	addi.w     #$20, (a0)+
	rts

loc_00347C:	; $00347C
	move.w     d2, d1
	andi.w     #$e00, d1
	cmpi.w     #$e00, d1
	beq.s      loc_00348E
	addi.w     #$200, (a0)+
	rts

loc_00348E:	; $00348E
	addq.w     #$2, a0
	rts

LoadPalette:	; $003492
	lea        ($5ebe4).l, a1
	lsl.w      #$3, d0
	adda.w     d0, a1
	movea.l    (a1)+, a2
	movea.w    (a1)+, a3
	adda.w     #$80, a3
	move.w     (a1)+, d7

loc_0034A6:	; $0034A6
	move.l     (a2)+, (a3)+
	dbf        d7, loc_0034A6
	rts

LoadPalette_Immediate:	; $0034AE
	lea        ($5ebe4).l, a1
	lsl.w      #$3, d0
	adda.w     d0, a1
	movea.l    (a1)+, a2
	movea.w    (a1)+, a3
	move.w     (a1)+, d7

loc_0034BE:	; $0034BE
	move.l     (a2)+, (a3)+
	dbf        d7, loc_0034BE
	rts

LoadPalette2:	; $0034C6
	lea        ($5ebe4).l, a1
	lsl.w      #$3, d0
	adda.w     d0, a1
	movea.l    (a1)+, a2
	movea.w    (a1)+, a3
	suba.w     #$b80, a3
	move.w     (a1)+, d7

loc_0034DA:	; $0034DA
	move.l     (a2)+, (a3)+
	dbf        d7, loc_0034DA
	rts

LoadPalette2_Immediate:	; $0034E2
	lea        ($5ebe4).l, a1
	lsl.w      #$3, d0
	adda.w     d0, a1
	movea.l    (a1)+, a2
	movea.w    (a1)+, a3
	suba.w     #$c00, a3
	move.w     (a1)+, d7

loc_0034F6:	; $0034F6
	move.l     (a2)+, (a3)+
	dbf        d7, loc_0034F6
	rts
