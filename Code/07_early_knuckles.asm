; ============================================================================
; EARLY KNUCKLES OBJECT ($016C42-$018284): Infinite Tails-Flap / $400 Glide Hybrid, $600/$700 Jump, Unique Anims, $100000 Art
; ROM Range: $016C42 - $018284
; ============================================================================


Obj_Knuckles_Early:	; $016C42
	tst.w      ($FFFFFE08).w
	beq.s      loc_016C80
	cmpi.b     #$1, ($FFFFFE09).w
	beq.s      loc_016C7A
	btst       #$4, ($FFFFF605).w
	beq.s      loc_016C5E
	move.w     #$0, ($FFFFFE08).w

loc_016C5E:	; $016C5E
	addq.b     #$1, $22(a0)
	cmpi.b     #$fa, $22(a0)
	bcs.s      loc_016C70
	move.b     #$0, $22(a0)

loc_016C70:	; $016C70
	bsr.w      Knuckles_Load_PLC_Early
	jmp        ($1a5ce).l

loc_016C7A:	; $016C7A
	jmp        ($5ca74).l

loc_016C80:	; $016C80
	moveq      #$0, d0
	move.b     $5(a0), d0
	move.w     $16c8e(pc, d0.w), d1
	jmp        $16c8e(pc, d1.w)

Knuckles_RoutineIndex:	; $016C8E
	dc.w $000E,$00D0,$1036,$10F2,$1124,$1138,$1154

Knuckles_Init:	; $016C9C
	addq.b     #$2, $5(a0)
	move.b     #$13, $1e(a0)
	move.b     #$9, $1f(a0)
	move.b     #$13, $44(a0)
	move.b     #$9, $45(a0)
	move.l     #$11fd40, $c(a0)
	move.w     #$100, $8(a0)
	move.b     #$18, $7(a0)
	move.b     #$18, $6(a0)
	move.b     #$4, $4(a0)
	move.b     #$2, $38(a0)
	move.w     #$600, (a4)
	move.w     #$c, $2(a4)
	move.w     #$80, $4(a4)
	tst.b      ($FFFFFE2A).w
	bne.s      loc_016D26
	move.w     #$680, $a(a0)
	move.b     #$c, $46(a0)
	move.b     #$d, $47(a0)
	cmpi.b     #$2, ($FFFFFE48).w
	beq.s      loc_016D26
	move.w     $10(a0), ($FFFFFE2E).w
	move.w     $14(a0), ($FFFFFE30).w
	move.w     $a(a0), ($FFFFFE38).w
	move.w     $46(a0), ($FFFFFE3A).w

loc_016D26:	; $016D26
	move.b     #$0, $30(a0)
	move.b     #$4, $31(a0)
	move.b     #$0, ($FFFFFE19).w
	move.b     #$1e, $2c(a0)
	subi.w     #$20, $10(a0)
	addi.w     #$4, $14(a0)
	jsr        ($11c0e).l
	addi.w     #$20, $10(a0)
	subi.w     #$4, $14(a0)
	rts

Knuckles_Control:	; $016D5E
	tst.w      ($FFFFFFFA).w
	beq.s      loc_016D86
	btst       #$4, ($FFFFF605).w
	beq.s      loc_016D86
	move.w     #$1, ($FFFFFE08).w
	clr.b      ($FFFFF7CA).w
	btst       #$5, ($FFFFF604).w
	beq.s      loc_016D84
	move.w     #$2, ($FFFFFE08).w

loc_016D84:	; $016D84
	rts

loc_016D86:	; $016D86
	tst.b      ($FFFFF7CA).w
	bne.s      loc_016D92
	move.w     ($FFFFF604).w, ($FFFFF602).w

loc_016D92:	; $016D92
	btst       #$0, $2e(a0)
	beq.s      loc_016DA2
	move.b     #$0, $2f(a0)
	bra.s      loc_016DBC

loc_016DA2:	; $016DA2
	movem.l    a4-a6, -(sp)
	moveq      #$0, d0
	move.b     $2a(a0), d0
	andi.w     #$6, d0
	move.w     $16e16(pc, d0.w), d1
	jsr        $16e16(pc, d1.w)
	movem.l    (sp)+, a4-a6

loc_016DBC:	; $016DBC
	cmpi.w     #$ff00, ($FFFFEE18).w
	bne.s      loc_016DCC
	move.w     ($FFFFEEAA).w, d0
	and.w      d0, $14(a0)

loc_016DCC:	; $016DCC
	bsr.s      loc_016E1E
	bsr.w      Sonic_RecordPos
	bsr.w      Knuckles_Water
	move.b     ($FFFFF768).w, $3a(a0)
	move.b     ($FFFFF76A).w, $3b(a0)
	tst.b      ($FFFFF7C8).w
	beq.s      loc_016DF4
	tst.b      $20(a0)
	bne.s      loc_016DF4
	move.b     $21(a0), $20(a0)

loc_016DF4:	; $016DF4
	btst       #$1, $2e(a0)
	bne.s      loc_016E04
	bsr.w      loc_017E1C
	bsr.w      Knuckles_Load_PLC_Early

loc_016E04:	; $016E04
	move.b     $2e(a0), d0
	andi.b     #$a0, d0
	bne.s      loc_016E14
	jsr        ($10e96).l

loc_016E14:	; $016E14
	rts

Knuckles_Modes:	; $016E16
	dc.w $01B2,$01FE,$031C,$0366

loc_016E1E:	; $016E1E
	move.b     $34(a0), d0
	beq.s      loc_016E2C
	subq.b     #$1, $34(a0)
	lsr.b      #$3, d0
	bcc.s      loc_016E32

loc_016E2C:	; $016E2C
	jsr        ($1a5ce).l

loc_016E32:	; $016E32
	btst       #$1, $2b(a0)
	beq.s      loc_016E6E
	tst.b      $35(a0)
	beq.s      loc_016E6E
	move.b     ($FFFFFE05).w, d0
	andi.b     #$7, d0
	bne.s      loc_016E6E
	subq.b     #$1, $35(a0)
	bne.s      loc_016E6E
	tst.b      ($FFFFF7AA).w
	bne.s      loc_016E68
	cmpi.b     #$c, $2c(a0)
	bcs.s      loc_016E68
	move.w     ($FFFFFF90).w, d0
	jsr        ($15e2).l

loc_016E68:	; $016E68
	bclr       #$1, $2b(a0)

loc_016E6E:	; $016E6E
	btst       #$2, $2b(a0)
	beq.s      loc_016EC0
	tst.b      $36(a0)
	beq.s      loc_016EC0
	move.b     ($FFFFFE05).w, d0
	andi.b     #$7, d0
	bne.s      loc_016EC0
	subq.b     #$1, $36(a0)
	bne.s      loc_016EC0
	move.w     #$600, (a4)
	move.w     #$c, $2(a4)
	move.w     #$80, $4(a4)
	tst.b      ($FFFFFE19).w
	beq.s      loc_016EB2
	move.w     #$a00, (a4)
	move.w     #$30, $2(a4)
	move.w     #$100, $4(a4)

loc_016EB2:	; $016EB2
	bclr       #$2, $2b(a0)
	moveq      #$0, d0
	jmp        ($164c).l

loc_016EC0:	; $016EC0
	rts

Knuckles_Water:	; $016EC2
	tst.b      ($FFFFF730).w
	bne.s      loc_016ECA

loc_016EC8:	; $016EC8
	rts

loc_016ECA:	; $016ECA
	move.w     ($FFFFF646).w, d0
	cmp.w      $14(a0), d0
	bge.s      loc_016F42
	bset       #$6, $2a(a0)
	bne.s      loc_016EC8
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
	beq.s      loc_016F1E
	move.w     #$500, (a4)
	move.w     #$18, $2(a4)
	move.w     #$80, $4(a4)

loc_016F1E:	; $016F1E
	tst.b      $2e(a0)
	bne.s      loc_016EC8
	asr.w      $18(a0)
	asr.w      $1a(a0)
	asr.w      $1a(a0)
	beq.s      loc_016EC8
	move.w     #$100, $20(a6)
	move.w     #$39, d0
	jmp        ($160a).l

loc_016F42:	; $016F42
	bclr       #$6, $2a(a0)
	beq.w      loc_016EC8
	addq.b     #$1, ($FFFFF64D).w
	movea.l    a0, a1
	bsr.w      Player_ResetAirTimer
	move.w     #$600, (a4)
	move.w     #$c, $2(a4)
	move.w     #$80, $4(a4)
	tst.b      ($FFFFFE19).w
	beq.s      loc_016F7C
	move.w     #$a00, (a4)
	move.w     #$30, $2(a4)
	move.w     #$100, $4(a4)

loc_016F7C:	; $016F7C
	cmpi.b     #$4, $5(a0)
	beq.s      loc_016F98
	tst.b      $2e(a0)
	bne.s      loc_016F98
	move.w     $1a(a0), d0
	cmpi.w     #$fc00, d0
	blt.s      loc_016F98
	asl.w      $1a(a0)

loc_016F98:	; $016F98
	cmpi.b     #$1c, $20(a0)
	beq.w      loc_016EC8
	tst.w      $1a(a0)
	beq.w      loc_016EC8
	move.w     #$100, $20(a6)
	cmpi.w     #$f000, $1a(a0)
	bgt.s      loc_016FBE
	move.w     #$f000, $1a(a0)

loc_016FBE:	; $016FBE
	move.w     #$39, d0
	jmp        ($160a).l

Knuckles_MdNormal:	; $016FC8
	bsr.w      Knuckles_SpinDash
	bsr.w      Knuckles_Jump
	bsr.w      loc_017B7E
	bsr.w      loc_0171A6
	bsr.w      loc_0177D8
	bsr.w      Player_LevelBound
	jsr        ($1a5a4).l
	bsr.w      Player_AnglePos
	bsr.w      loc_017C02
	tst.b      ($FFFFF664).w
	beq.s      loc_017012
	bsr.w      sub_10BA2
	tst.w      d1
	bmi.w      Kill_Character
	movem.l    a4-a6, -(sp)
	bsr.w      heckLeftWallDist
	movem.l    (sp)+, a4-a6
	tst.w      d1
	bpl.s      loc_017012
	sub.w      d1, $10(a0)

loc_017012:	; $017012
	rts

Knuckles_MdAir_Or_Fly:	; $017014
	tst.b      $2f(a0)
	bne.s      loc_017044
	bsr.w      Knuckles_JumpHeight_And_StartFly
	bsr.w      loc_017748
	bsr.w      Player_LevelBound
	jsr        ($1a584).l
	btst       #$6, $2a(a0)
	beq.s      loc_01703A
	subi.w     #$28, $1a(a0)

loc_01703A:	; $01703A
	bsr.w      loc_017C64
	bsr.w      Sonic_DoLevelCollision
	rts

loc_017044:	; $017044
	bsr.w      Knuckles_EarlyFly_Vertical
	bsr.w      Knuckles_EarlyFly_Horizontal
	bsr.w      Player_LevelBound
	jsr        ($1a5a4).l
	bsr.w      loc_017C64
	bsr.w      Sonic_DoLevelCollision
	rts

Knuckles_EarlyFly_Vertical:	; $017060
	cmpi.b     #$1, $2f(a0)
	beq.s      loc_01708A
	cmpi.w     #$ff00, $1a(a0)
	blt.s      loc_017082
	subi.w     #$20, $1a(a0)
	addq.b     #$1, $2f(a0)
	cmpi.b     #$20, $2f(a0)
	bne.s      loc_017088

loc_017082:	; $017082
	move.b     #$1, $2f(a0)

loc_017088:	; $017088
	bra.s      loc_0170B6

loc_01708A:	; $01708A
	move.b     ($FFFFF603).w, d0
	andi.b     #$70, d0
	beq.s      loc_0170B0
	cmpi.w     #$ff00, $1a(a0)
	blt.s      loc_0170B0
	btst       #$6, $2a(a0)
	beq.s      loc_0170AA
	tst.b      ($FFFFF73E).w
	bne.s      loc_0170B0

loc_0170AA:	; $0170AA
	move.b     #$2, $2f(a0)

loc_0170B0:	; $0170B0
	addi.w     #$8, $1a(a0)

loc_0170B6:	; $0170B6
	move.w     ($FFFFEE18).w, d0
	addi.w     #$10, d0
	cmp.w      $14(a0), d0
	blt.s      loc_0170D0
	tst.w      $1a(a0)
	bpl.s      loc_0170D0
	move.w     #$0, $1a(a0)

loc_0170D0:	; $0170D0
	move.b     #$20, $20(a0)
	rts

Knuckles_EarlyFly_Horizontal:	; $0170D8
	move.w     (a4), d6
	move.w     $2(a4), d5
	asl.w      #$1, d5
	move.w     $1c(a0), d0
	btst       #$2, ($FFFFF602).w
	beq.s      loc_017104
	bset       #$0, $2a(a0)
	sub.w      d5, d0
	move.w     d6, d1
	neg.w      d1
	cmp.w      d1, d0
	bgt.s      loc_017104
	add.w      d5, d0
	cmp.w      d1, d0
	ble.s      loc_017104
	move.w     d1, d0

loc_017104:	; $017104
	btst       #$3, ($FFFFF602).w
	beq.s      loc_017120
	bclr       #$0, $2a(a0)
	add.w      d5, d0
	cmp.w      d6, d0
	blt.s      loc_017120
	sub.w      d5, d0
	cmp.w      d6, d0
	bge.s      loc_017120
	move.w     d6, d0

loc_017120:	; $017120
	move.w     d0, $1c(a0)
	cmpi.w     #$60, (a5)
	beq.s      loc_017130
	bcc.s      loc_01712E
	addq.w     #$4, (a5)

loc_01712E:	; $01712E
	subq.w     #$2, (a5)

loc_017130:	; $017130
	rts

Knuckles_MdRoll:	; $017132
	tst.b      $3d(a0)
	bne.s      loc_01713C
	bsr.w      Knuckles_Jump

loc_01713C:	; $01713C
	bsr.w      loc_017BC6
	bsr.w      loc_01761C
	bsr.w      Player_LevelBound
	jsr        ($1a5a4).l
	bsr.w      Player_AnglePos
	bsr.w      loc_017C02
	tst.b      ($FFFFF664).w
	beq.s      loc_01717A
	bsr.w      sub_10BA2
	tst.w      d1
	bmi.w      Kill_Character
	movem.l    a4-a6, -(sp)
	bsr.w      heckLeftWallDist
	movem.l    (sp)+, a4-a6
	tst.w      d1
	bpl.s      loc_01717A
	sub.w      d1, $10(a0)

loc_01717A:	; $01717A
	rts
	bsr.w      Knuckles_JumpHeight_And_StartFly
	bsr.w      loc_017748
	bsr.w      Player_LevelBound
	jsr        ($1a584).l
	btst       #$6, $2a(a0)
	beq.s      loc_01719C
	subi.w     #$28, $1a(a0)

loc_01719C:	; $01719C
	bsr.w      loc_017C64
	bsr.w      Sonic_DoLevelCollision
	rts

loc_0171A6:	; $0171A6
	move.w     (a4), d6
	move.w     $2(a4), d5
	move.w     $4(a4), d4
	tst.b      $2b(a0)
	bmi.w      loc_017460
	tst.w      $32(a0)
	bne.w      loc_017416
	btst       #$2, ($FFFFF602).w
	beq.s      loc_0171CC
	bsr.w      loc_01750A

loc_0171CC:	; $0171CC
	btst       #$3, ($FFFFF602).w
	beq.s      loc_0171D8
	bsr.w      loc_017596

loc_0171D8:	; $0171D8
	move.b     $26(a0), d0
	addi.b     #$20, d0
	andi.b     #$c0, d0
	bne.w      loc_017416
	tst.w      $1c(a0)
	bne.w      loc_017416
	bclr       #$5, $2a(a0)
	move.b     #$5, $20(a0)
	btst       #$3, $2a(a0)
	beq.w      loc_0172CA
	movea.w    $42(a0), a1
	tst.b      $2a(a1)
	bmi.w      loc_0173C2
	moveq      #$0, d1
	move.b     $7(a1), d1
	move.w     d1, d2
	add.w      d2, d2
	subq.w     #$2, d2
	add.w      $10(a0), d1
	sub.w      $10(a1), d1
	tst.b      ($FFFFFE19).w
	bne.w      loc_01723C
	cmpi.w     #$2, d1
	blt.s      loc_01728C
	cmp.w      d2, d1
	bge.s      loc_01724E
	bra.w      loc_0173C2

loc_01723C:	; $01723C
	cmpi.w     #$2, d1
	blt.w      loc_0173B4
	cmp.w      d2, d1
	bge.w      loc_0173A4
	bra.w      loc_0173C2

loc_01724E:	; $01724E
	btst       #$0, $2a(a0)
	bne.s      loc_01726E
	move.b     #$6, $20(a0)
	addq.w     #$6, d2
	cmp.w      d2, d1
	blt.w      loc_017416
	move.b     #$c, $20(a0)
	bra.w      loc_017416

loc_01726E:	; $01726E
	bclr       #$0, $2a(a0)
	move.b     #$6, $20(a0)
	addq.w     #$6, d2
	cmp.w      d2, d1
	blt.w      loc_017416
	move.b     #$c, $20(a0)
	bra.w      loc_017416

loc_01728C:	; $01728C
	btst       #$0, $2a(a0)
	beq.s      loc_0172AC
	move.b     #$6, $20(a0)
	cmpi.w     #$fffc, d1
	bge.w      loc_017416
	move.b     #$c, $20(a0)
	bra.w      loc_017416

loc_0172AC:	; $0172AC
	bset       #$0, $2a(a0)
	move.b     #$6, $20(a0)
	cmpi.w     #$fffc, d1
	bge.w      loc_017416
	move.b     #$c, $20(a0)
	bra.w      loc_017416

loc_0172CA:	; $0172CA
	jsr        ($1091e).l
	cmpi.w     #$c, d1
	blt.w      loc_0173C2
	tst.b      ($FFFFFE19).w
	bne.w      loc_01739C
	cmpi.b     #$3, $3a(a0)
	bne.s      loc_01733E
	btst       #$0, $2a(a0)
	bne.s      loc_017314
	move.b     #$6, $20(a0)
	move.w     $10(a0), d3
	subq.w     #$6, d3
	jsr        ($10922).l
	cmpi.w     #$c, d1
	blt.w      loc_017416
	move.b     #$c, $20(a0)
	bra.w      loc_017416

loc_017314:	; $017314
	bclr       #$0, $2a(a0)
	move.b     #$6, $20(a0)
	move.w     $10(a0), d3
	subq.w     #$6, d3
	jsr        ($10922).l
	cmpi.w     #$c, d1
	blt.w      loc_017416
	move.b     #$c, $20(a0)
	bra.w      loc_017416

loc_01733E:	; $01733E
	cmpi.b     #$3, $3b(a0)
	bne.s      loc_0173C2
	btst       #$0, $2a(a0)
	beq.s      loc_017372
	move.b     #$6, $20(a0)
	move.w     $10(a0), d3
	addq.w     #$6, d3
	jsr        ($10922).l
	cmpi.w     #$c, d1
	blt.w      loc_017416
	move.b     #$c, $20(a0)
	bra.w      loc_017416

loc_017372:	; $017372
	bset       #$0, $2a(a0)
	move.b     #$6, $20(a0)
	move.w     $10(a0), d3
	addq.w     #$6, d3
	jsr        ($10922).l
	cmpi.w     #$c, d1
	blt.w      loc_017416
	move.b     #$c, $20(a0)
	bra.w      loc_017416

loc_01739C:	; $01739C
	cmpi.b     #$3, $3a(a0)
	bne.s      loc_0173AC

loc_0173A4:	; $0173A4
	bclr       #$0, $2a(a0)
	bra.s      loc_0173BA

loc_0173AC:	; $0173AC
	cmpi.b     #$3, $3b(a0)
	bne.s      loc_0173C2

loc_0173B4:	; $0173B4
	bset       #$0, $2a(a0)

loc_0173BA:	; $0173BA
	move.b     #$6, $20(a0)
	bra.s      loc_017416

loc_0173C2:	; $0173C2
	btst       #$0, ($FFFFF602).w
	beq.s      loc_0173EC
	move.b     #$7, $20(a0)
	addq.b     #$1, $39(a0)
	cmpi.b     #$78, $39(a0)
	bcs.s      loc_01741C
	move.b     #$78, $39(a0)
	cmpi.w     #$c8, (a5)
	beq.s      loc_017428
	addq.w     #$2, (a5)
	bra.s      loc_017428

loc_0173EC:	; $0173EC
	btst       #$1, ($FFFFF602).w
	beq.s      loc_017416
	move.b     #$8, $20(a0)
	addq.b     #$1, $39(a0)
	cmpi.b     #$78, $39(a0)
	bcs.s      loc_01741C
	move.b     #$78, $39(a0)
	cmpi.w     #$8, (a5)
	beq.s      loc_017428
	subq.w     #$2, (a5)
	bra.s      loc_017428

loc_017416:	; $017416
	move.b     #$0, $39(a0)

loc_01741C:	; $01741C
	cmpi.w     #$60, (a5)
	beq.s      loc_017428
	bcc.s      loc_017426
	addq.w     #$4, (a5)

loc_017426:	; $017426
	subq.w     #$2, (a5)

loc_017428:	; $017428
	tst.b      ($FFFFFE19).w
	beq.w      loc_017434
	move.w     #$c, d5

loc_017434:	; $017434
	move.b     ($FFFFF602).w, d0
	andi.b     #$c, d0
	bne.s      loc_017460
	move.w     $1c(a0), d0
	beq.s      loc_017460
	bmi.s      loc_017454
	sub.w      d5, d0
	bcc.s      loc_01744E
	move.w     #$0, d0

loc_01744E:	; $01744E
	move.w     d0, $1c(a0)
	bra.s      loc_017460

loc_017454:	; $017454
	add.w      d5, d0
	bcc.s      loc_01745C
	move.w     #$0, d0

loc_01745C:	; $01745C
	move.w     d0, $1c(a0)

loc_017460:	; $017460
	move.b     $26(a0), d0
	jsr        ($1fd4).l
	muls.w     $1c(a0), d1
	asr.l      #$8, d1
	move.w     d1, $18(a0)
	muls.w     $1c(a0), d0
	asr.l      #$8, d0
	move.w     d0, $1a(a0)

loc_01747E:	; $01747E
	btst       #$6, $2e(a0)
	bne.w      loc_017508
	move.b     $26(a0), d0
	addi.b     #$40, d0
	bmi.s      loc_017508
	move.b     #$40, d1
	tst.w      $1c(a0)
	beq.s      loc_017508
	bmi.s      loc_0174A0
	neg.w      d1

loc_0174A0:	; $0174A0
	move.b     $26(a0), d0
	add.b      d1, d0
	move.w     d0, -(sp)
	bsr.w      sub_10980
	move.w     (sp)+, d0
	tst.w      d1
	bpl.s      loc_017508
	asl.w      #$8, d1
	addi.b     #$20, d0
	andi.b     #$c0, d0
	beq.s      loc_017504
	cmpi.b     #$40, d0
	beq.s      loc_0174EA
	cmpi.b     #$80, d0
	beq.s      loc_0174E4
	add.w      d1, $18(a0)
	move.w     #$0, $1c(a0)
	btst       #$0, $2a(a0)
	bne.s      loc_0174E2
	bset       #$5, $2a(a0)

loc_0174E2:	; $0174E2
	rts

loc_0174E4:	; $0174E4
	sub.w      d1, $1a(a0)
	rts

loc_0174EA:	; $0174EA
	sub.w      d1, $18(a0)
	move.w     #$0, $1c(a0)
	btst       #$0, $2a(a0)
	beq.s      loc_0174E2
	bset       #$5, $2a(a0)
	rts

loc_017504:	; $017504
	add.w      d1, $1a(a0)

loc_017508:	; $017508
	rts

loc_01750A:	; $01750A
	move.w     $1c(a0), d0
	beq.s      loc_017512
	bpl.s      loc_017544

loc_017512:	; $017512
	bset       #$0, $2a(a0)
	bne.s      loc_017526
	bclr       #$5, $2a(a0)
	move.b     #$1, $21(a0)

loc_017526:	; $017526
	sub.w      d5, d0
	move.w     d6, d1
	neg.w      d1
	cmp.w      d1, d0
	bgt.s      loc_017538
	add.w      d5, d0
	cmp.w      d1, d0
	ble.s      loc_017538
	move.w     d1, d0

loc_017538:	; $017538
	move.w     d0, $1c(a0)
	move.b     #$0, $20(a0)
	rts

loc_017544:	; $017544
	sub.w      d4, d0
	bcc.s      loc_01754C
	move.w     #$ff80, d0

loc_01754C:	; $01754C
	move.w     d0, $1c(a0)
	move.b     $26(a0), d0
	addi.b     #$20, d0
	andi.b     #$c0, d0
	bne.s      loc_017594
	cmpi.w     #$400, d0
	blt.s      loc_017594
	tst.b      $2d(a0)
	bmi.s      loc_017594
	move.w     #$36, d0
	jsr        ($160a).l
	move.b     #$d, $20(a0)
	bclr       #$0, $2a(a0)
	cmpi.b     #$c, $2c(a0)
	bcs.s      loc_017594
	move.b     #$6, $5(a6)
	move.b     #$15, $22(a6)

loc_017594:	; $017594
	rts

loc_017596:	; $017596
	move.w     $1c(a0), d0
	bmi.s      loc_0175CA
	bclr       #$0, $2a(a0)
	beq.s      loc_0175B0
	bclr       #$5, $2a(a0)
	move.b     #$1, $21(a0)

loc_0175B0:	; $0175B0
	add.w      d5, d0
	cmp.w      d6, d0
	blt.s      loc_0175BE
	sub.w      d5, d0
	cmp.w      d6, d0
	bge.s      loc_0175BE
	move.w     d6, d0

loc_0175BE:	; $0175BE
	move.w     d0, $1c(a0)
	move.b     #$0, $20(a0)
	rts

loc_0175CA:	; $0175CA
	add.w      d4, d0
	bcc.s      loc_0175D2
	move.w     #$80, d0

loc_0175D2:	; $0175D2
	move.w     d0, $1c(a0)
	move.b     $26(a0), d0
	addi.b     #$20, d0
	andi.b     #$c0, d0
	bne.s      loc_01761A
	cmpi.w     #$fc00, d0
	bgt.s      loc_01761A
	tst.b      $2d(a0)
	bmi.s      loc_01761A
	move.w     #$36, d0
	jsr        ($160a).l
	move.b     #$d, $20(a0)
	bset       #$0, $2a(a0)
	cmpi.b     #$c, $2c(a0)
	bcs.s      loc_01761A
	move.b     #$6, $5(a6)
	move.b     #$15, $22(a6)

loc_01761A:	; $01761A
	rts

loc_01761C:	; $01761C
	move.w     (a4), d6
	asl.w      #$1, d6
	move.w     $2(a4), d5
	asr.w      #$1, d5
	move.w     #$20, d4
	tst.b      $3d(a0)
	bmi.w      loc_0176C0
	tst.b      $2b(a0)
	bmi.w      loc_0176C0
	tst.w      $32(a0)
	bne.s      loc_017658
	btst       #$2, ($FFFFF602).w
	beq.s      loc_01764C
	bsr.w      loc_017702

loc_01764C:	; $01764C
	btst       #$3, ($FFFFF602).w
	beq.s      loc_017658
	bsr.w      loc_017726

loc_017658:	; $017658
	move.w     $1c(a0), d0
	beq.s      loc_01767A
	bmi.s      loc_01766E
	sub.w      d5, d0
	bcc.s      loc_017668
	move.w     #$0, d0

loc_017668:	; $017668
	move.w     d0, $1c(a0)
	bra.s      loc_01767A

loc_01766E:	; $01766E
	add.w      d5, d0
	bcc.s      loc_017676
	move.w     #$0, d0

loc_017676:	; $017676
	move.w     d0, $1c(a0)

loc_01767A:	; $01767A
	tst.w      $1c(a0)
	bne.s      loc_0176C0
	tst.b      $3d(a0)
	bne.s      loc_0176AE
	bclr       #$2, $2a(a0)
	move.b     $1e(a0), d0
	move.b     $44(a0), $1e(a0)
	move.b     $45(a0), $1f(a0)
	move.b     #$5, $20(a0)
	sub.b      $44(a0), d0
	ext.w      d0
	add.w      d0, $14(a0)
	bra.s      loc_0176C0

loc_0176AE:	; $0176AE
	move.w     #$400, $1c(a0)
	btst       #$0, $2a(a0)
	beq.s      loc_0176C0
	neg.w      $1c(a0)

loc_0176C0:	; $0176C0
	cmpi.w     #$60, (a5)
	beq.s      loc_0176CC
	bcc.s      loc_0176CA
	addq.w     #$4, (a5)

loc_0176CA:	; $0176CA
	subq.w     #$2, (a5)

loc_0176CC:	; $0176CC
	move.b     $26(a0), d0
	jsr        ($1fd4).l
	muls.w     $1c(a0), d0
	asr.l      #$8, d0
	move.w     d0, $1a(a0)
	muls.w     $1c(a0), d1
	asr.l      #$8, d1
	cmpi.w     #$1000, d1
	ble.s      loc_0176F0
	move.w     #$1000, d1

loc_0176F0:	; $0176F0
	cmpi.w     #$f000, d1
	bge.s      loc_0176FA
	move.w     #$f000, d1

loc_0176FA:	; $0176FA
	move.w     d1, $18(a0)
	bra.w      loc_01747E

loc_017702:	; $017702
	move.w     $1c(a0), d0
	beq.s      loc_01770A
	bpl.s      loc_017718

loc_01770A:	; $01770A
	bset       #$0, $2a(a0)
	move.b     #$2, $20(a0)
	rts

loc_017718:	; $017718
	sub.w      d4, d0
	bcc.s      loc_017720
	move.w     #$ff80, d0

loc_017720:	; $017720
	move.w     d0, $1c(a0)
	rts

loc_017726:	; $017726
	move.w     $1c(a0), d0
	bmi.s      loc_01773A
	bclr       #$0, $2a(a0)
	move.b     #$2, $20(a0)
	rts

loc_01773A:	; $01773A
	add.w      d4, d0
	bcc.s      loc_017742
	move.w     #$80, d0

loc_017742:	; $017742
	move.w     d0, $1c(a0)
	rts

loc_017748:	; $017748
	move.w     (a4), d6
	move.w     $2(a4), d5
	asl.w      #$1, d5
	btst       #$4, $2a(a0)
	bne.s      loc_01779C
	move.w     $18(a0), d0
	btst       #$2, ($FFFFF602).w
	beq.s      loc_01777C
	bset       #$0, $2a(a0)
	sub.w      d5, d0
	move.w     d6, d1
	neg.w      d1
	cmp.w      d1, d0
	bgt.s      loc_01777C
	add.w      d5, d0
	cmp.w      d1, d0
	ble.s      loc_01777C
	move.w     d1, d0

loc_01777C:	; $01777C
	btst       #$3, ($FFFFF602).w
	beq.s      loc_017798
	bclr       #$0, $2a(a0)
	add.w      d5, d0
	cmp.w      d6, d0
	blt.s      loc_017798
	sub.w      d5, d0
	cmp.w      d6, d0
	bge.s      loc_017798
	move.w     d6, d0

loc_017798:	; $017798
	move.w     d0, $18(a0)

loc_01779C:	; $01779C
	cmpi.w     #$60, (a5)
	beq.s      loc_0177A8
	bcc.s      loc_0177A6
	addq.w     #$4, (a5)

loc_0177A6:	; $0177A6
	subq.w     #$2, (a5)

loc_0177A8:	; $0177A8
	cmpi.w     #$fc00, $1a(a0)
	bcs.s      loc_0177D6
	move.w     $18(a0), d0
	move.w     d0, d1
	asr.w      #$5, d1
	beq.s      loc_0177D6
	bmi.s      loc_0177CA
	sub.w      d1, d0
	bcc.s      loc_0177C4
	move.w     #$0, d0

loc_0177C4:	; $0177C4
	move.w     d0, $18(a0)
	rts

loc_0177CA:	; $0177CA
	sub.w      d1, d0
	bcs.s      loc_0177D2
	move.w     #$0, d0

loc_0177D2:	; $0177D2
	move.w     d0, $18(a0)

loc_0177D6:	; $0177D6
	rts

loc_0177D8:	; $0177D8
	tst.b      $2b(a0)
	bmi.s      loc_0177FE
	move.w     $1c(a0), d0
	bpl.s      loc_0177E6
	neg.w      d0

loc_0177E6:	; $0177E6
	cmpi.w     #$80, d0
	bcs.s      loc_0177FE
	move.b     ($FFFFF602).w, d0
	andi.b     #$c, d0
	bne.s      loc_0177FE
	btst       #$1, ($FFFFF602).w
	bne.s      loc_017800

loc_0177FE:	; $0177FE
	rts

loc_017800:	; $017800
	btst       #$2, $2a(a0)
	beq.s      loc_01780A
	rts

loc_01780A:	; $01780A
	bset       #$2, $2a(a0)
	move.b     #$e, $1e(a0)
	move.b     #$7, $1f(a0)
	move.b     #$2, $20(a0)
	addq.w     #$5, $14(a0)
	move.w     #$3c, d0
	jsr        ($160a).l
	tst.w      $1c(a0)
	bne.s      loc_01783C
	move.w     #$200, $1c(a0)

loc_01783C:	; $01783C
	rts

Knuckles_Jump:	; $01783E
	move.b     ($FFFFF603).w, d0
	andi.b     #$70, d0
	beq.w      loc_0178FE
	moveq      #$0, d0
	move.b     $26(a0), d0
	addi.b     #$80, d0
	movem.l    a4-a6, -(sp)
	bsr.w      lcRoomOverHead
	movem.l    (sp)+, a4-a6
	cmpi.w     #$6, d1
	blt.w      loc_0178FE
	move.w     #$600, d2
	tst.b      ($FFFFFE19).w
	beq.s      loc_017876
	move.w     #$700, d2

loc_017876:	; $017876
	btst       #$6, $2a(a0)
	beq.s      loc_017882
	move.w     #$300, d2

loc_017882:	; $017882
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
	bne.s      loc_017900
	move.b     #$e, $1e(a0)
	move.b     #$7, $1f(a0)
	move.b     #$2, $20(a0)
	bset       #$2, $2a(a0)
	move.b     $1e(a0), d0
	sub.b      $44(a0), d0
	ext.w      d0
	sub.w      d0, $14(a0)

loc_0178FE:	; $0178FE
	rts

loc_017900:	; $017900
	bset       #$4, $2a(a0)
	rts

Knuckles_JumpHeight_And_StartFly:	; $017908
	tst.b      $40(a0)
	beq.s      loc_017936
	move.w     #$fc00, d1
	btst       #$6, $2a(a0)
	beq.s      loc_01791E
	move.w     #$fe00, d1

loc_01791E:	; $01791E
	cmp.w      $1a(a0), d1
	ble.w      loc_01794C
	move.b     ($FFFFF602).w, d0
	andi.b     #$70, d0
	bne.s      loc_017934
	move.w     d1, $1a(a0)

loc_017934:	; $017934
	rts

loc_017936:	; $017936
	tst.b      $3d(a0)
	bne.s      loc_01794A
	cmpi.w     #$f040, $1a(a0)
	bge.s      loc_01794A
	move.w     #$f040, $1a(a0)

loc_01794A:	; $01794A
	rts

loc_01794C:	; $01794C
	tst.b      $2f(a0)
	bne.w      loc_0179D8
	move.b     ($FFFFF603).w, d0
	andi.b     #$70, d0
	beq.w      loc_0179D8
	btst       #$2, $2a(a0)
	beq.s      loc_017988
	bclr       #$2, $2a(a0)
	move.b     $1e(a0), d1
	move.b     $44(a0), $1e(a0)
	move.b     $45(a0), $1f(a0)
	sub.b      $44(a0), d1
	ext.w      d1
	add.w      d1, $14(a0)

loc_017988:	; $017988
	bclr       #$4, $2a(a0)
	move.b     #$1, $2f(a0)
	move.w     $1c(a0), d0
	beq.s      loc_0179BE
	bpl.s      loc_01799E
	neg.w      d0

loc_01799E:	; $01799E
	cmpi.w     #$400, d0
	bcc.s      loc_0179A8
	move.w     #$400, d0

loc_0179A8:	; $0179A8
	bclr       #$0, $2a(a0)
	tst.w      $1c(a0)
	bpl.s      loc_0179BC
	bset       #$0, $2a(a0)
	neg.w      d0

loc_0179BC:	; $0179BC
	bra.s      loc_0179CC

loc_0179BE:	; $0179BE
	move.w     #$400, d0
	btst       #$0, $2a(a0)
	beq.s      loc_0179CC
	neg.w      d0

loc_0179CC:	; $0179CC
	move.w     d0, $1c(a0)
	move.w     d0, $18(a0)
	bsr.w      loc_0170D0

loc_0179D8:	; $0179D8
	rts

Knuckles_SpinDash:	; $0179DA
	tst.b      $3d(a0)
	bne.s      loc_017A4E
	cmpi.b     #$8, $20(a0)
	bne.s      loc_017A4C
	move.b     ($FFFFF603).w, d0
	andi.b     #$70, d0
	beq.w      loc_017A4C
	move.b     #$9, $20(a0)
	move.w     #$ffab, d0
	jsr        ($160a).l
	addq.l     #$4, sp
	move.b     #$1, $3d(a0)
	move.w     #$0, $3e(a0)
	cmpi.b     #$c, $2c(a0)
	bcs.s      loc_017A20
	move.b     #$2, $20(a6)

loc_017A20:	; $017A20
	bsr.w      Player_LevelBound
	bsr.w      Player_AnglePos
	tst.b      ($FFFFF664).w
	beq.s      loc_017A4C
	bsr.w      sub_10BA2
	tst.w      d1
	bmi.w      Kill_Character
	movem.l    a4-a6, -(sp)
	bsr.w      heckLeftWallDist
	movem.l    (sp)+, a4-a6
	tst.w      d1
	bpl.s      loc_017A4C
	sub.w      d1, $10(a0)

loc_017A4C:	; $017A4C
	rts

loc_017A4E:	; $017A4E
	move.b     ($FFFFF602).w, d0
	btst       #$1, d0
	bne.w      loc_017AFA
	move.b     #$e, $1e(a0)
	move.b     #$7, $1f(a0)
	move.b     #$2, $20(a0)
	addq.w     #$5, $14(a0)
	move.b     #$0, $3d(a0)
	moveq      #$0, d0
	move.b     $3e(a0), d0
	add.w      d0, d0
	move.w     $17ad6(pc, d0.w), $1c(a0)
	tst.b      ($FFFFFE19).w
	beq.s      loc_017A90
	move.w     $17ae8(pc, d0.w), $1c(a0)

loc_017A90:	; $017A90
	move.w     $1c(a0), d0
	subi.w     #$800, d0
	add.w      d0, d0
	andi.w     #$1f00, d0
	neg.w      d0
	addi.w     #$2000, d0
	lea        ($FFFFEE24).w, a1
	cmpa.w     #$b000, a0
	beq.s      loc_017AB2
	lea        ($FFFFEE28).w, a1

loc_017AB2:	; $017AB2
	move.w     d0, (a1)
	btst       #$0, $2a(a0)
	beq.s      loc_017AC0
	neg.w      $1c(a0)

loc_017AC0:	; $017AC0
	bset       #$2, $2a(a0)
	move.b     #$0, $20(a6)
	moveq      #-74, d0
	jsr        ($160a).l
	bra.s      loc_017B42
	dc.w $0800
	dc.w $0880
	btst       d4, d0
	bclr       d4, d0
	dc.w $0A00,$0A80	; eori.b     #$80, d0
	btst       d5, d0
	bclr       d5, d0
	dc.w $0C00,$0B00	; cmpi.b     #$0, d0
	bclr       d5, d0
	dc.w $0C00,$0C80	; cmpi.b     #$80, d0
	btst       d6, d0
	bclr       d6, d0
	dc.w $0E00
	dc.w $0E80
	btst       d7, d0

loc_017AFA:	; $017AFA
	tst.w      $3e(a0)
	beq.s      loc_017B12
	move.w     $3e(a0), d0
	lsr.w      #$5, d0
	sub.w      d0, $3e(a0)
	bcc.s      loc_017B12
	move.w     #$0, $3e(a0)

loc_017B12:	; $017B12
	move.b     ($FFFFF603).w, d0
	andi.b     #$70, d0
	beq.w      loc_017B42
	move.w     #$900, $20(a0)
	move.w     #$ffab, d0
	jsr        ($160a).l
	addi.w     #$200, $3e(a0)
	cmpi.w     #$800, $3e(a0)
	bcs.s      loc_017B42
	move.w     #$800, $3e(a0)

loc_017B42:	; $017B42
	addq.l     #$4, sp
	cmpi.w     #$60, (a5)
	beq.s      loc_017B50
	bcc.s      loc_017B4E
	addq.w     #$4, (a5)

loc_017B4E:	; $017B4E
	subq.w     #$2, (a5)

loc_017B50:	; $017B50
	bsr.w      Player_LevelBound
	bsr.w      Player_AnglePos
	tst.b      ($FFFFF664).w
	beq.s      loc_017B7C
	bsr.w      sub_10BA2
	tst.w      d1
	bmi.w      Kill_Character
	movem.l    a4-a6, -(sp)
	bsr.w      heckLeftWallDist
	movem.l    (sp)+, a4-a6
	tst.w      d1
	bpl.s      loc_017B7C
	sub.w      d1, $10(a0)

loc_017B7C:	; $017B7C
	rts

loc_017B7E:	; $017B7E
	move.b     $26(a0), d0
	addi.b     #$60, d0
	cmpi.b     #$c0, d0
	bcc.s      loc_017BB2
	move.b     $26(a0), d0
	jsr        ($1fd4).l
	muls.w     #$20, d0
	asr.l      #$8, d0
	tst.w      $1c(a0)
	beq.s      loc_017BB4
	bmi.s      loc_017BAE
	tst.w      d0
	beq.s      loc_017BAC
	add.w      d0, $1c(a0)

loc_017BAC:	; $017BAC
	rts

loc_017BAE:	; $017BAE
	add.w      d0, $1c(a0)

loc_017BB2:	; $017BB2
	rts

loc_017BB4:	; $017BB4
	move.w     d0, d1
	bpl.s      loc_017BBA
	neg.w      d1

loc_017BBA:	; $017BBA
	cmpi.w     #$d, d1
	bcs.s      loc_017BB2
	add.w      d0, $1c(a0)
	rts

loc_017BC6:	; $017BC6
	move.b     $26(a0), d0
	addi.b     #$60, d0
	cmpi.b     #$c0, d0
	bcc.s      loc_017C00
	move.b     $26(a0), d0
	jsr        ($1fd4).l
	muls.w     #$50, d0
	asr.l      #$8, d0
	tst.w      $1c(a0)
	bmi.s      loc_017BF6
	tst.w      d0
	bpl.s      loc_017BF0
	asr.l      #$2, d0

loc_017BF0:	; $017BF0
	add.w      d0, $1c(a0)
	rts

loc_017BF6:	; $017BF6
	tst.w      d0
	bmi.s      loc_017BFC
	asr.l      #$2, d0

loc_017BFC:	; $017BFC
	add.w      d0, $1c(a0)

loc_017C00:	; $017C00
	rts

loc_017C02:	; $017C02
	nop
	tst.b      $3c(a0)
	bne.s      loc_017C46
	tst.w      $32(a0)
	bne.s      loc_017C5E
	move.b     $26(a0), d0
	addi.b     #$18, d0
	cmpi.b     #$30, d0
	bcs.s      loc_017C46
	move.w     $1c(a0), d0
	bpl.s      loc_017C26
	neg.w      d0

loc_017C26:	; $017C26
	cmpi.w     #$280, d0
	bcc.s      loc_017C46
	move.w     #$1e, $32(a0)
	move.b     $26(a0), d0
	addi.b     #$30, d0
	cmpi.b     #$60, d0
	bcs.s      loc_017C48
	bset       #$1, $2a(a0)

loc_017C46:	; $017C46
	rts

loc_017C48:	; $017C48
	cmpi.b     #$30, d0
	bcs.s      loc_017C56
	addi.w     #$80, $1c(a0)
	rts

loc_017C56:	; $017C56
	subi.w     #$80, $1c(a0)
	rts

loc_017C5E:	; $017C5E
	subq.w     #$1, $32(a0)
	rts

loc_017C64:	; $017C64
	move.b     $26(a0), d0
	beq.s      loc_017C7E
	bpl.s      loc_017C74
	addq.b     #$2, d0
	bcc.s      loc_017C72
	moveq      #$0, d0

loc_017C72:	; $017C72
	bra.s      loc_017C7A

loc_017C74:	; $017C74
	subq.b     #$2, d0
	bcc.s      loc_017C7A
	moveq      #$0, d0

loc_017C7A:	; $017C7A
	move.b     d0, $26(a0)

loc_017C7E:	; $017C7E
	move.b     $27(a0), d0
	beq.s      loc_017CC2
	tst.w      $1c(a0)
	bmi.s      loc_017CA2

loc_017C8A:	; $017C8A
	move.b     $31(a0), d1
	add.b      d1, d0
	bcc.s      loc_017CA0
	subq.b     #$1, $30(a0)
	bcc.s      loc_017CA0
	move.b     #$0, $30(a0)
	moveq      #$0, d0

loc_017CA0:	; $017CA0
	bra.s      loc_017CBE

loc_017CA2:	; $017CA2
	tst.b      $2d(a0)
	bmi.s      loc_017C8A
	move.b     $31(a0), d1
	sub.b      d1, d0
	bcc.s      loc_017CBE
	subq.b     #$1, $30(a0)
	bcc.s      loc_017CBE
	move.b     #$0, $30(a0)
	moveq      #$0, d0

loc_017CBE:	; $017CBE
	move.b     d0, $27(a0)

loc_017CC2:	; $017CC2
	rts

Knuckles_Hurt:	; $017CC4
	tst.w      ($FFFFFFFA).w
	beq.s      loc_017CDE
	btst       #$4, ($FFFFF605).w
	beq.s      loc_017CDE
	move.w     #$1, ($FFFFFE08).w
	clr.b      ($FFFFF7CA).w
	rts

loc_017CDE:	; $017CDE
	jsr        ($1a5a4).l
	addi.w     #$30, $1a(a0)
	btst       #$6, $2a(a0)
	beq.s      loc_017CF8
	subi.w     #$20, $1a(a0)

loc_017CF8:	; $017CF8
	cmpi.w     #$ff00, ($FFFFEE18).w
	bne.s      loc_017D08
	move.w     ($FFFFEEAA).w, d0
	and.w      d0, $14(a0)

loc_017D08:	; $017D08
	bsr.w      loc_017D1E
	bsr.w      Player_LevelBound
	bsr.w      Sonic_RecordPos
	bsr.w      Animate_Knuckles_Early
	jmp        ($1a5ce).l

loc_017D1E:	; $017D1E
	tst.b      ($FFFFF665).w
	bne.s      loc_017D34
	move.w     ($FFFFEE1A).w, d0
	addi.w     #$e0, d0
	cmp.w      $14(a0), d0
	blt.w      loc_017D7A

loc_017D34:	; $017D34
	movem.l    a4-a6, -(sp)
	bsr.w      Sonic_DoLevelCollision
	movem.l    (sp)+, a4-a6
	btst       #$1, $2a(a0)
	bne.s      loc_017D78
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

loc_017D78:	; $017D78
	rts

loc_017D7A:	; $017D7A
	jmp        ($11290).l

Knuckles_Death:	; $017D80
	tst.w      ($FFFFFFFA).w
	beq.s      loc_017D9A
	btst       #$4, ($FFFFF605).w
	beq.s      loc_017D9A
	move.w     #$1, ($FFFFFE08).w
	clr.b      ($FFFFF7CA).w
	rts

loc_017D9A:	; $017D9A
	bsr.w      sub_13230
	jsr        ($1a584).l
	bsr.w      Sonic_RecordPos
	bsr.w      Animate_Knuckles_Early
	jmp        ($1a5ce).l

Knuckles_Restart:	; $017DB2
	tst.w      $3e(a0)
	beq.s      loc_017DC4
	subq.w     #$1, $3e(a0)
	bne.s      loc_017DC4
	move.w     #$1, ($FFFFFE02).w

loc_017DC4:	; $017DC4
	rts

Knuckles_RoutineA:	; $017DC6
	tst.w      ($FFFFEE00).w
	bne.s      loc_017DD8
	tst.w      ($FFFFEE02).w
	bne.s      loc_017DD8
	move.b     #$2, $5(a0)

loc_017DD8:	; $017DD8
	bsr.w      Animate_Knuckles_Early
	jmp        ($1a5ce).l

Knuckles_Drown:	; $017DE2
	tst.w      ($FFFFFFFA).w
	beq.s      loc_017DFC
	btst       #$4, ($FFFFF605).w
	beq.s      loc_017DFC
	move.w     #$1, ($FFFFFE08).w
	clr.b      ($FFFFF7CA).w
	rts

loc_017DFC:	; $017DFC
	jsr        ($1a5a4).l
	addi.w     #$10, $1a(a0)
	bsr.w      Sonic_RecordPos
	bsr.w      Animate_Knuckles_Early
	jmp        ($1a5ce).l

Animate_Knuckles_Early:	; $017E16
	bsr.s      loc_017E1C
	bra.w      Knuckles_Load_PLC_Early

loc_017E1C:	; $017E1C
	lea        ($1806a).l, a1
	tst.b      ($FFFFFE19).w
	beq.s      loc_017E2E
	lea        ($181aa).l, a1

loc_017E2E:	; $017E2E
	moveq      #$0, d0
	move.b     $20(a0), d0
	cmp.b      $21(a0), d0
	beq.s      loc_017E50
	move.b     d0, $21(a0)
	move.b     #$0, $23(a0)
	move.b     #$0, $24(a0)
	bclr       #$5, $2a(a0)

loc_017E50:	; $017E50
	add.w      d0, d0
	adda.w     (a1, d0.w), a1
	move.b     (a1), d0
	bmi.s      loc_017EC0
	move.b     $2a(a0), d1
	andi.b     #$1, d1
	andi.b     #$fc, $4(a0)
	or.b       d1, $4(a0)
	subq.b     #$1, $24(a0)
	bpl.s      loc_017E8E
	move.b     d0, $24(a0)

loc_017E76:	; $017E76
	moveq      #$0, d1
	move.b     $23(a0), d1
	move.b     $1(a1, d1.w), d0
	cmpi.b     #$fc, d0
	bcc.s      loc_017E90

loc_017E86:	; $017E86
	move.b     d0, $22(a0)
	addq.b     #$1, $23(a0)

loc_017E8E:	; $017E8E
	rts

loc_017E90:	; $017E90
	addq.b     #$1, d0
	bne.s      loc_017EA0
	move.b     #$0, $23(a0)
	move.b     $1(a1), d0
	bra.s      loc_017E86

loc_017EA0:	; $017EA0
	addq.b     #$1, d0
	bne.s      loc_017EB4
	move.b     $2(a1, d1.w), d0
	sub.b      d0, $23(a0)
	sub.b      d0, d1
	move.b     $1(a1, d1.w), d0
	bra.s      loc_017E86

loc_017EB4:	; $017EB4
	addq.b     #$1, d0
	bne.s      loc_017EBE
	move.b     $2(a1, d1.w), $20(a0)

loc_017EBE:	; $017EBE
	rts

loc_017EC0:	; $017EC0
	addq.b     #$1, d0
	bne.w      loc_017FDC
	moveq      #$0, d0
	tst.b      $2d(a0)
	bmi.w      nim_Tumble
	move.b     $27(a0), d0
	bne.w      nim_Tumble
	moveq      #$0, d1
	move.b     $26(a0), d0
	bmi.s      loc_017EE4
	beq.s      loc_017EE4
	subq.b     #$1, d0

loc_017EE4:	; $017EE4
	move.b     $2a(a0), d2
	andi.b     #$1, d2
	bne.s      loc_017EF0
	not.b      d0

loc_017EF0:	; $017EF0
	addi.b     #$10, d0
	bpl.s      loc_017EF8
	moveq      #$3, d1

loc_017EF8:	; $017EF8
	andi.b     #$fc, $4(a0)
	eor.b      d1, d2
	or.b       d2, $4(a0)
	btst       #$5, $2a(a0)
	bne.w      loc_018024
	lsr.b      #$4, d0
	andi.b     #$6, d0
	move.w     $1c(a0), d2
	bpl.s      loc_017F1C
	neg.w      d2

loc_017F1C:	; $017F1C
	tst.b      $2b(a0)
	bpl.w      loc_017F26
	add.w      d2, d2

loc_017F26:	; $017F26
	tst.b      ($FFFFFE19).w
	bne.s      loc_017F82
	lea        ($180bc).l, a1
	cmpi.w     #$600, d2
	bcc.s      loc_017F40
	lea        ($180b2).l, a1
	add.b      d0, d0

loc_017F40:	; $017F40
	add.b      d0, d0
	move.b     d0, d3
	moveq      #$0, d1
	move.b     $23(a0), d1
	move.b     $1(a1, d1.w), d0
	cmpi.b     #$ff, d0
	bne.s      loc_017F5E
	move.b     #$0, $23(a0)
	move.b     $1(a1), d0

loc_017F5E:	; $017F5E
	move.b     d0, $22(a0)
	add.b      d3, $22(a0)
	subq.b     #$1, $24(a0)
	bpl.s      loc_017F80
	neg.w      d2
	addi.w     #$800, d2
	bpl.s      loc_017F76
	moveq      #$0, d2

loc_017F76:	; $017F76
	lsr.w      #$8, d2
	move.b     d2, $24(a0)
	addq.b     #$1, $23(a0)

loc_017F80:	; $017F80
	rts

loc_017F82:	; $017F82
	lea        ($181f4).l, a1
	cmpi.w     #$800, d2
	bcc.s      loc_017F9A
	lea        ($181ea).l, a1
	add.b      d0, d0
	add.b      d0, d0
	bra.s      loc_017F9C

loc_017F9A:	; $017F9A
	add.b      d0, d0

loc_017F9C:	; $017F9C
	move.b     d0, d3
	moveq      #$0, d1
	move.b     $23(a0), d1
	move.b     $1(a1, d1.w), d0
	cmpi.b     #$ff, d0
	bne.s      loc_017FB8
	move.b     #$0, $23(a0)
	move.b     $1(a1), d0

loc_017FB8:	; $017FB8
	move.b     d0, $22(a0)
	add.b      d3, $22(a0)
	subq.b     #$1, $24(a0)
	bpl.s      loc_017FDA
	neg.w      d2
	addi.w     #$800, d2
	bpl.s      loc_017FD0
	moveq      #$0, d2

loc_017FD0:	; $017FD0
	lsr.w      #$8, d2
	move.b     d2, $24(a0)
	addq.b     #$1, $23(a0)

loc_017FDA:	; $017FDA
	rts

loc_017FDC:	; $017FDC
	subq.b     #$1, $24(a0)
	bpl.w      loc_017E8E
	move.w     $1c(a0), d2
	bpl.s      loc_017FEC
	neg.w      d2

loc_017FEC:	; $017FEC
	lea        ($180d0).l, a1
	cmpi.w     #$600, d2
	bcc.s      loc_017FFE
	lea        ($180c6).l, a1

loc_017FFE:	; $017FFE
	neg.w      d2
	addi.w     #$400, d2
	bpl.s      loc_018008
	moveq      #$0, d2

loc_018008:	; $018008
	lsr.w      #$8, d2
	move.b     d2, $24(a0)
	move.b     $2a(a0), d1
	andi.b     #$1, d1
	andi.b     #$fc, $4(a0)
	or.b       d1, $4(a0)
	bra.w      loc_017E76

loc_018024:	; $018024
	subq.b     #$1, $24(a0)
	bpl.w      loc_017E8E
	move.w     $1c(a0), d2
	bmi.s      loc_018034
	neg.w      d2

loc_018034:	; $018034
	addi.w     #$800, d2
	bpl.s      loc_01803C
	moveq      #$0, d2

loc_01803C:	; $01803C
	lsr.w      #$6, d2
	move.b     d2, $24(a0)
	lea        ($180da).l, a1
	tst.b      ($FFFFFE19).w
	beq.s      loc_018054
	lea        ($181fe).l, a1

loc_018054:	; $018054
	move.b     $2a(a0), d1
	andi.b     #$1, d1
	andi.b     #$fc, $4(a0)
	or.b       d1, $4(a0)
	bra.w      loc_017E76

AniKnuckles_Early:	; $01806A
	dc.w $0048,$0052,$005C,$0066,$0070,$007A,$0092,$0097
	dc.w $009C,$00A1,$00AD,$00C4,$00C7,$00CC,$00D3,$00D6
	dc.w $00E2,$00E6,$00EA,$00F0,$00FE,$0101,$0108,$010B
	dc.w $010E,$0111,$0115,$0118,$011C,$011F,$0123,$01AA
	dc.w $012B,$012E,$0132,$0138,$FF01,$0203,$0405,$0607
	dc.w $08FF,$FF21,$2223,$24FF,$FFFF,$FFFF,$FE9A,$969A
	dc.w $979A,$989A,$99FF,$FE9A,$969A,$979A,$989A,$99FF
	dc.w $FDCE,$CFD0,$D1FF,$FFFF,$FFFF,$0FD2,$D2D2,$D2D2
	dc.w $D2D2,$D2D2,$D2D3,$D4D5,$D6D7,$D8D9,$DADB,$DCDD
	dc.w $DEFF,$079F,$A0A1,$FF05,$D5D6,$FE01,$059B,$9CFE
	dc.w $0100,$8687,$8688,$8689,$868A,$868B,$FF09,$BAC5
	dc.w $C6C6,$C6C6,$C6C6,$C7C7,$C7C7,$C7C7,$C7C7,$C7C7
	dc.w $C7C7,$FD00,$0F8F,$FF05,$A1A2,$A3FF,$039D,$9E9F
	dc.w $A0FD,$0007,$C0FF,$05C0,$C1C2,$C3C4,$C5C6,$C7C8
	dc.w $C9FF,$2F8E,$FD00,$01AE,$AFFF,$0F43,$4343,$FE01
	dc.w $07B1,$B3B3,$B3B3,$B3B3,$B2B3,$B4B3,$FE04,$1391
	dc.w $FF0B,$B0B0,$0304,$FD00,$20AC,$FF20,$ADFF,$20AB
	dc.w $FF09,$D7D8,$FF40,$8DFF,$098C,$8DFF,$7700,$FF13
	dc.w $D0D1,$FF03,$CFC8,$C9CA,$CBFE,$041F,$C0FF,$0307
	dc.w $FD00,$0B90,$9192,$91FF,$0B90,$9192,$91FD,$0000

AniSuperKnuckles_Early:	; $0181AA
	dc.w $0040,$004A,$FF1C,$FF26,$0054,$005E,$0062,$FF57
	dc.w $0067,$FF61,$FF6D,$FF84,$FF87,$FF8C,$FF93,$FF96
	dc.w $FFA2,$FFA6,$FFAA,$FFB0,$FFBE,$FFC1,$FFC8,$FFCB
	dc.w $FFCE,$FFD1,$FFD5,$FFD8,$FFDC,$FFDF,$FFE3,$006A
	dc.w $FF01,$0203,$0405,$0607,$08FF,$FF21,$22FF,$FFFF
	dc.w $FFFF,$FFFF,$FDB6,$B7B8,$B9FF,$FFFF,$FFFF,$07BA
	dc.w $BBFF,$09A1,$A2A3,$FF05,$9BFF,$02D2,$D2D3,$D3D4
	dc.w $D5D6,$D5D6,$D5D6,$D5D6,$FD00

Knuckles_Load_PLC_Early:	; $018224
	moveq      #$0, d0
	move.b     $22(a0), d0

loc_01822A:	; $01822A
	cmp.b      ($FFFFF766).w, d0
	beq.s      loc_018284
	move.b     d0, ($FFFFF766).w
	lea        ($1211b8).l, a2
	tst.b      ($FFFFFE19).w
	beq.s      loc_018246
	lea        ($342a60).l, a2

loc_018246:	; $018246
	add.w      d0, d0
	adda.w     (a2, d0.w), a2
	move.w     (a2)+, d5
	subq.w     #$1, d5
	bmi.s      loc_018284
	move.w     #$d000, d4
	move.l     #$100000, d6

loc_01825C:	; $01825C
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
	dbf        d5, loc_01825C
