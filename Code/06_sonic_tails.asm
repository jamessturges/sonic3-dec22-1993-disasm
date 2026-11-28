; ============================================================================
; Sonic & Tails Player Engine (with 4MB $300000 ArtUnc_Sonic pointers)
; ROM Range: $00F542 - $016C42
; ============================================================================

	rts

Render_Rings:	; $00F544
	movea.l    ($FFFFEE42).w, a0
	move.l     ($FFFFEE46).w, d2
	sub.l      a0, d2
	beq.s      loc_00F5AA
	movea.w    ($FFFFEE4A).w, a4
	lea        $f5ac(pc), a1
	move.w     $4(a3), d4
	move.w     #$f0, d5
	move.w     ($FFFFEEAA).w, d3

loc_00F564:	; $00F564
	tst.w      (a4)+
	bmi.s      loc_00F5A4
	move.w     $2(a0), d1
	sub.w      d4, d1
	addq.w     #$8, d1
	and.w      d3, d1
	cmp.w      d5, d1
	bcc.s      loc_00F5A4
	addi.w     #$78, d1
	move.w     (a0), d0
	sub.w      (a3), d0
	addi.w     #$80, d0
	move.b     -$1(a4), d6
	bne.s      loc_00F58C
	move.b     ($FFFFFEB3).w, d6

loc_00F58C:	; $00F58C
	lsl.w      #$3, d6
	lea        (a1, d6.w), a2
	add.w      (a2)+, d1
	move.w     d1, (a6)+
	move.w     (a2)+, d6
	move.b     d6, (a6)
	addq.w     #$2, a6
	move.w     (a2)+, (a6)+
	add.w      (a2)+, d0
	move.w     d0, (a6)+
	subq.w     #$1, d7

loc_00F5A4:	; $00F5A4
	addq.w     #$4, a0
	subq.w     #$4, d2
	bne.s      loc_00F564

loc_00F5AA:	; $00F5AA
	rts

Map_Ring:	; $00F5AC
	dc.w $FFF8,$0005,$26BC,$FFF8,$FFF8,$0005,$26C0,$FFF8
	dc.w $FFF8,$0001,$26C4,$FFFC,$FFF8,$0005,$2EC0,$FFF8
	dc.w $FFF8,$0005,$26C6,$FFF8,$FFF8,$0005,$3EC6,$FFF8
	dc.w $FFF8,$0005,$2EC6,$FFF8,$FFF8,$0005,$36C6,$FFF8

S2_SpecialCNZBumpers:	; $00F5EC
	moveq      #$0, d0
	move.b     ($FFFFF71A).w, d0
	move.w     $f5fa(pc, d0.w), d0
	jmp        $f5fa(pc, d0.w)

SpecialCNZBumpers_Index:	; $00F5FA
	dc.w $0004,$0058

SpecialCNZBumpers_Init:	; $00F5FE
	addq.b     #$2, ($FFFFF71A).w
	lea        ($fa4a).l, a1
	tst.b      ($FFFFFE11).w
	beq.s      loc_00F614
	lea        ($fb8e).l, a1

loc_00F614:	; $00F614
	move.w     ($FFFFEE78).w, d4
	subq.w     #$8, d4
	bhi.s      loc_00F624
	moveq      #$1, d4
	bra.s      loc_00F624

loc_00F620:	; $00F620
	lea        $6(a1), a1

loc_00F624:	; $00F624
	cmp.w      $2(a1), d4
	bhi.s      loc_00F620
	move.l     a1, ($FFFFF71C).w
	move.l     a1, ($FFFFF724).w
	addi.w     #$150, d4
	bra.s      loc_00F63C

loc_00F638:	; $00F638
	lea        $6(a1), a1

loc_00F63C:	; $00F63C
	cmp.w      $2(a1), d4
	bhi.s      loc_00F638
	move.l     a1, ($FFFFF720).w
	move.l     a1, ($FFFFF728).w
	move.b     #$1, ($FFFFF71B).w
	rts

SpecialCNZBumpers_Main:	; $00F652
	movea.l    ($FFFFF71C).w, a1
	move.w     ($FFFFEE78).w, d4
	subq.w     #$8, d4
	bhi.s      loc_00F666
	moveq      #$1, d4
	bra.s      loc_00F666

loc_00F662:	; $00F662
	lea        $6(a1), a1

loc_00F666:	; $00F666
	cmp.w      $2(a1), d4
	bhi.s      loc_00F662
	bra.s      loc_00F670

loc_00F66E:	; $00F66E
	subq.w     #$6, a1

loc_00F670:	; $00F670
	cmp.w      -$4(a1), d4
	bls.s      loc_00F66E
	move.l     a1, ($FFFFF71C).w
	movea.l    ($FFFFF720).w, a2
	addi.w     #$150, d4
	bra.s      loc_00F688

loc_00F684:	; $00F684
	lea        $6(a2), a2

loc_00F688:	; $00F688
	cmp.w      $2(a2), d4
	bhi.s      loc_00F684
	bra.s      loc_00F692

loc_00F690:	; $00F690
	subq.w     #$6, a2

loc_00F692:	; $00F692
	cmp.w      -$4(a2), d4
	bls.s      loc_00F690
	move.l     a2, ($FFFFF720).w
	tst.w      ($FFFFFFD8).w
	bne.s      loc_00F6AC
	move.l     a1, ($FFFFF724).w
	move.l     a2, ($FFFFF728).w
	rts

loc_00F6AC:	; $00F6AC
	movea.l    ($FFFFF724).w, a1
	move.w     ($FFFFEE60).w, d4
	subq.w     #$8, d4
	bhi.s      loc_00F6C0
	moveq      #$1, d4
	bra.s      loc_00F6C0

loc_00F6BC:	; $00F6BC
	lea        $6(a1), a1

loc_00F6C0:	; $00F6C0
	cmp.w      $2(a1), d4
	bhi.s      loc_00F6BC
	bra.s      loc_00F6CA

loc_00F6C8:	; $00F6C8
	subq.w     #$6, a1

loc_00F6CA:	; $00F6CA
	cmp.w      -$4(a1), d4
	bls.s      loc_00F6C8
	move.l     a1, ($FFFFF724).w
	movea.l    ($FFFFF728).w, a2
	addi.w     #$150, d4
	bra.s      loc_00F6E2

loc_00F6DE:	; $00F6DE
	lea        $6(a2), a2

loc_00F6E2:	; $00F6E2
	cmp.w      $2(a2), d4
	bhi.s      loc_00F6DE
	bra.s      loc_00F6EC

loc_00F6EA:	; $00F6EA
	subq.w     #$6, a2

loc_00F6EC:	; $00F6EC
	cmp.w      -$4(a2), d4
	bls.s      loc_00F6EA
	move.l     a2, ($FFFFF728).w
	rts

heck_CNZ_Bumpers:	; $00F6F8
	movea.l    ($FFFFF71C).w, a1
	movea.l    ($FFFFF720).w, a2
	cmpa.w     #$b000, a0
	beq.s      loc_00F70E
	movea.l    ($FFFFF724).w, a1
	movea.l    ($FFFFF728).w, a2

loc_00F70E:	; $00F70E
	cmpa.l     a1, a2
	beq.w      loc_00F7A8
	move.w     $10(a0), d2
	move.w     $14(a0), d3
	subi.w     #$9, d2
	moveq      #$0, d5
	move.b     $1e(a0), d5
	subq.b     #$3, d5
	sub.w      d5, d3
	cmpi.b     #$4d, $22(a0)
	bne.s      loc_00F738
	addi.w     #$c, d3
	moveq      #$a, d5

loc_00F738:	; $00F738
	move.w     #$12, d4
	add.w      d5, d5

NZ_Bumper_Loop:	; $00F73E
	move.w     (a1), d0
	andi.w     #$e, d0
	lea        $f788(pc, d0.w), a3
	moveq      #$0, d1
	move.b     (a3)+, d1
	move.w     $2(a1), d0
	sub.w      d1, d0
	sub.w      d2, d0
	bcc.s      loc_00F760
	add.w      d1, d1
	add.w      d1, d0
	bcs.s      loc_00F766
	bra.w      NZ_Bumper_Next

loc_00F760:	; $00F760
	cmp.w      d4, d0
	bhi.w      NZ_Bumper_Next

loc_00F766:	; $00F766
	moveq      #$0, d1
	move.b     (a3)+, d1
	move.w     $4(a1), d0
	sub.w      d1, d0
	sub.w      d3, d0
	bcc.s      loc_00F780
	add.w      d1, d1
	add.w      d1, d0
	bcs.w      loc_00F794
	bra.w      NZ_Bumper_Next

loc_00F780:	; $00F780
	cmp.w      d5, d0
	bhi.w      NZ_Bumper_Next
	bra.s      loc_00F794

yte_FA5A:	; $00F788
	dc.w $2020,$2020,$4008,$4008,$0840,$0840

loc_00F794:	; $00F794
	move.w     (a1), d0
	move.w     $f7aa(pc, d0.w), d0
	jmp        $f7aa(pc, d0.w)

NZ_Bumper_Next:	; $00F79E
	lea        $6(a1), a1
	cmpa.l     a1, a2
	bne.w      NZ_Bumper_Loop

loc_00F7A8:	; $00F7A8
	rts
	dc.w $000C,$00BE,$0124,$017C,$01D2,$022A
	move.w     $4(a1), d0
	sub.w      $14(a0), d0
	neg.w      d0
	cmpi.w     #$20, d0
	blt.s      loc_00F7D0
	move.w     #$a00, $1a(a0)
	bra.w      loc_00FA2A

loc_00F7D0:	; $00F7D0
	move.w     $2(a1), d0
	sub.w      $10(a0), d0
	neg.w      d0
	cmpi.w     #$20, d0
	blt.s      loc_00F7EA
	move.w     #$a00, $18(a0)
	bra.w      loc_00FA2A

loc_00F7EA:	; $00F7EA
	move.w     $2(a1), d0
	sub.w      $10(a0), d0
	cmpi.w     #$20, d0
	blt.s      loc_00F7FC
	move.w     #$20, d0

loc_00F7FC:	; $00F7FC
	add.w      $4(a1), d0
	subq.w     #$8, d0
	move.w     $14(a0), d1
	addi.w     #$e, d1
	sub.w      d1, d0
	bcc.s      loc_00F818
	move.w     #$20, d3
	bsr.s      loc_00F81A
	bra.w      loc_00FA2A

loc_00F818:	; $00F818
	rts

loc_00F81A:	; $00F81A
	move.w     $18(a0), d1
	move.w     $1a(a0), d2
	jsr        ($226c).l
	move.b     d0, ($FFFFFFDC).w
	sub.w      d3, d0
	move.w     d0, d1
	bpl.s      loc_00F834
	neg.w      d1

loc_00F834:	; $00F834
	neg.w      d0
	add.w      d3, d0
	move.b     d0, ($FFFFFFDD).w
	move.b     d1, ($FFFFFFDF).w
	cmpi.b     #$38, d1
	bcs.s      loc_00F848
	move.w     d3, d0

loc_00F848:	; $00F848
	move.b     d0, ($FFFFFFDE).w
	jsr        ($1fd4).l
	muls.w     #$f600, d1
	asr.l      #$8, d1
	move.w     d1, $18(a0)
	muls.w     #$f600, d0
	asr.l      #$8, d0
	move.w     d0, $1a(a0)
	rts
	move.w     $4(a1), d0
	sub.w      $14(a0), d0
	neg.w      d0
	cmpi.w     #$20, d0
	blt.s      loc_00F882
	move.w     #$a00, $1a(a0)
	bra.w      loc_00FA2A

loc_00F882:	; $00F882
	move.w     $2(a1), d0
	sub.w      $10(a0), d0
	cmpi.w     #$20, d0
	blt.s      loc_00F89A
	move.w     #$f600, $18(a0)
	bra.w      loc_00FA2A

loc_00F89A:	; $00F89A
	move.w     $2(a1), d0
	sub.w      $10(a0), d0
	neg.w      d0
	cmpi.w     #$20, d0
	blt.s      loc_00F8AE
	move.w     #$20, d0

loc_00F8AE:	; $00F8AE
	add.w      $4(a1), d0
	subq.w     #$8, d0
	move.w     $14(a0), d1
	addi.w     #$e, d1
	sub.w      d1, d0
	bcc.s      loc_00F8CC
	move.w     #$60, d3
	bsr.w      loc_00F81A
	bra.w      loc_00FA2A

loc_00F8CC:	; $00F8CC
	rts
	move.w     $4(a1), d0
	sub.w      $14(a0), d0
	neg.w      d0
	cmpi.w     #$8, d0
	blt.s      loc_00F8E8
	move.w     #$a00, $1a(a0)
	bra.w      loc_00FA2A

loc_00F8E8:	; $00F8E8
	move.w     $2(a1), d0
	sub.w      $10(a0), d0
	cmpi.w     #$40, d0
	blt.s      loc_00F900
	move.w     #$f600, $18(a0)
	bra.w      loc_00FA2A

loc_00F900:	; $00F900
	neg.w      d0
	cmpi.w     #$40, d0
	blt.s      loc_00F912
	move.w     #$a00, $18(a0)
	bra.w      loc_00FA2A

loc_00F912:	; $00F912
	move.w     #$38, d3
	tst.w      d0
	bmi.s      loc_00F91E
	move.w     #$48, d3

loc_00F91E:	; $00F91E
	bsr.w      loc_00F81A
	bra.w      loc_00FA2A
	move.w     $4(a1), d0
	sub.w      $14(a0), d0
	cmpi.w     #$8, d0
	blt.s      loc_00F93E
	move.w     #$f600, $1a(a0)
	bra.w      loc_00FA2A

loc_00F93E:	; $00F93E
	move.w     $2(a1), d0
	sub.w      $10(a0), d0
	cmpi.w     #$40, d0
	blt.s      loc_00F956
	move.w     #$f600, $18(a0)
	bra.w      loc_00FA2A

loc_00F956:	; $00F956
	neg.w      d0
	cmpi.w     #$40, d0
	blt.s      loc_00F968
	move.w     #$a00, $18(a0)
	bra.w      loc_00FA2A

loc_00F968:	; $00F968
	move.w     #$c8, d3
	tst.w      d0
	bmi.s      loc_00F974
	move.w     #$b8, d3

loc_00F974:	; $00F974
	bsr.w      loc_00F81A
	bra.w      loc_00FA2A
	move.w     $2(a1), d0
	sub.w      $10(a0), d0
	neg.w      d0
	cmpi.w     #$8, d0
	blt.s      loc_00F996
	move.w     #$a00, $18(a0)
	bra.w      loc_00FA2A

loc_00F996:	; $00F996
	move.w     $4(a1), d0
	sub.w      $14(a0), d0
	cmpi.w     #$40, d0
	blt.s      loc_00F9AE
	move.w     #$f600, $1a(a0)
	bra.w      loc_00FA2A

loc_00F9AE:	; $00F9AE
	neg.w      d0
	cmpi.w     #$40, d0
	blt.s      loc_00F9C0
	move.w     #$a00, $18(a0)
	bra.w      loc_00FA2A

loc_00F9C0:	; $00F9C0
	move.w     #$8, d3
	tst.w      d0
	bmi.s      loc_00F9CC
	move.w     #$f8, d3

loc_00F9CC:	; $00F9CC
	bsr.w      loc_00F81A
	bra.w      loc_00FA2A
	move.w     $2(a1), d0
	sub.w      $10(a0), d0
	cmpi.w     #$8, d0
	blt.s      loc_00F9EC
	move.w     #$a00, $18(a0)
	bra.w      loc_00FA2A

loc_00F9EC:	; $00F9EC
	move.w     $4(a1), d0
	sub.w      $14(a0), d0
	cmpi.w     #$40, d0
	blt.s      loc_00FA04
	move.w     #$f600, $1a(a0)
	bra.w      loc_00FA2A

loc_00FA04:	; $00FA04
	neg.w      d0
	cmpi.w     #$40, d0
	blt.s      loc_00FA16
	move.w     #$a00, $18(a0)
	bra.w      loc_00FA2A

loc_00FA16:	; $00FA16
	move.w     #$78, d3
	tst.w      d0
	bmi.s      loc_00FA22
	move.w     #$88, d3

loc_00FA22:	; $00FA22
	bsr.w      loc_00F81A
	bra.w      loc_00FA2A

loc_00FA2A:	; $00FA2A
	bset       #$1, $2a(a0)
	bclr       #$4, $2a(a0)
	bclr       #$5, $2a(a0)
	clr.b      $40(a0)
	move.w     #$d9, d0
	jmp        ($160a).l

SpecialCNZBumpers_Act1:	; $00FA4A
	dc.w $000A,$0410,$0540,$0000,$0560,$0520,$000A,$0810
	dc.w $0400,$0008,$08F0,$0400,$0004,$0C40,$01E0,$0004
	dc.w $0CC0,$01E0,$0004,$0D40,$01E0,$0004,$0DC0,$01E0
	dc.w $0004,$0E40,$01E0,$0004,$0E40,$0460,$0004,$0EC0
	dc.w $0460,$0004,$0F40,$0460,$0004,$0FC0,$0460,$0006
	dc.w $11C0,$0120,$0004,$11C0,$01E0,$0006,$1240,$0120
	dc.w $0004,$1240,$01E0,$0006,$12C0,$0120,$0006,$1440
	dc.w $0320,$0004,$1440,$03E0,$0006,$1440,$0420,$0006
	dc.w $14C0,$0320,$000A,$1590,$0640,$0006,$15C0,$0420
	dc.w $0008,$15F0,$06C0,$000A,$1610,$06C0,$0006,$1640
	dc.w $0420,$0008,$1670,$0640,$0006,$19C0,$0220,$0000
	dc.w $19E0,$0360,$0006,$1A40,$0220,$0002,$1A60,$0320
	dc.w $0002,$1AA0,$06E0,$0004,$1AC0,$0360,$0006,$1AC0
	dc.w $0620,$0004,$1AC0,$0760,$0004,$1B40,$0360,$0006
	dc.w $1B40,$0620,$0004,$1B40,$0760,$0004,$1BC0,$0360
	dc.w $0006,$1BC0,$0620,$0004,$1BC0,$0760,$0004,$1C40
	dc.w $0760,$0004,$1CC0,$0760,$0000,$1CE0,$0360,$0000
	dc.w $1D20,$0320,$0002,$1F60,$0620,$0000,$2060,$0620
	dc.w $0000,$20A0,$04A0,$0002,$21E0,$01A0,$0002,$2260
	dc.w $04E0,$0008,$22F0,$01C0,$0008,$23F0,$03C0,$0000
	dc.w $FFFF,$0000

SpecialCNZBumpers_Act2:	; $00FB8E
	dc.w $0000,$0000,$0000,$0002,$0DA0,$05A0,$0000,$0EE0
	dc.w $05A0,$0002,$1320,$0320,$0000,$1360,$02A0,$0004
	dc.w $1540,$01E0,$0006,$1540,$0220,$0004,$15C0,$01E0
	dc.w $0006,$15C0,$0220,$0004,$1640,$01E0,$0006,$1640
	dc.w $0220,$0006,$1740,$0720,$0004,$1740,$07E0,$0006
	dc.w $17C0,$0720,$0004,$17C0,$07E0,$000A,$1810,$0240
	dc.w $0006,$1840,$0720,$0004,$1840,$07E0,$0006,$18C0
	dc.w $0720,$0004,$18C0,$07E0,$000A,$1890,$03C0,$0008
	dc.w $1930,$0240,$0006,$1940,$0720,$0004,$1940,$07E0
	dc.w $0006,$19C0,$0720,$0004,$19C0,$07E0,$0006,$1A40
	dc.w $0720,$0004,$1A40,$07E0,$0006,$1AC0,$0720,$0004
	dc.w $1AC0,$07E0,$000A,$1C90,$0240,$0002,$1CA0,$0360
	dc.w $0002,$1D20,$03E0,$0004,$1DC0,$01E0,$0006,$1DC0
	dc.w $0220,$0004,$1E40,$01E0,$0006,$1E40,$0220,$0008
	dc.w $1E70,$0380,$0004,$1EC0,$05E0,$0006,$1F80,$0590
	dc.w $0002,$2220,$01A0,$0002,$2260,$01E0,$0002,$22A0
	dc.w $0220,$0002,$22E0,$0260,$0002,$23A0,$04E0,$0000
	dc.w $2520,$0520,$0008,$2530,$01C0,$0008,$2530,$02C0
	dc.w $0008,$2530,$0340,$0008,$2530,$03C0,$0008,$2530
	dc.w $04C0,$0000,$25A0,$0360,$0000,$25E0,$0320,$0000
	dc.w $FFFF,$0000

Player_AnglePos:	; $00FCD2
	move.l     ($FFFFF7B4).w, ($FFFFF796).w
	cmpi.b     #$c, $46(a0)
	beq.s      loc_00FCE6
	move.l     ($FFFFF7B8).w, ($FFFFF796).w

loc_00FCE6:	; $00FCE6
	move.b     $46(a0), d5
	btst       #$3, $2a(a0)
	beq.s      loc_00FCFE
	moveq      #$0, d0
	move.b     d0, ($FFFFF768).w
	move.b     d0, ($FFFFF76A).w
	rts

loc_00FCFE:	; $00FCFE
	moveq      #$3, d0
	move.b     d0, ($FFFFF768).w
	move.b     d0, ($FFFFF76A).w
	move.b     $26(a0), d0
	addi.b     #$20, d0
	bpl.s      loc_00FD20
	move.b     $26(a0), d0
	bpl.s      loc_00FD1A
	subq.b     #$1, d0

loc_00FD1A:	; $00FD1A
	addi.b     #$20, d0
	bra.s      loc_00FD2C

loc_00FD20:	; $00FD20
	move.b     $26(a0), d0
	bpl.s      loc_00FD28
	addq.b     #$1, d0

loc_00FD28:	; $00FD28
	addi.b     #$1f, d0

loc_00FD2C:	; $00FD2C
	andi.b     #$c0, d0
	cmpi.b     #$40, d0
	beq.w      Player_WalkVertL
	cmpi.b     #$80, d0
	beq.w      Player_WalkCeiling
	cmpi.b     #$c0, d0
	beq.w      Player_WalkVertR
	move.w     $14(a0), d2
	move.w     $10(a0), d3
	moveq      #$0, d0
	move.b     $1e(a0), d0
	ext.w      d0
	add.w      d0, d2
	move.b     $1f(a0), d0
	ext.w      d0
	add.w      d0, d3
	lea        ($FFFFF768).w, a4
	movea.w    #$10, a3
	move.w     #$0, d6
	bsr.w      indFloor
	move.w     d1, -(sp)
	move.w     $14(a0), d2
	move.w     $10(a0), d3
	moveq      #$0, d0
	move.b     $1e(a0), d0
	ext.w      d0
	add.w      d0, d2
	move.b     $1f(a0), d0
	ext.w      d0
	neg.w      d0
	add.w      d0, d3
	lea        ($FFFFF76A).w, a4
	movea.w    #$10, a3
	move.w     #$0, d6
	bsr.w      indFloor
	move.w     (sp)+, d0
	bsr.w      Player_Angle
	tst.w      d1
	beq.s      loc_00FDB6
	bpl.s      loc_00FDB8
	cmpi.w     #$fff2, d1
	blt.s      loc_00FDB6
	add.w      d1, $14(a0)

loc_00FDB6:	; $00FDB6
	rts

loc_00FDB8:	; $00FDB8
	tst.b      $3c(a0)
	bne.s      loc_00FDD6
	move.b     $18(a0), d0
	bpl.s      loc_00FDC6
	neg.b      d0

loc_00FDC6:	; $00FDC6
	addq.b     #$4, d0
	cmpi.b     #$e, d0
	bcs.s      loc_00FDD2
	move.b     #$e, d0

loc_00FDD2:	; $00FDD2
	cmp.b      d0, d1
	bgt.s      loc_00FDDC

loc_00FDD6:	; $00FDD6
	add.w      d1, $14(a0)
	rts

loc_00FDDC:	; $00FDDC
	bset       #$1, $2a(a0)
	bclr       #$5, $2a(a0)
	move.b     #$1, $21(a0)
	rts

Player_Angle:	; $00FDF0
	move.w     d0, d3
	move.b     ($FFFFF76A).w, d2
	cmp.w      d0, d1
	ble.s      loc_00FE02
	move.b     ($FFFFF768).w, d2
	move.w     d1, d3
	move.w     d0, d1

loc_00FE02:	; $00FE02
	btst       #$0, d2
	bne.s      loc_00FE1E
	move.b     d2, d0
	sub.b      $26(a0), d0
	bpl.s      loc_00FE12
	neg.b      d0

loc_00FE12:	; $00FE12
	cmpi.b     #$20, d0
	bcc.s      loc_00FE1E
	move.b     d2, $26(a0)
	rts

loc_00FE1E:	; $00FE1E
	move.b     $26(a0), d2
	addi.b     #$20, d2
	andi.b     #$c0, d2
	move.b     d2, $26(a0)
	rts

Player_WalkVertR:	; $00FE30
	move.w     $14(a0), d2
	move.w     $10(a0), d3
	moveq      #$0, d0
	move.b     $1f(a0), d0
	ext.w      d0
	neg.w      d0
	add.w      d0, d2
	move.b     $1e(a0), d0
	ext.w      d0
	add.w      d0, d3
	lea        ($FFFFF768).w, a4
	movea.w    #$10, a3
	move.w     #$0, d6
	bsr.w      indWall
	move.w     d1, -(sp)
	move.w     $14(a0), d2
	move.w     $10(a0), d3
	moveq      #$0, d0
	move.b     $1f(a0), d0
	ext.w      d0
	add.w      d0, d2
	move.b     $1e(a0), d0
	ext.w      d0
	add.w      d0, d3
	lea        ($FFFFF76A).w, a4
	movea.w    #$10, a3
	move.w     #$0, d6
	bsr.w      indWall
	move.w     (sp)+, d0
	bsr.w      Player_Angle
	tst.w      d1
	beq.s      loc_00FEA4
	bpl.s      loc_00FEC6
	cmpi.w     #$fff2, d1
	blt.s      loc_00FEB2
	tst.b      $41(a0)
	bne.s      loc_00FEA6
	add.w      d1, $10(a0)

loc_00FEA4:	; $00FEA4
	rts

loc_00FEA6:	; $00FEA6
	subq.b     #$1, $41(a0)
	move.b     #$c0, $26(a0)
	rts

loc_00FEB2:	; $00FEB2
	tst.w      ($FFFFFE10).w
	bne.s      loc_00FEA4
	move.b     #$c0, $26(a0)
	move.b     #$3, $41(a0)
	rts

loc_00FEC6:	; $00FEC6
	tst.b      $3c(a0)
	bne.s      loc_00FEE4
	move.b     $1a(a0), d0
	bpl.s      loc_00FED4
	neg.b      d0

loc_00FED4:	; $00FED4
	addq.b     #$4, d0
	cmpi.b     #$e, d0
	bcs.s      loc_00FEE0
	move.b     #$e, d0

loc_00FEE0:	; $00FEE0
	cmp.b      d0, d1
	bgt.s      loc_00FEEA

loc_00FEE4:	; $00FEE4
	add.w      d1, $10(a0)
	rts

loc_00FEEA:	; $00FEEA
	bset       #$1, $2a(a0)
	bclr       #$5, $2a(a0)
	move.b     #$1, $21(a0)
	rts

Player_WalkCeiling:	; $00FEFE
	move.w     $14(a0), d2
	move.w     $10(a0), d3
	moveq      #$0, d0
	move.b     $1e(a0), d0
	ext.w      d0
	sub.w      d0, d2
	eori.w     #$f, d2
	move.b     $1f(a0), d0
	ext.w      d0
	add.w      d0, d3
	lea        ($FFFFF768).w, a4
	movea.w    #$fff0, a3
	move.w     #$800, d6
	bsr.w      indFloor
	move.w     d1, -(sp)
	move.w     $14(a0), d2
	move.w     $10(a0), d3
	moveq      #$0, d0
	move.b     $1e(a0), d0
	ext.w      d0
	sub.w      d0, d2
	eori.w     #$f, d2
	move.b     $1f(a0), d0
	ext.w      d0
	sub.w      d0, d3
	lea        ($FFFFF76A).w, a4
	movea.w    #$fff0, a3
	move.w     #$800, d6
	bsr.w      indFloor
	move.w     (sp)+, d0
	bsr.w      Player_Angle
	tst.w      d1
	beq.s      loc_00FF72
	bpl.s      loc_00FF74
	cmpi.w     #$fff2, d1
	blt.s      loc_00FF72
	sub.w      d1, $14(a0)

loc_00FF72:	; $00FF72
	rts

loc_00FF74:	; $00FF74
	tst.b      $3c(a0)
	bne.s      loc_00FF92
	move.b     $18(a0), d0
	bpl.s      loc_00FF82
	neg.b      d0

loc_00FF82:	; $00FF82
	addq.b     #$4, d0
	cmpi.b     #$e, d0
	bcs.s      loc_00FF8E
	move.b     #$e, d0

loc_00FF8E:	; $00FF8E
	cmp.b      d0, d1
	bgt.s      loc_00FF98

loc_00FF92:	; $00FF92
	sub.w      d1, $14(a0)
	rts

loc_00FF98:	; $00FF98
	bset       #$1, $2a(a0)
	bclr       #$5, $2a(a0)
	move.b     #$1, $21(a0)
	rts

Player_WalkVertL:	; $00FFAC
	move.w     $14(a0), d2
	move.w     $10(a0), d3
	moveq      #$0, d0
	move.b     $1f(a0), d0
	ext.w      d0
	sub.w      d0, d2
	move.b     $1e(a0), d0
	ext.w      d0
	sub.w      d0, d3
	eori.w     #$f, d3
	lea        ($FFFFF768).w, a4
	movea.w    #$fff0, a3
	move.w     #$400, d6
	bsr.w      indWall
	move.w     d1, -(sp)
	move.w     $14(a0), d2
	move.w     $10(a0), d3
	moveq      #$0, d0
	move.b     $1f(a0), d0
	ext.w      d0
	add.w      d0, d2
	move.b     $1e(a0), d0
	ext.w      d0
	sub.w      d0, d3
	eori.w     #$f, d3
	lea        ($FFFFF76A).w, a4
	movea.w    #$fff0, a3
	move.w     #$400, d6
	bsr.w      indWall
	move.w     (sp)+, d0
	bsr.w      Player_Angle
	tst.w      d1
	beq.s      loc_010020
	bpl.s      loc_010022
	cmpi.w     #$fff2, d1
	blt.s      loc_010020
	sub.w      d1, $10(a0)

loc_010020:	; $010020
	rts

loc_010022:	; $010022
	tst.b      $3c(a0)
	bne.s      loc_010040
	move.b     $1a(a0), d0
	bpl.s      loc_010030
	neg.b      d0

loc_010030:	; $010030
	addq.b     #$4, d0
	cmpi.b     #$e, d0
	bcs.s      loc_01003C
	move.b     #$e, d0

loc_01003C:	; $01003C
	cmp.b      d0, d1
	bgt.s      loc_010046

loc_010040:	; $010040
	sub.w      d1, $10(a0)
	rts

loc_010046:	; $010046
	bset       #$1, $2a(a0)
	bclr       #$5, $2a(a0)
	move.b     #$1, $21(a0)
	rts

ind_Tile_BG:	; $01005A
	lea        ($FFFF8000).w, a1
	move.w     d2, d0
	lsr.w      #$5, d0
	and.w      ($FFFFEEAE).w, d0
	move.w     $a(a1, d0.w), d0
	move.w     d3, d1
	lsr.w      #$3, d1
	move.w     d1, d4
	lsr.w      #$4, d1
	add.w      d1, d0
	moveq      #-1, d1
	clr.w      d1
	movea.w    d0, a1
	move.b     (a1), d1
	add.w      d1, d1
	move.w     $100ce(pc, d1.w), d1
	move.w     d2, d0
	andi.w     #$70, d0
	add.w      d0, d1
	andi.w     #$e, d4
	add.w      d4, d1
	movea.l    d1, a1
	rts

ind_Tile_FG:	; $010094
	lea        ($FFFF8000).w, a1
	move.w     d2, d0
	lsr.w      #$5, d0
	and.w      ($FFFFEEAE).w, d0
	move.w     $8(a1, d0.w), d0
	move.w     d3, d1
	lsr.w      #$3, d1
	move.w     d1, d4
	lsr.w      #$4, d1
	add.w      d1, d0
	moveq      #-1, d1
	clr.w      d1
	movea.w    d0, a1
	move.b     (a1), d1
	add.w      d1, d1
	move.w     $100ce(pc, d1.w), d1
	move.w     d2, d0
	andi.w     #$70, d0
	add.w      d0, d1
	andi.w     #$e, d4
	add.w      d4, d1
	movea.l    d1, a1
	rts

hunkAddrArray:	; $0100CE
	dc.w $0000,$0080,$0100,$0180,$0200,$0280,$0300,$0380
	dc.w $0400,$0480,$0500,$0580,$0600,$0680,$0700,$0780
	dc.w $0800,$0880,$0900,$0980,$0A00,$0A80,$0B00,$0B80
	dc.w $0C00,$0C80,$0D00,$0D80,$0E00,$0E80,$0F00,$0F80
	dc.w $1000,$1080,$1100,$1180,$1200,$1280,$1300,$1380
	dc.w $1400,$1480,$1500,$1580,$1600,$1680,$1700,$1780
	dc.w $1800,$1880,$1900,$1980,$1A00,$1A80,$1B00,$1B80
	dc.w $1C00,$1C80,$1D00,$1D80,$1E00,$1E80,$1F00,$1F80
	dc.w $2000,$2080,$2100,$2180,$2200,$2280,$2300,$2380
	dc.w $2400,$2480,$2500,$2580,$2600,$2680,$2700,$2780
	dc.w $2800,$2880,$2900,$2980,$2A00,$2A80,$2B00,$2B80
	dc.w $2C00,$2C80,$2D00,$2D80,$2E00,$2E80,$2F00,$2F80
	dc.w $3000,$3080,$3100,$3180,$3200,$3280,$3300,$3380
	dc.w $3400,$3480,$3500,$3580,$3600,$3680,$3700,$3780
	dc.w $3800,$3880,$3900,$3980,$3A00,$3A80,$3B00,$3B80
	dc.w $3C00,$3C80,$3D00,$3D80,$3E00,$3E80,$3F00,$3F80
	dc.w $4000,$4080,$4100,$4180,$4200,$4280,$4300,$4380
	dc.w $4400,$4480,$4500,$4580,$4600,$4680,$4700,$4780
	dc.w $4800,$4880,$4900,$4980,$4A00,$4A80,$4B00,$4B80
	dc.w $4C00,$4C80,$4D00,$4D80,$4E00,$4E80,$4F00,$4F80
	dc.w $5000,$5080,$5100,$5180,$5200,$5280,$5300,$5380
	dc.w $5400,$5480,$5500,$5580,$5600,$5680,$5700,$5780
	dc.w $5800,$5880,$5900,$5980,$5A00,$5A80,$5B00,$5B80
	dc.w $5C00,$5C80,$5D00,$5D80,$5E00,$5E80,$5F00,$5F80
	dc.w $6000,$6080,$6100,$6180,$6200,$6280,$6300,$6380
	dc.w $6400,$6480,$6500,$6580,$6600,$6680,$6700,$6780
	dc.w $6800,$6880,$6900,$6980,$6A00,$6A80,$6B00,$6B80
	dc.w $6C00,$6C80,$6D00,$6D80,$6E00,$6E80,$6F00,$6F80
	dc.w $7000,$7080,$7100,$7180,$7200,$7280,$7300,$7380
	dc.w $7400,$7480,$7500,$7580,$7600,$7680,$7700,$7780
	dc.w $7800,$7880,$7900,$7980,$7A00,$7A80,$7B00,$7B80
	dc.w $7C00,$7C80,$7D00,$7D80,$7E00,$7E80,$7F00,$7F80

indFloor:	; $0102CE
	lea        ($10094).l, a5
	tst.b      ($FFFFF664).w
	beq.s      sub_105DA
	bsr.s      sub_105DA
	move.b     (a4), $1(a4)
	move.w     d1, -(sp)
	sub.w      ($FFFFEE3E).w, d3
	sub.w      ($FFFFEE40).w, d2
	lea        ($1005a).l, a5
	bsr.s      sub_105DA
	add.w      ($FFFFEE3E).w, d3
	add.w      ($FFFFEE40).w, d2
	move.w     (sp)+, d0
	cmp.w      d0, d1
	ble.s      loc_010306
	move.b     $1(a4), (a4)
	move.w     d0, d1

loc_010306:	; $010306
	rts

sub_105DA:	; $010308
	jsr        (a5)
	move.w     (a1), d0
	move.w     d0, d4
	andi.w     #$3ff, d0
	beq.s      loc_010318
	btst       d5, d4
	bne.s      loc_010326

loc_010318:	; $010318
	add.w      a3, d2
	bsr.w      sub_1067E
	sub.w      a3, d2
	addi.w     #$10, d1
	rts

loc_010326:	; $010326
	movea.l    ($FFFFF796).w, a2
	add.w      d0, d0
	move.w     (a2, d0.w), d0
	beq.s      loc_010318
	lea        ($1834a0).l, a2
	move.b     (a2, d0.w), (a4)
	lsl.w      #$4, d0
	move.w     d3, d1
	btst       #$a, d4
	beq.s      loc_01034A
	not.w      d1
	neg.b      (a4)

loc_01034A:	; $01034A
	btst       #$b, d4
	beq.s      loc_01035A
	addi.b     #$40, (a4)
	neg.b      (a4)
	subi.b     #$40, (a4)

loc_01035A:	; $01035A
	andi.w     #$f, d1
	add.w      d0, d1
	lea        ($1836a0).l, a2
	move.b     (a2, d1.w), d0
	ext.w      d0
	eor.w      d6, d4
	btst       #$b, d4
	beq.s      loc_010376
	neg.w      d0

loc_010376:	; $010376
	tst.w      d0
	beq.s      loc_010318
	bmi.s      loc_010392
	cmpi.b     #$10, d0
	beq.s      loc_01039E
	move.w     d2, d1
	andi.w     #$f, d1
	add.w      d1, d0
	move.w     #$f, d1
	sub.w      d0, d1
	rts

loc_010392:	; $010392
	move.w     d2, d1
	andi.w     #$f, d1
	add.w      d1, d0
	bpl.w      loc_010318

loc_01039E:	; $01039E
	sub.w      a3, d2
	bsr.w      sub_1067E
	add.w      a3, d2
	subi.w     #$10, d1
	rts

sub_1067E:	; $0103AC
	jsr        (a5)
	move.w     (a1), d0
	move.w     d0, d4
	andi.w     #$3ff, d0
	beq.s      loc_0103BC
	btst       d5, d4
	bne.s      loc_0103CA

loc_0103BC:	; $0103BC
	move.w     #$f, d1
	move.w     d2, d0
	andi.w     #$f, d0
	sub.w      d0, d1
	rts

loc_0103CA:	; $0103CA
	movea.l    ($FFFFF796).w, a2
	add.w      d0, d0
	move.w     (a2, d0.w), d0
	beq.s      loc_0103BC
	lea        ($1834a0).l, a2
	move.b     (a2, d0.w), (a4)
	lsl.w      #$4, d0
	move.w     d3, d1
	btst       #$a, d4
	beq.s      loc_0103EE
	not.w      d1
	neg.b      (a4)

loc_0103EE:	; $0103EE
	btst       #$b, d4
	beq.s      loc_0103FE
	addi.b     #$40, (a4)
	neg.b      (a4)
	subi.b     #$40, (a4)

loc_0103FE:	; $0103FE
	andi.w     #$f, d1
	add.w      d0, d1
	lea        ($1836a0).l, a2
	move.b     (a2, d1.w), d0
	ext.w      d0
	eor.w      d6, d4
	btst       #$b, d4
	beq.s      loc_01041A
	neg.w      d0

loc_01041A:	; $01041A
	tst.w      d0
	beq.s      loc_0103BC
	bmi.s      loc_010430
	move.w     d2, d1
	andi.w     #$f, d1
	add.w      d1, d0
	move.w     #$f, d1
	sub.w      d0, d1
	rts

loc_010430:	; $010430
	move.w     d2, d1
	andi.w     #$f, d1
	add.w      d1, d0
	bpl.w      loc_0103BC
	not.w      d1
	rts

Ring_FindFloor:	; $010440
	lea        ($10094).l, a5
	tst.b      ($FFFFF664).w
	beq.s      sub_1074C
	bsr.s      sub_1074C
	move.b     (a4), $1(a4)
	move.w     d1, -(sp)
	sub.w      ($FFFFEE3E).w, d3
	sub.w      ($FFFFEE40).w, d2
	lea        ($1005a).l, a5
	bsr.s      sub_1074C
	add.w      ($FFFFEE3E).w, d3
	add.w      ($FFFFEE40).w, d2
	move.w     (sp)+, d0
	cmp.w      d0, d1
	ble.s      loc_010478
	move.b     $1(a4), (a4)
	move.w     d0, d1

loc_010478:	; $010478
	rts

sub_1074C:	; $01047A
	jsr        (a5)
	move.w     (a1), d0
	move.w     d0, d4
	andi.w     #$3ff, d0
	beq.s      loc_01048A
	btst       d5, d4
	bne.s      loc_010490

loc_01048A:	; $01048A
	move.w     #$10, d1
	rts

loc_010490:	; $010490
	movea.l    ($FFFFF796).w, a2
	add.w      d0, d0
	move.w     (a2, d0.w), d0
	beq.s      loc_01048A
	lea        ($1834a0).l, a2
	move.b     (a2, d0.w), (a4)
	lsl.w      #$4, d0
	move.w     d3, d1
	btst       #$a, d4
	beq.s      loc_0104B4
	not.w      d1
	neg.b      (a4)

loc_0104B4:	; $0104B4
	btst       #$b, d4
	beq.s      loc_0104C4
	addi.b     #$40, (a4)
	neg.b      (a4)
	subi.b     #$40, (a4)

loc_0104C4:	; $0104C4
	andi.w     #$f, d1
	add.w      d0, d1
	lea        ($1836a0).l, a2
	move.b     (a2, d1.w), d0
	ext.w      d0
	eor.w      d6, d4
	btst       #$b, d4
	beq.s      loc_0104E0
	neg.w      d0

loc_0104E0:	; $0104E0
	tst.w      d0
	beq.s      loc_01048A
	bmi.s      loc_0104FC
	cmpi.b     #$10, d0
	beq.s      loc_010508
	move.w     d2, d1
	andi.w     #$f, d1
	add.w      d1, d0
	move.w     #$f, d1
	sub.w      d0, d1
	rts

loc_0104FC:	; $0104FC
	move.w     d2, d1
	andi.w     #$f, d1
	add.w      d1, d0
	bpl.w      loc_01048A

loc_010508:	; $010508
	sub.w      a3, d2
	bsr.w      sub_1067E
	add.w      a3, d2
	subi.w     #$10, d1
	rts

indWall:	; $010516
	lea        ($10094).l, a5
	tst.b      ($FFFFF664).w
	beq.s      sub_10846
	bsr.s      sub_10846
	move.b     (a4), $1(a4)
	move.w     d1, -(sp)
	move.w     a3, d0
	bpl.s      loc_01053C
	eori.w     #$f, d3
	sub.w      ($FFFFEE3E).w, d3
	eori.w     #$f, d3
	bra.s      loc_010540

loc_01053C:	; $01053C
	sub.w      ($FFFFEE3E).w, d3

loc_010540:	; $010540
	sub.w      ($FFFFEE40).w, d2
	lea        ($1005a).l, a5
	bsr.s      sub_10846
	move.w     a3, d0
	bpl.s      loc_01055E
	eori.w     #$f, d3
	add.w      ($FFFFEE3E).w, d3
	eori.w     #$f, d3
	bra.s      loc_010562

loc_01055E:	; $01055E
	add.w      ($FFFFEE3E).w, d3

loc_010562:	; $010562
	add.w      ($FFFFEE40).w, d2
	move.w     (sp)+, d0
	cmp.w      d0, d1
	ble.s      loc_010572
	move.b     $1(a4), (a4)
	move.w     d0, d1

loc_010572:	; $010572
	rts

sub_10846:	; $010574
	jsr        (a5)
	move.w     (a1), d0
	move.w     d0, d4
	andi.w     #$3ff, d0
	beq.s      loc_010584
	btst       d5, d4
	bne.s      loc_010592

loc_010584:	; $010584
	add.w      a3, d3
	bsr.w      sub_108EA
	sub.w      a3, d3
	addi.w     #$10, d1
	rts

loc_010592:	; $010592
	movea.l    ($FFFFF796).w, a2
	add.w      d0, d0
	move.w     (a2, d0.w), d0
	beq.s      loc_010584
	lea        ($1834a0).l, a2
	move.b     (a2, d0.w), (a4)
	lsl.w      #$4, d0
	move.w     d2, d1
	btst       #$b, d4
	beq.s      loc_0105BE
	not.w      d1
	addi.b     #$40, (a4)
	neg.b      (a4)
	subi.b     #$40, (a4)

loc_0105BE:	; $0105BE
	btst       #$a, d4
	beq.s      loc_0105C6
	neg.b      (a4)

loc_0105C6:	; $0105C6
	andi.w     #$f, d1
	add.w      d0, d1
	lea        ($1856a0).l, a2
	move.b     (a2, d1.w), d0
	ext.w      d0
	eor.w      d6, d4
	btst       #$a, d4
	beq.s      loc_0105E2
	neg.w      d0

loc_0105E2:	; $0105E2
	tst.w      d0
	beq.s      loc_010584
	bmi.s      loc_0105FE
	cmpi.b     #$10, d0
	beq.s      loc_01060A
	move.w     d3, d1
	andi.w     #$f, d1
	add.w      d1, d0
	move.w     #$f, d1
	sub.w      d0, d1
	rts

loc_0105FE:	; $0105FE
	move.w     d3, d1
	andi.w     #$f, d1
	add.w      d1, d0
	bpl.w      loc_010584

loc_01060A:	; $01060A
	sub.w      a3, d3
	bsr.w      sub_108EA
	add.w      a3, d3
	subi.w     #$10, d1
	rts

sub_108EA:	; $010618
	jsr        (a5)
	move.w     (a1), d0
	move.w     d0, d4
	andi.w     #$3ff, d0
	beq.s      loc_010628
	btst       d5, d4
	bne.s      loc_010636

loc_010628:	; $010628
	move.w     #$f, d1
	move.w     d3, d0
	andi.w     #$f, d0
	sub.w      d0, d1
	rts

loc_010636:	; $010636
	movea.l    ($FFFFF796).w, a2
	add.w      d0, d0
	move.w     (a2, d0.w), d0
	beq.s      loc_010628
	lea        ($1834a0).l, a2
	move.b     (a2, d0.w), (a4)
	lsl.w      #$4, d0
	move.w     d2, d1
	btst       #$b, d4
	beq.s      loc_010662
	not.w      d1
	addi.b     #$40, (a4)
	neg.b      (a4)
	subi.b     #$40, (a4)

loc_010662:	; $010662
	btst       #$a, d4
	beq.s      loc_01066A
	neg.b      (a4)

loc_01066A:	; $01066A
	andi.w     #$f, d1
	add.w      d0, d1
	lea        ($1856a0).l, a2
	move.b     (a2, d1.w), d0
	ext.w      d0
	eor.w      d6, d4
	btst       #$a, d4
	beq.s      loc_010686
	neg.w      d0

loc_010686:	; $010686
	tst.w      d0
	beq.s      loc_010628
	bmi.s      loc_01069C
	move.w     d3, d1
	andi.w     #$f, d1
	add.w      d1, d0
	move.w     #$f, d1
	sub.w      d0, d1
	rts

loc_01069C:	; $01069C
	move.w     d3, d1
	andi.w     #$f, d1
	add.w      d1, d0
	bpl.w      loc_010628
	not.w      d1
	rts

onvertCollisionArray:	; $0106AC
	rts

sub_10980:	; $0106AE
	tst.w      ($FFFFFFD8).w
	bne.w      sub_10A10
	move.l     ($FFFFF7B4).w, ($FFFFF796).w
	cmpi.b     #$c, $46(a0)
	beq.s      loc_0106CA
	move.l     ($FFFFF7B8).w, ($FFFFF796).w

loc_0106CA:	; $0106CA
	move.b     $47(a0), d5
	move.l     $10(a0), d3
	move.l     $14(a0), d2
	move.w     $18(a0), d1
	ext.l      d1
	asl.l      #$8, d1
	add.l      d1, d3
	move.w     $1a(a0), d1
	ext.l      d1
	asl.l      #$8, d1
	add.l      d1, d2
	swap       d2
	swap       d3
	move.b     d0, ($FFFFF768).w
	move.b     d0, ($FFFFF76A).w
	move.b     d0, d1
	addi.b     #$20, d0
	bpl.s      loc_01070A
	move.b     d1, d0
	bpl.s      loc_010704
	subq.b     #$1, d0

loc_010704:	; $010704
	addi.b     #$20, d0
	bra.s      loc_010714

loc_01070A:	; $01070A
	move.b     d1, d0
	bpl.s      loc_010710
	addq.b     #$1, d0

loc_010710:	; $010710
	addi.b     #$1f, d0

loc_010714:	; $010714
	andi.b     #$c0, d0
	beq.w      heckFloorDist_Part2
	cmpi.b     #$80, d0
	beq.w      heckCeilingDist_Part2
	tst.w      ($FFFFFFD8).w
	bne.s      loc_010732
	andi.b     #$38, d1
	bne.s      loc_010732
	addq.w     #$8, d2

loc_010732:	; $010732
	cmpi.b     #$40, d0
	beq.w      loc_010DB2
	bra.w      loc_010B12

sub_10A10:	; $01073E
	move.l     ($FFFFF7B4).w, ($FFFFF796).w
	cmpi.b     #$c, $46(a0)
	beq.s      loc_010752
	move.l     ($FFFFF7B8).w, ($FFFFF796).w

loc_010752:	; $010752
	move.b     $47(a0), d5
	move.l     $10(a0), d3
	move.l     $14(a0), d2
	move.w     $18(a0), d1
	ext.l      d1
	asl.l      #$8, d1
	add.l      d1, d3
	move.w     $1a(a0), d1
	ext.l      d1
	asl.l      #$8, d1
	add.l      d1, d2
	swap       d2
	swap       d3
	move.b     d0, ($FFFFF768).w
	move.b     d0, ($FFFFF76A).w
	move.b     d0, d1
	addi.b     #$20, d0
	bpl.s      loc_010792
	move.b     d1, d0
	bpl.s      loc_01078C
	subq.b     #$1, d0

loc_01078C:	; $01078C
	addi.b     #$20, d0
	bra.s      loc_01079C

loc_010792:	; $010792
	move.b     d1, d0
	bpl.s      loc_010798
	addq.b     #$1, d0

loc_010798:	; $010798
	addi.b     #$1f, d0

loc_01079C:	; $01079C
	andi.b     #$c0, d0
	beq.w      sub_10B84
	cmpi.b     #$80, d0
	beq.w      heckCeilingDist_WithRadius
	cmpi.b     #$40, d0
	beq.w      loc_010DD2
	bra.w      loc_010B2E

lcRoomOverHead:	; $0107B8
	move.l     ($FFFFF7B4).w, ($FFFFF796).w
	cmpi.b     #$c, $46(a0)
	beq.s      loc_0107CC
	move.l     ($FFFFF7B8).w, ($FFFFF796).w

loc_0107CC:	; $0107CC
	move.b     $47(a0), d5
	move.b     d0, ($FFFFF768).w
	move.b     d0, ($FFFFF76A).w
	addi.b     #$20, d0
	andi.b     #$c0, d0
	cmpi.b     #$40, d0
	beq.w      heckLeftCeilingDist
	cmpi.b     #$80, d0
	beq.w      Sonic_CheckCeiling
	cmpi.b     #$c0, d0
	beq.w      heckRightCeilingDist

Sonic_CheckFloor:	; $0107F8
	move.l     ($FFFFF7B4).w, ($FFFFF796).w
	cmpi.b     #$c, $46(a0)
	beq.s      loc_01080C
	move.l     ($FFFFF7B8).w, ($FFFFF796).w

loc_01080C:	; $01080C
	move.b     $46(a0), d5
	move.w     $14(a0), d2
	move.w     $10(a0), d3
	moveq      #$0, d0
	move.b     $1e(a0), d0
	ext.w      d0
	add.w      d0, d2
	move.b     $1f(a0), d0
	ext.w      d0
	add.w      d0, d3
	lea        ($FFFFF768).w, a4
	movea.w    #$10, a3
	move.w     #$0, d6
	bsr.w      indFloor
	move.w     d1, -(sp)
	move.w     $14(a0), d2
	move.w     $10(a0), d3
	moveq      #$0, d0
	move.b     $1e(a0), d0
	ext.w      d0
	add.w      d0, d2
	move.b     $1f(a0), d0
	ext.w      d0
	sub.w      d0, d3
	lea        ($FFFFF76A).w, a4
	movea.w    #$10, a3
	move.w     #$0, d6
	bsr.w      indFloor
	move.w     (sp)+, d0
	move.b     #$0, d2

loc_01086C:	; $01086C
	move.b     ($FFFFF76A).w, d3
	cmp.w      d0, d1
	ble.s      loc_01087A
	move.b     ($FFFFF768).w, d3
	exg        d0, d1

loc_01087A:	; $01087A
	btst       #$0, d3
	beq.s      loc_010882
	move.b     d2, d3

loc_010882:	; $010882
	rts

heckFloorDist:	; $010884
	move.w     $14(a0), d2
	move.w     $10(a0), d3

heckFloorDist_Part2:	; $01088C
	addi.w     #$a, d2
	lea        ($FFFFF768).w, a4
	movea.w    #$10, a3
	move.w     #$0, d6
	bsr.w      indFloor
	move.b     #$0, d2

loc_0108A4:	; $0108A4
	move.b     ($FFFFF768).w, d3
	btst       #$0, d3
	beq.s      loc_0108B0
	move.b     d2, d3

loc_0108B0:	; $0108B0
	rts

sub_10B84:	; $0108B2
	move.b     $1f(a0), d0
	ext.w      d0
	add.w      d0, d2
	lea        ($FFFFF768).w, a4
	movea.w    #$10, a3
	move.w     #$0, d6
	bsr.w      indFloor
	move.b     #$0, d2
	bra.s      loc_0108A4

sub_10BA2:	; $0108D0
	move.w     $10(a0), d3
	move.w     $14(a0), d2
	subq.w     #$4, d2
	move.l     ($FFFFF7B4).w, ($FFFFF796).w
	cmpi.b     #$d, $47(a0)
	beq.s      loc_0108EE
	move.l     ($FFFFF7B8).w, ($FFFFF796).w

loc_0108EE:	; $0108EE
	lea        ($FFFFF768).w, a4
	move.b     #$0, (a4)
	movea.w    #$10, a3
	move.w     #$0, d6
	move.b     $47(a0), d5
	movem.l    a4-a6, -(sp)
	bsr.w      indFloor
	movem.l    (sp)+, a4-a6
	move.b     ($FFFFF768).w, d3
	btst       #$0, d3
	beq.s      loc_01091C
	move.b     #$0, d3

loc_01091C:	; $01091C
	rts

hkFloorEdge:	; $01091E
	move.w     $10(a0), d3

hkFloorEdge_Part2:	; $010922
	move.w     $14(a0), d2
	moveq      #$0, d0
	move.b     $1e(a0), d0
	ext.w      d0
	add.w      d0, d2

hkFloorEdge_Part3:	; $010930
	move.l     ($FFFFF7B4).w, ($FFFFF796).w
	cmpi.b     #$c, $46(a0)
	beq.s      loc_010944
	move.l     ($FFFFF7B8).w, ($FFFFF796).w

loc_010944:	; $010944
	lea        ($FFFFF768).w, a4
	move.b     #$0, (a4)
	movea.w    #$10, a3
	move.w     #$0, d6
	move.b     $46(a0), d5
	movem.l    a4-a6, -(sp)
	bsr.w      indFloor
	movem.l    (sp)+, a4-a6
	move.b     ($FFFFF768).w, d3
	btst       #$0, d3
	beq.s      loc_010972
	move.b     #$0, d3

loc_010972:	; $010972
	rts

SonicOnObjHitFloor:	; $010974
	move.w     $10(a1), d3
	move.w     $14(a1), d2
	moveq      #$0, d0
	move.b     $1e(a1), d0
	ext.w      d0
	add.w      d0, d2
	move.l     ($FFFFF7B4).w, ($FFFFF796).w
	cmpi.b     #$c, $46(a1)
	beq.s      loc_01099A
	move.l     ($FFFFF7B8).w, ($FFFFF796).w

loc_01099A:	; $01099A
	lea        ($FFFFF768).w, a4
	move.b     #$0, (a4)
	movea.w    #$10, a3
	move.w     #$0, d6
	move.b     $46(a1), d5
	bsr.w      indFloor
	move.b     ($FFFFF768).w, d3
	btst       #$0, d3
	beq.s      loc_0109C0
	move.b     #$0, d3

loc_0109C0:	; $0109C0
	rts

ObjCheckFloorDist:	; $0109C2
	move.w     $10(a0), d3

ObjCheckFloorDist2:	; $0109C6
	move.w     $14(a0), d2
	move.b     $1e(a0), d0
	ext.w      d0
	add.w      d0, d2
	lea        ($FFFFF768).w, a4
	move.b     #$0, (a4)
	movea.w    #$10, a3
	move.w     #$0, d6
	moveq      #$c, d5
	bsr.w      indFloor
	move.b     ($FFFFF768).w, d3
	btst       #$0, d3
	beq.s      loc_0109F6
	move.b     #$0, d3

loc_0109F6:	; $0109F6
	rts

ireCheckFloorDist:	; $0109F8
	move.w     $10(a1), d3
	move.w     $14(a1), d2
	move.b     $1e(a1), d0
	ext.w      d0
	add.w      d0, d2
	lea        ($FFFFF768).w, a4
	move.b     #$0, (a4)
	movea.w    #$10, a3
	move.w     #$0, d6
	moveq      #$c, d5
	bra.w      indFloor

RingCheckFloorDist:	; $010A1E
	move.w     $10(a0), d3
	move.w     $14(a0), d2
	move.b     $1e(a0), d0
	ext.w      d0
	add.w      d0, d2
	lea        ($FFFFF768).w, a4
	move.b     #$0, (a4)
	movea.w    #$10, a3
	move.w     #$0, d6
	moveq      #$c, d5
	bra.w      Ring_FindFloor

heckRightCeilingDist:	; $010A44
	move.w     $14(a0), d2
	move.w     $10(a0), d3
	moveq      #$0, d0
	move.b     $1f(a0), d0
	ext.w      d0
	sub.w      d0, d2
	move.b     $1e(a0), d0
	ext.w      d0
	add.w      d0, d3
	lea        ($FFFFF768).w, a4
	movea.w    #$10, a3
	move.w     #$0, d6
	bsr.w      indWall
	move.w     d1, -(sp)
	move.w     $14(a0), d2
	move.w     $10(a0), d3
	moveq      #$0, d0
	move.b     $1f(a0), d0
	ext.w      d0
	add.w      d0, d2
	move.b     $1e(a0), d0
	ext.w      d0
	add.w      d0, d3
	lea        ($FFFFF76A).w, a4
	movea.w    #$10, a3
	move.w     #$0, d6
	bsr.w      indWall
	move.w     (sp)+, d0
	move.b     #$c0, d2
	bra.w      loc_01086C

sub_10D76:	; $010AA4
	move.w     $14(a0), d2
	move.w     $10(a0), d3
	moveq      #$0, d0
	move.b     $1e(a0), d0
	ext.w      d0
	sub.w      d0, d2
	move.b     $1f(a0), d0
	ext.w      d0
	add.w      d0, d3
	lea        ($FFFFF768).w, a4
	movea.w    #$10, a3
	move.w     #$0, d6
	bsr.w      indWall
	move.w     d1, -(sp)
	move.w     $14(a0), d2
	move.w     $10(a0), d3
	moveq      #$0, d0
	move.b     $1e(a0), d0
	ext.w      d0
	add.w      d0, d2
	move.b     $1f(a0), d0
	ext.w      d0
	add.w      d0, d3
	lea        ($FFFFF76A).w, a4
	movea.w    #$10, a3
	move.w     #$0, d6
	bsr.w      indWall
	move.w     (sp)+, d0
	move.b     #$c0, d2
	bra.w      loc_01086C

heckRightWallDist:	; $010B04
	move.w     $14(a0), d2
	move.w     $10(a0), d3
	tst.w      ($FFFFFFD8).w
	bne.s      loc_010B2E

loc_010B12:	; $010B12
	addi.w     #$a, d3
	lea        ($FFFFF768).w, a4
	movea.w    #$10, a3
	move.w     #$0, d6
	bsr.w      indWall
	move.b     #$c0, d2
	bra.w      loc_0108A4

loc_010B2E:	; $010B2E
	move.b     $1f(a0), d0
	ext.w      d0
	add.w      d0, d3
	lea        ($FFFFF768).w, a4
	movea.w    #$10, a3
	move.w     #$0, d6
	bsr.w      indWall
	move.b     #$c0, d2
	bra.w      loc_0108A4

ObjCheckRightWallDist:	; $010B4E
	add.w      $10(a0), d3
	move.w     $14(a0), d2
	lea        ($FFFFF768).w, a4
	move.b     #$0, (a4)
	movea.w    #$10, a3
	move.w     #$0, d6
	moveq      #$d, d5
	bsr.w      indWall
	move.b     ($FFFFF768).w, d3
	btst       #$0, d3
	beq.s      loc_010B7A
	move.b     #$c0, d3

loc_010B7A:	; $010B7A
	rts

Sonic_CheckCeiling:	; $010B7C
	move.w     $14(a0), d2
	move.w     $10(a0), d3
	moveq      #$0, d0
	move.b     $1e(a0), d0
	ext.w      d0
	sub.w      d0, d2
	eori.w     #$f, d2
	move.b     $1f(a0), d0
	ext.w      d0
	add.w      d0, d3
	lea        ($FFFFF768).w, a4
	movea.w    #$fff0, a3
	move.w     #$800, d6
	bsr.w      indFloor
	move.w     d1, -(sp)
	move.w     $14(a0), d2
	move.w     $10(a0), d3
	moveq      #$0, d0
	move.b     $1e(a0), d0
	ext.w      d0
	sub.w      d0, d2
	eori.w     #$f, d2
	move.b     $1f(a0), d0
	ext.w      d0
	sub.w      d0, d3
	lea        ($FFFFF76A).w, a4
	movea.w    #$fff0, a3
	move.w     #$800, d6
	bsr.w      indFloor
	move.w     (sp)+, d0
	move.b     #$80, d2
	bra.w      loc_01086C

sub_10EB6:	; $010BE4
	move.w     $14(a0), d2
	move.w     $10(a0), d3
	moveq      #$0, d0
	move.b     $1e(a0), d0
	ext.w      d0
	sub.w      d0, d2
	eori.w     #$f, d2
	move.b     $1f(a0), d0
	ext.w      d0
	subq.w     #$2, d0
	add.w      d0, d3
	lea        ($FFFFF768).w, a4
	movea.w    #$fff0, a3
	move.w     #$800, d6
	bsr.w      indFloor
	move.w     d1, -(sp)
	move.w     $14(a0), d2
	move.w     $10(a0), d3
	moveq      #$0, d0
	move.b     $1e(a0), d0
	ext.w      d0
	sub.w      d0, d2
	eori.w     #$f, d2
	move.b     $1f(a0), d0
	ext.w      d0
	subq.w     #$2, d0
	sub.w      d0, d3
	lea        ($FFFFF76A).w, a4
	movea.w    #$fff0, a3
	move.w     #$800, d6
	bsr.w      indFloor
	move.w     (sp)+, d0
	move.b     #$80, d2
	bra.w      loc_01086C

heckCeilingDist:	; $010C50
	move.w     $14(a0), d2
	move.w     $10(a0), d3

heckCeilingDist_Part2:	; $010C58
	subi.w     #$a, d2
	eori.w     #$f, d2
	lea        ($FFFFF768).w, a4
	movea.w    #$fff0, a3
	move.w     #$800, d6
	bsr.w      indFloor
	move.b     #$80, d2
	bra.w      loc_0108A4

heckCeilingDist_WithRadius:	; $010C78
	move.b     $1f(a0), d0
	ext.w      d0
	sub.w      d0, d2
	eori.w     #$f, d2
	lea        ($FFFFF768).w, a4
	movea.w    #$fff0, a3
	move.w     #$800, d6
	bsr.w      indFloor
	move.b     #$80, d2
	bra.w      loc_0108A4

ObjCheckCeilingDist:	; $010C9C
	move.w     $14(a0), d2
	move.w     $10(a0), d3
	moveq      #$0, d0
	move.b     $1e(a0), d0
	ext.w      d0
	sub.w      d0, d2
	eori.w     #$f, d2
	lea        ($FFFFF768).w, a4
	movea.w    #$fff0, a3
	move.w     #$800, d6
	moveq      #$d, d5
	bsr.w      indFloor
	move.b     ($FFFFF768).w, d3
	btst       #$0, d3
	beq.s      loc_010CD2
	move.b     #$80, d3

loc_010CD2:	; $010CD2
	rts

heckLeftCeilingDist:	; $010CD4
	move.w     $14(a0), d2
	move.w     $10(a0), d3
	moveq      #$0, d0
	move.b     $1f(a0), d0
	ext.w      d0
	sub.w      d0, d2
	move.b     $1e(a0), d0
	ext.w      d0
	sub.w      d0, d3
	eori.w     #$f, d3
	lea        ($FFFFF768).w, a4
	movea.w    #$fff0, a3
	move.w     #$400, d6
	bsr.w      indWall
	move.w     d1, -(sp)
	move.w     $14(a0), d2
	move.w     $10(a0), d3
	moveq      #$0, d0
	move.b     $1f(a0), d0
	ext.w      d0
	add.w      d0, d2
	move.b     $1e(a0), d0
	ext.w      d0
	sub.w      d0, d3
	eori.w     #$f, d3
	lea        ($FFFFF76A).w, a4
	movea.w    #$fff0, a3
	move.w     #$400, d6
	bsr.w      indWall
	move.w     (sp)+, d0
	move.b     #$40, d2
	bra.w      loc_01086C

sub_1100E:	; $010D3C
	move.w     $14(a0), d2
	move.w     $10(a0), d3
	moveq      #$0, d0
	move.b     $1e(a0), d0
	ext.w      d0
	sub.w      d0, d2
	move.b     $1f(a0), d0
	ext.w      d0
	sub.w      d0, d3
	eori.w     #$f, d3
	lea        ($FFFFF768).w, a4
	movea.w    #$fff0, a3
	move.w     #$400, d6
	bsr.w      indWall
	move.w     d1, -(sp)
	move.w     $14(a0), d2
	move.w     $10(a0), d3
	moveq      #$0, d0
	move.b     $1e(a0), d0
	ext.w      d0
	add.w      d0, d2
	move.b     $1f(a0), d0
	ext.w      d0
	sub.w      d0, d3
	eori.w     #$f, d3
	lea        ($FFFFF76A).w, a4
	movea.w    #$fff0, a3
	move.w     #$400, d6
	bsr.w      indWall
	move.w     (sp)+, d0
	move.b     #$40, d2
	bra.w      loc_01086C

heckLeftWallDist:	; $010DA4
	move.w     $14(a0), d2
	move.w     $10(a0), d3
	tst.w      ($FFFFFFD8).w
	bne.s      loc_010DD2

loc_010DB2:	; $010DB2
	subi.w     #$a, d3
	eori.w     #$f, d3
	lea        ($FFFFF768).w, a4
	movea.w    #$fff0, a3
	move.w     #$400, d6
	bsr.w      indWall
	move.b     #$40, d2
	bra.w      loc_0108A4

loc_010DD2:	; $010DD2
	move.b     $1f(a0), d0
	ext.w      d0
	sub.w      d0, d3
	eori.w     #$f, d3
	lea        ($FFFFF768).w, a4
	movea.w    #$fff0, a3
	move.w     #$400, d6
	bsr.w      indWall
	move.b     #$40, d2
	bra.w      loc_0108A4

sub_110C8:	; $010DF6
	move.l     ($FFFFF7B4).w, ($FFFFF796).w
	cmpi.b     #$c, $46(a0)
	beq.s      loc_010E0A
	move.l     ($FFFFF7B8).w, ($FFFFF796).w

loc_010E0A:	; $010E0A
	move.w     $10(a0), d3
	move.w     $14(a0), d2
	move.b     $1e(a0), d0
	ext.w      d0
	sub.w      d0, d3
	eori.w     #$f, d3
	lea        ($FFFFF768).w, a4
	move.b     #$0, (a4)
	movea.w    #$fff0, a3
	move.w     #$400, d6
	move.b     $47(a0), d5
	bsr.w      indWall
	move.b     ($FFFFF768).w, d3
	btst       #$0, d3
	beq.s      loc_010E44
	move.b     #$40, d3

loc_010E44:	; $010E44
	rts

ObjCheckLeftWallDist:	; $010E46
	add.w      $10(a0), d3

ObjCheckLeftWallDist_Part2:	; $010E4A
	move.w     $14(a0), d2
	lea        ($FFFFF768).w, a4
	move.b     #$0, (a4)
	movea.w    #$fff0, a3
	move.w     #$400, d6
	moveq      #$d, d5
	bsr.w      indWall
	move.b     ($FFFFF768).w, d3
	btst       #$0, d3
	beq.s      loc_010E72
	move.b     #$40, d3

loc_010E72:	; $010E72
	rts
	rts

TouchResponse_CompetitionMode:	; $010E76
	nop
	move.w     $10(a0), d2
	move.w     $14(a0), d3
	subi.w     #$4, d2
	moveq      #$0, d5
	move.b     $1e(a0), d5
	subq.b     #$3, d5
	sub.w      d5, d3
	move.w     #$8, d4
	add.w      d5, d5
	bra.s      Touch_Process

TouchResponse:	; $010E96
	nop
	jsr        ($f370).l
	bsr.w      ShieldTouchResponse
	tst.b      $38(a0)
	bne.s      Touch_NoInstaShield
	move.b     $2b(a0), d0
	andi.b     #$73, d0
	bne.s      Touch_NoInstaShield
	cmpi.b     #$1, $2f(a0)
	bne.s      Touch_NoInstaShield
	move.b     $2b(a0), d0
	move.w     d0, -(sp)
	bset       #$1, $2b(a0)
	move.w     $10(a0), d2
	move.w     $14(a0), d3
	subi.w     #$18, d2
	subi.w     #$18, d3
	move.w     #$30, d4
	move.w     #$30, d5
	bsr.s      Touch_Process
	move.w     (sp)+, d0
	btst       #$1, d0
	bne.s      loc_010EEE
	bclr       #$1, $2b(a0)

loc_010EEE:	; $010EEE
	moveq      #$0, d0
	rts

Touch_NoInstaShield:	; $010EF2
	move.w     $10(a0), d2
	move.w     $14(a0), d3
	subi.w     #$8, d2
	moveq      #$0, d5
	move.b     $1e(a0), d5
	subq.b     #$3, d5
	sub.w      d5, d3
	move.w     #$10, d4
	add.w      d5, d5

Touch_Process:	; $010F0E
	lea        ($FFFFE380).w, a4
	move.w     (a4)+, d6
	beq.s      loc_010F24

Touch_Loop:	; $010F16
	movea.w    (a4)+, a1
	move.b     $28(a1), d0
	bne.s      Touch_Width

Touch_NextObj:	; $010F1E
	subq.w     #$2, d6
	bne.s      Touch_Loop
	moveq      #$0, d0

loc_010F24:	; $010F24
	rts

Touch_Width:	; $010F26
	andi.w     #$3f, d0
	add.w      d0, d0
	lea        $10f6a(pc, d0.w), a2
	moveq      #$0, d1
	move.b     (a2)+, d1
	move.w     $10(a1), d0
	sub.w      d1, d0
	sub.w      d2, d0
	bcc.s      loc_010F46
	add.w      d1, d1
	add.w      d1, d0
	bcs.s      Touch_Height
	bra.s      Touch_NextObj

loc_010F46:	; $010F46
	cmp.w      d4, d0
	bhi.s      Touch_NextObj

Touch_Height:	; $010F4A
	moveq      #$0, d1
	move.b     (a2)+, d1
	move.w     $14(a1), d0
	sub.w      d1, d0
	sub.w      d3, d0
	bcc.s      loc_010F62
	add.w      d1, d1
	add.w      d1, d0
	bcs.w      Touch_ChkValue
	bra.s      Touch_NextObj

loc_010F62:	; $010F62
	cmp.w      d5, d0
	bhi.s      Touch_NextObj
	bra.w      Touch_ChkValue

Touch_Sizes:	; $010F6A
	dc.w $0404,$1414,$0C14,$140C,$0410,$0C12,$1010,$0606
	dc.w $180C,$0C10,$1008,$0808,$1410,$1408,$0E0E,$1818
	dc.w $2810,$1018,$0810,$2070,$4020,$8020,$2020,$0808
	dc.w $0404,$2008,$0C0C,$0804,$1804,$2804,$0408,$0418
	dc.w $0428,$1818,$1818,$0C18,$4808,$1828,$1004,$2002
	dc.w $101C,$0C24,$1002,$0440,$1840,$2010,$1C14,$1002
	dc.w $1001,$0208

Touch_ChkValue:	; $010FCE
	move.b     $28(a1), d1
	andi.b     #$c0, d1
	beq.w      Touch_Enemy
	cmpi.b     #$c0, d1
	beq.w      Touch_Special
	tst.b      d1
	bmi.w      Touch_ChkHurt
	move.b     $28(a1), d0
	andi.b     #$3f, d0
	cmpi.b     #$6, d0
	beq.s      Touch_Monitor
	move.b     ($FFFFB034).w, d0
	tst.w      ($FFFFFFD8).w
	beq.s      loc_011004
	move.b     $34(a0), d0

loc_011004:	; $011004
	cmpi.b     #$5a, d0
	bcc.w      loc_011012
	move.b     #$4, $5(a1)

loc_011012:	; $011012
	rts

Touch_Monitor:	; $011014
	tst.w      $1a(a0)
	bpl.s      loc_011040
	move.w     $14(a0), d0
	subi.w     #$10, d0
	cmp.w      $14(a1), d0
	bcs.s      loc_011062
	neg.w      $1a(a0)
	move.w     #$fe80, $1a(a1)
	tst.b      $3c(a1)
	bne.s      loc_011062
	move.b     #$4, $3c(a1)
	rts

loc_011040:	; $011040
	cmpa.w     #$b000, a0
	beq.s      loc_01104C
	tst.w      ($FFFFFFD8).w
	beq.s      loc_011062

loc_01104C:	; $01104C
	cmpi.b     #$2, $20(a0)
	bne.s      loc_011062
	neg.w      $1a(a0)
	move.b     #$4, $5(a1)
	move.w     a0, $42(a1)

loc_011062:	; $011062
	rts

Touch_Enemy:	; $011064
	btst       #$1, $2b(a0)
	bne.s      loc_0110BA
	cmpi.b     #$9, $20(a0)
	beq.s      loc_0110BA
	cmpi.b     #$2, $20(a0)
	beq.s      loc_0110BA
	cmpi.b     #$1, $38(a0)
	bne.w      Touch_ChkHurt
	tst.b      $2f(a0)
	beq.w      Touch_ChkHurt
	btst       #$6, $2a(a0)
	bne.w      Touch_ChkHurt
	move.w     $10(a0), d1
	move.w     $14(a0), d2
	sub.w      $10(a1), d1
	sub.w      $14(a1), d2
	jsr        ($226c).l
	subi.b     #$20, d0
	cmpi.b     #$40, d0
	bcc.w      Touch_ChkHurt

loc_0110BA:	; $0110BA
	tst.b      $29(a1)
	beq.s      Touch_EnemyNormal
	neg.w      $18(a0)
	neg.w      $1a(a0)
	neg.w      $1c(a0)
	move.b     $28(a1), $25(a1)
	move.b     #$0, $28(a1)
	subq.b     #$1, $29(a1)
	bne.s      loc_0110E4
	bset       #$7, $2a(a1)

loc_0110E4:	; $0110E4
	rts

Touch_EnemyNormal:	; $0110E6
	btst       #$2, $2a(a1)
	beq.s      loc_0110F8
	move.b     $3b(a1), d0
	movea.w    $3c(a1), a2
	bclr       d0, (a2)

loc_0110F8:	; $0110F8
	bset       #$7, $2a(a1)
	moveq      #$0, d0
	move.w     ($FFFFF7D0).w, d0
	addq.w     #$2, ($FFFFF7D0).w
	cmpi.w     #$6, d0
	bcs.s      loc_011110
	moveq      #$6, d0

loc_011110:	; $011110
	move.w     d0, $3e(a1)
	move.w     $11162(pc, d0.w), d0
	cmpi.w     #$20, ($FFFFF7D0).w
	bcs.s      loc_01112A
	move.w     #$3e8, d0
	move.w     #$a, $3e(a1)

loc_01112A:	; $01112A
	movea.w    a0, a3
	bsr.w      HUD_AddToScore_E6F0
	move.l     #$1d5a6, (a1)
	move.b     #$0, $5(a1)
	tst.w      $1a(a0)
	bmi.s      loc_011152
	move.w     $14(a0), d0
	cmp.w      $14(a1), d0
	bcc.s      loc_01115A
	neg.w      $1a(a0)
	rts

loc_011152:	; $011152
	addi.w     #$100, $1a(a0)
	rts

loc_01115A:	; $01115A
	subi.w     #$100, $1a(a0)
	rts

nemy_Points:	; $011162
	dc.w $000A,$0014,$0032,$0064
	bset       #$7, $2a(a1)

Touch_ChkHurt:	; $011170
	move.b     $2b(a0), d0
	andi.b     #$73, d0
	beq.s      Touch_ChkHurt_NoPowerUp
	and.b      $2b(a1), d0
	bne.s      Touch_ChkHurt_Return
	btst       #$0, $2b(a0)
	bne.s      Touch_ChkHurt_HaveShield

Touch_ChkHurt2:	; $011188
	btst       #$1, $2b(a0)
	beq.s      Touch_Hurt

Touch_ChkHurt_Return:	; $011190
	moveq      #-1, d0
	rts

Touch_ChkHurt_NoPowerUp:	; $011194
	cmpi.b     #$1, $2f(a0)
	bne.s      Touch_ChkHurt2

Touch_ChkHurt_HaveShield:	; $01119C
	move.b     $2b(a1), d0
	andi.b     #$8, d0
	beq.s      Touch_ChkHurt2
	move.w     $10(a0), d1
	move.w     $14(a0), d2
	sub.w      $10(a1), d1
	sub.w      $14(a1), d2
	jsr        ($226c).l
	jsr        ($1fd4).l
	muls.w     #$f800, d1
	asr.l      #$8, d1
	move.w     d1, $18(a1)
	muls.w     #$f800, d0
	asr.l      #$8, d0
	move.w     d0, $1a(a1)
	clr.b      $28(a1)
	bra.s      Touch_ChkHurt_Return

Touch_Hurt:	; $0111DC
	nop
	tst.b      $34(a0)
	bne.s      Touch_ChkHurt_Return
	movea.l    a1, a2

HurtCharacter:	; $0111E6
	move.w     ($FFFFFE20).w, d0
	cmpa.w     #$b000, a0
	beq.s      loc_0111FA
	tst.w      ($FFFFFFD8).w
	beq.s      loc_011232
	move.w     ($FFFFFED0).w, d0

loc_0111FA:	; $0111FA
	btst       #$0, $2b(a0)
	bne.s      loc_01122C
	tst.b      $37(a0)
	bmi.s      loc_011232
	tst.w      d0
	beq.w      Kill_Character
	jsr        ($1b450).l
	bne.s      loc_01122C
	move.l     #$1a1b0, (a1)
	move.w     $10(a0), $10(a1)
	move.w     $14(a0), $14(a1)
	move.w     a0, $3e(a1)

loc_01122C:	; $01122C
	andi.b     #$8e, $2b(a0)

loc_011232:	; $011232
	move.b     #$4, $5(a0)
	jsr        ($12d66).l
	bset       #$1, $2a(a0)
	move.w     #$fc00, $1a(a0)
	move.w     #$fe00, $18(a0)
	btst       #$6, $2a(a0)
	beq.s      loc_011264
	move.w     #$fe00, $1a(a0)
	move.w     #$ff00, $18(a0)

loc_011264:	; $011264
	move.w     $10(a0), d0
	cmp.w      $10(a2), d0
	bcs.s      loc_011272
	neg.w      $18(a0)

loc_011272:	; $011272
	move.w     #$0, $1c(a0)
	move.b     #$1a, $20(a0)
	move.b     #$78, $34(a0)
	moveq      #$35, d0
	jsr        ($160a).l
	moveq      #-1, d0
	rts

Kill_Character:	; $011290
	tst.w      ($FFFFFE08).w
	bne.s      loc_0112D6
	clr.b      $2b(a0)
	clr.b      $37(a0)
	move.b     #$6, $5(a0)
	jsr        ($12d66).l
	bset       #$1, $2a(a0)
	move.w     #$f900, $1a(a0)
	move.w     #$0, $18(a0)
	move.w     #$0, $1c(a0)
	move.b     #$18, $20(a0)
	bset       #$7, $a(a0)
	moveq      #$35, d0
	jsr        ($160a).l

loc_0112D6:	; $0112D6
	moveq      #-1, d0
	rts

Touch_Special:	; $0112DA
	move.b     $28(a1), d1
	andi.b     #$3f, d1
	cmpi.b     #$7, d1
	beq.s      loc_01131A
	cmpi.b     #$6, d1
	beq.s      loc_01131A
	cmpi.b     #$a, d1
	beq.s      loc_01131A
	cmpi.b     #$c, d1
	beq.s      loc_01131A
	cmpi.b     #$15, d1
	beq.s      loc_01131A
	cmpi.b     #$16, d1
	beq.s      loc_01131A
	cmpi.b     #$17, d1
	beq.s      loc_01131A
	cmpi.b     #$18, d1
	beq.s      loc_01131A
	cmpi.b     #$21, d1
	beq.s      loc_01131A
	rts

loc_01131A:	; $01131A
	move.w     a0, d1
	subi.w     #$b000, d1
	beq.s      loc_011326
	addq.b     #$1, $29(a1)

loc_011326:	; $011326
	addq.b     #$1, $29(a1)
	rts

_SpriteToCollisionResponseList:	; $01132C
	lea        ($FFFFE380).w, a1
	cmpi.w     #$7e, (a1)
	bcc.s      loc_01133C
	addq.w     #$2, (a1)
	adda.w     (a1), a1
	move.w     a0, (a1)

loc_01133C:	; $01133C
	rts

ShieldTouchResponse:	; $01133E
	move.b     $2b(a0), d0
	andi.b     #$71, d0
	beq.s      loc_01137C
	move.w     $10(a0), d2
	move.w     $14(a0), d3
	subi.w     #$18, d2
	subi.w     #$18, d3
	move.w     #$30, d4
	move.w     #$30, d5
	lea        ($FFFFE380).w, a4
	move.w     (a4)+, d6
	beq.s      loc_01137C

ShieldTouch_Loop:	; $011368
	movea.w    (a4)+, a1
	move.b     $28(a1), d0
	andi.b     #$c0, d0
	cmpi.b     #$80, d0
	beq.s      ShieldTouch_Width

ShieldTouch_NextObj:	; $011378
	subq.w     #$2, d6
	bne.s      ShieldTouch_Loop

loc_01137C:	; $01137C
	rts

ShieldTouch_Width:	; $01137E
	move.b     $28(a1), d0
	andi.w     #$3f, d0
	beq.s      ShieldTouch_NextObj
	add.w      d0, d0
	lea        ($10f6a).l, a2
	lea        (a2, d0.w), a2
	moveq      #$0, d1
	move.b     (a2)+, d1
	move.w     $10(a1), d0
	sub.w      d1, d0
	sub.w      d2, d0
	bcc.s      loc_0113AA
	add.w      d1, d1
	add.w      d1, d0
	bcs.s      ShieldTouch_Height
	bra.s      ShieldTouch_NextObj

loc_0113AA:	; $0113AA
	cmp.w      d4, d0
	bhi.s      ShieldTouch_NextObj

ShieldTouch_Height:	; $0113AE
	moveq      #$0, d1
	move.b     (a2)+, d1
	move.w     $14(a1), d0
	sub.w      d1, d0
	sub.w      d3, d0
	bcc.s      loc_0113C6
	add.w      d1, d1
	add.w      d1, d0
	bcs.w      loc_0113CA
	bra.s      ShieldTouch_NextObj

loc_0113C6:	; $0113C6
	cmp.w      d5, d0
	bhi.s      ShieldTouch_NextObj

loc_0113CA:	; $0113CA
	move.b     $2b(a1), d0
	andi.b     #$8, d0
	beq.s      ShieldTouch_NextObj
	move.w     $10(a0), d1
	move.w     $14(a0), d2
	sub.w      $10(a1), d1
	sub.w      $14(a1), d2
	jsr        ($226c).l
	jsr        ($1fd4).l
	muls.w     #$f800, d1
	asr.l      #$8, d1
	move.w     d1, $18(a1)
	muls.w     #$f800, d0
	asr.l      #$8, d0
	move.w     d0, $1a(a1)
	clr.b      $28(a1)
	rts

Obj_Sonic2P:	; $01140A
	cmpa.w     #$b000, a0
	bne.s      loc_011438
	lea        ($FFFFF760).w, a4
	lea        ($FFFFEE2C).w, a5
	lea        ($FFFFCC54).w, a6
	move.b     ($FFFFB082).w, d0
	cmp.b      $38(a0), d0
	bne.s      loc_01142C
	bchg       #$3, $4(a0)

loc_01142C:	; $01142C
	tst.w      ($FFFFFE08).w
	beq.s      loc_011454
	jmp        ($5ca74).l

loc_011438:	; $011438
	lea        ($FFFFFEC0).w, a4
	lea        ($FFFFEE2E).w, a5
	lea        ($FFFFCC9E).w, a6
	move.b     ($FFFFB038).w, d0
	cmp.b      $38(a0), d0
	bne.s      loc_011454
	bchg       #$4, $4(a0)

loc_011454:	; $011454
	moveq      #$0, d0
	move.b     $5(a0), d0
	move.w     $11462(pc, d0.w), d1
	jmp        $11462(pc, d1.w)

Sonic2P_Index:	; $011462
	dc.w $000C,$0124,$1A0E,$1ACA,$1CA0,$1CB4
	addq.b     #$2, $5(a0)
	move.b     #$b, $1e(a0)
	move.b     #$5, $1f(a0)
	move.b     #$b, $44(a0)
	move.b     #$5, $45(a0)
	move.w     #$100, $8(a0)
	move.b     #$c, $7(a0)
	move.b     #$c, $6(a0)
	move.b     #$4, $4(a0)
	lea        ($a0000).l, a1
	moveq      #$0, d0
	move.b     $38(a0), d0
	lsl.w      #$3, d0
	lea        (a1, d0.w), a1
	move.w     (a1)+, (a4)
	move.w     (a1)+, $2(a4)
	move.w     (a1)+, $4(a4)
	tst.b      ($FFFFFE2A).w
	bne.w      loc_01156A
	move.b     #$c, $46(a0)
	move.b     #$d, $47(a0)
	cmpa.w     #$b000, a0
	bne.s      loc_011522
	move.w     #$680, $a(a0)
	move.l     #$1c5300, $c(a0)
	tst.b      $38(a0)
	beq.s      loc_0114FA
	move.l     #$1c5970, $c(a0)
	addi.w     #$2000, $a(a0)

loc_0114FA:	; $0114FA
	cmpi.b     #$12, ($FFFFFE10).w
	bne.s      loc_011508
	ori.w      #$8000, $a(a0)

loc_011508:	; $011508
	move.w     $10(a0), ($FFFFFE2E).w
	move.w     $14(a0), ($FFFFFE30).w
	move.w     $a(a0), ($FFFFFE38).w
	move.w     $46(a0), ($FFFFFE3A).w
	bra.s      loc_01156A

loc_011522:	; $011522
	move.w     #$6a0, $a(a0)
	move.l     #$1c5300, $c(a0)
	tst.b      $38(a0)
	beq.s      loc_011544
	move.l     #$1c5970, $c(a0)
	addi.w     #$2000, $a(a0)

loc_011544:	; $011544
	cmpi.b     #$12, ($FFFFFE10).w
	bne.s      loc_011552
	ori.w      #$8000, $a(a0)

loc_011552:	; $011552
	move.w     $10(a0), ($FFFFFE4C).w
	move.w     $14(a0), ($FFFFFE4E).w
	move.w     $a(a0), ($FFFFFE56).w
	move.w     $46(a0), ($FFFFFE58).w

loc_01156A:	; $01156A
	move.b     #$0, $30(a0)
	move.b     #$4, $31(a0)
	move.b     #$0, ($FFFFFE19).w
	move.b     #$1e, $2c(a0)
	bsr.w      Reset_Player_Position_Array
	tst.w      ($FFFFFFFA).w
	beq.s      loc_0115A6
	cmpa.w     #$b000, a0
	bne.s      loc_0115A6
	btst       #$4, ($FFFFF605).w
	beq.s      loc_0115A6
	move.w     #$1, ($FFFFFE08).w
	clr.b      ($FFFFF7CA).w
	rts

loc_0115A6:	; $0115A6
	cmpa.w     #$b000, a0
	bne.s      loc_0115BA
	tst.b      ($FFFFF7CA).w
	bne.s      loc_0115C6
	move.w     ($FFFFF604).w, ($FFFFF602).w
	bra.s      loc_0115C6

loc_0115BA:	; $0115BA
	tst.b      ($FFFFF7CB).w
	bne.s      loc_0115C6
	move.w     ($FFFFF606).w, ($FFFFF602).w

loc_0115C6:	; $0115C6
	bsr.w      Sonic_Display
	btst       #$0, $2e(a0)
	bne.s      loc_0115E4
	moveq      #$0, d0
	move.b     $2a(a0), d0
	andi.w     #$6, d0
	move.w     $11634(pc, d0.w), d1
	jsr        $11634(pc, d1.w)

loc_0115E4:	; $0115E4
	cmpi.w     #$ff00, ($FFFFEE18).w
	bne.s      loc_0115F4
	move.w     ($FFFFEEAA).w, d0
	and.w      d0, $14(a0)

loc_0115F4:	; $0115F4
	move.w     ($FFFFEEA8).w, d0
	and.w      d0, $10(a0)
	addi.w     #$400, $10(a0)
	bsr.w      Sonic_RecordPos
	move.b     ($FFFFF768).w, $3a(a0)
	move.b     ($FFFFF76A).w, $3b(a0)
	btst       #$1, $2e(a0)
	bne.s      loc_011622
	bsr.w      nimate_SonicKnuckles_2P
	bsr.w      SonicKnuckles2P_Load_PLC

loc_011622:	; $011622
	move.b     $2e(a0), d0
	andi.b     #$a0, d0
	bne.s      loc_011632
	jsr        ($10e76).l

loc_011632:	; $011632
	rts
	dc.w $0008,$007A,$00A8,$00CA
	move.b     ($FFFFF603).w, d0
	andi.b     #$70, d0
	bne.s      loc_01168A
	cmpi.b     #$a, $20(a0)
	beq.s      loc_0116AC
	cmpi.b     #$b, $20(a0)
	beq.s      loc_0116AC
	cmpi.b     #$5, $20(a0)
	bne.s      loc_01168A
	cmpi.b     #$1e, $23(a0)
	bcs.s      loc_01168A
	bsr.w      Player_SlopeResist
	move.b     ($FFFFF602).w, d0
	andi.b     #$7f, d0
	beq.s      loc_0116A4
	move.b     #$a, $20(a0)
	cmpi.b     #$ac, $23(a0)
	bcs.s      loc_0116A4
	move.b     #$b, $20(a0)
	bra.s      loc_0116A4

loc_01168A:	; $01168A
	bsr.w      sub_11A64
	bsr.w      Sonic_Jump
	bsr.w      Player_SlopeResist
	bsr.w      Sonic_Move
	bsr.w      sub_119FE
	jsr        ($1a5a4).l

loc_0116A4:	; $0116A4
	bsr.w      Player_AnglePos
	bsr.w      Player_SlopeRepel

loc_0116AC:	; $0116AC
	rts
	bsr.w      Sonic_JumpHeight
	bsr.w      Sonic_ChgJumpDir
	jsr        ($1a584).l
	btst       #$6, $2a(a0)
	beq.s      loc_0116CA
	subi.w     #$28, $1a(a0)

loc_0116CA:	; $0116CA
	bsr.w      Player_JumpAngle
	movem.l    a4-a6, -(sp)
	bsr.w      Sonic_DoLevelCollision
	movem.l    (sp)+, a4-a6
	rts
	tst.b      $3d(a0)
	bne.s      loc_0116E6
	bsr.w      Sonic_Jump

loc_0116E6:	; $0116E6
	bsr.w      Player_RollRepel
	bsr.w      Sonic_RollSpeed
	jsr        ($1a5a4).l
	bsr.w      Player_AnglePos
	bsr.w      Player_SlopeRepel
	rts
	bsr.w      Sonic_JumpHeight
	bsr.w      Sonic_ChgJumpDir
	jsr        ($1a584).l
	btst       #$6, $2a(a0)
	beq.s      loc_01171A
	subi.w     #$28, $1a(a0)

loc_01171A:	; $01171A
	bsr.w      Player_JumpAngle
	movem.l    a4-a6, -(sp)
	bsr.w      Sonic_DoLevelCollision
	movem.l    (sp)+, a4-a6
	rts

sub_119FE:	; $01172C
	tst.b      $2b(a0)
	bmi.s      loc_011752
	move.w     $1c(a0), d0
	bpl.s      loc_01173A
	neg.w      d0

loc_01173A:	; $01173A
	cmpi.w     #$80, d0
	bcs.s      loc_011752
	move.b     ($FFFFF602).w, d0
	andi.b     #$c, d0
	bne.s      loc_011752
	btst       #$1, ($FFFFF602).w
	bne.s      loc_011754

loc_011752:	; $011752
	rts

loc_011754:	; $011754
	btst       #$2, $2a(a0)
	beq.s      loc_01175E
	rts

loc_01175E:	; $01175E
	bset       #$2, $2a(a0)
	move.b     #$7, $1e(a0)
	move.b     #$3, $1f(a0)
	move.b     #$2, $20(a0)
	addq.w     #$4, $14(a0)
	move.w     #$3c, d0
	jsr        ($160a).l
	tst.w      $1c(a0)
	bne.s      loc_011790
	move.w     #$200, $1c(a0)

loc_011790:	; $011790
	rts

sub_11A64:	; $011792
	tst.b      $3d(a0)
	bne.s      loc_0117DE
	cmpi.b     #$8, $20(a0)
	bne.s      loc_0117DC
	move.b     ($FFFFF603).w, d0
	andi.b     #$70, d0
	beq.w      loc_0117DC
	move.b     #$9, $20(a0)
	move.w     #$ffab, d0
	jsr        ($160a).l
	addq.l     #$4, sp
	move.b     #$1, $3d(a0)
	move.w     #$0, $3e(a0)
	cmpi.b     #$c, $2c(a0)
	bcs.s      loc_0117D8
	move.b     #$2, $20(a6)

loc_0117D8:	; $0117D8
	bsr.w      Player_AnglePos

loc_0117DC:	; $0117DC
	rts

loc_0117DE:	; $0117DE
	move.b     ($FFFFF602).w, d0
	btst       #$1, d0
	bne.w      loc_01188A
	move.b     #$7, $1e(a0)
	move.b     #$3, $1f(a0)
	move.b     #$2, $20(a0)
	addq.w     #$4, $14(a0)
	move.b     #$0, $3d(a0)
	moveq      #$0, d0
	move.b     $3e(a0), d0
	add.w      d0, d0
	move.w     $11866(pc, d0.w), $1c(a0)
	tst.b      ($FFFFFE19).w
	beq.s      loc_011820
	move.w     $11878(pc, d0.w), $1c(a0)

loc_011820:	; $011820
	move.w     $1c(a0), d0
	subi.w     #$800, d0
	add.w      d0, d0
	andi.w     #$1f00, d0
	neg.w      d0
	addi.w     #$2000, d0
	lea        ($FFFFEE24).w, a1
	cmpa.w     #$b000, a0
	beq.s      loc_011842
	lea        ($FFFFEE28).w, a1

loc_011842:	; $011842
	move.w     d0, (a1)
	btst       #$0, $2a(a0)
	beq.s      loc_011850
	neg.w      $1c(a0)

loc_011850:	; $011850
	bset       #$2, $2a(a0)
	move.b     #$0, $20(a6)
	moveq      #-74, d0
	jsr        ($160a).l
	bra.s      loc_0118D2
	dc.w $0800,$0880,$0900,$0980,$0A00,$0A80,$0B00,$0B80
	dc.w $0C00,$0B00,$0B80,$0C00,$0C80,$0D00,$0D80,$0E00
	dc.w $0E80,$0F00

loc_01188A:	; $01188A
	tst.w      $3e(a0)
	beq.s      loc_0118A2
	move.w     $3e(a0), d0
	lsr.w      #$5, d0
	sub.w      d0, $3e(a0)
	bcc.s      loc_0118A2
	move.w     #$0, $3e(a0)

loc_0118A2:	; $0118A2
	move.b     ($FFFFF603).w, d0
	andi.b     #$70, d0
	beq.w      loc_0118D2
	move.w     #$900, $20(a0)
	move.w     #$ffab, d0
	jsr        ($160a).l
	addi.w     #$200, $3e(a0)
	cmpi.w     #$800, $3e(a0)
	bcs.s      loc_0118D2
	move.w     #$800, $3e(a0)

loc_0118D2:	; $0118D2
	addq.l     #$4, sp
	cmpi.w     #$60, (a5)
	beq.s      loc_0118E0
	bcc.s      loc_0118DE
	addq.w     #$4, (a5)

loc_0118DE:	; $0118DE
	subq.w     #$2, (a5)

loc_0118E0:	; $0118E0
	bsr.w      Player_AnglePos
	rts

Obj_Sonic:	; $0118E6
	lea        ($FFFFF760).w, a4
	lea        ($FFFFEE2C).w, a5
	lea        ($FFFFCC54).w, a6
	tst.w      ($FFFFFE08).w
	beq.s      Sonic_Normal
	cmpi.b     #$1, ($FFFFFE09).w
	beq.s      JmpTo_DebugMode
	btst       #$4, ($FFFFF605).w
	beq.s      loc_01190E
	move.w     #$0, ($FFFFFE08).w

loc_01190E:	; $01190E
	addq.b     #$1, $22(a0)
	cmpi.b     #$d9, $22(a0)
	bcs.s      loc_011920
	move.b     #$0, $22(a0)

loc_011920:	; $011920
	bsr.w      Sonic_Load_PLC_4MB
	jmp        ($1a5ce).l

JmpTo_DebugMode:	; $01192A
	jmp        ($5ca74).l

Sonic_Normal:	; $011930
	moveq      #$0, d0
	move.b     $5(a0), d0
	move.w     $1193e(pc, d0.w), d1
	jmp        $1193e(pc, d1.w)

Sonic_Index:	; $01193E
	dc.w $000E,$00CE,$1532,$15EE,$17C4,$17D8,$17F4

Sonic_Init:	; $01194C
	addq.b     #$2, $5(a0)
	move.b     #$13, $1e(a0)
	move.b     #$9, $1f(a0)
	move.b     #$13, $44(a0)
	move.b     #$9, $45(a0)
	move.l     #$340fe0, $c(a0)
	move.w     #$100, $8(a0)
	move.b     #$18, $7(a0)
	move.b     #$18, $6(a0)
	move.b     #$4, $4(a0)
	move.b     #$0, $38(a0)
	move.w     #$600, (a4)
	move.w     #$c, $2(a4)
	move.w     #$80, $4(a4)
	tst.b      ($FFFFFE2A).w
	bne.s      Sonic_Init_Continued
	move.w     #$680, $a(a0)
	move.b     #$c, $46(a0)
	move.b     #$d, $47(a0)
	cmpi.b     #$2, ($FFFFFE48).w
	beq.s      Sonic_Init_Continued
	move.w     $10(a0), ($FFFFFE2E).w
	move.w     $14(a0), ($FFFFFE30).w
	move.w     $a(a0), ($FFFFFE38).w
	move.w     $46(a0), ($FFFFFE3A).w

Sonic_Init_Continued:	; $0119D6
	move.b     #$0, $30(a0)
	move.b     #$4, $31(a0)
	move.b     #$0, ($FFFFFE19).w
	move.b     #$1e, $2c(a0)
	subi.w     #$20, $10(a0)
	addi.w     #$4, $14(a0)
	bsr.w      Reset_Player_Position_Array
	addi.w     #$20, $10(a0)
	subi.w     #$4, $14(a0)
	rts

Sonic_Control:	; $011A0C
	tst.w      ($FFFFFFFA).w
	beq.s      loc_011A34
	btst       #$4, ($FFFFF605).w
	beq.s      loc_011A34
	move.w     #$1, ($FFFFFE08).w
	clr.b      ($FFFFF7CA).w
	btst       #$5, ($FFFFF604).w
	beq.s      loc_011A32
	move.w     #$2, ($FFFFFE08).w

loc_011A32:	; $011A32
	rts

loc_011A34:	; $011A34
	tst.b      ($FFFFF7CA).w
	bne.s      loc_011A40
	move.w     ($FFFFF604).w, ($FFFFF602).w

loc_011A40:	; $011A40
	btst       #$0, $2e(a0)
	beq.s      loc_011A50
	move.b     #$0, $2f(a0)
	bra.s      loc_011A6A

loc_011A50:	; $011A50
	movem.l    a4-a6, -(sp)
	moveq      #$0, d0
	move.b     $2a(a0), d0
	andi.w     #$6, d0
	move.w     $11ac8(pc, d0.w), d1
	jsr        $11ac8(pc, d1.w)
	movem.l    (sp)+, a4-a6

loc_011A6A:	; $011A6A
	cmpi.w     #$ff00, ($FFFFEE18).w
	bne.s      loc_011A7A
	move.w     ($FFFFEEAA).w, d0
	and.w      d0, $14(a0)

loc_011A7A:	; $011A7A
	bsr.s      Sonic_Display
	bsr.w      Sonic_Super
	bsr.w      Sonic_RecordPos
	bsr.w      Sonic_Water
	move.b     ($FFFFF768).w, $3a(a0)
	move.b     ($FFFFF76A).w, $3b(a0)
	tst.b      ($FFFFF7C8).w
	beq.s      loc_011AA6
	tst.b      $20(a0)
	bne.s      loc_011AA6
	move.b     $21(a0), $20(a0)

loc_011AA6:	; $011AA6
	btst       #$1, $2e(a0)
	bne.s      loc_011AB6
	bsr.w      nimate_Sonic
	bsr.w      Sonic_Load_PLC_4MB

loc_011AB6:	; $011AB6
	move.b     $2e(a0), d0
	andi.b     #$a0, d0
	bne.s      loc_011AC6
	jsr        ($10e96).l

loc_011AC6:	; $011AC6
	rts

Sonic_Modes:	; $011AC8
	dc.w $0298,$02E4,$030E,$0358

Sonic_Display:	; $011AD0
	move.b     $34(a0), d0
	beq.s      loc_011ADE
	subq.b     #$1, $34(a0)
	lsr.b      #$3, d0
	bcc.s      Sonic_ChkInvin

loc_011ADE:	; $011ADE
	jsr        ($1a5ce).l

Sonic_ChkInvin:	; $011AE4
	btst       #$1, $2b(a0)
	beq.s      Sonic_ChkShoes
	tst.b      $35(a0)
	beq.s      Sonic_ChkShoes
	move.b     ($FFFFFE05).w, d0
	andi.b     #$7, d0
	bne.s      Sonic_ChkShoes
	subq.b     #$1, $35(a0)
	bne.s      Sonic_ChkShoes
	tst.b      ($FFFFF7AA).w
	bne.s      Sonic_RmvInvin
	cmpi.b     #$c, $2c(a0)
	bcs.s      Sonic_RmvInvin
	move.w     ($FFFFFF90).w, d0
	jsr        ($15e2).l

Sonic_RmvInvin:	; $011B1A
	bclr       #$1, $2b(a0)

Sonic_ChkShoes:	; $011B20
	btst       #$2, $2b(a0)
	beq.s      Sonic_ExitChk
	tst.b      $36(a0)
	beq.s      Sonic_ExitChk
	move.b     ($FFFFFE05).w, d0
	andi.b     #$7, d0
	bne.s      Sonic_ExitChk
	subq.b     #$1, $36(a0)
	bne.s      Sonic_ExitChk
	tst.w      ($FFFFFFD8).w
	bne.s      Sonic_ChkShoesCompetition
	move.w     #$600, (a4)
	move.w     #$c, $2(a4)
	move.w     #$80, $4(a4)
	tst.b      ($FFFFFE19).w
	beq.s      loc_011B6A
	move.w     #$a00, (a4)
	move.w     #$30, $2(a4)
	move.w     #$100, $4(a4)

loc_011B6A:	; $011B6A
	bclr       #$2, $2b(a0)
	moveq      #$0, d0
	jmp        ($164c).l

Sonic_ExitChk:	; $011B78
	rts

Sonic_ChkShoesCompetition:	; $011B7A
	lea        ($a0000).l, a1
	moveq      #$0, d0
	move.b     $38(a0), d0
	lsl.w      #$3, d0
	lea        (a1, d0.w), a1
	move.w     (a1)+, (a4)
	move.w     (a1)+, $2(a4)
	move.w     (a1)+, $4(a4)
	bclr       #$2, $2b(a0)
	rts

Sonic_RecordPos:	; $011B9E
	tst.w      ($FFFFFFD8).w
	bne.s      Sonic_RecordPosCompetition
	cmpa.w     #$b000, a0
	bne.s      loc_011BD2
	move.w     ($FFFFEE26).w, d0
	lea        ($FFFFE500).w, a1
	lea        (a1, d0.w), a1
	move.w     $10(a0), (a1)+
	move.w     $14(a0), (a1)+
	addq.b     #$4, ($FFFFEE27).w
	lea        ($FFFFE400).w, a1
	lea        (a1, d0.w), a1
	move.w     ($FFFFF602).w, (a1)+
	move.w     $2a(a0), (a1)+

loc_011BD2:	; $011BD2
	rts

Sonic_RecordPosCompetition:	; $011BD4
	cmpa.w     #$b000, a0
	bne.s      Sonic_RecordPosCompetitionP2
	move.w     ($FFFFEE26).w, d0
	lea        ($FFFFE500).w, a1
	lea        (a1, d0.w), a1
	move.w     $10(a0), (a1)+
	move.w     $14(a0), (a1)+
	addq.b     #$4, ($FFFFEE27).w
	rts

Sonic_RecordPosCompetitionP2:	; $011BF4
	move.w     ($FFFFEE2A).w, d0
	lea        ($FFFFE400).w, a1
	lea        (a1, d0.w), a1
	move.w     $10(a0), (a1)+
	move.w     $14(a0), (a1)+
	addq.b     #$4, ($FFFFEE2B).w
	rts

Reset_Player_Position_Array:	; $011C0E
	cmpa.w     #$b000, a0
	bne.s      Reset_Player_Position_ArrayP2
	lea        ($FFFFE500).w, a1
	lea        ($FFFFE400).w, a2
	move.w     #$3f, d0

loc_011C20:	; $011C20
	move.w     $10(a0), (a1)+
	move.w     $14(a0), (a1)+
	move.l     #$0, (a2)+
	dbf        d0, loc_011C20
	move.w     #$0, ($FFFFEE26).w

Reset_Player_Position_ArrayP2:	; $011C38
	tst.w      ($FFFFFFD8).w
	beq.s      loc_011C58
	lea        ($FFFFE400).w, a1
	move.w     #$3f, d0

loc_011C46:	; $011C46
	move.w     $10(a0), (a1)+
	move.w     $14(a0), (a1)+
	dbf        d0, loc_011C46
	move.w     #$0, ($FFFFEE2A).w

loc_011C58:	; $011C58
	rts

Sonic_Water:	; $011C5A
	tst.b      ($FFFFF730).w
	bne.s      Sonic_InWater

loc_011C60:	; $011C60
	rts

Sonic_InWater:	; $011C62
	move.w     ($FFFFF646).w, d0
	cmp.w      $14(a0), d0
	bge.s      Sonic_OutWater
	bset       #$6, $2a(a0)
	bne.s      loc_011C60
	addq.b     #$1, ($FFFFF64D).w
	movea.l    a0, a1
	bsr.w      Player_ResetAirTimer
	move.l     #$18286, ($FFFFCB2C).w
	move.b     #$81, ($FFFFCB58).w
	move.l     a0, ($FFFFCB6C).w
	move.w     #$300, (a4)
	move.w     #$6, $2(a4)
	move.w     #$40, $4(a4)
	tst.b      ($FFFFFE19).w
	beq.s      loc_011CB6
	move.w     #$500, (a4)
	move.w     #$18, $2(a4)
	move.w     #$80, $4(a4)

loc_011CB6:	; $011CB6
	tst.b      $2e(a0)
	bne.s      loc_011C60
	asr.w      $18(a0)
	asr.w      $1a(a0)
	asr.w      $1a(a0)
	beq.s      loc_011C60
	move.w     #$100, $20(a6)
	move.w     #$39, d0
	jmp        ($160a).l

Sonic_OutWater:	; $011CDA
	bclr       #$6, $2a(a0)
	beq.w      loc_011C60
	addq.b     #$1, ($FFFFF64D).w
	movea.l    a0, a1
	bsr.w      Player_ResetAirTimer
	move.w     #$600, (a4)
	move.w     #$c, $2(a4)
	move.w     #$80, $4(a4)
	tst.b      ($FFFFFE19).w
	beq.s      loc_011D14
	move.w     #$a00, (a4)
	move.w     #$30, $2(a4)
	move.w     #$100, $4(a4)

loc_011D14:	; $011D14
	cmpi.b     #$4, $5(a0)
	beq.s      loc_011D30
	tst.b      $2e(a0)
	bne.s      loc_011D30
	move.w     $1a(a0), d0
	cmpi.w     #$fc00, d0
	blt.s      loc_011D30
	asl.w      $1a(a0)

loc_011D30:	; $011D30
	cmpi.b     #$1c, $20(a0)
	beq.w      loc_011C60
	tst.w      $1a(a0)
	beq.w      loc_011C60
	move.w     #$100, $20(a6)
	cmpi.w     #$f000, $1a(a0)
	bgt.s      loc_011D56
	move.w     #$f000, $1a(a0)

loc_011D56:	; $011D56
	move.w     #$39, d0
	jmp        ($160a).l

Sonic_MdNormal:	; $011D60
	bsr.w      Sonic_Spindash
	bsr.w      Sonic_Jump
	bsr.w      Player_SlopeResist
	bsr.w      Sonic_Move
	bsr.w      Sonic_Roll
	bsr.w      Player_LevelBound
	jsr        ($1a5a4).l
	bsr.w      Player_AnglePos
	bsr.w      Player_SlopeRepel
	tst.b      ($FFFFF664).w
	beq.s      loc_011DAA
	bsr.w      sub_10BA2
	tst.w      d1
	bmi.w      Kill_Character
	movem.l    a4-a6, -(sp)
	bsr.w      heckLeftWallDist
	movem.l    (sp)+, a4-a6
	tst.w      d1
	bpl.s      loc_011DAA
	sub.w      d1, $10(a0)

loc_011DAA:	; $011DAA
	rts

Sonic_MdAir:	; $011DAC
	bsr.w      Sonic_JumpHeight
	bsr.w      Sonic_ChgJumpDir
	bsr.w      Player_LevelBound
	jsr        ($1a584).l
	btst       #$6, $2a(a0)
	beq.s      loc_011DCC
	subi.w     #$28, $1a(a0)

loc_011DCC:	; $011DCC
	bsr.w      Player_JumpAngle
	bsr.w      Sonic_DoLevelCollision
	rts

Sonic_MdRoll:	; $011DD6
	tst.b      $3d(a0)
	bne.s      loc_011DE0
	bsr.w      Sonic_Jump

loc_011DE0:	; $011DE0
	bsr.w      Player_RollRepel
	bsr.w      Sonic_RollSpeed
	bsr.w      Player_LevelBound
	jsr        ($1a5a4).l
	bsr.w      Player_AnglePos
	bsr.w      Player_SlopeRepel
	tst.b      ($FFFFF664).w
	beq.s      loc_011E1E
	bsr.w      sub_10BA2
	tst.w      d1
	bmi.w      Kill_Character
	movem.l    a4-a6, -(sp)
	bsr.w      heckLeftWallDist
	movem.l    (sp)+, a4-a6
	tst.w      d1
	bpl.s      loc_011E1E
	sub.w      d1, $10(a0)

loc_011E1E:	; $011E1E
	rts

Sonic_MdJump:	; $011E20
	bsr.w      Sonic_JumpHeight
	bsr.w      Sonic_ChgJumpDir
	bsr.w      Player_LevelBound
	jsr        ($1a584).l
	btst       #$6, $2a(a0)
	beq.s      loc_011E40
	subi.w     #$28, $1a(a0)

loc_011E40:	; $011E40
	bsr.w      Player_JumpAngle
	bsr.w      Sonic_DoLevelCollision
	rts

Sonic_Move:	; $011E4A
	move.w     (a4), d6
	move.w     $2(a4), d5
	move.w     $4(a4), d4
	tst.b      $2b(a0)
	bmi.w      loc_012104
	tst.w      $32(a0)
	bne.w      loc_0120BA
	btst       #$2, ($FFFFF602).w
	beq.s      Sonic_NotLeft
	bsr.w      sub_12480

Sonic_NotLeft:	; $011E70
	btst       #$3, ($FFFFF602).w
	beq.s      Sonic_NotRight
	bsr.w      sub_1250C

Sonic_NotRight:	; $011E7C
	move.b     $26(a0), d0
	addi.b     #$20, d0
	andi.b     #$c0, d0
	bne.w      loc_0120BA
	tst.w      $1c(a0)
	bne.w      loc_0120BA
	bclr       #$5, $2a(a0)
	move.b     #$5, $20(a0)
	btst       #$3, $2a(a0)
	beq.w      Sonic_Balance
	movea.w    $42(a0), a1
	tst.b      $2a(a1)
	bmi.w      loc_012066
	moveq      #$0, d1
	move.b     $7(a1), d1
	move.w     d1, d2
	add.w      d2, d2
	subq.w     #$2, d2
	add.w      $10(a0), d1
	sub.w      $10(a1), d1
	tst.b      ($FFFFFE19).w
	bne.w      SuperSonic_Balance
	cmpi.w     #$2, d1
	blt.s      Sonic_BalanceOnObjLeft
	cmp.w      d2, d1
	bge.s      Sonic_BalanceOnObjRight
	bra.w      loc_012066

SuperSonic_Balance:	; $011EE0
	cmpi.w     #$2, d1
	blt.w      loc_012058
	cmp.w      d2, d1
	bge.w      loc_012048
	bra.w      loc_012066

Sonic_BalanceOnObjRight:	; $011EF2
	btst       #$0, $2a(a0)
	bne.s      loc_011F12
	move.b     #$6, $20(a0)
	addq.w     #$6, d2
	cmp.w      d2, d1
	blt.w      loc_0120BA
	move.b     #$c, $20(a0)
	bra.w      loc_0120BA

loc_011F12:	; $011F12
	bclr       #$0, $2a(a0)
	move.b     #$6, $20(a0)
	addq.w     #$6, d2
	cmp.w      d2, d1
	blt.w      loc_0120BA
	move.b     #$c, $20(a0)
	bra.w      loc_0120BA

Sonic_BalanceOnObjLeft:	; $011F30
	btst       #$0, $2a(a0)
	beq.s      loc_011F50
	move.b     #$6, $20(a0)
	cmpi.w     #$fffc, d1
	bge.w      loc_0120BA
	move.b     #$c, $20(a0)
	bra.w      loc_0120BA

loc_011F50:	; $011F50
	bset       #$0, $2a(a0)
	move.b     #$6, $20(a0)
	cmpi.w     #$fffc, d1
	bge.w      loc_0120BA
	move.b     #$c, $20(a0)
	bra.w      loc_0120BA

Sonic_Balance:	; $011F6E
	jsr        ($1091e).l
	cmpi.w     #$c, d1
	blt.w      loc_012066
	tst.b      ($FFFFFE19).w
	bne.w      loc_012040
	cmpi.b     #$3, $3a(a0)
	bne.s      loc_011FE2
	btst       #$0, $2a(a0)
	bne.s      loc_011FB8
	move.b     #$6, $20(a0)
	move.w     $10(a0), d3
	subq.w     #$6, d3
	jsr        ($10922).l
	cmpi.w     #$c, d1
	blt.w      loc_0120BA
	move.b     #$c, $20(a0)
	bra.w      loc_0120BA

loc_011FB8:	; $011FB8
	bclr       #$0, $2a(a0)
	move.b     #$6, $20(a0)
	move.w     $10(a0), d3
	subq.w     #$6, d3
	jsr        ($10922).l
	cmpi.w     #$c, d1
	blt.w      loc_0120BA
	move.b     #$c, $20(a0)
	bra.w      loc_0120BA

loc_011FE2:	; $011FE2
	cmpi.b     #$3, $3b(a0)
	bne.s      loc_012066
	btst       #$0, $2a(a0)
	beq.s      loc_012016
	move.b     #$6, $20(a0)
	move.w     $10(a0), d3
	addq.w     #$6, d3
	jsr        ($10922).l
	cmpi.w     #$c, d1
	blt.w      loc_0120BA
	move.b     #$c, $20(a0)
	bra.w      loc_0120BA

loc_012016:	; $012016
	bset       #$0, $2a(a0)
	move.b     #$6, $20(a0)
	move.w     $10(a0), d3
	addq.w     #$6, d3
	jsr        ($10922).l
	cmpi.w     #$c, d1
	blt.w      loc_0120BA
	move.b     #$c, $20(a0)
	bra.w      loc_0120BA

loc_012040:	; $012040
	cmpi.b     #$3, $3a(a0)
	bne.s      loc_012050

loc_012048:	; $012048
	bclr       #$0, $2a(a0)
	bra.s      loc_01205E

loc_012050:	; $012050
	cmpi.b     #$3, $3b(a0)
	bne.s      loc_012066

loc_012058:	; $012058
	bset       #$0, $2a(a0)

loc_01205E:	; $01205E
	move.b     #$6, $20(a0)
	bra.s      loc_0120BA

loc_012066:	; $012066
	btst       #$0, ($FFFFF602).w
	beq.s      loc_012090
	move.b     #$7, $20(a0)
	addq.b     #$1, $39(a0)
	cmpi.b     #$78, $39(a0)
	bcs.s      loc_0120C0
	move.b     #$78, $39(a0)
	cmpi.w     #$c8, (a5)
	beq.s      loc_0120CC
	addq.w     #$2, (a5)
	bra.s      loc_0120CC

loc_012090:	; $012090
	btst       #$1, ($FFFFF602).w
	beq.s      loc_0120BA
	move.b     #$8, $20(a0)
	addq.b     #$1, $39(a0)
	cmpi.b     #$78, $39(a0)
	bcs.s      loc_0120C0
	move.b     #$78, $39(a0)
	cmpi.w     #$8, (a5)
	beq.s      loc_0120CC
	subq.w     #$2, (a5)
	bra.s      loc_0120CC

loc_0120BA:	; $0120BA
	move.b     #$0, $39(a0)

loc_0120C0:	; $0120C0
	cmpi.w     #$60, (a5)
	beq.s      loc_0120CC
	bcc.s      loc_0120CA
	addq.w     #$4, (a5)

loc_0120CA:	; $0120CA
	subq.w     #$2, (a5)

loc_0120CC:	; $0120CC
	tst.b      ($FFFFFE19).w
	beq.w      loc_0120D8
	move.w     #$c, d5

loc_0120D8:	; $0120D8
	move.b     ($FFFFF602).w, d0
	andi.b     #$c, d0
	bne.s      loc_012104
	move.w     $1c(a0), d0
	beq.s      loc_012104
	bmi.s      loc_0120F8
	sub.w      d5, d0
	bcc.s      loc_0120F2
	move.w     #$0, d0

loc_0120F2:	; $0120F2
	move.w     d0, $1c(a0)
	bra.s      loc_012104

loc_0120F8:	; $0120F8
	add.w      d5, d0
	bcc.s      loc_012100
	move.w     #$0, d0

loc_012100:	; $012100
	move.w     d0, $1c(a0)

loc_012104:	; $012104
	move.b     $26(a0), d0
	jsr        ($1fd4).l
	muls.w     $1c(a0), d1
	asr.l      #$8, d1
	move.w     d1, $18(a0)
	muls.w     $1c(a0), d0
	asr.l      #$8, d0
	move.w     d0, $1a(a0)

loc_012122:	; $012122
	btst       #$6, $2e(a0)
	bne.w      loc_0121AC
	move.b     $26(a0), d0
	addi.b     #$40, d0
	bmi.s      loc_0121AC
	move.b     #$40, d1
	tst.w      $1c(a0)
	beq.s      loc_0121AC
	bmi.s      loc_012144
	neg.w      d1

loc_012144:	; $012144
	move.b     $26(a0), d0
	add.b      d1, d0
	move.w     d0, -(sp)
	bsr.w      sub_10980
	move.w     (sp)+, d0
	tst.w      d1
	bpl.s      loc_0121AC
	asl.w      #$8, d1
	addi.b     #$20, d0
	andi.b     #$c0, d0
	beq.s      loc_0121A8
	cmpi.b     #$40, d0
	beq.s      loc_01218E
	cmpi.b     #$80, d0
	beq.s      loc_012188
	add.w      d1, $18(a0)
	move.w     #$0, $1c(a0)
	btst       #$0, $2a(a0)
	bne.s      loc_012186
	bset       #$5, $2a(a0)

loc_012186:	; $012186
	rts

loc_012188:	; $012188
	sub.w      d1, $1a(a0)
	rts

loc_01218E:	; $01218E
	sub.w      d1, $18(a0)
	move.w     #$0, $1c(a0)
	btst       #$0, $2a(a0)
	beq.s      loc_012186
	bset       #$5, $2a(a0)
	rts

loc_0121A8:	; $0121A8
	add.w      d1, $1a(a0)

loc_0121AC:	; $0121AC
	rts

sub_12480:	; $0121AE
	move.w     $1c(a0), d0
	beq.s      loc_0121B6
	bpl.s      loc_0121E8

loc_0121B6:	; $0121B6
	bset       #$0, $2a(a0)
	bne.s      loc_0121CA
	bclr       #$5, $2a(a0)
	move.b     #$1, $21(a0)

loc_0121CA:	; $0121CA
	sub.w      d5, d0
	move.w     d6, d1
	neg.w      d1
	cmp.w      d1, d0
	bgt.s      loc_0121DC
	add.w      d5, d0
	cmp.w      d1, d0
	ble.s      loc_0121DC
	move.w     d1, d0

loc_0121DC:	; $0121DC
	move.w     d0, $1c(a0)
	move.b     #$0, $20(a0)
	rts

loc_0121E8:	; $0121E8
	sub.w      d4, d0
	bcc.s      loc_0121F0
	move.w     #$ff80, d0

loc_0121F0:	; $0121F0
	move.w     d0, $1c(a0)
	move.b     $26(a0), d0
	addi.b     #$20, d0
	andi.b     #$c0, d0
	bne.s      loc_012238
	cmpi.w     #$400, d0
	blt.s      loc_012238
	tst.b      $2d(a0)
	bmi.s      loc_012238
	move.w     #$36, d0
	jsr        ($160a).l
	move.b     #$d, $20(a0)
	bclr       #$0, $2a(a0)
	cmpi.b     #$c, $2c(a0)
	bcs.s      loc_012238
	move.b     #$6, $5(a6)
	move.b     #$15, $22(a6)

loc_012238:	; $012238
	rts

sub_1250C:	; $01223A
	move.w     $1c(a0), d0
	bmi.s      loc_01226E
	bclr       #$0, $2a(a0)
	beq.s      loc_012254
	bclr       #$5, $2a(a0)
	move.b     #$1, $21(a0)

loc_012254:	; $012254
	add.w      d5, d0
	cmp.w      d6, d0
	blt.s      loc_012262
	sub.w      d5, d0
	cmp.w      d6, d0
	bge.s      loc_012262
	move.w     d6, d0

loc_012262:	; $012262
	move.w     d0, $1c(a0)
	move.b     #$0, $20(a0)
	rts

loc_01226E:	; $01226E
	add.w      d4, d0
	bcc.s      loc_012276
	move.w     #$80, d0

loc_012276:	; $012276
	move.w     d0, $1c(a0)
	move.b     $26(a0), d0
	addi.b     #$20, d0
	andi.b     #$c0, d0
	bne.s      loc_0122BE
	cmpi.w     #$fc00, d0
	bgt.s      loc_0122BE
	tst.b      $2d(a0)
	bmi.s      loc_0122BE
	move.w     #$36, d0
	jsr        ($160a).l
	move.b     #$d, $20(a0)
	bset       #$0, $2a(a0)
	cmpi.b     #$c, $2c(a0)
	bcs.s      loc_0122BE
	move.b     #$6, $5(a6)
	move.b     #$15, $22(a6)

loc_0122BE:	; $0122BE
	rts

Sonic_RollSpeed:	; $0122C0
	move.w     (a4), d6
	asl.w      #$1, d6
	move.w     $2(a4), d5
	asr.w      #$1, d5
	move.w     #$20, d4
	tst.b      $3d(a0)
	bmi.w      loc_012364
	tst.b      $2b(a0)
	bmi.w      loc_012364
	tst.w      $32(a0)
	bne.s      loc_0122FC
	btst       #$2, ($FFFFF602).w
	beq.s      loc_0122F0
	bsr.w      sub_12678

loc_0122F0:	; $0122F0
	btst       #$3, ($FFFFF602).w
	beq.s      loc_0122FC
	bsr.w      sub_1269C

loc_0122FC:	; $0122FC
	move.w     $1c(a0), d0
	beq.s      loc_01231E
	bmi.s      loc_012312
	sub.w      d5, d0
	bcc.s      loc_01230C
	move.w     #$0, d0

loc_01230C:	; $01230C
	move.w     d0, $1c(a0)
	bra.s      loc_01231E

loc_012312:	; $012312
	add.w      d5, d0
	bcc.s      loc_01231A
	move.w     #$0, d0

loc_01231A:	; $01231A
	move.w     d0, $1c(a0)

loc_01231E:	; $01231E
	tst.w      $1c(a0)
	bne.s      loc_012364
	tst.b      $3d(a0)
	bne.s      loc_012352
	bclr       #$2, $2a(a0)
	move.b     $1e(a0), d0
	move.b     $44(a0), $1e(a0)
	move.b     $45(a0), $1f(a0)
	move.b     #$5, $20(a0)
	sub.b      $44(a0), d0
	ext.w      d0
	add.w      d0, $14(a0)
	bra.s      loc_012364

loc_012352:	; $012352
	move.w     #$400, $1c(a0)
	btst       #$0, $2a(a0)
	beq.s      loc_012364
	neg.w      $1c(a0)

loc_012364:	; $012364
	cmpi.w     #$60, (a5)
	beq.s      loc_012370
	bcc.s      loc_01236E
	addq.w     #$4, (a5)

loc_01236E:	; $01236E
	subq.w     #$2, (a5)

loc_012370:	; $012370
	move.b     $26(a0), d0
	jsr        ($1fd4).l
	muls.w     $1c(a0), d0
	asr.l      #$8, d0
	move.w     d0, $1a(a0)
	muls.w     $1c(a0), d1
	asr.l      #$8, d1
	cmpi.w     #$1000, d1
	ble.s      loc_012394
	move.w     #$1000, d1

loc_012394:	; $012394
	cmpi.w     #$f000, d1
	bge.s      loc_01239E
	move.w     #$f000, d1

loc_01239E:	; $01239E
	move.w     d1, $18(a0)
	bra.w      loc_012122

sub_12678:	; $0123A6
	move.w     $1c(a0), d0
	beq.s      loc_0123AE
	bpl.s      loc_0123BC

loc_0123AE:	; $0123AE
	bset       #$0, $2a(a0)
	move.b     #$2, $20(a0)
	rts

loc_0123BC:	; $0123BC
	sub.w      d4, d0
	bcc.s      loc_0123C4
	move.w     #$ff80, d0

loc_0123C4:	; $0123C4
	move.w     d0, $1c(a0)
	rts

sub_1269C:	; $0123CA
	move.w     $1c(a0), d0
	bmi.s      loc_0123DE
	bclr       #$0, $2a(a0)
	move.b     #$2, $20(a0)
	rts

loc_0123DE:	; $0123DE
	add.w      d4, d0
	bcc.s      loc_0123E6
	move.w     #$80, d0

loc_0123E6:	; $0123E6
	move.w     d0, $1c(a0)
	rts

Sonic_ChgJumpDir:	; $0123EC
	move.w     (a4), d6
	move.w     $2(a4), d5
	asl.w      #$1, d5
	btst       #$4, $2a(a0)
	bne.s      Sonic_Jump_ResetScr
	move.w     $18(a0), d0
	btst       #$2, ($FFFFF602).w
	beq.s      loc_012420
	bset       #$0, $2a(a0)
	sub.w      d5, d0
	move.w     d6, d1
	neg.w      d1
	cmp.w      d1, d0
	bgt.s      loc_012420
	add.w      d5, d0
	cmp.w      d1, d0
	ble.s      loc_012420
	move.w     d1, d0

loc_012420:	; $012420
	btst       #$3, ($FFFFF602).w
	beq.s      loc_01243C
	bclr       #$0, $2a(a0)
	add.w      d5, d0
	cmp.w      d6, d0
	blt.s      loc_01243C
	sub.w      d5, d0
	cmp.w      d6, d0
	bge.s      loc_01243C
	move.w     d6, d0

loc_01243C:	; $01243C
	move.w     d0, $18(a0)

Sonic_Jump_ResetScr:	; $012440
	cmpi.w     #$60, (a5)
	beq.s      Sonic_JumpPeakDecelerate
	bcc.s      loc_01244A
	addq.w     #$4, (a5)

loc_01244A:	; $01244A
	subq.w     #$2, (a5)

Sonic_JumpPeakDecelerate:	; $01244C
	cmpi.w     #$fc00, $1a(a0)
	bcs.s      loc_01247A
	move.w     $18(a0), d0
	move.w     d0, d1
	asr.w      #$5, d1
	beq.s      loc_01247A
	bmi.s      Sonic_JumpPeakDecelerateLeft
	sub.w      d1, d0
	bcc.s      loc_012468
	move.w     #$0, d0

loc_012468:	; $012468
	move.w     d0, $18(a0)
	rts

Sonic_JumpPeakDecelerateLeft:	; $01246E
	sub.w      d1, d0
	bcs.s      loc_012476
	move.w     #$0, d0

loc_012476:	; $012476
	move.w     d0, $18(a0)

loc_01247A:	; $01247A
	rts

Player_LevelBound:	; $01247C
	move.l     $10(a0), d1
	move.w     $18(a0), d0
	ext.l      d0
	asl.l      #$8, d0
	add.l      d0, d1
	swap       d1
	move.w     ($FFFFEE14).w, d0
	addi.w     #$10, d0
	cmp.w      d1, d0
	bhi.s      Player_Boundary_Sides
	move.w     ($FFFFEE16).w, d0
	addi.w     #$128, d0
	cmp.w      d1, d0
	bls.s      Player_Boundary_Sides

Player_Boundary_CheckBottom:	; $0124A4
	tst.b      ($FFFFF665).w
	bne.s      loc_0124B8
	move.w     ($FFFFEE1A).w, d0
	addi.w     #$e0, d0
	cmp.w      $14(a0), d0
	blt.s      Player_Boundary_Bottom

loc_0124B8:	; $0124B8
	rts

Player_Boundary_Bottom:	; $0124BA
	jmp        ($11290).l

Player_Boundary_Sides:	; $0124C0
	move.w     d0, $10(a0)
	move.w     #$0, $12(a0)
	move.w     #$0, $18(a0)
	move.w     #$0, $1c(a0)
	bra.s      Player_Boundary_CheckBottom

Sonic_Roll:	; $0124D8
	tst.b      $2b(a0)
	bmi.s      loc_0124FE
	move.w     $1c(a0), d0
	bpl.s      loc_0124E6
	neg.w      d0

loc_0124E6:	; $0124E6
	cmpi.w     #$80, d0
	bcs.s      loc_0124FE
	move.b     ($FFFFF602).w, d0
	andi.b     #$c, d0
	bne.s      loc_0124FE
	btst       #$1, ($FFFFF602).w
	bne.s      Player_ChkRoll

loc_0124FE:	; $0124FE
	rts

Player_ChkRoll:	; $012500
	btst       #$2, $2a(a0)
	beq.s      Player_DoRoll
	rts

Player_DoRoll:	; $01250A
	bset       #$2, $2a(a0)
	move.b     #$e, $1e(a0)
	move.b     #$7, $1f(a0)
	move.b     #$2, $20(a0)
	addq.w     #$5, $14(a0)
	move.w     #$3c, d0
	jsr        ($160a).l
	tst.w      $1c(a0)
	bne.s      loc_01253C
	move.w     #$200, $1c(a0)

loc_01253C:	; $01253C
	rts

Sonic_Jump:	; $01253E
	move.b     ($FFFFF603).w, d0
	andi.b     #$70, d0
	beq.w      loc_0125FE
	moveq      #$0, d0
	move.b     $26(a0), d0
	addi.b     #$80, d0
	movem.l    a4-a6, -(sp)
	bsr.w      lcRoomOverHead
	movem.l    (sp)+, a4-a6
	cmpi.w     #$6, d1
	blt.w      loc_0125FE
	move.w     #$680, d2
	tst.b      ($FFFFFE19).w
	beq.s      loc_012576
	move.w     #$800, d2

loc_012576:	; $012576
	btst       #$6, $2a(a0)
	beq.s      loc_012582
	move.w     #$380, d2

loc_012582:	; $012582
	moveq      #$0, d0
	move.b     $26(a0), d0
	subi.b     #$40, d0
	jsr        ($1fd4).l
	muls.w     d2, d1
	asr.l      #$8, d1
	add.w      d1, $18(a0)
	muls.w     d2, d0
	asr.l      #$8, d0
	add.w      d0, $1a(a0)
	bset       #$1, $2a(a0)
	bclr       #$5, $2a(a0)
	addq.l     #$4, sp
	move.b     #$1, $40(a0)
	clr.b      $3c(a0)
	move.w     #$62, d0
	jsr        ($160a).l
	move.b     $44(a0), $1e(a0)
	move.b     $45(a0), $1f(a0)
	btst       #$2, $2a(a0)
	bne.s      Sonic_RollJump
	move.b     #$e, $1e(a0)
	move.b     #$7, $1f(a0)
	move.b     #$2, $20(a0)
	bset       #$2, $2a(a0)
	move.b     $1e(a0), d0
	sub.b      $44(a0), d0
	ext.w      d0
	sub.w      d0, $14(a0)

loc_0125FE:	; $0125FE
	rts

Sonic_RollJump:	; $012600
	bset       #$4, $2a(a0)
	rts

Sonic_JumpHeight:	; $012608
	tst.b      $40(a0)
	beq.s      Sonic_UpVelCap
	move.w     #$fc00, d1
	btst       #$6, $2a(a0)
	beq.s      loc_01261E
	move.w     #$fe00, d1

loc_01261E:	; $01261E
	cmp.w      $1a(a0), d1
	ble.w      Sonic_ShieldMoves
	move.b     ($FFFFF602).w, d0
	andi.b     #$70, d0
	bne.s      loc_012634
	move.w     d1, $1a(a0)

loc_012634:	; $012634
	rts

Sonic_UpVelCap:	; $012636
	tst.b      $3d(a0)
	bne.s      loc_01264A
	cmpi.w     #$f040, $1a(a0)
	bge.s      loc_01264A
	move.w     #$f040, $1a(a0)

loc_01264A:	; $01264A
	rts

Sonic_ShieldMoves:	; $01264C
	tst.b      $2f(a0)
	bne.w      loc_01274E
	move.b     ($FFFFF603).w, d0
	andi.b     #$70, d0
	beq.w      loc_01274E
	bclr       #$4, $2a(a0)
	tst.b      ($FFFFFE19).w
	beq.s      Sonic_FireShield
	move.b     #$1, $2f(a0)
	rts

Sonic_FireShield:	; $012674
	btst       #$1, $2b(a0)
	bne.w      loc_01274E
	btst       #$4, $2b(a0)
	beq.s      Sonic_LightningShield
	move.b     #$1, ($FFFFCD08).w
	move.b     #$1, $2f(a0)
	move.w     #$800, d0
	btst       #$0, $2a(a0)
	beq.s      loc_0126A0
	neg.w      d0

loc_0126A0:	; $0126A0
	move.w     d0, $18(a0)
	move.w     d0, $1c(a0)
	move.w     #$0, $1a(a0)
	move.w     #$2000, ($FFFFEE24).w
	bsr.w      Reset_Player_Position_Array
	move.w     #$43, d0
	jmp        ($160a).l

Sonic_LightningShield:	; $0126C2
	btst       #$5, $2b(a0)
	beq.s      Sonic_BubbleShield
	move.b     #$1, ($FFFFCD08).w
	move.b     #$1, $2f(a0)
	move.w     #$fa80, $1a(a0)
	clr.b      $40(a0)
	move.w     #$45, d0
	jmp        ($160a).l

Sonic_BubbleShield:	; $0126EA
	btst       #$6, $2b(a0)
	beq.s      Sonic_CheckTransform
	move.b     #$1, ($FFFFCD08).w
	move.b     #$1, $2f(a0)
	move.w     #$0, $18(a0)
	move.w     #$0, $1c(a0)
	move.w     #$800, $1a(a0)
	move.w     #$44, d0
	jmp        ($160a).l

Sonic_CheckTransform:	; $01271A
	cmpi.w     #$7, ($FFFFFFB0).w
	bcs.s      Sonic_InstaShield
	cmpi.w     #$32, ($FFFFFE20).w
	bcs.s      Sonic_InstaShield
	tst.b      ($FFFFFE1E).w
	bne.s      Sonic_Transform

Sonic_InstaShield:	; $012730
	btst       #$0, $2b(a0)
	bne.s      loc_01274E
	move.b     #$1, ($FFFFCD08).w
	move.b     #$1, $2f(a0)
	move.w     #$42, d0
	jmp        ($160a).l

loc_01274E:	; $01274E
	rts

Sonic_Transform:	; $012750
	move.b     #$1, ($FFFFF65F).w
	move.b     #$f, ($FFFFF65E).w
	move.b     #$1, ($FFFFFE19).w
	move.w     #$3c, ($FFFFF670).w
	move.l     #$341194, $c(a0)
	move.b     #$81, $2e(a0)
	move.b     #$1f, $20(a0)
	move.l     #$1922c, ($FFFFCBC0).w
	move.w     #$a00, (a4)
	move.w     #$30, $2(a4)
	move.w     #$100, $4(a4)
	move.b     #$0, $35(a0)
	bset       #$1, $2b(a0)
	move.w     #$ff9f, d0
	jsr        ($160a).l
	move.w     #$2c, d0
	jmp        ($15e2).l

Sonic_Super:	; $0127B4
	tst.b      ($FFFFFE19).w
	beq.w      loc_012854
	tst.b      ($FFFFFE1E).w
	beq.s      loc_012800
	subq.w     #$1, ($FFFFF670).w
	bpl.w      loc_012854
	move.w     #$3c, ($FFFFF670).w
	tst.w      ($FFFFFE20).w
	beq.s      loc_012800
	ori.b      #$1, ($FFFFFE1D).w
	cmpi.w     #$1, ($FFFFFE20).w
	beq.s      loc_0127F4
	cmpi.w     #$a, ($FFFFFE20).w
	beq.s      loc_0127F4
	cmpi.w     #$64, ($FFFFFE20).w
	bne.s      loc_0127FA

loc_0127F4:	; $0127F4
	ori.b      #$80, ($FFFFFE1D).w

loc_0127FA:	; $0127FA
	subq.w     #$1, ($FFFFFE20).w
	bne.s      loc_012854

loc_012800:	; $012800
	move.b     #$2, ($FFFFF65F).w
	move.w     #$1e, ($FFFFF65C).w
	move.b     #$0, ($FFFFFE19).w
	move.b     #$ff, ($FFFFF766).w
	move.l     #$340fe0, $c(a0)
	move.b     #$1, $21(a0)
	move.b     #$1, $35(a0)
	move.w     #$600, (a4)
	move.w     #$c, $2(a4)
	move.w     #$80, $4(a4)
	btst       #$6, $2a(a0)
	beq.s      loc_012854
	move.w     #$300, (a4)
	move.w     #$6, $2(a4)
	move.w     #$40, $4(a4)

loc_012854:	; $012854
	rts

Sonic_Spindash:	; $012856
	tst.b      $3d(a0)
	bne.s      loc_0128CA
	cmpi.b     #$8, $20(a0)
	bne.s      loc_0128C8
	move.b     ($FFFFF603).w, d0
	andi.b     #$70, d0
	beq.w      loc_0128C8
	move.b     #$9, $20(a0)
	move.w     #$ffab, d0
	jsr        ($160a).l
	addq.l     #$4, sp
	move.b     #$1, $3d(a0)
	move.w     #$0, $3e(a0)
	cmpi.b     #$c, $2c(a0)
	bcs.s      loc_01289C
	move.b     #$2, $20(a6)

loc_01289C:	; $01289C
	bsr.w      Player_LevelBound
	bsr.w      Player_AnglePos
	tst.b      ($FFFFF664).w
	beq.s      loc_0128C8
	bsr.w      sub_10BA2
	tst.w      d1
	bmi.w      Kill_Character
	movem.l    a4-a6, -(sp)
	bsr.w      heckLeftWallDist
	movem.l    (sp)+, a4-a6
	tst.w      d1
	bpl.s      loc_0128C8
	sub.w      d1, $10(a0)

loc_0128C8:	; $0128C8
	rts

loc_0128CA:	; $0128CA
	move.b     ($FFFFF602).w, d0
	btst       #$1, d0
	bne.w      loc_012976
	move.b     #$e, $1e(a0)
	move.b     #$7, $1f(a0)
	move.b     #$2, $20(a0)
	addq.w     #$5, $14(a0)
	move.b     #$0, $3d(a0)
	moveq      #$0, d0
	move.b     $3e(a0), d0
	add.w      d0, d0
	move.w     $12952(pc, d0.w), $1c(a0)
	tst.b      ($FFFFFE19).w
	beq.s      loc_01290C
	move.w     $12964(pc, d0.w), $1c(a0)

loc_01290C:	; $01290C
	move.w     $1c(a0), d0
	subi.w     #$800, d0
	add.w      d0, d0
	andi.w     #$1f00, d0
	neg.w      d0
	addi.w     #$2000, d0
	lea        ($FFFFEE24).w, a1
	cmpa.w     #$b000, a0
	beq.s      loc_01292E
	lea        ($FFFFEE28).w, a1

loc_01292E:	; $01292E
	move.w     d0, (a1)
	btst       #$0, $2a(a0)
	beq.s      loc_01293C
	neg.w      $1c(a0)

loc_01293C:	; $01293C
	bset       #$2, $2a(a0)
	move.b     #$0, $20(a6)
	moveq      #-74, d0
	jsr        ($160a).l
	bra.s      loc_0129BE
	dc.w $0800,$0880,$0900,$0980,$0A00,$0A80,$0B00,$0B80
	dc.w $0C00,$0B00,$0B80,$0C00,$0C80,$0D00,$0D80,$0E00
	dc.w $0E80,$0F00

loc_012976:	; $012976
	tst.w      $3e(a0)
	beq.s      loc_01298E
	move.w     $3e(a0), d0
	lsr.w      #$5, d0
	sub.w      d0, $3e(a0)
	bcc.s      loc_01298E
	move.w     #$0, $3e(a0)

loc_01298E:	; $01298E
	move.b     ($FFFFF603).w, d0
	andi.b     #$70, d0
	beq.w      loc_0129BE
	move.w     #$900, $20(a0)
	move.w     #$ffab, d0
	jsr        ($160a).l
	addi.w     #$200, $3e(a0)
	cmpi.w     #$800, $3e(a0)
	bcs.s      loc_0129BE
	move.w     #$800, $3e(a0)

loc_0129BE:	; $0129BE
	addq.l     #$4, sp
	cmpi.w     #$60, (a5)
	beq.s      loc_0129CC
	bcc.s      loc_0129CA
	addq.w     #$4, (a5)

loc_0129CA:	; $0129CA
	subq.w     #$2, (a5)

loc_0129CC:	; $0129CC
	bsr.w      Player_LevelBound
	bsr.w      Player_AnglePos
	tst.b      ($FFFFF664).w
	beq.s      loc_0129F8
	bsr.w      sub_10BA2
	tst.w      d1
	bmi.w      Kill_Character
	movem.l    a4-a6, -(sp)
	bsr.w      heckLeftWallDist
	movem.l    (sp)+, a4-a6
	tst.w      d1
	bpl.s      loc_0129F8
	sub.w      d1, $10(a0)

loc_0129F8:	; $0129F8
	rts

Player_SlopeResist:	; $0129FA
	move.b     $26(a0), d0
	addi.b     #$60, d0
	cmpi.b     #$c0, d0
	bcc.s      loc_012A2E
	move.b     $26(a0), d0
	jsr        ($1fd4).l
	muls.w     #$20, d0
	asr.l      #$8, d0
	tst.w      $1c(a0)
	beq.s      loc_012A30
	bmi.s      loc_012A2A
	tst.w      d0
	beq.s      loc_012A28
	add.w      d0, $1c(a0)

loc_012A28:	; $012A28
	rts

loc_012A2A:	; $012A2A
	add.w      d0, $1c(a0)

loc_012A2E:	; $012A2E
	rts

loc_012A30:	; $012A30
	move.w     d0, d1
	bpl.s      loc_012A36
	neg.w      d1

loc_012A36:	; $012A36
	cmpi.w     #$d, d1
	bcs.s      loc_012A2E
	add.w      d0, $1c(a0)
	rts

Player_RollRepel:	; $012A42
	move.b     $26(a0), d0
	addi.b     #$60, d0
	cmpi.b     #$c0, d0
	bcc.s      loc_012A7C
	move.b     $26(a0), d0
	jsr        ($1fd4).l
	muls.w     #$50, d0
	asr.l      #$8, d0
	tst.w      $1c(a0)
	bmi.s      loc_012A72
	tst.w      d0
	bpl.s      loc_012A6C
	asr.l      #$2, d0

loc_012A6C:	; $012A6C
	add.w      d0, $1c(a0)
	rts

loc_012A72:	; $012A72
	tst.w      d0
	bmi.s      loc_012A78
	asr.l      #$2, d0

loc_012A78:	; $012A78
	add.w      d0, $1c(a0)

loc_012A7C:	; $012A7C
	rts

Player_SlopeRepel:	; $012A7E
	nop
	tst.b      $3c(a0)
	bne.s      loc_012AC2
	tst.w      $32(a0)
	bne.s      loc_012ADA
	move.b     $26(a0), d0
	addi.b     #$18, d0
	cmpi.b     #$30, d0
	bcs.s      loc_012AC2
	move.w     $1c(a0), d0
	bpl.s      loc_012AA2
	neg.w      d0

loc_012AA2:	; $012AA2
	cmpi.w     #$280, d0
	bcc.s      loc_012AC2
	move.w     #$1e, $32(a0)
	move.b     $26(a0), d0
	addi.b     #$30, d0
	cmpi.b     #$60, d0
	bcs.s      loc_012AC4
	bset       #$1, $2a(a0)

loc_012AC2:	; $012AC2
	rts

loc_012AC4:	; $012AC4
	cmpi.b     #$30, d0
	bcs.s      loc_012AD2
	addi.w     #$80, $1c(a0)
	rts

loc_012AD2:	; $012AD2
	subi.w     #$80, $1c(a0)
	rts

loc_012ADA:	; $012ADA
	subq.w     #$1, $32(a0)
	rts

Player_JumpAngle:	; $012AE0
	move.b     $26(a0), d0
	beq.s      Player_JumpFlip
	bpl.s      loc_012AF0
	addq.b     #$2, d0
	bcc.s      loc_012AEE
	moveq      #$0, d0

loc_012AEE:	; $012AEE
	bra.s      Player_JumpAngleSet

loc_012AF0:	; $012AF0
	subq.b     #$2, d0
	bcc.s      Player_JumpAngleSet
	moveq      #$0, d0

Player_JumpAngleSet:	; $012AF6
	move.b     d0, $26(a0)

Player_JumpFlip:	; $012AFA
	move.b     $27(a0), d0
	beq.s      loc_012B3E
	tst.w      $1c(a0)
	bmi.s      Player_JumpLeftFlip

Player_JumpRightFlip:	; $012B06
	move.b     $31(a0), d1
	add.b      d1, d0
	bcc.s      loc_012B1C
	subq.b     #$1, $30(a0)
	bcc.s      loc_012B1C
	move.b     #$0, $30(a0)
	moveq      #$0, d0

loc_012B1C:	; $012B1C
	bra.s      Player_JumpFlipSet

Player_JumpLeftFlip:	; $012B1E
	tst.b      $2d(a0)
	bmi.s      Player_JumpRightFlip
	move.b     $31(a0), d1
	sub.b      d1, d0
	bcc.s      Player_JumpFlipSet
	subq.b     #$1, $30(a0)
	bcc.s      Player_JumpFlipSet
	move.b     #$0, $30(a0)
	moveq      #$0, d0

Player_JumpFlipSet:	; $012B3A
	move.b     d0, $27(a0)

loc_012B3E:	; $012B3E
	rts

Sonic_DoLevelCollision:	; $012B40
	move.l     ($FFFFF7B4).w, ($FFFFF796).w
	cmpi.b     #$c, $46(a0)
	beq.s      loc_012B54
	move.l     ($FFFFF7B8).w, ($FFFFF796).w

loc_012B54:	; $012B54
	move.b     $47(a0), d5
	move.w     $18(a0), d1
	move.w     $1a(a0), d2
	jsr        ($226c).l
	subi.b     #$20, d0
	andi.b     #$c0, d0
	cmpi.b     #$40, d0
	beq.w      Player_HitLeftWall
	cmpi.b     #$80, d0
	beq.w      Player_HitCeilingAndWalls
	cmpi.b     #$c0, d0
	beq.w      loc_012CFA
	bsr.w      heckLeftWallDist
	tst.w      d1
	bpl.s      loc_012B98
	sub.w      d1, $10(a0)
	move.w     #$0, $18(a0)

loc_012B98:	; $012B98
	bsr.w      heckRightWallDist
	tst.w      d1
	bpl.s      loc_012BAA
	add.w      d1, $10(a0)
	move.w     #$0, $18(a0)

loc_012BAA:	; $012BAA
	bsr.w      Sonic_CheckFloor
	tst.w      d1
	bpl.s      loc_012C20
	move.b     $1a(a0), d2
	addq.b     #$8, d2
	neg.b      d2
	cmp.b      d2, d1
	bge.s      loc_012BC2
	cmp.b      d2, d0
	blt.s      loc_012C20

loc_012BC2:	; $012BC2
	add.w      d1, $14(a0)
	move.b     d3, $26(a0)
	move.b     d3, d0
	addi.b     #$20, d0
	andi.b     #$40, d0
	bne.s      loc_012BFA
	move.b     d3, d0
	addi.b     #$10, d0
	andi.b     #$20, d0
	beq.s      loc_012BE8
	asr.w      $1a(a0)
	bra.s      loc_012C0E

loc_012BE8:	; $012BE8
	move.w     #$0, $1a(a0)
	move.w     $18(a0), $1c(a0)
	bsr.w      Player_TouchFloor_Check_Spindash
	rts

loc_012BFA:	; $012BFA
	move.w     #$0, $18(a0)
	cmpi.w     #$fc0, $1a(a0)
	ble.s      loc_012C0E
	move.w     #$fc0, $1a(a0)

loc_012C0E:	; $012C0E
	bsr.w      Player_TouchFloor_Check_Spindash
	move.w     $1a(a0), $1c(a0)
	tst.b      d3
	bpl.s      loc_012C20
	neg.w      $1c(a0)

loc_012C20:	; $012C20
	rts

Player_HitLeftWall:	; $012C22
	bsr.w      heckLeftWallDist
	tst.w      d1
	bpl.s      Player_HitCeiling
	sub.w      d1, $10(a0)
	move.w     #$0, $18(a0)
	move.w     $1a(a0), $1c(a0)

Player_HitCeiling:	; $012C3A
	bsr.w      Sonic_CheckCeiling
	tst.w      d1
	bpl.s      loc_012C70
	neg.w      d1
	cmpi.w     #$14, d1
	bcc.s      loc_012C5C
	add.w      d1, $14(a0)
	tst.w      $1a(a0)
	bpl.s      loc_012C5A
	move.w     #$0, $1a(a0)

loc_012C5A:	; $012C5A
	rts

loc_012C5C:	; $012C5C
	bsr.w      heckRightWallDist
	tst.w      d1
	bpl.s      loc_012C6E
	add.w      d1, $10(a0)
	move.w     #$0, $18(a0)

loc_012C6E:	; $012C6E
	rts

loc_012C70:	; $012C70
	tst.b      ($FFFFF7C8).w
	bne.s      loc_012C7C
	tst.w      $1a(a0)
	bmi.s      loc_012C9C

loc_012C7C:	; $012C7C
	bsr.w      Sonic_CheckFloor
	tst.w      d1
	bpl.s      loc_012C9C
	add.w      d1, $14(a0)
	move.b     d3, $26(a0)
	move.w     #$0, $1a(a0)
	move.w     $18(a0), $1c(a0)
	bsr.w      Player_TouchFloor_Check_Spindash

loc_012C9C:	; $012C9C
	rts

Player_HitCeilingAndWalls:	; $012C9E
	bsr.w      heckLeftWallDist
	tst.w      d1
	bpl.s      loc_012CB0
	sub.w      d1, $10(a0)
	move.w     #$0, $18(a0)

loc_012CB0:	; $012CB0
	bsr.w      heckRightWallDist
	tst.w      d1
	bpl.s      loc_012CC2
	add.w      d1, $10(a0)
	move.w     #$0, $18(a0)

loc_012CC2:	; $012CC2
	bsr.w      Sonic_CheckCeiling
	tst.w      d1
	bpl.s      loc_012CF8
	sub.w      d1, $14(a0)
	move.b     d3, d0
	addi.b     #$20, d0
	andi.b     #$40, d0
	bne.s      loc_012CE2
	move.w     #$0, $1a(a0)
	rts

loc_012CE2:	; $012CE2
	move.b     d3, $26(a0)
	bsr.w      Player_TouchFloor_Check_Spindash
	move.w     $1a(a0), $1c(a0)
	tst.b      d3
	bpl.s      loc_012CF8
	neg.w      $1c(a0)

loc_012CF8:	; $012CF8
	rts

loc_012CFA:	; $012CFA
	bsr.w      heckRightWallDist
	tst.w      d1
	bpl.s      loc_012D12
	add.w      d1, $10(a0)
	move.w     #$0, $18(a0)
	move.w     $1a(a0), $1c(a0)

loc_012D12:	; $012D12
	bsr.w      Sonic_CheckCeiling
	tst.w      d1
	bpl.s      loc_012D2C
	sub.w      d1, $14(a0)
	tst.w      $1a(a0)
	bpl.s      loc_012D2A
	move.w     #$0, $1a(a0)

loc_012D2A:	; $012D2A
	rts

loc_012D2C:	; $012D2C
	tst.b      ($FFFFF7C8).w
	bne.s      loc_012D38
	tst.w      $1a(a0)
	bmi.s      loc_012D58

loc_012D38:	; $012D38
	bsr.w      Sonic_CheckFloor
	tst.w      d1
	bpl.s      loc_012D58
	add.w      d1, $14(a0)
	move.b     d3, $26(a0)
	move.w     #$0, $1a(a0)
	move.w     $18(a0), $1c(a0)
	bsr.w      Player_TouchFloor_Check_Spindash

loc_012D58:	; $012D58
	rts

Player_TouchFloor_Check_Spindash:	; $012D5A
	tst.b      $3d(a0)
	bne.s      loc_012D9E
	move.b     #$0, $20(a0)

Player_TouchFloor:	; $012D66
	cmpi.l     #$140ec, (a0)
	beq.w      Tails_TouchFloor
	move.b     $1e(a0), d0
	move.b     $44(a0), $1e(a0)
	move.b     $45(a0), $1f(a0)
	btst       #$2, $2a(a0)
	beq.s      loc_012D9E
	bclr       #$2, $2a(a0)
	move.b     #$0, $20(a0)
	sub.b      $44(a0), d0
	ext.w      d0
	add.w      d0, $14(a0)

loc_012D9E:	; $012D9E
	bclr       #$1, $2a(a0)
	bclr       #$5, $2a(a0)
	bclr       #$4, $2a(a0)
	move.b     #$0, $40(a0)
	move.w     #$0, ($FFFFF7D0).w
	move.b     #$0, $27(a0)
	move.b     #$0, $2d(a0)
	move.b     #$0, $30(a0)
	move.b     #$0, $39(a0)
	tst.b      $2f(a0)
	beq.s      loc_012DEA
	btst       #$6, $2b(a0)
	beq.s      loc_012DE4
	bsr.s      ubbleShield_Bounce

loc_012DE4:	; $012DE4
	move.b     #$0, $2f(a0)

loc_012DEA:	; $012DEA
	rts

ubbleShield_Bounce:	; $012DEC
	movem.l    d1-d2, -(sp)
	move.w     #$780, d2
	btst       #$6, $2a(a0)
	beq.s      loc_012E00
	move.w     #$400, d2

loc_012E00:	; $012E00
	moveq      #$0, d0
	move.b     $26(a0), d0
	subi.b     #$40, d0
	jsr        ($1fd4).l
	muls.w     d2, d1
	asr.l      #$8, d1
	add.w      d1, $18(a0)
	muls.w     d2, d0
	asr.l      #$8, d0
	add.w      d0, $1a(a0)
	movem.l    (sp)+, d1-d2
	bset       #$1, $2a(a0)
	bclr       #$5, $2a(a0)
	move.b     #$1, $40(a0)
	clr.b      $3c(a0)
	move.b     #$e, $1e(a0)
	move.b     #$7, $1f(a0)
	move.b     #$2, $20(a0)
	bset       #$2, $2a(a0)
	move.b     $1e(a0), d0
	sub.b      $44(a0), d0
	ext.w      d0
	sub.w      d0, $14(a0)
	move.b     #$2, ($FFFFCD08).w
	move.w     #$44, d0
	jmp        ($160a).l
	tst.w      ($FFFFFFFA).w
	beq.s      loc_012E8A
	btst       #$4, ($FFFFF605).w
	beq.s      loc_012E8A
	move.w     #$1, ($FFFFFE08).w
	clr.b      ($FFFFF7CA).w
	rts

loc_012E8A:	; $012E8A
	jsr        ($1a5a4).l
	addi.w     #$30, $1a(a0)
	btst       #$6, $2a(a0)
	beq.s      loc_012EA4
	subi.w     #$20, $1a(a0)

loc_012EA4:	; $012EA4
	cmpi.w     #$ff00, ($FFFFEE18).w
	bne.s      loc_012EB4
	move.w     ($FFFFEEAA).w, d0
	and.w      d0, $14(a0)

loc_012EB4:	; $012EB4
	bsr.w      sub_1319C
	bsr.w      Player_LevelBound
	bsr.w      Sonic_RecordPos
	bsr.w      sub_13438
	jmp        ($1a5ce).l

sub_1319C:	; $012ECA
	tst.b      ($FFFFF665).w
	bne.s      loc_012EE0
	move.w     ($FFFFEE1A).w, d0
	addi.w     #$e0, d0
	cmp.w      $14(a0), d0
	blt.w      loc_012F26

loc_012EE0:	; $012EE0
	movem.l    a4-a6, -(sp)
	bsr.w      Sonic_DoLevelCollision
	movem.l    (sp)+, a4-a6
	btst       #$1, $2a(a0)
	bne.s      loc_012F24
	moveq      #$0, d0
	move.w     d0, $1a(a0)
	move.w     d0, $18(a0)
	move.w     d0, $1c(a0)
	move.b     d0, $2e(a0)
	move.b     #$0, $20(a0)
	move.w     #$100, $8(a0)
	move.b     #$2, $5(a0)
	move.b     #$78, $34(a0)
	move.b     #$0, $3d(a0)

loc_012F24:	; $012F24
	rts

loc_012F26:	; $012F26
	jmp        ($11290).l
	tst.w      ($FFFFFFFA).w
	beq.s      loc_012F46
	btst       #$4, ($FFFFF605).w
	beq.s      loc_012F46
	move.w     #$1, ($FFFFFE08).w
	clr.b      ($FFFFF7CA).w
	rts

loc_012F46:	; $012F46
	bsr.w      sub_13230
	jsr        ($1a584).l
	bsr.w      Sonic_RecordPos
	bsr.w      sub_13438
	jmp        ($1a5ce).l

sub_13230:	; $012F5E
	cmpa.w     #$b000, a0
	bne.s      loc_012F70
	move.w     ($FFFFEE7C).w, d0
	move.b     #$1, ($FFFFEE0A).w
	bra.s      loc_012F7A

loc_012F70:	; $012F70
	move.w     ($FFFFEE7C).w, d0
	move.b     #$1, ($FFFFEE0B).w

loc_012F7A:	; $012F7A
	move.b     #$0, $3d(a0)
	addi.w     #$100, d0
	tst.w      ($FFFFFFD8).w
	beq.s      loc_012F8E
	subi.w     #$70, d0

loc_012F8E:	; $012F8E
	cmp.w      $14(a0), d0
	bge.w      loc_01304C
	tst.w      ($FFFFFFD8).w
	bne.w      loc_01304E
	cmpi.b     #$1, $38(a0)
	bne.s      loc_012FB8
	cmpi.w     #$2, ($FFFFFF08).w
	beq.s      loc_012FB8
	move.b     #$2, $5(a0)
	bra.w      sub_14B58

loc_012FB8:	; $012FB8
	move.b     #$8, $5(a0)
	move.w     #$3c, $3e(a0)
	move.b     #$0, ($FFFFFF97).w
	addq.b     #$1, ($FFFFFE1C).w
	subq.b     #$1, ($FFFFFE12).w
	bne.s      loc_01301E
	move.w     #$0, $3e(a0)
	move.l     #$2dd3e, ($FFFFB094).w
	move.l     #$2dd3e, ($FFFFB0DE).w
	move.b     #$0, ($FFFFB0B6).w
	move.b     #$1, ($FFFFB100).w
	move.w     a0, ($FFFFB0D2).w
	clr.b      ($FFFFFE1A).w

loc_012FFE:	; $012FFE
	clr.b      ($FFFFFE1E).w
	clr.b      ($FFFFFEC7).w
	move.b     #$8, $5(a0)
	move.w     #$27, d0
	jsr        ($15e2).l
	moveq      #$3, d0
	jmp        ($19d0).l

loc_01301E:	; $01301E
	tst.b      ($FFFFFE1A).w
	beq.s      loc_01304C
	move.w     #$0, $3e(a0)
	move.l     #$2dd3e, ($FFFFB094).w
	move.l     #$2dd3e, ($FFFFB0DE).w
	move.b     #$2, ($FFFFB0B6).w
	move.b     #$3, ($FFFFB100).w
	move.w     a0, ($FFFFB0D2).w
	bra.s      loc_012FFE

loc_01304C:	; $01304C
	rts

loc_01304E:	; $01304E
	move.b     #$2, $5(a0)
	cmpa.w     #$b000, a0
	bne.s      loc_013088
	move.b     #$0, ($FFFFEE0A).w
	move.w     ($FFFFFE2E).w, $10(a0)
	move.w     ($FFFFFE30).w, $14(a0)
	move.w     ($FFFFFE38).w, $a(a0)
	move.w     ($FFFFFE3A).w, $46(a0)
	clr.w      ($FFFFFE20).w
	clr.b      ($FFFFFE1B).w
	move.b     #$1, ($FFFFF74A).w
	bra.s      loc_0130B0

loc_013088:	; $013088
	move.b     #$0, ($FFFFEE0B).w
	move.w     ($FFFFFE4C).w, $10(a0)
	move.w     ($FFFFFE4E).w, $14(a0)
	move.w     ($FFFFFE56).w, $a(a0)
	move.w     ($FFFFFE58).w, $46(a0)
	clr.w      ($FFFFFED0).w
	move.b     #$1, ($FFFFF74B).w

loc_0130B0:	; $0130B0
	move.b     #$0, $2e(a0)
	move.b     #$5, $20(a0)
	move.w     #$0, $18(a0)
	move.w     #$0, $1a(a0)
	move.w     #$0, $1c(a0)
	move.b     #$2, $2a(a0)
	move.w     #$0, $32(a0)
	move.w     #$0, $3e(a0)
	clr.b      $36(a0)
	lea        ($a0000).l, a1
	moveq      #$0, d0
	move.b     $38(a0), d0
	lsl.w      #$3, d0
	lea        (a1, d0.w), a1
	move.w     (a1)+, (a4)
	move.w     (a1)+, $2(a4)
	move.w     (a1)+, $4(a4)
	rts
	tst.w      $3e(a0)
	beq.s      loc_013114
	subq.w     #$1, $3e(a0)
	bne.s      loc_013114
	move.w     #$1, ($FFFFFE02).w

loc_013114:	; $013114
	rts
	tst.w      ($FFFFEE00).w
	bne.s      loc_013128
	tst.w      ($FFFFEE02).w
	bne.s      loc_013128
	move.b     #$2, $5(a0)

loc_013128:	; $013128
	bsr.w      sub_13438
	jmp        ($1a5ce).l
	tst.w      ($FFFFFFFA).w
	beq.s      loc_01314C
	btst       #$4, ($FFFFF605).w
	beq.s      loc_01314C
	move.w     #$1, ($FFFFFE08).w
	clr.b      ($FFFFF7CA).w
	rts

loc_01314C:	; $01314C
	jsr        ($1a5a4).l
	addi.w     #$10, $1a(a0)
	bsr.w      Sonic_RecordPos
	bsr.w      sub_13438
	jmp        ($1a5ce).l

sub_13438:	; $013166
	tst.w      ($FFFFFFD8).w
	bne.s      loc_013172
	bsr.s      nimate_Sonic
	bra.w      Sonic_Load_PLC_4MB

loc_013172:	; $013172
	bsr.w      nimate_SonicKnuckles_2P
	bra.w      SonicKnuckles2P_Load_PLC

nimate_Sonic:	; $01317A
	lea        ($13542).l, a1
	tst.b      ($FFFFFE19).w
	beq.s      loc_01318C
	lea        ($136d6).l, a1

loc_01318C:	; $01318C
	moveq      #$0, d0
	move.b     $20(a0), d0
	cmp.b      $21(a0), d0
	beq.s      loc_0131AE
	move.b     d0, $21(a0)
	move.b     #$0, $23(a0)
	move.b     #$0, $24(a0)
	bclr       #$5, $2a(a0)

loc_0131AE:	; $0131AE
	add.w      d0, d0
	adda.w     (a1, d0.w), a1
	move.b     (a1), d0
	bmi.s      loc_01321E
	move.b     $2a(a0), d1
	andi.b     #$1, d1
	andi.b     #$fc, $4(a0)
	or.b       d1, $4(a0)
	subq.b     #$1, $24(a0)
	bpl.s      loc_0131EC
	move.b     d0, $24(a0)

loc_0131D4:	; $0131D4
	moveq      #$0, d1
	move.b     $23(a0), d1
	move.b     $1(a1, d1.w), d0
	cmpi.b     #$fc, d0
	bcc.s      loc_0131EE

loc_0131E4:	; $0131E4
	move.b     d0, $22(a0)
	addq.b     #$1, $23(a0)

loc_0131EC:	; $0131EC
	rts

loc_0131EE:	; $0131EE
	addq.b     #$1, d0
	bne.s      loc_0131FE
	move.b     #$0, $23(a0)
	move.b     $1(a1), d0
	bra.s      loc_0131E4

loc_0131FE:	; $0131FE
	addq.b     #$1, d0
	bne.s      loc_013212
	move.b     $2(a1, d1.w), d0
	sub.b      d0, $23(a0)
	sub.b      d0, d1
	move.b     $1(a1, d1.w), d0
	bra.s      loc_0131E4

loc_013212:	; $013212
	addq.b     #$1, d0
	bne.s      loc_01321C
	move.b     $2(a1, d1.w), $20(a0)

loc_01321C:	; $01321C
	rts

loc_01321E:	; $01321E
	addq.b     #$1, d0
	bne.w      loc_0134B4
	moveq      #$0, d0
	tst.b      $2d(a0)
	bmi.w      nim_Tumble
	move.b     $27(a0), d0
	bne.w      nim_Tumble
	moveq      #$0, d1
	move.b     $26(a0), d0
	bmi.s      loc_013242
	beq.s      loc_013242
	subq.b     #$1, d0

loc_013242:	; $013242
	move.b     $2a(a0), d2
	andi.b     #$1, d2
	bne.s      loc_01324E
	not.b      d0

loc_01324E:	; $01324E
	addi.b     #$10, d0
	bpl.s      loc_013256
	moveq      #$3, d1

loc_013256:	; $013256
	andi.b     #$fc, $4(a0)
	eor.b      d1, d2
	or.b       d2, $4(a0)
	btst       #$5, $2a(a0)
	bne.w      loc_0134FC
	lsr.b      #$4, d0
	andi.b     #$6, d0
	move.w     $1c(a0), d2
	bpl.s      loc_01327A
	neg.w      d2

loc_01327A:	; $01327A
	tst.b      $2b(a0)
	bpl.w      loc_013284
	add.w      d2, d2

loc_013284:	; $013284
	tst.b      ($FFFFFE19).w
	bne.s      loc_0132E0
	lea        ($13594).l, a1
	cmpi.w     #$600, d2
	bcc.s      loc_01329E
	lea        ($1358a).l, a1
	add.b      d0, d0

loc_01329E:	; $01329E
	add.b      d0, d0
	move.b     d0, d3
	moveq      #$0, d1
	move.b     $23(a0), d1
	move.b     $1(a1, d1.w), d0
	cmpi.b     #$ff, d0
	bne.s      loc_0132BC
	move.b     #$0, $23(a0)
	move.b     $1(a1), d0

loc_0132BC:	; $0132BC
	move.b     d0, $22(a0)
	add.b      d3, $22(a0)
	subq.b     #$1, $24(a0)
	bpl.s      loc_0132DE
	neg.w      d2
	addi.w     #$800, d2
	bpl.s      loc_0132D4
	moveq      #$0, d2

loc_0132D4:	; $0132D4
	lsr.w      #$8, d2
	move.b     d2, $24(a0)
	addq.b     #$1, $23(a0)

loc_0132DE:	; $0132DE
	rts

loc_0132E0:	; $0132E0
	lea        ($13720).l, a1
	cmpi.w     #$800, d2
	bcc.s      loc_0132F8
	lea        ($13716).l, a1
	add.b      d0, d0
	add.b      d0, d0
	bra.s      loc_0132FA

loc_0132F8:	; $0132F8
	add.b      d0, d0

loc_0132FA:	; $0132FA
	move.b     d0, d3
	moveq      #$0, d1
	move.b     $23(a0), d1
	move.b     $1(a1, d1.w), d0
	cmpi.b     #$ff, d0
	bne.s      loc_013316
	move.b     #$0, $23(a0)
	move.b     $1(a1), d0

loc_013316:	; $013316
	move.b     d0, $22(a0)
	add.b      d3, $22(a0)
	subq.b     #$1, $24(a0)
	bpl.s      loc_013338
	neg.w      d2
	addi.w     #$800, d2
	bpl.s      loc_01332E
	moveq      #$0, d2

loc_01332E:	; $01332E
	lsr.w      #$8, d2
	move.b     d2, $24(a0)
	addq.b     #$1, $23(a0)

loc_013338:	; $013338
	rts

nim_Tumble:	; $01333A
	move.b     $2d(a0), d1
	andi.w     #$7f, d1
	bne.s      loc_0133B0
	move.b     $27(a0), d0
	moveq      #$0, d1
	move.b     $2a(a0), d2
	andi.b     #$1, d2
	bne.s      nim_TumbleLeft
	andi.b     #$fc, $4(a0)
	tst.b      $2d(a0)
	bpl.s      loc_01336E
	ori.b      #$2, $4(a0)
	neg.b      d0
	addi.b     #$8f, d0
	bra.s      loc_013372

loc_01336E:	; $01336E
	addi.b     #$b, d0

loc_013372:	; $013372
	divu.w     #$16, d0
	addi.b     #$31, d0
	move.b     d0, $22(a0)
	move.b     #$0, $24(a0)
	rts

nim_TumbleLeft:	; $013386
	andi.b     #$fc, $4(a0)
	ori.b      #$3, $4(a0)
	neg.b      d0
	addi.b     #$8f, d0
	divu.w     #$16, d0
	addi.b     #$31, d0
	move.b     d0, $22(a0)
	move.b     #$0, $24(a0)
	rts

yte_1367E:	; $0133AC
	dc.w $003D,$4949

loc_0133B0:	; $0133B0
	move.b     $133ac(pc, d1.w), d3
	cmpi.b     #$1, d1
	bne.s      loc_013408
	move.b     $27(a0), d0
	moveq      #$0, d1
	move.b     $2a(a0), d2
	andi.b     #$1, d2
	bne.s      loc_0133E6
	andi.b     #$fc, $4(a0)
	addi.b     #$f8, d0
	divu.w     #$16, d0
	add.b      d3, d0
	move.b     d0, $22(a0)
	move.b     #$0, $24(a0)
	rts

loc_0133E6:	; $0133E6
	andi.b     #$fc, $4(a0)
	ori.b      #$1, $4(a0)
	addi.b     #$f8, d0
	divu.w     #$16, d0
	add.b      d3, d0
	move.b     d0, $22(a0)
	move.b     #$0, $24(a0)
	rts

loc_013408:	; $013408
	cmpi.b     #$2, d1
	bne.s      loc_01345E
	move.b     $27(a0), d0
	moveq      #$0, d1
	move.b     $2a(a0), d2
	andi.b     #$1, d2
	bne.s      loc_01343A
	andi.b     #$fc, $4(a0)
	addi.b     #$b, d0
	divu.w     #$16, d0
	add.b      d3, d0
	move.b     d0, $22(a0)
	move.b     #$0, $24(a0)
	rts

loc_01343A:	; $01343A
	andi.b     #$fc, $4(a0)
	ori.b      #$3, $4(a0)
	neg.b      d0
	addi.b     #$8f, d0
	divu.w     #$16, d0
	add.b      d3, d0
	move.b     d0, $22(a0)
	move.b     #$0, $24(a0)
	rts

loc_01345E:	; $01345E
	move.b     $27(a0), d0
	moveq      #$0, d1
	move.b     $2a(a0), d2
	andi.b     #$1, d2
	bne.s      loc_013492
	andi.b     #$fc, $4(a0)
	ori.b      #$2, $4(a0)
	neg.b      d0
	addi.b     #$8f, d0
	divu.w     #$16, d0
	add.b      d3, d0
	move.b     d0, $22(a0)
	move.b     #$0, $24(a0)
	rts

loc_013492:	; $013492
	andi.b     #$fc, $4(a0)
	ori.b      #$1, $4(a0)
	addi.b     #$b, d0
	divu.w     #$16, d0
	add.b      d3, d0
	move.b     d0, $22(a0)
	move.b     #$0, $24(a0)
	rts

loc_0134B4:	; $0134B4
	subq.b     #$1, $24(a0)
	bpl.w      loc_0131EC
	move.w     $1c(a0), d2
	bpl.s      loc_0134C4
	neg.w      d2

loc_0134C4:	; $0134C4
	lea        ($135a8).l, a1
	cmpi.w     #$600, d2
	bcc.s      loc_0134D6
	lea        ($1359e).l, a1

loc_0134D6:	; $0134D6
	neg.w      d2
	addi.w     #$400, d2
	bpl.s      loc_0134E0
	moveq      #$0, d2

loc_0134E0:	; $0134E0
	lsr.w      #$8, d2
	move.b     d2, $24(a0)
	move.b     $2a(a0), d1
	andi.b     #$1, d1
	andi.b     #$fc, $4(a0)
	or.b       d1, $4(a0)
	bra.w      loc_0131D4

loc_0134FC:	; $0134FC
	subq.b     #$1, $24(a0)
	bpl.w      loc_0131EC
	move.w     $1c(a0), d2
	bmi.s      loc_01350C
	neg.w      d2

loc_01350C:	; $01350C
	addi.w     #$800, d2
	bpl.s      loc_013514
	moveq      #$0, d2

loc_013514:	; $013514
	lsr.w      #$6, d2
	move.b     d2, $24(a0)
	lea        ($135b2).l, a1
	tst.b      ($FFFFFE19).w
	beq.s      loc_01352C
	lea        ($1372a).l, a1

loc_01352C:	; $01352C
	move.b     $2a(a0), d1
	andi.b     #$1, d1
	andi.b     #$fc, $4(a0)
	or.b       d1, $4(a0)
	bra.w      loc_0131D4

niSonic:	; $013542
	dc.w $0048,$0052,$005C,$0066,$0070,$007A,$00E7,$00EC
	dc.w $00F1,$00F6,$0102,$0119,$011C,$0121,$0128,$012B
	dc.w $0135,$0139,$013D,$0143,$0151,$0154,$015B,$015E
	dc.w $0161,$0164,$0168,$016B,$016F,$0172,$0176,$01FE
	dc.w $017E,$0182,$0186,$018C,$FF01,$0203,$0405,$0607
	dc.w $08FF,$FF21,$2223,$24FF,$FFFF,$FFFF,$FE96,$9796
	dc.w $9896,$9996,$9AFF,$FE96,$9796,$9896,$9996,$9AFF
	dc.w $FDB6,$B7B8,$B9FF,$FFFF,$FFFF,$05BA,$BABA,$BABA
	dc.w $BABA,$BABA,$BABA,$BABA,$BABA,$BABA,$BABA,$BABA
	dc.w $BABA,$BABA,$BABA,$BABA,$BABA,$BABA,$BABA,$BABA
	dc.w $BABA,$BABA,$BABA,$BABA,$BABA,$BABA,$BABB,$BCBC
	dc.w $BDBD,$BEBE,$BDBD,$BEBE,$BDBD,$BEBE,$BDBD,$BEBE
	dc.w $BDBD,$BEBE,$BDBD,$BEBE,$BDBD,$BEBE,$BDBD,$BEBE
	dc.w $ADAD,$ADAD,$ADAD,$AEAE,$AEAE,$AEAE,$AFD9,$D9D9
	dc.w $D9D9,$D9AF,$AFFE,$3507,$A4A5,$A6FF,$05C3,$C4FE
	dc.w $0105,$9B9C,$FE01,$0086,$8786,$8886,$8986,$8A86
	dc.w $8BFF,$09BA,$C5C6,$C6C6,$C6C6,$C6C7,$C7C7,$C7C7
	dc.w $C7C7,$C7C7,$C7C7,$C7FD,$000F,$8FFF,$05A1,$A2A3
	dc.w $FF03,$9D9E,$9FA0,$FD00,$07C8,$FF07,$C8C9,$CACB
	dc.w $CCCD,$CECF,$FF2F,$8EFD,$0001,$AAAB,$FF0F,$4343
	dc.w $43FE,$0107,$B0B2,$B2B2,$B2B2,$B2B1,$B2B3,$B2FE
	dc.w $0413,$91FF,$0BAC,$AC03,$04FD,$0020,$A8FF,$20A9
	dc.w $FF20,$A7FF,$09D7,$D8FF,$408D,$FF09,$8C8D,$FF77
	dc.w $00FF,$13D0,$D1FF,$03CF,$C8C9,$CACB,$FE04,$0908
	dc.w $09FF,$0307,$FD00,$0B90,$9192,$91FF,$0B90,$9192
	dc.w $91FD,$0000,$0040,$004A,$FEC8,$FED2,$0054,$005E
	dc.w $0062,$FF58,$0067,$FF62,$FF6E,$FF85,$FF88,$FF8D
	dc.w $FF94,$FF97,$FFA1,$FFA5,$FFA9,$FFAF,$FFBD,$FFC0
	dc.w $FFC7,$FFCA,$FFCD,$FFD0,$FFD4,$FFD7,$FFDB,$FFDE
	dc.w $FFE2,$006A,$FF01,$0203,$0405,$0607,$08FF,$FF21
	dc.w $22FF,$FFFF,$FFFF,$FFFF,$FDB6,$B7B8,$B9FF,$FFFF
	dc.w $FFFF,$07BA,$BBFF,$09A1,$A2A3,$FF05,$9BFF,$02D2
	dc.w $D2D3,$D3D4,$D5D6,$D5D6,$D5D6,$D5D6,$FD00

Sonic_Load_PLC_4MB:	; $013750
	moveq      #$0, d0
	move.b     $22(a0), d0

Sonic_Load_PLC2:	; $013756
	cmp.b      ($FFFFF766).w, d0
	beq.s      loc_0137B0
	move.b     d0, ($FFFFF766).w
	lea        ($3428ac).l, a2
	tst.b      ($FFFFFE19).w
	beq.s      loc_013772
	lea        ($342a60).l, a2

loc_013772:	; $013772
	add.w      d0, d0
	adda.w     (a2, d0.w), a2
	move.w     (a2)+, d5
	subq.w     #$1, d5
	bmi.s      loc_0137B0
	move.w     #$d000, d4
	move.l     #$300000, d6

loc_013788:	; $013788
	moveq      #$0, d1
	move.w     (a2)+, d1
	move.w     d1, d3
	lsr.w      #$8, d3
	andi.w     #$f0, d3
	addi.w     #$10, d3
	andi.w     #$fff, d1
	lsl.l      #$5, d1
	add.l      d6, d1
	move.w     d4, d2
	add.w      d3, d4
	add.w      d3, d4
	jsr        ($17b0).l
	dbf        d5, loc_013788

loc_0137B0:	; $0137B0
	rts
	tst.b      $38(a1)
	beq.s      Sonic_Load_PLC2
	cmpi.b     #$1, $38(a1)
	beq.w      Tails_Load_PLC2
	bra.w      loc_01822A

nimate_SonicKnuckles_2P:	; $0137C6
	lea        ($13a14).l, a1
	tst.b      $38(a0)
	beq.s      loc_0137D8
	lea        ($13a5c).l, a1

loc_0137D8:	; $0137D8
	moveq      #$0, d0
	move.b     $20(a0), d0
	cmp.b      $21(a0), d0
	beq.s      loc_0137FA
	move.b     d0, $21(a0)
	move.b     #$0, $23(a0)
	move.b     #$0, $24(a0)
	bclr       #$5, $2a(a0)

loc_0137FA:	; $0137FA
	add.w      d0, d0
	adda.w     (a1, d0.w), a1
	move.b     (a1), d0
	bmi.s      loc_01386A
	move.b     $2a(a0), d1
	andi.b     #$1, d1
	andi.b     #$fc, $4(a0)
	or.b       d1, $4(a0)
	subq.b     #$1, $24(a0)
	bpl.s      loc_013838
	move.b     d0, $24(a0)

loc_013820:	; $013820
	moveq      #$0, d1
	move.b     $23(a0), d1
	move.b     $1(a1, d1.w), d0
	cmpi.b     #$fc, d0
	bcc.s      loc_01383A

loc_013830:	; $013830
	move.b     d0, $22(a0)
	addq.b     #$1, $23(a0)

loc_013838:	; $013838
	rts

loc_01383A:	; $01383A
	addq.b     #$1, d0
	bne.s      loc_01384A
	move.b     #$0, $23(a0)
	move.b     $1(a1), d0
	bra.s      loc_013830

loc_01384A:	; $01384A
	addq.b     #$1, d0
	bne.s      loc_01385E
	move.b     $2(a1, d1.w), d0
	sub.b      d0, $23(a0)
	sub.b      d0, d1
	move.b     $1(a1, d1.w), d0
	bra.s      loc_013830

loc_01385E:	; $01385E
	addq.b     #$1, d0
	bne.s      loc_013868
	move.b     $2(a1, d1.w), $20(a0)

loc_013868:	; $013868
	rts

loc_01386A:	; $01386A
	addq.b     #$1, d0
	bne.w      loc_013984
	moveq      #$0, d0
	move.b     $27(a0), d0
	bne.w      loc_01391E
	moveq      #$0, d1
	move.b     $26(a0), d0
	bmi.s      loc_013886
	beq.s      loc_013886
	subq.b     #$1, d0

loc_013886:	; $013886
	move.b     $2a(a0), d2
	andi.b     #$1, d2
	bne.s      loc_013892
	not.b      d0

loc_013892:	; $013892
	addi.b     #$10, d0
	bpl.s      loc_01389A
	moveq      #$3, d1

loc_01389A:	; $01389A
	andi.b     #$fc, $4(a0)
	eor.b      d1, d2
	or.b       d2, $4(a0)
	btst       #$5, $2a(a0)
	bne.w      loc_0139CC
	lsr.b      #$5, d0
	andi.b     #$3, d0
	move.w     $1c(a0), d2
	bpl.s      loc_0138BE
	neg.w      d2

loc_0138BE:	; $0138BE
	tst.b      $2b(a0)
	bpl.w      loc_0138C8
	add.w      d2, d2

loc_0138C8:	; $0138C8
	move.b     d0, d3
	lea        ($13aaa).l, a1
	cmpi.w     #$600, d2
	bcc.s      loc_0138DE
	lea        ($13aa4).l, a1
	add.b      d0, d0

loc_0138DE:	; $0138DE
	add.b      d0, d3
	moveq      #$0, d1
	move.b     $23(a0), d1
	move.b     $1(a1, d1.w), d0
	cmpi.b     #$ff, d0
	bne.s      loc_0138FA
	move.b     #$0, $23(a0)
	move.b     $1(a1), d0

loc_0138FA:	; $0138FA
	move.b     d0, $22(a0)
	add.b      d3, $22(a0)
	subq.b     #$1, $24(a0)
	bpl.s      loc_01391C
	neg.w      d2
	addi.w     #$800, d2
	bpl.s      loc_013912
	moveq      #$0, d2

loc_013912:	; $013912
	lsr.w      #$8, d2
	move.b     d2, $24(a0)
	addq.b     #$1, $23(a0)

loc_01391C:	; $01391C
	rts

loc_01391E:	; $01391E
	move.b     $27(a0), d0
	moveq      #$0, d1
	move.b     $2a(a0), d2
	andi.b     #$1, d2
	bne.s      loc_01394C
	andi.b     #$fc, $4(a0)
	addi.b     #$16, d0
	divu.w     #$2c, d0
	addi.b     #$15, d0
	move.b     d0, $22(a0)
	move.b     #$0, $24(a0)
	rts

loc_01394C:	; $01394C
	andi.b     #$fc, $4(a0)
	tst.b      $2d(a0)
	bpl.s      loc_013964
	ori.b      #$1, $4(a0)
	addi.b     #$16, d0
	bra.s      loc_013970

loc_013964:	; $013964
	ori.b      #$3, $4(a0)
	neg.b      d0
	addi.b     #$9a, d0

loc_013970:	; $013970
	divu.w     #$2c, d0
	addi.b     #$15, d0
	move.b     d0, $22(a0)
	move.b     #$0, $24(a0)
	rts

loc_013984:	; $013984
	subq.b     #$1, $24(a0)
	bpl.w      loc_013838
	move.w     $1c(a0), d2
	bpl.s      loc_013994
	neg.w      d2

loc_013994:	; $013994
	lea        ($13ab6).l, a1
	cmpi.w     #$600, d2
	bcc.s      loc_0139A6
	lea        ($13ab0).l, a1

loc_0139A6:	; $0139A6
	neg.w      d2
	addi.w     #$400, d2
	bpl.s      loc_0139B0
	moveq      #$0, d2

loc_0139B0:	; $0139B0
	lsr.w      #$8, d2
	move.b     d2, $24(a0)
	move.b     $2a(a0), d1
	andi.b     #$1, d1
	andi.b     #$fc, $4(a0)
	or.b       d1, $4(a0)
	bra.w      loc_013820

loc_0139CC:	; $0139CC
	subq.b     #$1, $24(a0)
	bpl.w      loc_013838
	move.w     $1c(a0), d2
	bmi.s      loc_0139DC
	neg.w      d2

loc_0139DC:	; $0139DC
	addi.w     #$800, d2
	bpl.s      loc_0139E4
	moveq      #$0, d2

loc_0139E4:	; $0139E4
	lsr.w      #$6, d2
	lea        ($13abc).l, a1
	tst.b      $38(a0)
	beq.s      loc_0139FA
	lea        ($13ac2).l, a1
	lsr.w      #$2, d2

loc_0139FA:	; $0139FA
	move.b     d2, $24(a0)
	move.b     $2a(a0), d1
	andi.b     #$1, d1
	andi.b     #$fc, $4(a0)
	or.b       d1, $4(a0)
	bra.w      loc_013820

niSonic2P:	; $013A14
	dc.w $0090,$0096,$009C,$00A2,$00A8,$00B4,$00B4,$00B4
	dc.w $00CF,$00D2,$00B4,$00B4,$00B4,$00D6,$00DD,$00E0
	dc.w $00E3,$00E7,$00EA,$00ED,$00F0,$00F3,$00F6,$00F9
	dc.w $00FC,$00FF,$00FF,$0102,$0105,$00B4,$00B4,$FD2C
	dc.w $0108,$010B,$010F,$0112,$0048,$004E,$0054,$005A
	dc.w $0066,$006C,$006C,$006C,$0087,$008A,$006C,$006C
	dc.w $006C,$008E,$0095,$0098,$009B,$009F,$00A2,$00A5
	dc.w $00A8,$00AB,$00AE,$00B1,$00B4,$00B7,$00B7,$00BA
	dc.w $00BD,$006C,$006C,$FCE4,$00C0,$00C3,$00C7,$00CA
	dc.w $FF01,$0203,$02FF,$FF0D,$0EFF,$FFFF,$FE29,$282A
	dc.w $28FF,$FE29,$282A,$28FF,$FD25,$26FF,$FFFF,$FD25
	dc.w $2627,$26FF,$071B,$1B1B,$1B1B,$1B1B,$1B1C,$1C1C
	dc.w $1C1C,$1C1D,$1E1D,$1E1D,$1E1D,$1E1D,$1EFE,$1005
	dc.w $2BFF,$0023,$24FF,$0522,$2222,$22FD,$0007,$15FF
	dc.w $0715,$FF2F,$15FD,$0001,$15FF,$0F15,$FF0F,$1FFF
	dc.w $1315,$FF0B,$15FF,$2020,$FF20,$20FF,$2020,$FF40
	dc.w $21FF,$0921,$FF77,$00FF,$091B,$FF03,$1BFD,$000B
	dc.w $1BFF,$0B1B,$FF00

SonicKnuckles2P_Load_PLC:	; $013B2A
	moveq      #$0, d0
	move.b     $22(a0), d0
	lea        ($1c54aa).l, a2
	move.l     #$337780, d6
	tst.b      $38(a0)
	beq.s      loc_013B4E
	lea        ($1c5b5e).l, a2
	move.l     #$33db60, d6

loc_013B4E:	; $013B4E
	add.w      d0, d0
	adda.w     (a2, d0.w), a2
	move.w     (a2)+, d5
	subq.w     #$1, d5
	bmi.s      loc_013B90
	move.w     #$d000, d4
	cmpa.w     #$b000, a0
	beq.s      loc_013B68
	move.w     #$d400, d4

loc_013B68:	; $013B68
	moveq      #$0, d1
	move.w     (a2)+, d1
	move.w     d1, d3
	lsr.w      #$8, d3
	andi.w     #$f0, d3
	addi.w     #$10, d3
	andi.w     #$fff, d1
	lsl.l      #$5, d1
	add.l      d6, d1
	move.w     d4, d2
	add.w      d3, d4
	add.w      d3, d4
	jsr        ($17b0).l
	dbf        d5, loc_013B68

loc_013B90:	; $013B90
	rts

Obj_Tails2P:	; $013B92
	cmpa.w     #$b000, a0
	bne.s      loc_013BC0
	lea        ($FFFFF760).w, a4
	lea        ($FFFFEE2C).w, a5
	lea        ($FFFFCC54).w, a6
	move.b     ($FFFFB082).w, d0
	cmp.b      $38(a0), d0
	bne.s      loc_013BB4
	bchg       #$3, $4(a0)

loc_013BB4:	; $013BB4
	tst.w      ($FFFFFE08).w
	beq.s      loc_013BDC
	jmp        ($5ca74).l

loc_013BC0:	; $013BC0
	lea        ($FFFFFEC0).w, a4
	lea        ($FFFFEE2E).w, a5
	lea        ($FFFFCC9E).w, a6
	move.b     ($FFFFB038).w, d0
	cmp.b      $38(a0), d0
	bne.s      loc_013BDC
	bchg       #$4, $4(a0)

loc_013BDC:	; $013BDC
	moveq      #$0, d0
	move.b     $5(a0), d0
	move.w     $13bea(pc, d0.w), d1
	jmp        $13bea(pc, d1.w)

Tails2P_Index:	; $013BEA
	dc.w $000C,$011A,$235A,$2414,$2444,$2458
	addq.b     #$2, $5(a0)
	move.b     #$b, $1e(a0)
	move.b     #$5, $1f(a0)
	move.b     #$b, $44(a0)
	move.b     #$5, $45(a0)
	move.l     #$1c55ac, $c(a0)
	move.w     #$100, $8(a0)
	move.b     #$c, $7(a0)
	move.b     #$c, $6(a0)
	move.b     #$84, $4(a0)
	move.b     #$1, $38(a0)
	lea        ($a0000).l, a1
	moveq      #$0, d0
	move.b     $38(a0), d0
	lsl.w      #$3, d0
	lea        (a1, d0.w), a1
	move.w     (a1)+, (a4)
	move.w     (a1)+, $2(a4)
	move.w     (a1)+, $4(a4)
	tst.b      ($FFFFFE2A).w
	bne.w      loc_013CE0
	move.b     #$c, $46(a0)
	move.b     #$d, $47(a0)
	cmpa.w     #$b000, a0
	bne.s      loc_013CA8
	move.w     #$680, $a(a0)
	cmpi.b     #$12, ($FFFFFE10).w
	bne.s      loc_013C82
	ori.w      #$8000, $a(a0)

loc_013C82:	; $013C82
	move.w     $10(a0), ($FFFFFE2E).w
	move.w     $14(a0), ($FFFFFE30).w
	move.w     $a(a0), ($FFFFFE38).w
	move.w     $46(a0), ($FFFFFE3A).w
	move.l     #$169ec, ($FFFFCBC0).w
	move.w     a0, ($FFFFCBF0).w
	bra.s      loc_013CE0

loc_013CA8:	; $013CA8
	move.w     #$6a0, $a(a0)
	cmpi.b     #$12, ($FFFFFE10).w
	bne.s      loc_013CBC
	ori.w      #$8000, $a(a0)

loc_013CBC:	; $013CBC
	move.w     $10(a0), ($FFFFFE4C).w
	move.w     $14(a0), ($FFFFFE4E).w
	move.w     $a(a0), ($FFFFFE56).w
	move.w     $46(a0), ($FFFFFE58).w
	move.l     #$169ec, ($FFFFCC0A).w
	move.w     a0, ($FFFFCC3A).w

loc_013CE0:	; $013CE0
	move.b     #$0, $30(a0)
	move.b     #$4, $31(a0)
	move.b     #$1e, $2c(a0)
	move.w     #$0, ($FFFFF708).w
	move.w     #$258, ($FFFFF702).w
	move.w     #$0, ($FFFFF704).w
	tst.w      ($FFFFFFFA).w
	beq.s      loc_013D24
	cmpa.w     #$b000, a0
	bne.s      loc_013D24
	btst       #$4, ($FFFFF605).w
	beq.s      loc_013D24
	move.w     #$1, ($FFFFFE08).w
	clr.b      ($FFFFF7CA).w
	rts

loc_013D24:	; $013D24
	cmpa.w     #$b000, a0
	bne.s      loc_013D44
	move.w     ($FFFFF602).w, ($FFFFF66A).w
	tst.b      ($FFFFF7CA).w
	bne.s      loc_013D50
	move.w     ($FFFFF604).w, ($FFFFF66A).w
	move.w     ($FFFFF604).w, ($FFFFF602).w
	bra.s      loc_013D50

loc_013D44:	; $013D44
	tst.b      ($FFFFF7CB).w
	bne.s      loc_013D50
	move.w     ($FFFFF606).w, ($FFFFF66A).w

loc_013D50:	; $013D50
	bsr.w      Tails_Display
	btst       #$0, $2e(a0)
	bne.s      loc_013D6E
	moveq      #$0, d0
	move.b     $2a(a0), d0
	andi.w     #$6, d0
	move.w     $13dbe(pc, d0.w), d1
	jsr        $13dbe(pc, d1.w)

loc_013D6E:	; $013D6E
	cmpi.w     #$ff00, ($FFFFEE18).w
	bne.s      loc_013D7E
	move.w     ($FFFFEEAA).w, d0
	and.w      d0, $14(a0)

loc_013D7E:	; $013D7E
	move.w     ($FFFFEEA8).w, d0
	and.w      d0, $10(a0)
	addi.w     #$400, $10(a0)
	bsr.w      Sonic_RecordPos
	move.b     ($FFFFF768).w, $3a(a0)
	move.b     ($FFFFF76A).w, $3b(a0)
	btst       #$1, $2e(a0)
	bne.s      loc_013DAC
	bsr.w      nimate_Tails2P
	bsr.w      Tails2P_Load_PLC

loc_013DAC:	; $013DAC
	move.b     $2e(a0), d0
	andi.b     #$a0, d0
	bne.s      loc_013DBC
	jsr        ($10e76).l

loc_013DBC:	; $013DBC
	rts
	dc.w $0008,$002C,$013C,$015E
	bsr.w      sub_14276
	bsr.w      Tails_Jump
	bsr.w      Tails_SlopeResist
	bsr.w      Tails_InputAcceleration_Path
	bsr.w      sub_14210
	jsr        ($1a5a4).l
	bsr.w      Player_AnglePos
	bsr.w      Tails_SlopeRepel
	rts
	tst.b      $2f(a0)
	bne.s      loc_013E1E
	bsr.w      Tails_JumpHeight
	bsr.w      Tails_InputAcceleration_Freespace
	jsr        ($1a584).l
	btst       #$6, $2a(a0)
	beq.s      loc_013E0C
	subi.w     #$28, $1a(a0)

loc_013E0C:	; $013E0C
	bsr.w      Tails_JumpAngle
	movem.l    a4-a6, -(sp)
	bsr.w      Tails_DoLevelCollision
	movem.l    (sp)+, a4-a6
	rts

loc_013E1E:	; $013E1E
	bsr.w      sub_14104
	bsr.w      Tails_InputAcceleration_Freespace
	jsr        ($1a5a4).l
	bsr.w      Tails_JumpAngle
	movem.l    a4-a6, -(sp)
	bsr.w      Tails_DoLevelCollision
	movem.l    (sp)+, a4-a6
	rts

sub_14104:	; $013E3E
	move.b     ($FFFFFE05).w, d0
	andi.b     #$1, d0
	beq.s      loc_013E52
	tst.b      $25(a0)
	beq.s      loc_013E52
	subq.b     #$1, $25(a0)

loc_013E52:	; $013E52
	cmpi.b     #$1, $2f(a0)
	beq.s      loc_013E7C
	cmpi.w     #$ff00, $1a(a0)
	blt.s      loc_013E74
	subi.w     #$20, $1a(a0)
	addq.b     #$1, $2f(a0)
	cmpi.b     #$20, $2f(a0)
	bne.s      loc_013E7A

loc_013E74:	; $013E74
	move.b     #$1, $2f(a0)

loc_013E7A:	; $013E7A
	bra.s      loc_013EAE

loc_013E7C:	; $013E7C
	move.b     ($FFFFF66B).w, d0
	andi.b     #$70, d0
	beq.s      loc_013EA8
	cmpi.w     #$ff00, $1a(a0)
	blt.s      loc_013EA8
	tst.b      $25(a0)
	beq.s      loc_013EA8
	btst       #$6, $2a(a0)
	beq.s      loc_013EA2
	tst.b      ($FFFFF73E).w
	bne.s      loc_013EA8

loc_013EA2:	; $013EA2
	move.b     #$2, $2f(a0)

loc_013EA8:	; $013EA8
	addi.w     #$8, $1a(a0)

loc_013EAE:	; $013EAE
	move.w     ($FFFFEE18).w, d0
	addi.w     #$10, d0
	cmp.w      $14(a0), d0
	blt.s      loc_013EC8
	tst.w      $1a(a0)
	bpl.s      loc_013EC8
	move.w     #$0, $1a(a0)

loc_013EC8:	; $013EC8
	tst.b      $25(a0)
	bne.s      loc_013EE4
	move.b     ($FFFFFE05).w, d0
	addq.b     #$8, d0
	andi.b     #$f, d0
	bne.s      loc_013EE2
	moveq      #-69, d0
	jsr        ($160a).l

loc_013EE2:	; $013EE2
	rts

loc_013EE4:	; $013EE4
	move.b     ($FFFFFE05).w, d0
	addq.b     #$8, d0
	andi.b     #$f, d0
	bne.s      loc_013EF8
	moveq      #-70, d0
	jsr        ($160a).l

loc_013EF8:	; $013EF8
	rts
	tst.b      $3d(a0)
	bne.s      loc_013F04
	bsr.w      Tails_Jump

loc_013F04:	; $013F04
	bsr.w      Tails_RollRepel
	bsr.w      Tails_RollSpeed
	jsr        ($1a5a4).l
	bsr.w      Player_AnglePos
	bsr.w      Tails_SlopeRepel
	rts
	bsr.w      Tails_JumpHeight
	bsr.w      Tails_InputAcceleration_Freespace
	jsr        ($1a584).l
	btst       #$6, $2a(a0)
	beq.s      loc_013F38
	subi.w     #$28, $1a(a0)

loc_013F38:	; $013F38
	bsr.w      Tails_JumpAngle
	movem.l    a4-a6, -(sp)
	bsr.w      Tails_DoLevelCollision
	movem.l    (sp)+, a4-a6
	rts

sub_14210:	; $013F4A
	tst.b      $2b(a0)
	bmi.s      loc_013F70
	move.w     $1c(a0), d0
	bpl.s      loc_013F58
	neg.w      d0

loc_013F58:	; $013F58
	cmpi.w     #$80, d0
	bcs.s      loc_013F70
	move.b     ($FFFFF66A).w, d0
	andi.b     #$c, d0
	bne.s      loc_013F70
	btst       #$1, ($FFFFF66A).w
	bne.s      loc_013F72

loc_013F70:	; $013F70
	rts

loc_013F72:	; $013F72
	btst       #$2, $2a(a0)
	beq.s      loc_013F7C
	rts

loc_013F7C:	; $013F7C
	bset       #$2, $2a(a0)
	move.b     #$7, $1e(a0)
	move.b     #$3, $1f(a0)
	move.b     #$2, $20(a0)
	addq.w     #$4, $14(a0)
	move.w     #$3c, d0
	jsr        ($160a).l
	tst.w      $1c(a0)
	bne.s      loc_013FAE
	move.w     #$200, $1c(a0)

loc_013FAE:	; $013FAE
	rts

sub_14276:	; $013FB0
	tst.b      $3d(a0)
	bne.s      loc_014000
	cmpi.b     #$8, $20(a0)
	bne.s      loc_013FFE
	move.b     ($FFFFF66B).w, d0
	andi.b     #$70, d0
	beq.w      loc_013FFE
	move.b     #$9, $20(a0)
	move.w     #$ffab, d0
	jsr        ($160a).l
	addq.l     #$4, sp
	move.b     #$1, $3d(a0)
	move.w     #$0, $3e(a0)
	cmpi.b     #$c, $2c(a0)
	bcs.s      loc_013FF6
	move.b     #$2, $20(a6)

loc_013FF6:	; $013FF6
	bsr.w      Tails_Check_Screen_Boundaries
	bsr.w      Player_AnglePos

loc_013FFE:	; $013FFE
	rts

loc_014000:	; $014000
	move.b     ($FFFFF66A).w, d0
	btst       #$1, d0
	bne.w      loc_014090
	move.b     #$7, $1e(a0)
	move.b     #$3, $1f(a0)
	move.b     #$2, $20(a0)
	addq.w     #$4, $14(a0)
	move.b     #$0, $3d(a0)
	moveq      #$0, d0
	move.b     $3e(a0), d0
	add.w      d0, d0
	move.w     $1407e(pc, d0.w), $1c(a0)
	move.w     $1c(a0), d0
	subi.w     #$800, d0
	add.w      d0, d0
	andi.w     #$1f00, d0
	neg.w      d0
	addi.w     #$2000, d0
	lea        ($FFFFEE24).w, a1
	cmpa.w     #$b000, a0
	beq.s      loc_014058
	lea        ($FFFFEE28).w, a1

loc_014058:	; $014058
	move.w     d0, (a1)
	btst       #$0, $2a(a0)
	beq.s      loc_014066
	neg.w      $1c(a0)

loc_014066:	; $014066
	bset       #$2, $2a(a0)
	move.b     #$0, $20(a6)
	move.w     #$ffb6, d0
	jsr        ($160a).l
	bra.s      loc_0140D8
	dc.w $0800,$0880,$0900,$0980,$0A00,$0A80,$0B00,$0B80
	dc.w $0C00

loc_014090:	; $014090
	tst.w      $3e(a0)
	beq.s      loc_0140A8
	move.w     $3e(a0), d0
	lsr.w      #$5, d0
	sub.w      d0, $3e(a0)
	bcc.s      loc_0140A8
	move.w     #$0, $3e(a0)

loc_0140A8:	; $0140A8
	move.b     ($FFFFF66B).w, d0
	andi.b     #$70, d0
	beq.w      loc_0140D8
	move.w     #$900, $20(a0)
	move.w     #$ffab, d0
	jsr        ($160a).l
	addi.w     #$200, $3e(a0)
	cmpi.w     #$800, $3e(a0)
	bcs.s      loc_0140D8
	move.w     #$800, $3e(a0)

loc_0140D8:	; $0140D8
	addq.l     #$4, sp
	cmpi.w     #$60, (a5)
	beq.s      loc_0140E6
	bcc.s      loc_0140E4
	addq.w     #$4, (a5)

loc_0140E4:	; $0140E4
	subq.w     #$2, (a5)

loc_0140E6:	; $0140E6
	bsr.w      Player_AnglePos
	rts

Obj_Tails:	; $0140EC
	lea        ($FFFFFEC0).w, a4
	lea        ($FFFFEE2E).w, a5
	lea        ($FFFFCC9E).w, a6
	cmpi.w     #$2, ($FFFFFF08).w
	bne.s      Tails_Normal
	tst.w      ($FFFFFE08).w
	beq.s      Tails_Normal
	cmpi.b     #$1, ($FFFFFE09).w
	beq.s      loc_014138
	btst       #$4, ($FFFFF605).w
	beq.s      loc_01411C
	move.w     #$0, ($FFFFFE08).w

loc_01411C:	; $01411C
	addq.b     #$1, $22(a0)
	cmpi.b     #$d1, $22(a0)
	bcs.s      loc_01412E
	move.b     #$0, $22(a0)

loc_01412E:	; $01412E
	bsr.w      Tails_Load_PLC
	jmp        ($1a5ce).l

loc_014138:	; $014138
	jmp        ($5ca74).l

Tails_Normal:	; $01413E
	moveq      #$0, d0
	move.b     $5(a0), d0
	move.w     $1414c(pc, d0.w), d1
	jmp        $1414c(pc, d1.w)

Tails_Index:	; $01414C
	dc.w $000E,$0102,$1DF8,$1EB2,$1EE2,$1EF6,$1F12

Tails_Init:	; $01415A
	addq.b     #$2, $5(a0)
	move.b     #$f, $1e(a0)
	move.b     #$9, $1f(a0)
	move.b     #$f, $44(a0)
	move.b     #$9, $45(a0)
	move.l     #$343488, $c(a0)
	move.w     #$100, $8(a0)
	move.b     #$18, $7(a0)
	move.b     #$18, $6(a0)
	move.b     #$84, $4(a0)
	move.b     #$1, $38(a0)
	move.w     #$600, (a4)
	move.w     #$c, $2(a4)
	move.w     #$80, $4(a4)
	cmpi.w     #$2, ($FFFFFF08).w
	bne.s      loc_0141EE
	tst.b      ($FFFFFE2A).w
	bne.s      Tails_Init_Continued
	move.w     #$6a0, $a(a0)
	move.b     #$c, $46(a0)
	move.b     #$d, $47(a0)
	cmpi.b     #$2, ($FFFFFE48).w
	beq.s      Tails_Init_Continued
	move.w     $10(a0), ($FFFFFE2E).w
	move.w     $14(a0), ($FFFFFE30).w
	move.w     $a(a0), ($FFFFFE38).w
	move.w     $46(a0), ($FFFFFE3A).w
	bra.s      Tails_Init_Continued

loc_0141EE:	; $0141EE
	move.w     #$6a0, $a(a0)
	move.w     ($FFFFB046).w, $46(a0)
	tst.w      ($FFFFB00A).w
	bpl.s      Tails_Init_Continued
	ori.w      #$8000, $a(a0)

Tails_Init_Continued:	; $014206
	move.b     #$0, $30(a0)
	move.b     #$4, $31(a0)
	move.b     #$1e, $2c(a0)
	cmpi.w     #$20, ($FFFFF708).w
	beq.s      loc_01422E
	cmpi.w     #$12, ($FFFFF708).w
	beq.s      loc_01422E
	move.w     #$0, ($FFFFF708).w

loc_01422E:	; $01422E
	move.w     #$0, ($FFFFF702).w
	move.w     #$0, ($FFFFF704).w
	move.l     #$168bc, ($FFFFCC0A).w
	move.w     a0, ($FFFFCC3A).w
	move.b     ($FFFFFE2A).w, ($FFFFF746).w
	rts

Tails_Control:	; $01424E
	cmpi.w     #$2, ($FFFFFF08).w
	bne.s      loc_01427E
	tst.w      ($FFFFFFFA).w
	beq.s      loc_01427E
	btst       #$4, ($FFFFF605).w
	beq.s      loc_01427E
	move.w     #$1, ($FFFFFE08).w
	clr.b      ($FFFFF7CA).w
	btst       #$5, ($FFFFF604).w
	beq.s      loc_01427C
	move.w     #$2, ($FFFFFE08).w

loc_01427C:	; $01427C
	rts

loc_01427E:	; $01427E
	cmpa.w     #$b000, a0
	bne.s      loc_0142A6
	move.w     ($FFFFF602).w, ($FFFFF66A).w
	tst.b      ($FFFFF7CA).w
	bne.s      loc_0142BC
	move.w     ($FFFFF604).w, ($FFFFF66A).w
	move.w     ($FFFFF604).w, ($FFFFF602).w
	cmpi.w     #$1a, ($FFFFF708).w
	bcc.s      loc_0142B2
	bra.s      loc_0142BC

loc_0142A6:	; $0142A6
	tst.b      ($FFFFF7CB).w
	bne.s      loc_0142BC
	move.w     ($FFFFF606).w, ($FFFFF66A).w

loc_0142B2:	; $0142B2
	tst.w      ($FFFFFFD8).w
	bne.s      loc_0142BC
	bsr.w      Tails_CPU_Control

loc_0142BC:	; $0142BC
	btst       #$0, $2e(a0)
	beq.s      loc_0142E4
	move.b     #$0, $2f(a0)
	tst.b      ($FFFFF73E).w
	beq.s      loc_0142FE
	lea        ($FFFFB000).w, a1
	clr.b      $2e(a1)
	bset       #$1, $2a(a1)
	clr.w      ($FFFFF73E).w
	bra.s      loc_0142FE

loc_0142E4:	; $0142E4
	movem.l    a4-a6, -(sp)
	moveq      #$0, d0
	move.b     $2a(a0), d0
	andi.w     #$6, d0
	move.w     $14358(pc, d0.w), d1
	jsr        $14358(pc, d1.w)
	movem.l    (sp)+, a4-a6

loc_0142FE:	; $0142FE
	cmpi.w     #$ff00, ($FFFFEE18).w
	bne.s      loc_01430E
	move.w     ($FFFFEEAA).w, d0
	and.w      d0, $14(a0)

loc_01430E:	; $01430E
	bsr.s      Tails_Display
	bsr.w      Sonic_RecordPos
	bsr.w      Tails_Water
	move.b     ($FFFFF768).w, $3a(a0)
	move.b     ($FFFFF76A).w, $3b(a0)
	tst.b      ($FFFFF7C9).w
	beq.s      loc_014336
	tst.b      $20(a0)
	bne.s      loc_014336
	move.b     $21(a0), $20(a0)

loc_014336:	; $014336
	btst       #$1, $2e(a0)
	bne.s      loc_014346
	bsr.w      nimate_Tails
	bsr.w      Tails_Load_PLC

loc_014346:	; $014346
	move.b     $2e(a0), d0
	andi.b     #$a0, d0
	bne.s      loc_014356
	jsr        ($10e96).l

loc_014356:	; $014356
	rts

Tails_Modes:	; $014358
	dc.w $0D4E,$0DB2,$0F2E,$0F90

Tails_Display:	; $014360
	move.b     $34(a0), d0
	beq.s      loc_01436E
	subq.b     #$1, $34(a0)
	lsr.b      #$3, d0
	bcc.s      loc_014374

loc_01436E:	; $01436E
	jsr        ($1a5ce).l

loc_014374:	; $014374
	btst       #$1, $2b(a0)
	beq.s      loc_0143B0
	tst.b      $35(a0)
	beq.s      loc_0143B0
	move.b     ($FFFFFE05).w, d0
	andi.b     #$7, d0
	bne.s      loc_0143B0
	subq.b     #$1, $35(a0)
	bne.s      loc_0143B0
	tst.b      ($FFFFF7AA).w
	bne.s      loc_0143AA
	cmpi.b     #$c, $2c(a0)
	bcs.s      loc_0143AA
	move.w     ($FFFFFF90).w, d0
	jsr        ($15e2).l

loc_0143AA:	; $0143AA
	bclr       #$1, $2b(a0)

loc_0143B0:	; $0143B0
	btst       #$2, $2b(a0)
	beq.s      loc_0143F2
	tst.b      $36(a0)
	beq.s      loc_0143F2
	move.b     ($FFFFFE05).w, d0
	andi.b     #$7, d0
	bne.s      loc_0143F2
	subq.b     #$1, $36(a0)
	bne.s      loc_0143F2
	tst.w      ($FFFFFFD8).w
	bne.s      loc_0143F4
	move.w     #$600, (a4)
	move.w     #$c, $2(a4)
	move.w     #$80, $4(a4)
	bclr       #$2, $2b(a0)
	moveq      #$0, d0
	jmp        ($164c).l

loc_0143F2:	; $0143F2
	rts

loc_0143F4:	; $0143F4
	lea        ($a0000).l, a1
	moveq      #$0, d0
	move.b     $38(a0), d0
	lsl.w      #$3, d0
	lea        (a1, d0.w), a1
	move.w     (a1)+, (a4)
	move.w     (a1)+, $2(a4)
	move.w     (a1)+, $4(a4)
	bclr       #$2, $2b(a0)
	rts

Tails_CPU_Control:	; $014418
	move.b     ($FFFFF606).w, d0
	andi.b     #$7f, d0
	beq.s      loc_014428
	move.w     #$258, ($FFFFF702).w

loc_014428:	; $014428
	lea        ($FFFFB000).w, a1
	move.w     ($FFFFF708).w, d0
	move.w     $14438(pc, d0.w), d0
	jmp        $14438(pc, d0.w)

Tails_CPU_Control_Index:	; $014438
	dc.w $0024,$00DC,$01A4,$02EA,$04C8,$0548,$054A,$0582
	dc.w $0612,$064E,$0656,$068E,$06D4,$077A,$07A4,$07DC
	dc.w $07E4,$080E
	tst.b      ($FFFFF746).w
	bne.w      loc_0144E2
	cmpi.w     #$0, ($FFFFFE10).w
	bne.s      loc_01447E
	bsr.w      sub_14B58
	move.w     #$a, ($FFFFF708).w
	move.b     #$83, $2e(a0)
	rts

loc_01447E:	; $01447E
	cmpi.w     #$100, ($FFFFFE10).w
	beq.w      loc_014500
	cmpi.w     #$200, ($FFFFFE10).w
	beq.w      loc_014500
	cmpi.w     #$300, ($FFFFFE10).w
	bne.s      loc_0144C0
	move.w     #$0, ($FFFFF702).w
	move.w     #$0, ($FFFFF704).w
	move.b     #$2, $2a(a0)
	move.w     #$18, $10(a0)
	move.w     #$600, $14(a0)
	move.w     #$c, ($FFFFF708).w
	rts

loc_0144C0:	; $0144C0
	cmpi.w     #$500, ($FFFFFE10).w
	bne.s      loc_0144DA
	bsr.w      sub_14B58
	move.w     #$a, ($FFFFF708).w
	move.b     #$83, $2e(a0)
	rts

loc_0144DA:	; $0144DA
	cmpi.w     #$600, ($FFFFFE10).w
	beq.s      loc_014500

loc_0144E2:	; $0144E2
	move.b     #$0, $20(a0)
	move.w     #$0, $18(a0)
	move.w     #$0, $1a(a0)
	move.w     #$0, $1c(a0)
	move.b     #$0, $2a(a0)

loc_014500:	; $014500
	move.w     #$6, ($FFFFF708).w
	move.b     #$0, $2e(a0)
	move.w     #$0, ($FFFFF704).w
	rts

Tails_Catch_Up_Flying:	; $014514
	move.b     ($FFFFF66A).w, d0
	andi.b     #$f0, d0
	bne.s      loc_01453E
	move.w     ($FFFFFE04).w, d0
	andi.w     #$3f, d0
	bne.w      loc_0145DA
	tst.b      $2e(a1)
	bne.w      loc_0145DA
	move.b     $2a(a1), d0
	andi.b     #$92, d0
	bne.w      loc_0145DA

loc_01453E:	; $01453E
	move.w     #$4, ($FFFFF708).w
	move.w     $10(a1), d0
	move.w     d0, $10(a0)
	move.w     d0, ($FFFFF70A).w
	move.w     $14(a1), d0
	move.w     d0, ($FFFFF70C).w
	subi.w     #$c0, d0
	move.w     d0, $14(a0)
	ori.w      #$8000, $a(a0)
	move.w     #$100, $8(a0)
	moveq      #$0, d0
	move.w     d0, $18(a0)
	move.w     d0, $1a(a0)
	move.w     d0, $1c(a0)
	move.b     d0, $2d(a0)
	move.b     d0, $2f(a0)
	move.b     #$2, $2a(a0)
	move.b     #$1e, $2c(a0)
	move.b     #$81, $2e(a0)
	move.b     d0, $30(a0)
	move.b     d0, $31(a0)
	move.w     d0, $32(a0)
	move.b     d0, $34(a0)
	move.b     d0, $35(a0)
	move.b     d0, $36(a0)
	move.b     d0, $37(a0)
	move.b     d0, $39(a0)
	move.w     d0, $3a(a0)
	move.b     d0, $3c(a0)
	move.b     d0, $3d(a0)
	move.b     d0, $3d(a0)
	move.w     d0, $3e(a0)
	move.b     d0, $40(a0)
	move.b     d0, $41(a0)
	move.b     #$f0, $25(a0)
	bsr.w      Tails_Set_Flying_Animation

loc_0145DA:	; $0145DA
	rts

Tails_FlySwim_Unknown:	; $0145DC
	tst.b      $4(a0)
	bmi.s      loc_01461E
	addq.w     #$1, ($FFFFF704).w
	cmpi.w     #$12c, ($FFFFF704).w
	bcs.s      loc_014634
	move.w     #$0, ($FFFFF704).w
	move.w     #$2, ($FFFFF708).w
	move.b     #$81, $2e(a0)
	move.b     #$2, $2a(a0)
	move.w     #$0, $10(a0)
	move.w     #$0, $14(a0)
	move.b     #$f0, $25(a0)
	bsr.w      Tails_Set_Flying_Animation
	rts

loc_01461E:	; $01461E
	move.b     #$f0, $25(a0)
	ori.b      #$2, $2a(a0)
	bsr.w      Tails_Set_Flying_Animation
	move.w     #$0, ($FFFFF704).w

loc_014634:	; $014634
	lea        ($FFFFE500).w, a2
	move.w     #$10, d2
	lsl.b      #$2, d2
	addq.b     #$4, d2
	move.w     ($FFFFEE26).w, d3
	sub.b      d2, d3
	move.w     (a2, d3.w), ($FFFFF70A).w
	move.w     $2(a2, d3.w), ($FFFFF70C).w
	bsr.w      Tails_Set_Flying_Animation
	move.w     $10(a0), d0
	sub.w      ($FFFFF70A).w, d0
	beq.s      loc_0146A6
	move.w     d0, d2
	bpl.s      loc_014666
	neg.w      d2

loc_014666:	; $014666
	lsr.w      #$4, d2
	cmpi.w     #$c, d2
	bcs.s      loc_014670
	moveq      #$c, d2

loc_014670:	; $014670
	move.b     $18(a1), d1
	bpl.s      loc_014678
	neg.b      d1

loc_014678:	; $014678
	add.b      d1, d2
	addq.w     #$1, d2
	tst.w      d0
	bmi.s      loc_014692
	bset       #$0, $2a(a0)
	cmp.w      d0, d2
	bcs.s      loc_01468E
	move.w     d0, d2
	moveq      #$0, d0

loc_01468E:	; $01468E
	neg.w      d2
	bra.s      loc_0146A2

loc_014692:	; $014692
	bclr       #$0, $2a(a0)
	neg.w      d0
	cmp.w      d0, d2
	bcs.s      loc_0146A2
	move.b     d0, d2
	moveq      #$0, d0

loc_0146A2:	; $0146A2
	add.w      d2, $10(a0)

loc_0146A6:	; $0146A6
	moveq      #$1, d2
	move.w     $14(a0), d1
	sub.w      ($FFFFF70C).w, d1
	beq.s      loc_0146BA
	bmi.s      loc_0146B6
	neg.w      d2

loc_0146B6:	; $0146B6
	add.w      d2, $14(a0)

loc_0146BA:	; $0146BA
	lea        ($FFFFE400).w, a2
	move.b     $2(a2, d3.w), d2
	andi.b     #$92, d2
	bne.s      loc_014720
	or.w       d0, d1
	bne.s      loc_014720
	move.w     #$6, ($FFFFF708).w
	move.b     #$0, $2e(a0)
	move.b     #$0, $20(a0)
	move.w     #$0, $18(a0)
	move.w     #$0, $1a(a0)
	move.w     #$0, $1c(a0)
	andi.b     #$40, $2a(a0)
	ori.b      #$2, $2a(a0)
	move.w     #$0, $32(a0)
	andi.w     #$7fff, $a(a0)
	tst.b      $a(a1)
	bpl.s      loc_014714
	ori.w      #$8000, $a(a0)

loc_014714:	; $014714
	move.b     $46(a1), $46(a0)
	move.b     $47(a1), $47(a0)

loc_014720:	; $014720
	rts
	cmpi.b     #$6, ($FFFFB005).w
	bcs.s      loc_014750
	move.w     #$4, ($FFFFF708).w
	move.b     #$0, $3d(a0)
	move.w     #$0, $3e(a0)
	move.b     #$81, $2e(a0)
	move.b     #$2, $2a(a0)
	move.b     #$20, $20(a0)
	rts

loc_014750:	; $014750
	bsr.w      sub_14B8A
	tst.w      ($FFFFF702).w
	bne.w      loc_014886
	tst.b      $2e(a0)
	bmi.w      loc_014886
	tst.b      $37(a1)
	bmi.w      loc_014886
	tst.w      $32(a0)
	beq.s      loc_01477E
	tst.w      $1c(a0)
	bne.s      loc_01477E
	move.w     #$8, ($FFFFF708).w

loc_01477E:	; $01477E
	lea        ($FFFFE500).w, a2
	move.w     #$10, d1
	lsl.b      #$2, d1
	addq.b     #$4, d1
	move.w     ($FFFFEE26).w, d0
	sub.b      d1, d0
	move.w     (a2, d0.w), d2
	btst       #$3, $2a(a1)
	bne.s      loc_0147A8
	cmpi.w     #$400, $1c(a1)
	bge.s      loc_0147A8
	subi.w     #$20, d2

loc_0147A8:	; $0147A8
	move.w     $2(a2, d0.w), d3
	lea        ($FFFFE400).w, a2
	move.w     (a2, d0.w), d1
	move.b     $2(a2, d0.w), d4
	move.w     d1, d0
	btst       #$5, $2a(a0)
	beq.s      loc_0147CA
	btst       #$5, d4
	beq.w      loc_014864

loc_0147CA:	; $0147CA
	sub.w      $10(a0), d2
	beq.s      loc_014818
	bpl.s      loc_0147F6
	neg.w      d2
	cmpi.w     #$30, d2
	bcs.s      loc_0147E2
	andi.w     #$f3f3, d1
	ori.w      #$404, d1

loc_0147E2:	; $0147E2
	tst.w      $1c(a0)
	beq.s      loc_01482C
	btst       #$0, $2a(a0)
	beq.s      loc_01482C
	subq.w     #$1, $10(a0)
	bra.s      loc_01482C

loc_0147F6:	; $0147F6
	cmpi.w     #$30, d2
	bcs.s      loc_014804
	andi.w     #$f3f3, d1
	ori.w      #$808, d1

loc_014804:	; $014804
	tst.w      $1c(a0)
	beq.s      loc_01482C
	btst       #$0, $2a(a0)
	bne.s      loc_01482C
	addq.w     #$1, $10(a0)
	bra.s      loc_01482C

loc_014818:	; $014818
	bclr       #$0, $2a(a0)
	move.b     d4, d0
	andi.b     #$1, d0
	beq.s      loc_01482C
	bset       #$0, $2a(a0)

loc_01482C:	; $01482C
	tst.b      ($FFFFF70F).w
	beq.s      loc_014844
	ori.w      #$7000, d1
	btst       #$1, $2a(a0)
	bne.s      loc_014880
	move.b     #$0, ($FFFFF70F).w

loc_014844:	; $014844
	move.w     ($FFFFFE04).w, d0
	andi.w     #$ff, d0
	beq.s      loc_014854
	cmpi.w     #$40, d2
	bcc.s      loc_014880

loc_014854:	; $014854
	sub.w      $14(a0), d3
	beq.s      loc_014880
	bpl.s      loc_014880
	neg.w      d3
	cmpi.w     #$20, d3
	bcs.s      loc_014880

loc_014864:	; $014864
	move.b     ($FFFFFE05).w, d0
	andi.b     #$3f, d0
	bne.s      loc_014880
	cmpi.b     #$8, $20(a0)
	beq.s      loc_014880
	ori.w      #$7070, d1
	move.b     #$1, ($FFFFF70F).w

loc_014880:	; $014880
	move.w     d1, ($FFFFF66A).w
	rts

loc_014886:	; $014886
	tst.w      ($FFFFF702).w
	beq.s      loc_014890
	subq.w     #$1, ($FFFFF702).w

loc_014890:	; $014890
	rts

sub_14B58:	; $014892
	move.w     #$0, ($FFFFF702).w
	move.w     #$0, ($FFFFF704).w
	move.w     #$2, ($FFFFF708).w
	move.b     #$81, $2e(a0)
	move.b     #$2, $2a(a0)
	move.w     #$7f00, $10(a0)
	move.w     #$0, $14(a0)
	move.b     #$0, $2f(a0)
	rts

sub_14B8A:	; $0148C4
	tst.b      $4(a0)
	bmi.s      loc_0148F0
	btst       #$3, $2a(a0)
	beq.s      loc_0148E0
	moveq      #$0, d0
	movea.w    $42(a0), a3
	move.w     ($FFFFF700).w, d0
	cmp.w      (a3), d0
	bne.s      loc_0148EC

loc_0148E0:	; $0148E0
	addq.w     #$1, ($FFFFF704).w
	cmpi.w     #$12c, ($FFFFF704).w
	bcs.s      loc_0148F6

loc_0148EC:	; $0148EC
	bra.w      sub_14B58

loc_0148F0:	; $0148F0
	move.w     #$0, ($FFFFF704).w

loc_0148F6:	; $0148F6
	movea.w    $42(a0), a3
	move.w     (a3), ($FFFFF700).w
	rts
	bsr.w      sub_14B8A
	tst.w      ($FFFFF702).w
	bne.w      loc_01497E
	tst.w      $32(a0)
	bne.s      loc_01497E
	tst.b      $3d(a0)
	bne.s      loc_014954
	tst.w      $1c(a0)
	bne.s      loc_01497E
	bclr       #$0, $2a(a0)
	move.w     $10(a0), d0
	sub.w      $10(a1), d0
	bcs.s      loc_014934
	bset       #$0, $2a(a0)

loc_014934:	; $014934
	move.w     #$202, ($FFFFF66A).w
	move.b     ($FFFFFE05).w, d0
	andi.b     #$7f, d0
	beq.s      loc_014964
	cmpi.b     #$8, $20(a0)
	bne.s      loc_01497E
	move.w     #$7272, ($FFFFF66A).w
	rts

loc_014954:	; $014954
	move.w     #$202, ($FFFFF66A).w
	move.b     ($FFFFFE05).w, d0
	andi.b     #$7f, d0
	bne.s      loc_014972

loc_014964:	; $014964
	move.w     #$0, ($FFFFF66A).w
	move.w     #$6, ($FFFFF708).w
	rts

loc_014972:	; $014972
	andi.b     #$1f, d0
	bne.s      loc_01497E
	ori.w      #$7070, ($FFFFF66A).w

loc_01497E:	; $01497E
	rts
	rts
	move.b     #$1, $2f(a0)
	move.b     #$f0, $25(a0)
	move.b     #$2, $2a(a0)
	move.w     #$100, $18(a0)
	move.w     #$0, $1a(a0)
	move.w     #$0, $1c(a0)
	lea        ($FFFFB000).w, a1
	bsr.w      sub_15202
	move.b     #$1, ($FFFFF73E).w
	move.w     #$e, ($FFFFF708).w
	move.w     #$0, ($FFFFF702).w
	move.w     #$0, ($FFFFF66A).w
	move.b     ($FFFFFE05).w, d0
	andi.b     #$1f, d0
	bne.s      loc_0149D6
	ori.w      #$808, ($FFFFF66A).w

loc_0149D6:	; $0149D6
	lea        ($FFFFF73E).w, a2
	lea        ($FFFFB000).w, a1
	btst       #$1, $2a(a1)
	bne.s      loc_014A42
	move.w     #$6, ($FFFFF708).w
	move.b     #$0, $2e(a0)
	move.b     #$0, $20(a0)
	move.w     #$0, $18(a0)
	move.w     #$0, $1a(a0)
	move.w     #$0, $1c(a0)
	move.b     #$2, $2a(a0)
	move.w     #$0, $32(a0)
	andi.w     #$7fff, $a(a0)
	tst.b      $a(a1)
	bpl.s      loc_014A28
	ori.w      #$8000, $a(a0)

loc_014A28:	; $014A28
	move.b     $46(a1), $46(a0)
	move.b     $47(a1), $47(a0)
	cmpi.w     #$1, ($FFFFFF08).w
	bne.s      loc_014A42
	move.w     #$10, ($FFFFF708).w

loc_014A42:	; $014A42
	move.w     ($FFFFF604).w, d0
	bra.w      Tails_Carry_Sonic
	move.w     #$0, ($FFFFF702).w
	move.b     #$f0, $25(a0)
	move.w     #$0, ($FFFFF66A).w
	move.b     ($FFFFFE05).w, d0
	andi.b     #$f, d0
	bne.s      loc_014A6C
	ori.w      #$7878, ($FFFFF66A).w

loc_014A6C:	; $014A6C
	tst.b      $4(a0)
	bmi.s      loc_014A84
	move.w     #$7f00, $10(a0)
	move.w     #$0, $14(a0)
	move.w     #$a, ($FFFFF708).w

loc_014A84:	; $014A84
	rts
	move.w     #$0, ($FFFFF66A).w
	rts
	move.b     #$1, $2f(a0)
	move.b     #$f0, $25(a0)
	move.b     #$2, $2a(a0)
	move.w     #$0, $18(a0)
	move.w     #$0, $1a(a0)
	move.w     #$0, $1c(a0)
	lea        ($FFFFB000).w, a1
	bsr.w      sub_15202
	move.b     #$1, ($FFFFF73E).w
	move.w     #$16, ($FFFFF708).w
	move.w     #$0, ($FFFFF702).w
	move.b     #$f0, $25(a0)
	move.w     #$0, ($FFFFF66A).w
	move.b     ($FFFFFE05).w, d0
	andi.b     #$7, d0
	bne.s      loc_014AE8
	ori.w      #$7070, ($FFFFF66A).w

loc_014AE8:	; $014AE8
	move.w     ($FFFFEE7C).w, d0
	addi.w     #$90, d0
	cmp.w      $14(a0), d0
	bcs.s      loc_014AFC
	move.w     #$18, ($FFFFF708).w

loc_014AFC:	; $014AFC
	lea        ($FFFFF73E).w, a2
	lea        ($FFFFB000).w, a1
	move.w     ($FFFFF604).w, d0
	bra.w      Tails_Carry_Sonic
	move.b     #$f0, $25(a0)
	tst.w      ($FFFFF702).w
	beq.s      loc_014B24
	tst.b      ($FFFFF73E).w
	bne.w      loc_014BA2
	bra.w      loc_014CA2

loc_014B24:	; $014B24
	move.w     #$0, ($FFFFF66A).w
	tst.b      ($FFFFF73E).w
	beq.w      loc_014CA2
	clr.b      ($FFFFFAAC).w
	btst       #$1, ($FFFFF604).w
	beq.s      loc_014B58
	addq.b     #$1, ($FFFFF70E).w
	cmpi.b     #$c0, ($FFFFF70E).w
	bcs.s      loc_014B92
	move.b     #$0, ($FFFFF70E).w
	ori.w      #$7070, ($FFFFF66A).w
	bra.s      loc_014B92

loc_014B58:	; $014B58
	btst       #$0, ($FFFFF604).w
	beq.s      loc_014B7A
	addq.b     #$1, ($FFFFF70E).w
	cmpi.b     #$20, ($FFFFF70E).w
	bcs.s      loc_014B92
	move.b     #$0, ($FFFFF70E).w
	ori.w      #$7070, ($FFFFF66A).w
	bra.s      loc_014B92

loc_014B7A:	; $014B7A
	addq.b     #$1, ($FFFFF70E).w
	cmpi.b     #$58, ($FFFFF70E).w
	bcs.s      loc_014B92
	move.b     #$0, ($FFFFF70E).w
	ori.w      #$7070, ($FFFFF66A).w

loc_014B92:	; $014B92
	move.b     ($FFFFF604).w, d0
	andi.b     #$c, d0
	or.b       ($FFFFF66A).w, d0
	move.b     d0, ($FFFFF66A).w

loc_014BA2:	; $014BA2
	lea        ($FFFFF73E).w, a2
	lea        ($FFFFB000).w, a1
	move.w     ($FFFFF604).w, d0
	bra.w      Tails_Carry_Sonic
	move.b     #$1, $2f(a0)
	move.b     #$f0, $25(a0)
	move.b     #$2, $2a(a0)
	move.w     #$0, $18(a0)
	move.w     #$0, $1a(a0)
	move.w     #$0, $1c(a0)
	move.w     #$1c, ($FFFFF708).w
	move.w     #$0, ($FFFFF702).w
	move.b     #$f0, $25(a0)
	move.w     #$0, ($FFFFF66A).w
	move.b     ($FFFFFE05).w, d0
	andi.b     #$7, d0
	bne.s      loc_014BFE
	ori.w      #$7070, ($FFFFF66A).w

loc_014BFE:	; $014BFE
	move.w     ($FFFFEE7C).w, d0
	addi.w     #$90, d0
	cmp.w      $14(a0), d0
	bcs.s      loc_014C12
	move.w     #$1e, ($FFFFF708).w

loc_014C12:	; $014C12
	rts
	move.b     #$f0, $25(a0)
	rts
	move.b     #$1, $2f(a0)
	move.b     #$f0, $25(a0)
	move.b     #$2, $2a(a0)
	move.w     #$100, $18(a0)
	move.w     #$0, $1a(a0)
	move.w     #$0, $1c(a0)
	move.w     #$22, ($FFFFF708).w
	move.w     #$0, ($FFFFF702).w
	move.w     #$0, ($FFFFF66A).w
	move.b     ($FFFFFE05).w, d0
	andi.b     #$1f, d0
	bne.s      loc_014C62
	ori.w      #$808, ($FFFFF66A).w

loc_014C62:	; $014C62
	btst       #$1, $2a(a0)
	bne.s      loc_014CA0
	move.w     #$6, ($FFFFF708).w
	move.b     #$0, $2e(a0)
	move.b     #$0, $20(a0)
	move.w     #$0, $18(a0)
	move.w     #$0, $1a(a0)
	move.w     #$0, $1c(a0)
	move.b     #$2, $2a(a0)
	move.w     #$0, $32(a0)
	andi.w     #$7fff, $a(a0)

loc_014CA0:	; $014CA0
	rts

loc_014CA2:	; $014CA2
	tst.b      ($FFFFFAAC).w
	bne.s      loc_014D22
	lea        ($FFFFB000).w, a1
	tst.b      $4(a1)
	bpl.s      loc_014CF0
	tst.w      ($FFFFF702).w
	bne.w      loc_014D6A
	cmpi.w     #$300, $1a(a1)
	bge.s      loc_014CF0
	move.w     #$0, $18(a0)
	move.w     #$0, ($FFFFF66A).w
	cmpi.w     #$200, $1a(a0)
	bge.s      loc_014CE8
	addq.b     #$1, ($FFFFF70E).w
	cmpi.b     #$58, ($FFFFF70E).w
	bcs.s      loc_014CEE
	move.b     #$0, ($FFFFF70E).w

loc_014CE8:	; $014CE8
	ori.w      #$7070, ($FFFFF66A).w

loc_014CEE:	; $014CEE
	bra.s      loc_014D6A

loc_014CF0:	; $014CF0
	st         ($FFFFFAAC).w
	move.w     $14(a1), d1
	sub.w      $14(a0), d1
	bpl.s      loc_014D00
	neg.w      d1

loc_014D00:	; $014D00
	lsr.w      #$2, d1
	move.w     d1, d2
	lsr.w      #$1, d2
	add.w      d2, d1
	move.w     d1, ($FFFFFA94).w
	move.w     $10(a1), d1
	sub.w      $10(a0), d1
	bpl.s      loc_014D18
	neg.w      d1

loc_014D18:	; $014D18
	lsr.w      #$2, d1
	move.w     d1, ($FFFFFA92).w
	bra.w      loc_014D6A

loc_014D22:	; $014D22
	move.w     #$0, ($FFFFF66A).w
	lea        ($FFFFB000).w, a1
	move.w     $10(a0), d0
	move.w     $14(a0), d1
	subi.w     #$10, d1
	move.w     ($FFFFFA92).w, d2
	bclr       #$0, $2a(a0)
	cmp.w      $10(a1), d0
	bcs.s      loc_014D50
	bset       #$0, $2a(a0)
	neg.w      d2

loc_014D50:	; $014D50
	add.w      d2, $18(a0)
	cmp.w      $14(a1), d1
	bcc.s      loc_014D6A
	move.w     ($FFFFFA94).w, d2
	cmp.w      $14(a1), d1
	bcs.s      loc_014D66
	neg.w      d2

loc_014D66:	; $014D66
	add.w      d2, $1a(a0)

loc_014D6A:	; $014D6A
	lea        ($FFFFF73E).w, a2
	lea        ($FFFFB000).w, a1
	move.w     ($FFFFF604).w, d0
	bra.w      Tails_Carry_Sonic

Tails_Carry_Sonic:	; $014D7A
	tst.b      (a2)
	beq.w      loc_014EDC
	cmpi.b     #$4, $5(a1)
	bcc.w      loc_014E26
	btst       #$1, $2a(a1)
	beq.w      loc_014E1A
	move.w     ($FFFFF744).w, d1
	cmp.w      $18(a1), d1
	bne.s      loc_014E1A
	move.w     ($FFFFF74C).w, d1
	cmp.w      $1a(a1), d1
	bne.s      loc_014E20
	tst.b      $2e(a1)
	bmi.s      loc_014E2A
	andi.b     #$70, d0
	beq.w      loc_014E34
	clr.b      $2e(a1)
	clr.b      (a2)
	move.b     #$12, $1(a2)
	andi.w     #$f00, d0
	beq.w      loc_014DD0
	move.b     #$3c, $1(a2)

loc_014DD0:	; $014DD0
	btst       #$a, d0
	beq.s      loc_014DDC
	move.w     #$fe00, $18(a1)

loc_014DDC:	; $014DDC
	btst       #$b, d0
	beq.s      loc_014DE8
	move.w     #$200, $18(a1)

loc_014DE8:	; $014DE8
	move.w     #$fc80, $1a(a1)
	bset       #$1, $2a(a1)
	move.b     #$1, $40(a1)
	move.b     #$e, $1e(a1)
	move.b     #$7, $1f(a1)
	move.b     #$2, $20(a1)
	bset       #$2, $2a(a1)
	bclr       #$4, $2a(a1)
	rts

loc_014E1A:	; $014E1A
	move.w     #$ff00, $1a(a1)

loc_014E20:	; $014E20
	move.b     #$0, $40(a1)

loc_014E26:	; $014E26
	clr.b      $2e(a1)

loc_014E2A:	; $014E2A
	clr.b      (a2)
	move.b     #$3c, $1(a2)
	rts

loc_014E34:	; $014E34
	move.w     $10(a0), $10(a1)
	move.w     $14(a0), $14(a1)
	addi.w     #$1c, $14(a1)
	andi.b     #$fc, $4(a1)
	andi.b     #$fe, $2a(a1)
	move.b     $2a(a0), d0
	andi.b     #$1, d0
	or.b       d0, $4(a1)
	or.b       d0, $2a(a1)
	subq.b     #$1, $24(a1)
	bpl.s      loc_014EA0
	move.b     #$b, $24(a1)
	moveq      #$0, d1
	move.b     $23(a1), d1
	addq.b     #$1, $23(a1)
	move.b     $14eca(pc, d1.w), d0
	cmpi.b     #$ff, d0
	bne.s      loc_014E8C
	move.b     #$0, $23(a1)
	move.b     $14eca(pc), d0

loc_014E8C:	; $014E8C
	move.b     d0, $22(a1)
	moveq      #$0, d0
	move.b     $22(a1), d0
	move.l     a2, -(sp)
	jsr        ($137b2).l
	movea.l    (sp)+, a2

loc_014EA0:	; $014EA0
	move.w     $18(a0), ($FFFFB018).w
	move.w     $18(a0), ($FFFFF744).w
	move.w     $1a(a0), ($FFFFB01A).w
	move.w     $1a(a0), ($FFFFF74C).w
	movem.l    d0-d7/a0-a6, -(sp)
	lea        ($FFFFB000).w, a0
	bsr.w      Sonic_DoLevelCollision
	movem.l    (sp)+, d0-d7/a0-a6
	rts

niRaw_Tails_Carry:	; $014ECA
	dc.w $9191,$9090,$9090,$9090,$9292,$9292,$9292,$9191
	dc.w $FF00

loc_014EDC:	; $014EDC
	tst.b      $1(a2)
	beq.s      loc_014EEA
	subq.b     #$1, $1(a2)
	bne.w      loc_014F3A

loc_014EEA:	; $014EEA
	move.w     $10(a1), d0
	sub.w      $10(a0), d0
	addi.w     #$10, d0
	cmpi.w     #$20, d0
	bcc.w      loc_014F3A
	move.w     $14(a1), d1
	sub.w      $14(a0), d1
	subi.w     #$20, d1
	cmpi.w     #$10, d1
	bcc.w      loc_014F3A
	tst.b      $2e(a1)
	bne.s      loc_014F3A
	cmpi.b     #$4, $5(a1)
	bcc.s      loc_014F3A
	tst.w      ($FFFFFE08).w
	bne.s      loc_014F3A
	tst.b      $3d(a1)
	bne.s      loc_014F3A
	bsr.s      sub_15202
	moveq      #$4a, d0
	jsr        ($160a).l
	move.b     #$1, (a2)

loc_014F3A:	; $014F3A
	rts

sub_15202:	; $014F3C
	clr.w      $18(a1)
	clr.w      $1a(a1)
	clr.w      $1c(a1)
	clr.w      $26(a1)
	move.w     $10(a0), $10(a1)
	move.w     $14(a0), $14(a1)
	addi.w     #$1c, $14(a1)
	move.w     #$2200, $20(a1)
	move.b     #$0, $24(a1)
	move.b     #$0, $23(a1)
	move.b     #$3, $2e(a1)
	bset       #$1, $2a(a1)
	bclr       #$4, $2a(a1)
	move.b     #$0, $3d(a1)
	andi.b     #$fc, $4(a1)
	andi.b     #$fe, $2a(a1)
	move.b     $2a(a0), d0
	andi.b     #$1, d0
	or.b       d0, $4(a1)
	or.b       d0, $2a(a1)
	move.w     $18(a0), ($FFFFF744).w
	move.w     $18(a0), $18(a1)
	move.w     $1a(a0), ($FFFFF74C).w
	move.w     $1a(a0), $1a(a1)
	rts

Tails_Water:	; $014FBE
	tst.b      ($FFFFF730).w
	bne.s      loc_014FC6

loc_014FC4:	; $014FC4
	rts

loc_014FC6:	; $014FC6
	move.w     ($FFFFF646).w, d0
	cmp.w      $14(a0), d0
	bge.s      loc_015030
	bset       #$6, $2a(a0)
	bne.s      loc_014FC4
	addq.b     #$1, ($FFFFF64D).w
	movea.l    a0, a1
	bsr.w      Player_ResetAirTimer
	move.l     #$18286, ($FFFFCB76).w
	move.b     #$81, ($FFFFCBA2).w
	move.l     a0, ($FFFFCBB6).w
	move.w     #$300, (a4)
	move.w     #$6, $2(a4)
	move.w     #$40, $4(a4)
	cmpi.w     #$4, ($FFFFF708).w
	beq.s      loc_015012
	tst.b      $2e(a0)
	bne.s      loc_014FC4

loc_015012:	; $015012
	asr.w      $18(a0)
	asr.w      $1a(a0)
	asr.w      $1a(a0)
	beq.s      loc_014FC4
	move.w     #$100, $20(a6)
	move.w     #$39, d0
	jmp        ($160a).l

loc_015030:	; $015030
	bclr       #$6, $2a(a0)
	beq.s      loc_014FC4
	addq.b     #$1, ($FFFFF64D).w
	movea.l    a0, a1
	bsr.w      Player_ResetAirTimer
	move.w     #$600, (a4)
	move.w     #$c, $2(a4)
	move.w     #$80, $4(a4)
	cmpi.b     #$4, $5(a0)
	beq.s      loc_015076
	cmpi.w     #$4, ($FFFFF708).w
	beq.s      loc_015068
	tst.b      $2e(a0)
	bne.s      loc_015076

loc_015068:	; $015068
	move.w     $1a(a0), d0
	cmpi.w     #$fc00, d0
	blt.s      loc_015076
	asl.w      $1a(a0)

loc_015076:	; $015076
	cmpi.b     #$1c, $20(a0)
	beq.w      loc_014FC4
	tst.w      $1a(a0)
	beq.w      loc_014FC4
	move.w     #$100, $20(a6)
	cmpi.w     #$f000, $1a(a0)
	bgt.s      loc_01509C
	move.w     #$f000, $1a(a0)

loc_01509C:	; $01509C
	move.w     #$39, d0
	jmp        ($160a).l

Tails_Stand_Path:	; $0150A6
	tst.b      ($FFFFF73E).w
	beq.s      loc_0150BE
	lea        ($FFFFB000).w, a1
	clr.b      $2e(a1)
	bset       #$1, $2a(a1)
	clr.w      ($FFFFF73E).w

loc_0150BE:	; $0150BE
	bsr.w      Tails_Spindash
	bsr.w      Tails_Jump
	bsr.w      Tails_SlopeResist
	bsr.w      Tails_InputAcceleration_Path
	bsr.w      Tails_Roll
	bsr.w      Tails_Check_Screen_Boundaries
	jsr        ($1a5a4).l
	bsr.w      Player_AnglePos
	bsr.w      Tails_SlopeRepel
	tst.b      ($FFFFF664).w
	beq.s      loc_015108
	bsr.w      sub_10BA2
	tst.w      d1
	bmi.w      Kill_Character
	movem.l    a4-a6, -(sp)
	bsr.w      heckLeftWallDist
	movem.l    (sp)+, a4-a6
	tst.w      d1
	bpl.s      loc_015108
	sub.w      d1, $10(a0)

loc_015108:	; $015108
	rts

Tails_Stand_Freespace:	; $01510A
	tst.b      $2f(a0)
	bne.s      Tails_FlyingSwimming
	bsr.w      Tails_JumpHeight
	bsr.w      Tails_InputAcceleration_Freespace
	bsr.w      Tails_Check_Screen_Boundaries
	jsr        ($1a584).l
	btst       #$6, $2a(a0)
	beq.s      loc_015130
	subi.w     #$28, $1a(a0)

loc_015130:	; $015130
	bsr.w      Tails_JumpAngle
	bsr.w      Tails_DoLevelCollision
	rts

Tails_FlyingSwimming:	; $01513A
	bsr.w      Tails_Move_FlySwim
	bsr.w      Tails_InputAcceleration_Freespace
	bsr.w      Tails_Check_Screen_Boundaries
	jsr        ($1a5a4).l
	bsr.w      Tails_JumpAngle
	movem.l    a4-a6, -(sp)
	bsr.w      Tails_DoLevelCollision
	movem.l    (sp)+, a4-a6
	tst.w      ($FFFFFF08).w
	bne.s      loc_015172
	lea        ($FFFFF73E).w, a2
	lea        ($FFFFB000).w, a1
	move.w     ($FFFFF604).w, d0
	bsr.w      Tails_Carry_Sonic

loc_015172:	; $015172
	rts

Tails_Move_FlySwim:	; $015174
	move.b     ($FFFFFE05).w, d0
	andi.b     #$1, d0
	beq.s      loc_015188
	tst.b      $25(a0)
	beq.s      loc_015188
	subq.b     #$1, $25(a0)

loc_015188:	; $015188
	cmpi.b     #$1, $2f(a0)
	beq.s      loc_0151B2
	cmpi.w     #$ff00, $1a(a0)
	blt.s      loc_0151AA
	subi.w     #$20, $1a(a0)
	addq.b     #$1, $2f(a0)
	cmpi.b     #$20, $2f(a0)
	bne.s      loc_0151B0

loc_0151AA:	; $0151AA
	move.b     #$1, $2f(a0)

loc_0151B0:	; $0151B0
	bra.s      loc_0151E4

loc_0151B2:	; $0151B2
	move.b     ($FFFFF66B).w, d0
	andi.b     #$70, d0
	beq.s      loc_0151DE
	cmpi.w     #$ff00, $1a(a0)
	blt.s      loc_0151DE
	tst.b      $25(a0)
	beq.s      loc_0151DE
	btst       #$6, $2a(a0)
	beq.s      loc_0151D8
	tst.b      ($FFFFF73E).w
	bne.s      loc_0151DE

loc_0151D8:	; $0151D8
	move.b     #$2, $2f(a0)

loc_0151DE:	; $0151DE
	addi.w     #$8, $1a(a0)

loc_0151E4:	; $0151E4
	move.w     ($FFFFEE18).w, d0
	addi.w     #$10, d0
	cmp.w      $14(a0), d0
	blt.s      Tails_Set_Flying_Animation
	tst.w      $1a(a0)
	bpl.s      Tails_Set_Flying_Animation
	move.w     #$0, $1a(a0)

Tails_Set_Flying_Animation:	; $0151FE
	btst       #$6, $2a(a0)
	bne.s      loc_015266
	moveq      #$20, d0
	tst.w      ($FFFFFFD8).w
	bne.s      loc_015246
	tst.w      $1a(a0)
	bpl.s      loc_015216
	moveq      #$21, d0

loc_015216:	; $015216
	tst.b      ($FFFFF73E).w
	beq.s      loc_01521E
	addq.b     #$2, d0

loc_01521E:	; $01521E
	tst.b      $25(a0)
	bne.s      loc_015246
	moveq      #$24, d0
	move.b     d0, $20(a0)
	tst.b      $4(a0)
	bpl.s      loc_015244
	move.b     ($FFFFFE05).w, d0
	addq.b     #$8, d0
	andi.b     #$f, d0
	bne.s      loc_015244
	moveq      #-69, d0
	jsr        ($160a).l

loc_015244:	; $015244
	rts

loc_015246:	; $015246
	move.b     d0, $20(a0)
	tst.b      $4(a0)
	bpl.s      loc_015264
	move.b     ($FFFFFE05).w, d0
	addq.b     #$8, d0
	andi.b     #$f, d0
	bne.s      loc_015264
	moveq      #-70, d0
	jsr        ($160a).l

loc_015264:	; $015264
	rts

loc_015266:	; $015266
	moveq      #$25, d0
	tst.w      $1a(a0)
	bpl.s      loc_015270
	moveq      #$26, d0

loc_015270:	; $015270
	tst.b      ($FFFFF73E).w
	beq.s      loc_015278
	moveq      #$27, d0

loc_015278:	; $015278
	tst.b      $25(a0)
	bne.s      loc_015280
	moveq      #$28, d0

loc_015280:	; $015280
	move.b     d0, $20(a0)
	rts

Tails_Spin_Path:	; $015286
	tst.b      ($FFFFF73E).w
	beq.s      loc_01529E
	lea        ($FFFFB000).w, a1
	clr.b      $2e(a1)
	bset       #$1, $2a(a1)
	clr.w      ($FFFFF73E).w

loc_01529E:	; $01529E
	tst.b      $3d(a0)
	bne.s      loc_0152A8
	bsr.w      Tails_Jump

loc_0152A8:	; $0152A8
	bsr.w      Tails_RollRepel
	bsr.w      Tails_RollSpeed
	bsr.w      Tails_Check_Screen_Boundaries
	jsr        ($1a5a4).l
	bsr.w      Player_AnglePos
	bsr.w      Tails_SlopeRepel
	tst.b      ($FFFFF664).w
	beq.s      loc_0152E6
	bsr.w      sub_10BA2
	tst.w      d1
	bmi.w      Kill_Character
	movem.l    a4-a6, -(sp)
	bsr.w      heckLeftWallDist
	movem.l    (sp)+, a4-a6
	tst.w      d1
	bpl.s      loc_0152E6
	sub.w      d1, $10(a0)

loc_0152E6:	; $0152E6
	rts

Tails_Spin_Freespace:	; $0152E8
	tst.b      ($FFFFF73E).w
	beq.s      loc_015300
	lea        ($FFFFB000).w, a1
	clr.b      $2e(a1)
	bset       #$1, $2a(a1)
	clr.w      ($FFFFF73E).w

loc_015300:	; $015300
	bsr.w      Tails_JumpHeight
	bsr.w      Tails_InputAcceleration_Freespace
	bsr.w      Tails_Check_Screen_Boundaries
	jsr        ($1a584).l
	btst       #$6, $2a(a0)
	beq.s      loc_015320
	subi.w     #$28, $1a(a0)

loc_015320:	; $015320
	bsr.w      Tails_JumpAngle
	bsr.w      Tails_DoLevelCollision
	rts

Tails_InputAcceleration_Path:	; $01532A
	move.w     (a4), d6
	move.w     $2(a4), d5
	move.w     $4(a4), d4
	tst.b      $2b(a0)
	bmi.w      loc_015476
	tst.w      $32(a0)
	bne.w      loc_015438
	btst       #$2, ($FFFFF66A).w
	beq.s      loc_015350
	bsr.w      sub_157E6

loc_015350:	; $015350
	btst       #$3, ($FFFFF66A).w
	beq.s      loc_01535C
	bsr.w      sub_15872

loc_01535C:	; $01535C
	move.b     $26(a0), d0
	addi.b     #$20, d0
	andi.b     #$c0, d0
	bne.w      loc_015438
	tst.w      $1c(a0)
	bne.w      loc_015438
	bclr       #$5, $2a(a0)
	move.b     #$5, $20(a0)
	btst       #$3, $2a(a0)
	beq.s      loc_0153B2
	movea.w    $42(a0), a1
	tst.b      $2a(a1)
	bmi.s      loc_0153E4
	moveq      #$0, d1
	move.b     $7(a1), d1
	move.w     d1, d2
	add.w      d2, d2
	subq.w     #$4, d2
	add.w      $10(a0), d1
	sub.w      $10(a1), d1
	cmpi.w     #$4, d1
	blt.s      loc_0153D6
	cmp.w      d2, d1
	bge.s      loc_0153C6
	bra.s      loc_0153E4

loc_0153B2:	; $0153B2
	jsr        ($1091e).l
	cmpi.w     #$c, d1
	blt.s      loc_0153E4
	cmpi.b     #$3, $3a(a0)
	bne.s      loc_0153CE

loc_0153C6:	; $0153C6
	bclr       #$0, $2a(a0)
	bra.s      loc_0153DC

loc_0153CE:	; $0153CE
	cmpi.b     #$3, $3b(a0)
	bne.s      loc_0153E4

loc_0153D6:	; $0153D6
	bset       #$0, $2a(a0)

loc_0153DC:	; $0153DC
	move.b     #$6, $20(a0)
	bra.s      loc_015438

loc_0153E4:	; $0153E4
	btst       #$0, ($FFFFF66A).w
	beq.s      loc_01540E
	move.b     #$7, $20(a0)
	addq.b     #$1, $39(a0)
	cmpi.b     #$78, $39(a0)
	bcs.s      loc_01543E
	move.b     #$78, $39(a0)
	cmpi.w     #$c8, (a5)
	beq.s      loc_01544A
	addq.w     #$2, (a5)
	bra.s      loc_01544A

loc_01540E:	; $01540E
	btst       #$1, ($FFFFF66A).w
	beq.s      loc_015438
	move.b     #$8, $20(a0)
	addq.b     #$1, $39(a0)
	cmpi.b     #$78, $39(a0)
	bcs.s      loc_01543E
	move.b     #$78, $39(a0)
	cmpi.w     #$8, (a5)
	beq.s      loc_01544A
	subq.w     #$2, (a5)
	bra.s      loc_01544A

loc_015438:	; $015438
	move.b     #$0, $39(a0)

loc_01543E:	; $01543E
	cmpi.w     #$60, (a5)
	beq.s      loc_01544A
	bcc.s      loc_015448
	addq.w     #$4, (a5)

loc_015448:	; $015448
	subq.w     #$2, (a5)

loc_01544A:	; $01544A
	move.b     ($FFFFF66A).w, d0
	andi.b     #$c, d0
	bne.s      loc_015476
	move.w     $1c(a0), d0
	beq.s      loc_015476
	bmi.s      loc_01546A
	sub.w      d5, d0
	bcc.s      loc_015464
	move.w     #$0, d0

loc_015464:	; $015464
	move.w     d0, $1c(a0)
	bra.s      loc_015476

loc_01546A:	; $01546A
	add.w      d5, d0
	bcc.s      loc_015472
	move.w     #$0, d0

loc_015472:	; $015472
	move.w     d0, $1c(a0)

loc_015476:	; $015476
	move.b     $26(a0), d0
	jsr        ($1fd4).l
	muls.w     $1c(a0), d1
	asr.l      #$8, d1
	move.w     d1, $18(a0)
	muls.w     $1c(a0), d0
	asr.l      #$8, d0
	move.w     d0, $1a(a0)

loc_015494:	; $015494
	btst       #$6, $2e(a0)
	bne.w      loc_01551E
	move.b     $26(a0), d0
	addi.b     #$40, d0
	bmi.s      loc_01551E
	move.b     #$40, d1
	tst.w      $1c(a0)
	beq.s      loc_01551E
	bmi.s      loc_0154B6
	neg.w      d1

loc_0154B6:	; $0154B6
	move.b     $26(a0), d0
	add.b      d1, d0
	move.w     d0, -(sp)
	bsr.w      sub_10980
	move.w     (sp)+, d0
	tst.w      d1
	bpl.s      loc_01551E
	asl.w      #$8, d1
	addi.b     #$20, d0
	andi.b     #$c0, d0
	beq.s      loc_01551A
	cmpi.b     #$40, d0
	beq.s      loc_015500
	cmpi.b     #$80, d0
	beq.s      loc_0154FA
	add.w      d1, $18(a0)
	move.w     #$0, $1c(a0)
	btst       #$0, $2a(a0)
	bne.s      loc_0154F8
	bset       #$5, $2a(a0)

loc_0154F8:	; $0154F8
	rts

loc_0154FA:	; $0154FA
	sub.w      d1, $1a(a0)
	rts

loc_015500:	; $015500
	sub.w      d1, $18(a0)
	move.w     #$0, $1c(a0)
	btst       #$0, $2a(a0)
	beq.s      loc_0154F8
	bset       #$5, $2a(a0)
	rts

loc_01551A:	; $01551A
	add.w      d1, $1a(a0)

loc_01551E:	; $01551E
	rts

sub_157E6:	; $015520
	move.w     $1c(a0), d0
	beq.s      loc_015528
	bpl.s      loc_01555A

loc_015528:	; $015528
	bset       #$0, $2a(a0)
	bne.s      loc_01553C
	bclr       #$5, $2a(a0)
	move.b     #$1, $21(a0)

loc_01553C:	; $01553C
	sub.w      d5, d0
	move.w     d6, d1
	neg.w      d1
	cmp.w      d1, d0
	bgt.s      loc_01554E
	add.w      d5, d0
	cmp.w      d1, d0
	ble.s      loc_01554E
	move.w     d1, d0

loc_01554E:	; $01554E
	move.w     d0, $1c(a0)
	move.b     #$0, $20(a0)
	rts

loc_01555A:	; $01555A
	sub.w      d4, d0
	bcc.s      loc_015562
	move.w     #$ff80, d0

loc_015562:	; $015562
	move.w     d0, $1c(a0)
	move.b     $26(a0), d0
	addi.b     #$20, d0
	andi.b     #$c0, d0
	bne.s      loc_0155AA
	cmpi.w     #$400, d0
	blt.s      loc_0155AA
	tst.b      $2d(a0)
	bmi.s      loc_0155AA
	move.w     #$36, d0
	jsr        ($160a).l
	move.b     #$d, $20(a0)
	bclr       #$0, $2a(a0)
	cmpi.b     #$c, $2c(a0)
	bcs.s      loc_0155AA
	move.b     #$6, $5(a6)
	move.b     #$15, $22(a6)

loc_0155AA:	; $0155AA
	rts

sub_15872:	; $0155AC
	move.w     $1c(a0), d0
	bmi.s      loc_0155E0
	bclr       #$0, $2a(a0)
	beq.s      loc_0155C6
	bclr       #$5, $2a(a0)
	move.b     #$1, $21(a0)

loc_0155C6:	; $0155C6
	add.w      d5, d0
	cmp.w      d6, d0
	blt.s      loc_0155D4
	sub.w      d5, d0
	cmp.w      d6, d0
	bge.s      loc_0155D4
	move.w     d6, d0

loc_0155D4:	; $0155D4
	move.w     d0, $1c(a0)
	move.b     #$0, $20(a0)
	rts

loc_0155E0:	; $0155E0
	add.w      d4, d0
	bcc.s      loc_0155E8
	move.w     #$80, d0

loc_0155E8:	; $0155E8
	move.w     d0, $1c(a0)
	move.b     $26(a0), d0
	addi.b     #$20, d0
	andi.b     #$c0, d0
	bne.s      loc_015630
	cmpi.w     #$fc00, d0
	bgt.s      loc_015630
	tst.b      $2d(a0)
	bmi.s      loc_015630
	move.w     #$36, d0
	jsr        ($160a).l
	move.b     #$d, $20(a0)
	bset       #$0, $2a(a0)
	cmpi.b     #$c, $2c(a0)
	bcs.s      loc_015630
	move.b     #$6, $5(a6)
	move.b     #$15, $22(a6)

loc_015630:	; $015630
	rts

Tails_RollSpeed:	; $015632
	move.w     (a4), d6
	asl.w      #$1, d6
	move.w     $2(a4), d5
	asr.w      #$1, d5
	move.w     $4(a4), d4
	asr.w      #$2, d4
	tst.b      $3d(a0)
	bmi.w      loc_0156D8
	tst.b      $2b(a0)
	bmi.w      loc_0156D8
	tst.w      $32(a0)
	bne.s      loc_015670
	btst       #$2, ($FFFFF66A).w
	beq.s      loc_015664
	bsr.w      sub_159E0

loc_015664:	; $015664
	btst       #$3, ($FFFFF66A).w
	beq.s      loc_015670
	bsr.w      sub_15A04

loc_015670:	; $015670
	move.w     $1c(a0), d0
	beq.s      loc_015692
	bmi.s      loc_015686
	sub.w      d5, d0
	bcc.s      loc_015680
	move.w     #$0, d0

loc_015680:	; $015680
	move.w     d0, $1c(a0)
	bra.s      loc_015692

loc_015686:	; $015686
	add.w      d5, d0
	bcc.s      loc_01568E
	move.w     #$0, d0

loc_01568E:	; $01568E
	move.w     d0, $1c(a0)

loc_015692:	; $015692
	tst.w      $1c(a0)
	bne.s      loc_0156D8
	tst.b      $3d(a0)
	bne.s      loc_0156C6
	bclr       #$2, $2a(a0)
	move.b     $1e(a0), d0
	move.b     $44(a0), $1e(a0)
	move.b     $45(a0), $1f(a0)
	move.b     #$5, $20(a0)
	sub.b      $44(a0), d0
	ext.w      d0
	add.w      d0, $14(a0)
	bra.s      loc_0156D8

loc_0156C6:	; $0156C6
	move.w     #$400, $1c(a0)
	btst       #$0, $2a(a0)
	beq.s      loc_0156D8
	neg.w      $1c(a0)

loc_0156D8:	; $0156D8
	cmpi.w     #$60, (a5)
	beq.s      loc_0156E4
	bcc.s      loc_0156E2
	addq.w     #$4, (a5)

loc_0156E2:	; $0156E2
	subq.w     #$2, (a5)

loc_0156E4:	; $0156E4
	move.b     $26(a0), d0
	jsr        ($1fd4).l
	muls.w     $1c(a0), d0
	asr.l      #$8, d0
	move.w     d0, $1a(a0)
	muls.w     $1c(a0), d1
	asr.l      #$8, d1
	cmpi.w     #$1000, d1
	ble.s      loc_015708
	move.w     #$1000, d1

loc_015708:	; $015708
	cmpi.w     #$f000, d1
	bge.s      loc_015712
	move.w     #$f000, d1

loc_015712:	; $015712
	move.w     d1, $18(a0)
	bra.w      loc_015494

sub_159E0:	; $01571A
	move.w     $1c(a0), d0
	beq.s      loc_015722
	bpl.s      loc_015730

loc_015722:	; $015722
	bset       #$0, $2a(a0)
	move.b     #$2, $20(a0)
	rts

loc_015730:	; $015730
	sub.w      d4, d0
	bcc.s      loc_015738
	move.w     #$ff80, d0

loc_015738:	; $015738
	move.w     d0, $1c(a0)
	rts

sub_15A04:	; $01573E
	move.w     $1c(a0), d0
	bmi.s      loc_015752
	bclr       #$0, $2a(a0)
	move.b     #$2, $20(a0)
	rts

loc_015752:	; $015752
	add.w      d4, d0
	bcc.s      loc_01575A
	move.w     #$80, d0

loc_01575A:	; $01575A
	move.w     d0, $1c(a0)
	rts

Tails_InputAcceleration_Freespace:	; $015760
	move.w     (a4), d6
	move.w     $2(a4), d5
	asl.w      #$1, d5
	btst       #$4, $2a(a0)
	bne.s      loc_0157B4
	move.w     $18(a0), d0
	btst       #$2, ($FFFFF66A).w
	beq.s      loc_015794
	bset       #$0, $2a(a0)
	sub.w      d5, d0
	move.w     d6, d1
	neg.w      d1
	cmp.w      d1, d0
	bgt.s      loc_015794
	add.w      d5, d0
	cmp.w      d1, d0
	ble.s      loc_015794
	move.w     d1, d0

loc_015794:	; $015794
	btst       #$3, ($FFFFF66A).w
	beq.s      loc_0157B0
	bclr       #$0, $2a(a0)
	add.w      d5, d0
	cmp.w      d6, d0
	blt.s      loc_0157B0
	sub.w      d5, d0
	cmp.w      d6, d0
	bge.s      loc_0157B0
	move.w     d6, d0

loc_0157B0:	; $0157B0
	move.w     d0, $18(a0)

loc_0157B4:	; $0157B4
	cmpi.w     #$60, (a5)
	beq.s      loc_0157C0
	bcc.s      loc_0157BE
	addq.w     #$4, (a5)

loc_0157BE:	; $0157BE
	subq.w     #$2, (a5)

loc_0157C0:	; $0157C0
	cmpi.w     #$fc00, $1a(a0)
	bcs.s      loc_0157EE
	move.w     $18(a0), d0
	move.w     d0, d1
	asr.w      #$5, d1
	beq.s      loc_0157EE
	bmi.s      loc_0157E2
	sub.w      d1, d0
	bcc.s      loc_0157DC
	move.w     #$0, d0

loc_0157DC:	; $0157DC
	move.w     d0, $18(a0)
	rts

loc_0157E2:	; $0157E2
	sub.w      d1, d0
	bcs.s      loc_0157EA
	move.w     #$0, d0

loc_0157EA:	; $0157EA
	move.w     d0, $18(a0)

loc_0157EE:	; $0157EE
	rts

Tails_Check_Screen_Boundaries:	; $0157F0
	move.l     $10(a0), d1
	move.w     $18(a0), d0
	ext.l      d0
	asl.l      #$8, d0
	add.l      d0, d1
	swap       d1
	move.w     ($FFFFEE14).w, d0
	addi.w     #$10, d0
	cmp.w      d1, d0
	bhi.s      loc_015834
	move.w     ($FFFFEE16).w, d0
	addi.w     #$128, d0
	cmp.w      d1, d0
	bls.s      loc_015834

loc_015818:	; $015818
	tst.b      ($FFFFF665).w
	bne.s      loc_01582C
	move.w     ($FFFFEE1A).w, d0
	addi.w     #$e0, d0
	cmp.w      $14(a0), d0
	blt.s      loc_01582E

loc_01582C:	; $01582C
	rts

loc_01582E:	; $01582E
	jmp        ($11290).l

loc_015834:	; $015834
	move.w     d0, $10(a0)
	move.w     #$0, $12(a0)
	move.w     #$0, $18(a0)
	move.w     #$0, $1c(a0)
	bra.s      loc_015818

Tails_Roll:	; $01584C
	tst.b      $2b(a0)
	bmi.s      loc_015872
	move.w     $1c(a0), d0
	bpl.s      loc_01585A
	neg.w      d0

loc_01585A:	; $01585A
	cmpi.w     #$80, d0
	bcs.s      loc_015872
	move.b     ($FFFFF66A).w, d0
	andi.b     #$c, d0
	bne.s      loc_015872
	btst       #$1, ($FFFFF66A).w
	bne.s      loc_015874

loc_015872:	; $015872
	rts

loc_015874:	; $015874
	btst       #$2, $2a(a0)
	beq.s      loc_01587E
	rts

loc_01587E:	; $01587E
	bset       #$2, $2a(a0)
	move.b     #$e, $1e(a0)
	move.b     #$7, $1f(a0)
	move.b     #$2, $20(a0)
	addq.w     #$1, $14(a0)
	move.w     #$3c, d0
	jsr        ($160a).l
	tst.w      $1c(a0)
	bne.s      loc_0158B0
	move.w     #$200, $1c(a0)

loc_0158B0:	; $0158B0
	rts

Tails_Jump:	; $0158B2
	move.b     ($FFFFF66B).w, d0
	andi.b     #$70, d0
	beq.w      loc_015968
	moveq      #$0, d0
	move.b     $26(a0), d0
	addi.b     #$80, d0
	movem.l    a4-a6, -(sp)
	bsr.w      lcRoomOverHead
	movem.l    (sp)+, a4-a6
	cmpi.w     #$6, d1
	blt.w      loc_015968
	move.w     #$680, d2
	btst       #$6, $2a(a0)
	beq.s      loc_0158EC
	move.w     #$380, d2

loc_0158EC:	; $0158EC
	moveq      #$0, d0
	move.b     $26(a0), d0
	subi.b     #$40, d0
	jsr        ($1fd4).l
	muls.w     d2, d1
	asr.l      #$8, d1
	add.w      d1, $18(a0)
	muls.w     d2, d0
	asr.l      #$8, d0
	add.w      d0, $1a(a0)
	bset       #$1, $2a(a0)
	bclr       #$5, $2a(a0)
	addq.l     #$4, sp
	move.b     #$1, $40(a0)
	clr.b      $3c(a0)
	move.w     #$62, d0
	jsr        ($160a).l
	move.b     $44(a0), $1e(a0)
	move.b     $45(a0), $1f(a0)
	btst       #$2, $2a(a0)
	bne.s      loc_01596A
	move.b     #$e, $1e(a0)
	move.b     #$7, $1f(a0)
	move.b     #$2, $20(a0)
	bset       #$2, $2a(a0)
	move.b     $1e(a0), d0
	sub.b      $44(a0), d0
	ext.w      d0
	sub.w      d0, $14(a0)

loc_015968:	; $015968
	rts

loc_01596A:	; $01596A
	bset       #$4, $2a(a0)
	rts

Tails_JumpHeight:	; $015972
	tst.b      $40(a0)
	beq.s      loc_01599E
	move.w     #$fc00, d1
	btst       #$6, $2a(a0)
	beq.s      loc_015988
	move.w     #$fe00, d1

loc_015988:	; $015988
	cmp.w      $1a(a0), d1
	ble.s      Tails_Test_For_Flight
	move.b     ($FFFFF66A).w, d0
	andi.b     #$70, d0
	bne.s      loc_01599C
	move.w     d1, $1a(a0)

loc_01599C:	; $01599C
	rts

loc_01599E:	; $01599E
	tst.b      $3d(a0)
	bne.s      loc_0159B2
	cmpi.w     #$f040, $1a(a0)
	bge.s      loc_0159B2
	move.w     #$f040, $1a(a0)

loc_0159B2:	; $0159B2
	rts

Tails_Test_For_Flight:	; $0159B4
	tst.b      $2f(a0)
	bne.w      loc_015A14
	move.b     ($FFFFF66B).w, d0
	andi.b     #$70, d0
	beq.w      loc_015A14
	cmpi.w     #$2, ($FFFFFF08).w
	beq.s      loc_0159D6
	tst.w      ($FFFFF702).w
	beq.s      loc_015A14

loc_0159D6:	; $0159D6
	btst       #$2, $2a(a0)
	beq.s      loc_0159FE
	bclr       #$2, $2a(a0)
	move.b     $1e(a0), d1
	move.b     $44(a0), $1e(a0)
	move.b     $45(a0), $1f(a0)
	sub.b      $44(a0), d1
	ext.w      d1
	add.w      d1, $14(a0)

loc_0159FE:	; $0159FE
	bclr       #$4, $2a(a0)
	move.b     #$1, $2f(a0)
	move.b     #$f0, $25(a0)
	bsr.w      Tails_Set_Flying_Animation

loc_015A14:	; $015A14
	rts

Tails_Spindash:	; $015A16
	tst.b      $3d(a0)
	bne.s      loc_015A8A
	cmpi.b     #$8, $20(a0)
	bne.s      loc_015A88
	move.b     ($FFFFF66B).w, d0
	andi.b     #$70, d0
	beq.w      loc_015A88
	move.b     #$9, $20(a0)
	move.w     #$ffab, d0
	jsr        ($160a).l
	addq.l     #$4, sp
	move.b     #$1, $3d(a0)
	move.w     #$0, $3e(a0)
	cmpi.b     #$c, $2c(a0)
	bcs.s      loc_015A5C
	move.b     #$2, $20(a6)

loc_015A5C:	; $015A5C
	bsr.w      Tails_Check_Screen_Boundaries
	bsr.w      Player_AnglePos
	tst.b      ($FFFFF664).w
	beq.s      loc_015A88
	bsr.w      sub_10BA2
	tst.w      d1
	bmi.w      Kill_Character
	movem.l    a4-a6, -(sp)
	bsr.w      heckLeftWallDist
	movem.l    (sp)+, a4-a6
	tst.w      d1
	bpl.s      loc_015A88
	sub.w      d1, $10(a0)

loc_015A88:	; $015A88
	rts

loc_015A8A:	; $015A8A
	move.b     ($FFFFF66A).w, d0
	btst       #$1, d0
	bne.w      loc_015B1A
	move.b     #$e, $1e(a0)
	move.b     #$7, $1f(a0)
	move.b     #$2, $20(a0)
	addq.w     #$1, $14(a0)
	move.b     #$0, $3d(a0)
	moveq      #$0, d0
	move.b     $3e(a0), d0
	add.w      d0, d0
	move.w     $15b08(pc, d0.w), $1c(a0)
	move.w     $1c(a0), d0
	subi.w     #$800, d0
	add.w      d0, d0
	andi.w     #$1f00, d0
	neg.w      d0
	addi.w     #$2000, d0
	lea        ($FFFFEE24).w, a1
	cmpa.w     #$b000, a0
	beq.s      loc_015AE2
	lea        ($FFFFEE28).w, a1

loc_015AE2:	; $015AE2
	move.w     d0, (a1)
	btst       #$0, $2a(a0)
	beq.s      loc_015AF0
	neg.w      $1c(a0)

loc_015AF0:	; $015AF0
	bset       #$2, $2a(a0)
	move.b     #$0, $20(a6)
	move.w     #$ffb6, d0
	jsr        ($160a).l
	bra.s      loc_015B62
	dc.w $0800,$0880,$0900,$0980,$0A00,$0A80,$0B00,$0B80
	dc.w $0C00

loc_015B1A:	; $015B1A
	tst.w      $3e(a0)
	beq.s      loc_015B32
	move.w     $3e(a0), d0
	lsr.w      #$5, d0
	sub.w      d0, $3e(a0)
	bcc.s      loc_015B32
	move.w     #$0, $3e(a0)

loc_015B32:	; $015B32
	move.b     ($FFFFF66B).w, d0
	andi.b     #$70, d0
	beq.w      loc_015B62
	move.w     #$900, $20(a0)
	move.w     #$ffab, d0
	jsr        ($160a).l
	addi.w     #$200, $3e(a0)
	cmpi.w     #$800, $3e(a0)
	bcs.s      loc_015B62
	move.w     #$800, $3e(a0)

loc_015B62:	; $015B62
	addq.l     #$4, sp
	cmpi.w     #$60, (a5)
	beq.s      loc_015B70
	bcc.s      loc_015B6E
	addq.w     #$4, (a5)

loc_015B6E:	; $015B6E
	subq.w     #$2, (a5)

loc_015B70:	; $015B70
	bsr.w      Tails_Check_Screen_Boundaries
	bsr.w      Player_AnglePos
	tst.b      ($FFFFF664).w
	beq.s      loc_015B9C
	bsr.w      sub_10BA2
	tst.w      d1
	bmi.w      Kill_Character
	movem.l    a4-a6, -(sp)
	bsr.w      heckLeftWallDist
	movem.l    (sp)+, a4-a6
	tst.w      d1
	bpl.s      loc_015B9C
	sub.w      d1, $10(a0)

loc_015B9C:	; $015B9C
	rts

Tails_SlopeResist:	; $015B9E
	move.b     $26(a0), d0
	addi.b     #$60, d0
	cmpi.b     #$c0, d0
	bcc.s      loc_015BD2
	move.b     $26(a0), d0
	jsr        ($1fd4).l
	muls.w     #$20, d0
	asr.l      #$8, d0
	tst.w      $1c(a0)
	beq.s      loc_015BD2
	bmi.s      loc_015BCE
	tst.w      d0
	beq.s      loc_015BCC
	add.w      d0, $1c(a0)

loc_015BCC:	; $015BCC
	rts

loc_015BCE:	; $015BCE
	add.w      d0, $1c(a0)

loc_015BD2:	; $015BD2
	rts

Tails_RollRepel:	; $015BD4
	move.b     $26(a0), d0
	addi.b     #$60, d0
	cmpi.b     #$c0, d0
	bcc.s      loc_015C0E
	move.b     $26(a0), d0
	jsr        ($1fd4).l
	muls.w     #$50, d0
	asr.l      #$8, d0
	tst.w      $1c(a0)
	bmi.s      loc_015C04
	tst.w      d0
	bpl.s      loc_015BFE
	asr.l      #$2, d0

loc_015BFE:	; $015BFE
	add.w      d0, $1c(a0)
	rts

loc_015C04:	; $015C04
	tst.w      d0
	bmi.s      loc_015C0A
	asr.l      #$2, d0

loc_015C0A:	; $015C0A
	add.w      d0, $1c(a0)

loc_015C0E:	; $015C0E
	rts

Tails_SlopeRepel:	; $015C10
	nop
	tst.b      $3c(a0)
	bne.s      loc_015C4A
	tst.w      $32(a0)
	bne.s      loc_015C4C
	move.b     $26(a0), d0
	addi.b     #$20, d0
	andi.b     #$c0, d0
	beq.s      loc_015C4A
	move.w     $1c(a0), d0
	bpl.s      loc_015C34
	neg.w      d0

loc_015C34:	; $015C34
	cmpi.w     #$280, d0
	bcc.s      loc_015C4A
	clr.w      $1c(a0)
	bset       #$1, $2a(a0)
	move.w     #$1e, $32(a0)

loc_015C4A:	; $015C4A
	rts

loc_015C4C:	; $015C4C
	subq.w     #$1, $32(a0)
	rts

Tails_JumpAngle:	; $015C52
	move.b     $26(a0), d0
	beq.s      loc_015C6C
	bpl.s      loc_015C62
	addq.b     #$2, d0
	bcc.s      loc_015C60
	moveq      #$0, d0

loc_015C60:	; $015C60
	bra.s      loc_015C68

loc_015C62:	; $015C62
	subq.b     #$2, d0
	bcc.s      loc_015C68
	moveq      #$0, d0

loc_015C68:	; $015C68
	move.b     d0, $26(a0)

loc_015C6C:	; $015C6C
	move.b     $27(a0), d0
	beq.s      loc_015CB0
	tst.w      $1c(a0)
	bmi.s      loc_015C90

loc_015C78:	; $015C78
	move.b     $31(a0), d1
	add.b      d1, d0
	bcc.s      loc_015C8E
	subq.b     #$1, $30(a0)
	bcc.s      loc_015C8E
	move.b     #$0, $30(a0)
	moveq      #$0, d0

loc_015C8E:	; $015C8E
	bra.s      loc_015CAC

loc_015C90:	; $015C90
	tst.b      $2d(a0)
	bmi.s      loc_015C78
	move.b     $31(a0), d1
	sub.b      d1, d0
	bcc.s      loc_015CAC
	subq.b     #$1, $30(a0)
	bcc.s      loc_015CAC
	move.b     #$0, $30(a0)
	moveq      #$0, d0

loc_015CAC:	; $015CAC
	move.b     d0, $27(a0)

loc_015CB0:	; $015CB0
	rts

Tails_DoLevelCollision:	; $015CB2
	move.l     ($FFFFF7B4).w, ($FFFFF796).w
	cmpi.b     #$c, $46(a0)
	beq.s      loc_015CC6
	move.l     ($FFFFF7B8).w, ($FFFFF796).w

loc_015CC6:	; $015CC6
	move.b     $47(a0), d5
	move.w     $18(a0), d1
	move.w     $1a(a0), d2
	jsr        ($226c).l
	subi.b     #$20, d0
	andi.b     #$c0, d0
	cmpi.b     #$40, d0
	beq.w      loc_015D94
	cmpi.b     #$80, d0
	beq.w      loc_015E10
	cmpi.b     #$c0, d0
	beq.w      loc_015E6C
	bsr.w      heckLeftWallDist
	tst.w      d1
	bpl.s      loc_015D0A
	sub.w      d1, $10(a0)
	move.w     #$0, $18(a0)

loc_015D0A:	; $015D0A
	bsr.w      heckRightWallDist
	tst.w      d1
	bpl.s      loc_015D1C
	add.w      d1, $10(a0)
	move.w     #$0, $18(a0)

loc_015D1C:	; $015D1C
	bsr.w      Sonic_CheckFloor
	tst.w      d1
	bpl.s      loc_015D92
	move.b     $1a(a0), d2
	addq.b     #$8, d2
	neg.b      d2
	cmp.b      d2, d1
	bge.s      loc_015D34
	cmp.b      d2, d0
	blt.s      loc_015D92

loc_015D34:	; $015D34
	add.w      d1, $14(a0)
	move.b     d3, $26(a0)
	move.b     d3, d0
	addi.b     #$20, d0
	andi.b     #$40, d0
	bne.s      loc_015D6C
	move.b     d3, d0
	addi.b     #$10, d0
	andi.b     #$20, d0
	beq.s      loc_015D5A
	asr.w      $1a(a0)
	bra.s      loc_015D80

loc_015D5A:	; $015D5A
	move.w     #$0, $1a(a0)
	move.w     $18(a0), $1c(a0)
	bsr.w      Tails_TouchFloor_Check_Spindash
	rts

loc_015D6C:	; $015D6C
	move.w     #$0, $18(a0)
	cmpi.w     #$fc0, $1a(a0)
	ble.s      loc_015D80
	move.w     #$fc0, $1a(a0)

loc_015D80:	; $015D80
	bsr.w      Tails_TouchFloor_Check_Spindash
	move.w     $1a(a0), $1c(a0)
	tst.b      d3
	bpl.s      loc_015D92
	neg.w      $1c(a0)

loc_015D92:	; $015D92
	rts

loc_015D94:	; $015D94
	bsr.w      heckLeftWallDist
	tst.w      d1
	bpl.s      loc_015DAC
	sub.w      d1, $10(a0)
	move.w     #$0, $18(a0)
	move.w     $1a(a0), $1c(a0)

loc_015DAC:	; $015DAC
	bsr.w      Sonic_CheckCeiling
	tst.w      d1
	bpl.s      loc_015DE2
	neg.w      d1
	cmpi.w     #$14, d1
	bcc.s      loc_015DCE
	add.w      d1, $14(a0)
	tst.w      $1a(a0)
	bpl.s      loc_015DCC
	move.w     #$0, $1a(a0)

loc_015DCC:	; $015DCC
	rts

loc_015DCE:	; $015DCE
	bsr.w      heckRightWallDist
	tst.w      d1
	bpl.s      loc_015DE0
	add.w      d1, $10(a0)
	move.w     #$0, $18(a0)

loc_015DE0:	; $015DE0
	rts

loc_015DE2:	; $015DE2
	tst.b      ($FFFFF7C9).w
	bne.s      loc_015DEE
	tst.w      $1a(a0)
	bmi.s      loc_015E0E

loc_015DEE:	; $015DEE
	bsr.w      Sonic_CheckFloor
	tst.w      d1
	bpl.s      loc_015E0E
	add.w      d1, $14(a0)
	move.b     d3, $26(a0)
	move.w     #$0, $1a(a0)
	move.w     $18(a0), $1c(a0)
	bsr.w      Tails_TouchFloor_Check_Spindash

loc_015E0E:	; $015E0E
	rts

loc_015E10:	; $015E10
	bsr.w      heckLeftWallDist
	tst.w      d1
	bpl.s      loc_015E22
	sub.w      d1, $10(a0)
	move.w     #$0, $18(a0)

loc_015E22:	; $015E22
	bsr.w      heckRightWallDist
	tst.w      d1
	bpl.s      loc_015E34
	add.w      d1, $10(a0)
	move.w     #$0, $18(a0)

loc_015E34:	; $015E34
	bsr.w      Sonic_CheckCeiling
	tst.w      d1
	bpl.s      loc_015E6A
	sub.w      d1, $14(a0)
	move.b     d3, d0
	addi.b     #$20, d0
	andi.b     #$40, d0
	bne.s      loc_015E54
	move.w     #$0, $1a(a0)
	rts

loc_015E54:	; $015E54
	move.b     d3, $26(a0)
	bsr.w      Tails_TouchFloor_Check_Spindash
	move.w     $1a(a0), $1c(a0)
	tst.b      d3
	bpl.s      loc_015E6A
	neg.w      $1c(a0)

loc_015E6A:	; $015E6A
	rts

loc_015E6C:	; $015E6C
	bsr.w      heckRightWallDist
	tst.w      d1
	bpl.s      loc_015E84
	add.w      d1, $10(a0)
	move.w     #$0, $18(a0)
	move.w     $1a(a0), $1c(a0)

loc_015E84:	; $015E84
	bsr.w      Sonic_CheckCeiling
	tst.w      d1
	bpl.s      loc_015E9E
	sub.w      d1, $14(a0)
	tst.w      $1a(a0)
	bpl.s      loc_015E9C
	move.w     #$0, $1a(a0)

loc_015E9C:	; $015E9C
	rts

loc_015E9E:	; $015E9E
	tst.b      ($FFFFF7C9).w
	bne.s      loc_015EAA
	tst.w      $1a(a0)
	bmi.s      loc_015ECA

loc_015EAA:	; $015EAA
	bsr.w      Sonic_CheckFloor
	tst.w      d1
	bpl.s      loc_015ECA
	add.w      d1, $14(a0)
	move.b     d3, $26(a0)
	move.w     #$0, $1a(a0)
	move.w     $18(a0), $1c(a0)
	bsr.w      Tails_TouchFloor_Check_Spindash

loc_015ECA:	; $015ECA
	rts

Tails_TouchFloor_Check_Spindash:	; $015ECC
	tst.b      $3d(a0)
	bne.s      loc_015F06
	move.b     #$0, $20(a0)

Tails_TouchFloor:	; $015ED8
	move.b     $1e(a0), d0
	move.b     $44(a0), $1e(a0)
	move.b     $45(a0), $1f(a0)
	btst       #$2, $2a(a0)
	beq.s      loc_015F06
	bclr       #$2, $2a(a0)
	move.b     #$0, $20(a0)
	sub.b      $44(a0), d0
	ext.w      d0
	add.w      d0, $14(a0)

loc_015F06:	; $015F06
	bclr       #$1, $2a(a0)
	bclr       #$5, $2a(a0)
	bclr       #$4, $2a(a0)
	move.b     #$0, $40(a0)
	move.w     #$0, ($FFFFF7D0).w
	move.b     #$0, $27(a0)
	move.b     #$0, $2d(a0)
	move.b     #$0, $30(a0)
	move.b     #$0, $39(a0)
	move.b     #$0, $2f(a0)
	rts
	tst.b      ($FFFFF73E).w
	beq.s      loc_015F5C
	lea        ($FFFFB000).w, a1
	clr.b      $2e(a1)
	bset       #$1, $2a(a1)
	clr.w      ($FFFFF73E).w

loc_015F5C:	; $015F5C
	jsr        ($1a5a4).l
	addi.w     #$30, $1a(a0)
	btst       #$6, $2a(a0)
	beq.s      loc_015F76
	subi.w     #$20, $1a(a0)

loc_015F76:	; $015F76
	cmpi.w     #$ff00, ($FFFFEE18).w
	bne.s      loc_015F86
	move.w     ($FFFFEEAA).w, d0
	and.w      d0, $14(a0)

loc_015F86:	; $015F86
	bsr.w      sub_16262
	bsr.w      Tails_Check_Screen_Boundaries
	bsr.w      Sonic_RecordPos
	bsr.w      sub_16356
	jmp        ($1a5ce).l

sub_16262:	; $015F9C
	tst.b      ($FFFFF665).w
	bne.s      loc_015FB2
	move.w     ($FFFFEE1A).w, d0
	addi.w     #$e0, d0
	cmp.w      $14(a0), d0
	blt.w      loc_015FF8

loc_015FB2:	; $015FB2
	movem.l    a4-a6, -(sp)
	bsr.w      Tails_DoLevelCollision
	movem.l    (sp)+, a4-a6
	btst       #$1, $2a(a0)
	bne.s      loc_015FF6
	moveq      #$0, d0
	move.w     d0, $1a(a0)
	move.w     d0, $18(a0)
	move.w     d0, $1c(a0)
	move.b     d0, $2e(a0)
	move.b     #$0, $20(a0)
	move.w     #$100, $8(a0)
	move.b     #$2, $5(a0)
	move.b     #$78, $34(a0)
	move.b     #$0, $3d(a0)

loc_015FF6:	; $015FF6
	rts

loc_015FF8:	; $015FF8
	jmp        ($11290).l
	tst.b      ($FFFFF73E).w
	beq.s      loc_016016
	lea        ($FFFFB000).w, a1
	clr.b      $2e(a1)
	bset       #$1, $2a(a1)
	clr.w      ($FFFFF73E).w

loc_016016:	; $016016
	bsr.w      sub_13230
	jsr        ($1a584).l
	bsr.w      Sonic_RecordPos
	bsr.w      sub_16356
	jmp        ($1a5ce).l
	tst.w      $3e(a0)
	beq.s      loc_016040
	subq.w     #$1, $3e(a0)
	bne.s      loc_016040
	move.w     #$1, ($FFFFFE02).w

loc_016040:	; $016040
	rts
	tst.w      ($FFFFEE04).w
	bne.s      loc_016054
	tst.w      ($FFFFEE06).w
	bne.s      loc_016054
	move.b     #$2, $5(a0)

loc_016054:	; $016054
	bsr.w      sub_16356
	jmp        ($1a5ce).l
	tst.b      ($FFFFF73E).w
	beq.s      loc_016076
	lea        ($FFFFB000).w, a1
	clr.b      $2e(a1)
	bset       #$1, $2a(a1)
	clr.w      ($FFFFF73E).w

loc_016076:	; $016076
	jsr        ($1a5a4).l
	addi.w     #$10, $1a(a0)
	bsr.w      Sonic_RecordPos
	bsr.w      sub_16356
	jmp        ($1a5ce).l

sub_16356:	; $016090
	tst.w      ($FFFFFFD8).w
	bne.s      loc_01609C
	bsr.s      nimate_Tails
	bra.w      Tails_Load_PLC

loc_01609C:	; $01609C
	bsr.w      nimate_Tails2P
	bra.w      Tails2P_Load_PLC

nimate_Tails:	; $0160A4
	lea        ($162e4).l, a1

nimate_Tails_Part2:	; $0160AA
	moveq      #$0, d0
	move.b     $20(a0), d0
	cmp.b      $21(a0), d0
	beq.s      loc_0160CC
	move.b     d0, $21(a0)
	move.b     #$0, $23(a0)
	move.b     #$0, $24(a0)
	bclr       #$5, $2a(a0)

loc_0160CC:	; $0160CC
	add.w      d0, d0
	adda.w     (a1, d0.w), a1
	move.b     (a1), d0
	bmi.s      loc_01613C
	move.b     $2a(a0), d1
	andi.b     #$1, d1
	andi.b     #$fc, $4(a0)
	or.b       d1, $4(a0)
	subq.b     #$1, $24(a0)
	bpl.s      loc_01610A
	move.b     d0, $24(a0)

sub_163B8:	; $0160F2
	moveq      #$0, d1
	move.b     $23(a0), d1
	move.b     $1(a1, d1.w), d0
	cmpi.b     #$f0, d0
	bcc.s      loc_01610C

loc_016102:	; $016102
	move.b     d0, $22(a0)
	addq.b     #$1, $23(a0)

loc_01610A:	; $01610A
	rts

loc_01610C:	; $01610C
	addq.b     #$1, d0
	bne.s      loc_01611C
	move.b     #$0, $23(a0)
	move.b     $1(a1), d0
	bra.s      loc_016102

loc_01611C:	; $01611C
	addq.b     #$1, d0
	bne.s      loc_016130
	move.b     $2(a1, d1.w), d0
	sub.b      d0, $23(a0)
	sub.b      d0, d1
	move.b     $1(a1, d1.w), d0
	bra.s      loc_016102

loc_016130:	; $016130
	addq.b     #$1, d0
	bne.s      loc_01613A
	move.b     $2(a1, d1.w), $20(a0)

loc_01613A:	; $01613A
	rts

loc_01613C:	; $01613C
	addq.b     #$1, d0
	bne.w      loc_01620A
	moveq      #$0, d0
	tst.b      $2d(a0)
	bmi.w      nim_Tumble
	move.b     $27(a0), d0
	bne.w      nim_Tumble
	moveq      #$0, d1
	move.b     $26(a0), d0
	bmi.s      loc_016160
	beq.s      loc_016160
	subq.b     #$1, d0

loc_016160:	; $016160
	move.b     $2a(a0), d2
	andi.b     #$1, d2
	bne.s      loc_01616C
	not.b      d0

loc_01616C:	; $01616C
	addi.b     #$10, d0
	bpl.s      loc_016174
	moveq      #$3, d1

loc_016174:	; $016174
	andi.b     #$fc, $4(a0)
	eor.b      d1, d2
	or.b       d2, $4(a0)
	btst       #$5, $2a(a0)
	bne.w      loc_016256
	lsr.b      #$4, d0
	andi.b     #$6, d0
	move.w     $1c(a0), d2
	bpl.s      loc_016198
	neg.w      d2

loc_016198:	; $016198
	tst.b      $2b(a0)
	bpl.w      loc_0161A2
	add.w      d2, d2

loc_0161A2:	; $0161A2
	move.b     d0, d3
	add.b      d3, d3
	add.b      d3, d3
	lea        ($16336).l, a1
	cmpi.w     #$600, d2
	bcs.s      loc_0161CC
	lea        ($16340).l, a1
	move.b     d0, d3
	add.b      d3, d3
	cmpi.w     #$700, d2
	bcs.s      loc_0161CC
	lea        ($16430).l, a1
	move.b     d0, d3

loc_0161CC:	; $0161CC
	moveq      #$0, d1
	move.b     $23(a0), d1
	move.b     $1(a1, d1.w), d0
	cmpi.b     #$ff, d0
	bne.s      loc_0161E6
	move.b     #$0, $23(a0)
	move.b     $1(a1), d0

loc_0161E6:	; $0161E6
	move.b     d0, $22(a0)
	add.b      d3, $22(a0)
	subq.b     #$1, $24(a0)
	bpl.s      loc_016208
	neg.w      d2
	addi.w     #$800, d2
	bpl.s      loc_0161FE
	moveq      #$0, d2

loc_0161FE:	; $0161FE
	lsr.w      #$8, d2
	move.b     d2, $24(a0)
	addq.b     #$1, $23(a0)

loc_016208:	; $016208
	rts

loc_01620A:	; $01620A
	subq.b     #$1, $24(a0)
	bpl.w      loc_01610A
	addq.b     #$1, d0
	bne.s      loc_016290
	move.w     $1c(a0), d2
	bpl.s      loc_01621E
	neg.w      d2

loc_01621E:	; $01621E
	lea        ($1634f).l, a1
	cmpi.w     #$600, d2
	bcc.s      loc_016230
	lea        ($1634a).l, a1

loc_016230:	; $016230
	neg.w      d2
	addi.w     #$400, d2
	bpl.s      loc_01623A
	moveq      #$0, d2

loc_01623A:	; $01623A
	lsr.w      #$8, d2
	move.b     d2, $24(a0)
	move.b     $2a(a0), d1
	andi.b     #$1, d1
	andi.b     #$fc, $4(a0)
	or.b       d1, $4(a0)
	bra.w      sub_163B8

loc_016256:	; $016256
	subq.b     #$1, $24(a0)
	bpl.w      loc_01610A
	move.w     $1c(a0), d2
	bmi.s      loc_016266
	neg.w      d2

loc_016266:	; $016266
	addi.w     #$800, d2
	bpl.s      loc_01626E
	moveq      #$0, d2

loc_01626E:	; $01626E
	lsr.w      #$6, d2
	move.b     d2, $24(a0)
	lea        ($16354).l, a1
	move.b     $2a(a0), d1
	andi.b     #$1, d1
	andi.b     #$fc, $4(a0)
	or.b       d1, $4(a0)
	bra.w      sub_163B8

loc_016290:	; $016290
	move.w     $18(a2), d1
	move.w     $1a(a2), d2
	jsr        ($226c).l
	moveq      #$0, d1
	move.b     $2a(a0), d2
	andi.b     #$1, d2
	bne.s      loc_0162AE
	not.b      d0
	bra.s      loc_0162B2

loc_0162AE:	; $0162AE
	addi.b     #$80, d0

loc_0162B2:	; $0162B2
	addi.b     #$10, d0
	bpl.s      loc_0162BA
	moveq      #$3, d1

loc_0162BA:	; $0162BA
	andi.b     #$fc, $4(a0)
	eor.b      d1, d2
	or.b       d2, $4(a0)
	lsr.b      #$3, d0
	andi.b     #$c, d0
	move.b     d0, d3
	lea        ($169b4).l, a1
	move.b     #$3, $24(a0)
	bsr.w      sub_163B8
	add.b      d3, $22(a0)
	rts

niTails:	; $0162E4
	dc.w $0052,$005C,$0066,$006B,$0070,$007A,$00B8,$00D0
	dc.w $00D3,$00D6,$00DB,$00DE,$00E1,$00E5,$00EC,$00EF
	dc.w $00F9,$0108,$010C,$0112,$0117,$011A,$0121,$0124
	dc.w $0127,$012A,$012E,$0131,$0135,$0138,$0142,$014C
	dc.w $0156,$0159,$015C,$015F,$0162,$0166,$016D,$0174
	dc.w $0178,$FF01,$0203,$0405,$0607,$08FF,$FF21,$2223
	dc.w $24FF,$FFFF,$FFFF,$0196,$9798,$FF00,$9697,$98FF
	dc.w $FDA9,$AAAB,$ACFF,$FFFF,$FFFF,$07AD,$ADAD,$ADAD
	dc.w $ADAD,$ADAD,$ADAF,$AEAD,$ADAD,$ADAD,$ADAD,$ADAF
	dc.w $AEAD,$ADAD,$ADAD,$ADAD,$ADAD,$B1B1,$B1B1,$B1B1
	dc.w $B1B1,$B1B1,$B1B1,$B1B1,$B1B1,$B2B3,$B4B3,$B4B3
	dc.w $B4B3,$B4B3,$B4B2,$FE1C,$099A,$9A9B,$9B9A,$9A9B
	dc.w $9B9A,$9A9B,$9B9A,$9A9B,$9B9A,$9A9B,$9B9A,$9BFF
	dc.w $3FB0,$FF3F,$99FF,$0086,$8788,$FF3F,$82FF,$0F8D
	dc.w $FF09,$A49B,$FF03,$8E8F,$8E8F,$FD00,$09B5,$FF09
	dc.w $B5B6,$B7B8,$B9BA,$BBBC,$FF03,$8B8C,$8B8C,$8B8C
	dc.w $8B8C,$8B8C,$8B8C,$FD00,$019D,$9EFF,$0F01,$0203
	dc.w $FE01,$0FA5,$A6FE,$0113,$91FF,$0B9F,$9F03,$04FD
	dc.w $0020,$9CFF,$2F9C,$FF03,$9CFF,$09CB,$CCFF,$408A
	dc.w $FF09,$898A,$FF77,$00FF,$0301,$0203,$0405,$0607
	dc.w $08FF,$0301,$0203,$0405,$0607,$08FF,$FFC3,$C4FF
	dc.w $FFFF,$FFFF,$FFFF,$1FA0,$FF1F,$A0FF,$1FA2,$FF1F
	dc.w $A1FF,$0BA3,$A4FF,$07BD,$BEBF,$C0C1,$FF03,$BDBE
	dc.w $BFC0,$C1FF,$04CF,$D0FF,$0BC2,$CDCE,$FF00

Tails_Tail_Load_PLC:	; $016462
	moveq      #$0, d0
	move.b     $22(a0), d0
	cmp.b      ($FFFFF7DF).w, d0
	beq.s      loc_0164E4
	move.b     d0, ($FFFFF7DF).w
	lea        ($344d74).l, a2
	add.w      d0, d0
	adda.w     (a2, d0.w), a2
	move.w     (a2)+, d5
	subq.w     #$1, d5
	bmi.s      loc_0164E4
	move.w     #$d600, d4
	move.l     #$336620, d6
	bra.s      loc_0164BC

Tails_Load_PLC:	; $016490
	moveq      #$0, d0
	move.b     $22(a0), d0

Tails_Load_PLC2:	; $016496
	cmp.b      ($FFFFF7DE).w, d0
	beq.s      loc_0164E4
	move.b     d0, ($FFFFF7DE).w
	lea        ($344456).l, a2
	add.w      d0, d0
	adda.w     (a2, d0.w), a2
	move.w     (a2)+, d5
	subq.w     #$1, d5
	bmi.s      loc_0164E4
	move.w     #$d400, d4
	move.l     #$3200e0, d6

loc_0164BC:	; $0164BC
	moveq      #$0, d1
	move.w     (a2)+, d1
	move.w     d1, d3
	lsr.w      #$8, d3
	andi.w     #$f0, d3
	addi.w     #$10, d3
	andi.w     #$fff, d1
	lsl.l      #$5, d1
	add.l      d6, d1
	move.w     d4, d2
	add.w      d3, d4
	add.w      d3, d4
	jsr        ($17b0).l
	dbf        d5, loc_0164BC

loc_0164E4:	; $0164E4
	rts

nimate_Tails2P:	; $0164E6
	lea        ($16776).l, a1

nimate_Tails_Tail2P:	; $0164EC
	moveq      #$0, d0
	move.b     $20(a0), d0
	cmp.b      $21(a0), d0
	beq.s      loc_01650E
	move.b     d0, $21(a0)
	move.b     #$0, $23(a0)
	move.b     #$0, $24(a0)
	bclr       #$5, $2a(a0)

loc_01650E:	; $01650E
	add.w      d0, d0
	adda.w     (a1, d0.w), a1
	move.b     (a1), d0
	bmi.s      loc_01657E
	move.b     $2a(a0), d1
	andi.b     #$1, d1
	andi.b     #$fc, $4(a0)
	or.b       d1, $4(a0)
	subq.b     #$1, $24(a0)
	bpl.s      loc_01654C
	move.b     d0, $24(a0)

sub_167FA:	; $016534
	moveq      #$0, d1
	move.b     $23(a0), d1
	move.b     $1(a1, d1.w), d0
	cmpi.b     #$f0, d0
	bcc.s      loc_01654E

loc_016544:	; $016544
	move.b     d0, $22(a0)
	addq.b     #$1, $23(a0)

loc_01654C:	; $01654C
	rts

loc_01654E:	; $01654E
	addq.b     #$1, d0
	bne.s      loc_01655E
	move.b     #$0, $23(a0)
	move.b     $1(a1), d0
	bra.s      loc_016544

loc_01655E:	; $01655E
	addq.b     #$1, d0
	bne.s      loc_016572
	move.b     $2(a1, d1.w), d0
	sub.b      d0, $23(a0)
	sub.b      d0, d1
	move.b     $1(a1, d1.w), d0
	bra.s      loc_016544

loc_016572:	; $016572
	addq.b     #$1, d0
	bne.s      loc_01657C
	move.b     $2(a1, d1.w), $20(a0)

loc_01657C:	; $01657C
	rts

loc_01657E:	; $01657E
	addq.b     #$1, d0
	bne.w      loc_016698
	moveq      #$0, d0
	move.b     $27(a0), d0
	bne.w      loc_016632
	moveq      #$0, d1
	move.b     $26(a0), d0
	bmi.s      loc_01659A
	beq.s      loc_01659A
	subq.b     #$1, d0

loc_01659A:	; $01659A
	move.b     $2a(a0), d2
	andi.b     #$1, d2
	bne.s      loc_0165A6
	not.b      d0

loc_0165A6:	; $0165A6
	addi.b     #$10, d0
	bpl.s      loc_0165AE
	moveq      #$3, d1

loc_0165AE:	; $0165AE
	andi.b     #$fc, $4(a0)
	eor.b      d1, d2
	or.b       d2, $4(a0)
	btst       #$5, $2a(a0)
	bne.w      loc_0166E4
	lsr.b      #$5, d0
	andi.b     #$3, d0
	move.w     $1c(a0), d2
	bpl.s      loc_0165D2
	neg.w      d2

loc_0165D2:	; $0165D2
	tst.b      $2b(a0)
	bpl.w      loc_0165DC
	add.w      d2, d2

loc_0165DC:	; $0165DC
	move.b     d0, d3
	lea        ($167be).l, a1
	cmpi.w     #$600, d2
	bcc.s      loc_0165F2
	lea        ($167b8).l, a1
	add.b      d0, d0

loc_0165F2:	; $0165F2
	add.b      d0, d3
	moveq      #$0, d1
	move.b     $23(a0), d1
	move.b     $1(a1, d1.w), d0
	cmpi.b     #$ff, d0
	bne.s      loc_01660E
	move.b     #$0, $23(a0)
	move.b     $1(a1), d0

loc_01660E:	; $01660E
	move.b     d0, $22(a0)
	add.b      d3, $22(a0)
	subq.b     #$1, $24(a0)
	bpl.s      loc_016630
	neg.w      d2
	addi.w     #$800, d2
	bpl.s      loc_016626
	moveq      #$0, d2

loc_016626:	; $016626
	lsr.w      #$8, d2
	move.b     d2, $24(a0)
	addq.b     #$1, $23(a0)

loc_016630:	; $016630
	rts

loc_016632:	; $016632
	move.b     $27(a0), d0
	moveq      #$0, d1
	move.b     $2a(a0), d2
	andi.b     #$1, d2
	bne.s      loc_016660
	andi.b     #$fc, $4(a0)
	addi.b     #$16, d0
	divu.w     #$2c, d0
	addi.b     #$15, d0
	move.b     d0, $22(a0)
	move.b     #$0, $24(a0)
	rts

loc_016660:	; $016660
	andi.b     #$fc, $4(a0)
	tst.b      $2d(a0)
	bpl.s      loc_016678
	ori.b      #$1, $4(a0)
	addi.b     #$16, d0
	bra.s      loc_016684

loc_016678:	; $016678
	ori.b      #$3, $4(a0)
	neg.b      d0
	addi.b     #$9a, d0

loc_016684:	; $016684
	divu.w     #$2c, d0
	addi.b     #$15, d0
	move.b     d0, $22(a0)
	move.b     #$0, $24(a0)
	rts

loc_016698:	; $016698
	subq.b     #$1, $24(a0)
	bpl.w      loc_01654C
	addq.b     #$1, d0
	bne.s      loc_01671E
	move.w     $1c(a0), d2
	bpl.s      loc_0166AC
	neg.w      d2

loc_0166AC:	; $0166AC
	lea        ($167c9).l, a1
	cmpi.w     #$600, d2
	bcc.s      loc_0166BE
	lea        ($167c4).l, a1

loc_0166BE:	; $0166BE
	neg.w      d2
	addi.w     #$400, d2
	bpl.s      loc_0166C8
	moveq      #$0, d2

loc_0166C8:	; $0166C8
	lsr.w      #$8, d2
	move.b     d2, $24(a0)
	move.b     $2a(a0), d1
	andi.b     #$1, d1
	andi.b     #$fc, $4(a0)
	or.b       d1, $4(a0)
	bra.w      sub_167FA

loc_0166E4:	; $0166E4
	subq.b     #$1, $24(a0)
	bpl.w      loc_01654C
	move.w     $1c(a0), d2
	bmi.s      loc_0166F4
	neg.w      d2

loc_0166F4:	; $0166F4
	addi.w     #$800, d2
	bpl.s      loc_0166FC
	moveq      #$0, d2

loc_0166FC:	; $0166FC
	lsr.w      #$6, d2
	move.b     d2, $24(a0)
	lea        ($167ce).l, a1
	move.b     $2a(a0), d1
	andi.b     #$1, d1
	andi.b     #$fc, $4(a0)
	or.b       d1, $4(a0)
	bra.w      sub_167FA

loc_01671E:	; $01671E
	move.w     $18(a2), d1
	move.w     $1a(a2), d2
	jsr        ($226c).l
	moveq      #$0, d1
	move.b     $2a(a0), d2
	andi.b     #$1, d2
	bne.s      loc_01673C
	not.b      d0
	bra.s      loc_016740

loc_01673C:	; $01673C
	addi.b     #$80, d0

loc_016740:	; $016740
	addi.b     #$10, d0
	bpl.s      loc_016748
	moveq      #$3, d1

loc_016748:	; $016748
	andi.b     #$fc, $4(a0)
	eor.b      d1, d2
	or.b       d2, $4(a0)
	lsr.b      #$5, d0
	andi.b     #$3, d0
	move.b     d0, d3
	add.b      d0, d0
	add.b      d0, d3
	lea        ($16ac4).l, a1
	move.b     #$3, $24(a0)
	bsr.w      sub_167FA
	add.b      d3, $22(a0)
	rts

niTails2P:	; $016776
	dc.w $0042,$0048,$004E,$0053,$0058,$005E,$005E,$005E
	dc.w $0079,$007C,$005E,$005E,$005E,$0080,$0087,$008A
	dc.w $008D,$0091,$0094,$0097,$009A,$009D,$00A0,$00A3
	dc.w $00A6,$00A9,$00A9,$00AC,$00AF,$00B2,$00B5,$00B8
	dc.w $00BE,$FF01,$0203,$02FF,$FF0D,$0EFF,$FFFF,$0128
	dc.w $292A,$FF01,$2829,$2AFF,$FD25,$26FF,$FFFF,$071B
	dc.w $1B1B,$1B1B,$1B1B,$1B1C,$1C1C,$1C1C,$1C1D,$1E1D
	dc.w $1E1D,$1E1D,$1E1D,$1EFE,$1005,$2BFF,$0023,$24FF
	dc.w $0522,$2222,$22FD,$0007,$15FF,$0715,$FF2F,$15FD
	dc.w $0001,$15FF,$0F1F,$FF0F,$1FFF,$1315,$FF0B,$15FF
	dc.w $2020,$FF20,$20FF,$2020,$FF40,$21FF,$0921,$FF77
	dc.w $00FF,$031B,$FF03,$1BFF,$FF0D,$0EFF,$FFFF,$012C
	dc.w $2DFF

Tails2P_Tail_Load_PLC:	; $016838
	moveq      #$0, d0
	move.b     $22(a0), d0
	lea        ($1c5912).l, a2
	add.w      d0, d0
	adda.w     (a2, d0.w), a2
	move.w     (a2)+, d5
	subq.w     #$1, d5
	bmi.s      loc_0168BA
	move.l     #$33d5e0, d6
	move.w     #$d600, d4
	cmpa.w     #$cc0a, a0
	beq.s      loc_016892
	move.w     #$d200, d4
	bra.s      loc_016892

Tails2P_Load_PLC:	; $016866
	moveq      #$0, d0
	move.b     $22(a0), d0
	lea        ($1c5804).l, a2
	add.w      d0, d0
	adda.w     (a2, d0.w), a2
	move.w     (a2)+, d5
	subq.w     #$1, d5
	bmi.s      loc_0168BA
	move.l     #$33a840, d6
	move.w     #$d000, d4
	cmpa.w     #$b000, a0
	beq.s      loc_016892
	move.w     #$d400, d4

loc_016892:	; $016892
	moveq      #$0, d1
	move.w     (a2)+, d1
	move.w     d1, d3
	lsr.w      #$8, d3
	andi.w     #$f0, d3
	addi.w     #$10, d3
	andi.w     #$fff, d1
	lsl.l      #$5, d1
	add.l      d6, d1
	move.w     d4, d2
	add.w      d3, d4
	add.w      d3, d4
	jsr        ($17b0).l
	dbf        d5, loc_016892

loc_0168BA:	; $0168BA
	rts

Obj_Tails_Tail:	; $0168BC
	move.l     #$344bb8, $c(a0)
	move.w     #$6b0, $a(a0)
	move.w     #$100, $8(a0)
	move.b     #$18, $7(a0)
	move.b     #$18, $6(a0)
	move.b     #$4, $4(a0)
	move.l     #$168e8, (a0)

Obj_Tails_Tail_Main:	; $0168E8
	movea.w    $30(a0), a2
	move.b     $26(a2), $26(a0)
	move.b     $2a(a2), $2a(a0)
	move.w     $10(a2), $10(a0)
	move.w     $14(a2), $14(a0)
	move.w     $8(a2), $8(a0)
	andi.w     #$7fff, $a(a0)
	tst.w      $a(a2)
	bpl.s      loc_01691C
	ori.w      #$8000, $a(a0)

loc_01691C:	; $01691C
	moveq      #$0, d0
	move.b     $20(a2), d0
	btst       #$5, $2a(a2)
	beq.s      loc_016932
	tst.b      ($FFFFF7C9).w
	bne.s      loc_016932
	moveq      #$4, d0

loc_016932:	; $016932
	cmp.b      $34(a0), d0
	beq.s      loc_016942
	move.b     d0, $34(a0)
	move.b     $16956(pc, d0.w), $20(a0)

loc_016942:	; $016942
	lea        ($16988).l, a1
	bsr.w      nimate_Tails_Part2
	bsr.w      Tails_Tail_Load_PLC
	jmp        ($1a5ce).l

Obj_Tails_Tail_AniSelection:	; $016956
	dc.w $0000,$0303,$0901,$0002,$0107,$0000,$0008,$0000
	dc.w $0000,$0000,$0A00,$0000,$0000,$0000,$0000,$0000
	dc.w $0B0C,$0B0C,$0B00,$0000,$0000,$0000,$0000,$0000
	dc.w $0000

niTails_Tail:	; $016988
	dc.w $001A,$001D,$0024,$002C,$0032,$0038,$003E,$0044
	dc.w $004A,$0050,$0056,$005C,$0060,$2000,$FF07,$2223
	dc.w $2425,$26FF,$0322,$2324,$2526,$FD01,$FC05,$0607
	dc.w $08FF,$0309,$0A0B,$0CFF,$030D,$0E0F,$10FF,$0311
	dc.w $1213,$14FF,$0201,$0203,$04FF,$021A,$1B1C,$1DFF
	dc.w $091E,$1F20,$21FF,$0929,$2A2B,$2CFF,$0127,$28FF
	dc.w $0027,$28FF

Obj_Tails2P_Tail:	; $0169EC
	move.l     #$1c576a, $c(a0)
	move.w     #$6b0, $a(a0)
	cmpa.w     #$cc0a, a0
	beq.s      loc_016A06
	move.w     #$690, $a(a0)

loc_016A06:	; $016A06
	move.w     #$100, $8(a0)
	move.b     #$18, $7(a0)
	move.b     #$18, $6(a0)
	move.b     #$4, $4(a0)
	move.l     #$16a24, (a0)
	movea.w    $30(a0), a2
	move.b     $26(a2), $26(a0)
	move.b     $2a(a2), $2a(a0)
	move.w     $10(a2), $10(a0)
	move.w     $14(a2), $14(a0)
	move.w     $8(a2), $8(a0)
	andi.w     #$7fff, $a(a0)
	tst.w      $a(a2)
	bpl.s      loc_016A58
	ori.w      #$8000, $a(a0)

loc_016A58:	; $016A58
	moveq      #$0, d0
	move.b     $20(a2), d0
	btst       #$5, $2a(a2)
	beq.s      loc_016A6E
	cmpi.b     #$5, d0
	beq.s      loc_016A6E
	moveq      #$4, d0

loc_016A6E:	; $016A6E
	cmp.b      $34(a0), d0
	beq.s      loc_016A7E
	move.b     d0, $34(a0)
	move.b     $16a92(pc, d0.w), $20(a0)

loc_016A7E:	; $016A7E
	lea        ($16ab4).l, a1
	bsr.w      nimate_Tails_Tail2P
	bsr.w      Tails2P_Tail_Load_PLC
	jmp        ($1a5ce).l

yte_16D58:	; $016A92
	dc.w $0000,$0303,$0001,$0101,$0100,$0101,$0100,$0000
	dc.w $0000,$0000,$0000,$0000,$0000,$0000,$0000,$0000
	dc.w $0000

niTails2P_Tail:	; $016AB4
	dc.w $0008,$000B,$000B,$0010,$2000,$FF07,$0102,$03FF
	dc.w $FC04,$0506,$FF00

Obj_MGZ2_BossTransition:	; $016ACA
	cmpi.w     #$2, ($FFFFFF08).w
	beq.w      loc_016BC2
	move.w     ($FFFFEE78).w, d0
	addi.w     #$40, d0
	move.w     d0, $10(a0)
	move.w     ($FFFFEE7C).w, d0
	addi.w     #$100, d0
	move.w     d0, $14(a0)
	lea        ($FFFFB04A).w, a1
	tst.b      $4(a1)
	bmi.s      loc_016B1A
	move.w     $10(a0), $10(a1)
	move.w     $14(a0), $14(a1)
	subq.w     #$1, $14(a1)
	move.l     #$140ec, ($FFFFB04A).w
	move.w     #$12, ($FFFFF708).w
	move.w     #$0, ($FFFFF73E).w

loc_016B1A:	; $016B1A
	move.w     #$168, $30(a0)
	move.l     #$16b26, (a0)
	subq.w     #$1, $30(a0)
	bne.s      loc_016B32
	move.l     #$16b32, (a0)

loc_016B32:	; $016B32
	tst.b      ($FFFFF73E).w
	bne.s      loc_016B76
	lea        ($FFFFB000).w, a1
	move.w     $14(a0), d0
	cmp.w      $14(a1), d0
	bcc.s      loc_016B76
	move.w     d0, $14(a1)
	move.w     #$0, $18(a1)
	move.w     #$0, $1a(a1)
	move.w     #$0, $1c(a1)
	move.b     #$0, $3d(a1)
	cmpi.w     #$14, ($FFFFF708).w
	bcs.s      loc_016B70
	move.w     $10(a1), $10(a0)

loc_016B70:	; $016B70
	move.b     #$2, $5(a1)

loc_016B76:	; $016B76
	tst.b      ($FFFFB004).w
	bmi.s      loc_016BC0
	cmpi.b     #$2, ($FFFFB005).w
	bne.s      loc_016BC0
	lea        ($FFFFB04A).w, a1
	move.w     $14(a0), d0
	cmp.w      $14(a1), d0
	bcc.s      loc_016BC0
	move.w     #$12, ($FFFFF708).w
	tst.w      $30(a0)
	bne.s      loc_016BC0
	move.w     d0, $14(a1)
	move.b     #$2, $5(a1)
	move.b     #$0, $2e(a1)
	move.b     #$0, $3d(a1)
	move.w     $10(a0), $10(a1)
	move.w     #$14, ($FFFFF708).w

loc_016BC0:	; $016BC0
	rts

loc_016BC2:	; $016BC2
	move.w     ($FFFFEE78).w, d0
	addi.w     #$40, d0
	move.w     d0, $10(a0)
	move.w     ($FFFFEE7C).w, d0
	addi.w     #$100, d0
	move.w     d0, $14(a0)
	move.w     #$168, $30(a0)
	move.l     #$16be6, (a0)
	subq.w     #$1, $30(a0)
	bne.s      loc_016BFC
	move.l     #$16bfc, (a0)
	lea        ($FFFFB000).w, a1
	move.w     $10(a0), $10(a1)

loc_016BFC:	; $016BFC
	lea        ($FFFFB000).w, a1
	move.w     $14(a0), d0
	cmp.w      $14(a1), d0
	bcc.s      loc_016C34
	move.w     d0, $14(a1)
	addq.w     #$8, $14(a1)
	tst.w      $30(a0)
	bne.s      loc_016C34
	move.w     d0, $14(a1)
	move.b     #$2, $5(a1)
	move.b     #$0, $2e(a1)
	move.b     #$0, $3d(a1)
	move.w     #$1a, ($FFFFF708).w

loc_016C34:	; $016C34
	rts

Obj_AirCountdown:	; $016C36
	lea        ($FFFFF760).w, a4
	lea        ($FFFFEE2C).w, a5
	lea        ($FFFFCC54).w, a6
