; ============================================================================
; Blue Spheres Special Stage Engine + Inline SStage1-8 Layouts ($006896-$0088D4)
; ROM Range: $004810 - $0088D4
; ============================================================================


SpecialStage:	; $004810
	moveq      #-30, d0
	bsr.w      Z80_DefaultVariables_end
	bsr.w      lear_Nem_Queue
	bsr.w      Pal_FadeToWhite
	move       #$2700, sr
	lea        ($c00004).l, a6
	move.w     #$8004, (a6)
	move.w     #$8230, (a6)
	move.w     #$8407, (a6)
	move.w     #$9001, (a6)
	move.w     #$9200, (a6)
	move.w     #$8b00, (a6)
	move.w     #$8720, (a6)
	clr.b      ($FFFFF64E).w
	move.w     #$8c81, (a6)
	bsr.w      lear_DisplayData
	lea        ($FFFFAC00).w, a1
	moveq      #$0, d0
	move.w     #$ff, d1

loc_00485A:	; $00485A
	move.l     d0, (a1)+
	dbf        d1, loc_00485A
	lea        ($FFFFB000).w, a1
	moveq      #$0, d0
	move.w     #$7ff, d1

loc_00486A:	; $00486A
	move.l     d0, (a1)+
	dbf        d1, loc_00486A
	lea        ($FFFFE400).w, a1
	moveq      #$0, d0
	move.w     #$3f, d1

loc_00487A:	; $00487A
	move.l     d0, (a1)+
	dbf        d1, loc_00487A
	jsr        ($88d4).l
	clr.w      ($FFFFFB00).w
	move.l     #$fffffb00, ($FFFFFBFC).w
	lea        ($4d6e).l, a1
	lea        ($FFFFFC80).w, a2
	move.w     #$3f, d0

loc_0048A0:	; $0048A0
	move.w     (a1)+, (a2)+
	dbf        d0, loc_0048A0
	dc.w $23FC,$4000,$0000,$00C0,$0004	; move.l     #$40000000, ($c00004).l
	lea        ($492ec).l, a0
	bsr.w      Nem_Decomp
	lea        ($4442c).l, a1
	move.l     #$40000003, d0
	moveq      #$27, d1
	moveq      #$1b, d2
	jsr        ($170e).l
	dc.w $23FC,$5000,$0003,$00C0,$0004	; move.l     #$50000003, ($c00004).l
	lea        ($431ee).l, a0
	bsr.w      Nem_Decomp
	dc.w $23FC,$74E0,$0002,$00C0,$0004	; move.l     #$74e00002, ($c00004).l
	lea        ($4384a).l, a0
	bsr.w      Nem_Decomp
	dc.w $23FC,$7360,$0002,$00C0,$0004	; move.l     #$73600002, ($c00004).l
	lea        ($443a8).l, a0
	bsr.w      Nem_Decomp
	dc.w $23FC,$6BE0,$0002,$00C0,$0004	; move.l     #$6be00002, ($c00004).l
	lea        ($42d5c).l, a0
	bsr.w      Nem_Decomp
	dc.w $23FC,$5F00,$0003,$00C0,$0004	; move.l     #$5f000003, ($c00004).l
	lea        ($42ede).l, a0
	bsr.w      Nem_Decomp
	dc.w $23FC,$7020,$0003,$00C0,$0004	; move.l     #$70200003, ($c00004).l
	lea        ($42f3a).l, a0
	bsr.w      Nem_Decomp
	lea        ($42f3a).l, a0
	lea        ($FFFFE020).w, a4
	bsr.w      Nem_Decomp_To_RAM
	dc.w $23FC,$7120,$0002,$00C0,$0004	; move.l     #$71200002, ($c00004).l
	lea        ($430a6).l, a0
	bsr.w      Nem_Decomp
	dc.w $23FC,$7400,$0003,$00C0,$0004	; move.l     #$74000003, ($c00004).l
	lea        ($42d1a).l, a0
	bsr.w      Nem_Decomp
	lea        ($4fec).l, a1
	move.l     #$40840003, d0
	moveq      #$7, d1
	moveq      #$2, d2
	jsr        ($170e).l
	lea        ($4fec).l, a1
	move.l     #$40bc0003, d0
	moveq      #$7, d1
	moveq      #$2, d2
	jsr        ($170e).l
	lea        ($ffff0000).l, a1
	lea        ($44288).l, a0
	move.w     #$459b, d0
	bsr.w      ni_Decomp
	lea        ($ffff0000).l, a1
	move.l     #$60000003, d0
	moveq      #$3f, d1
	moveq      #$1f, d2
	jsr        ($170e).l
	lea        ($6876).l, a2
	tst.b      ($FFFFFFD2).w
	beq.s      loc_0049EC
	move.w     ($FFFFFF84).w, d0
	btst       #$6, ($FFFFF604).w
	bne.s      loc_004A10

loc_0049EC:	; $0049EC
	moveq      #$0, d0
	move.b     ($FFFFFE16).w, d0
	cmpi.w     #$7, ($FFFFFFB0).w
	bcc.s      loc_004A10
	lea        ($FFFFFFB2).w, a1

loc_0049FE:	; $0049FE
	tst.b      (a1, d0.w)
	beq.s      loc_004A10
	addq.w     #$1, d0
	cmpi.w     #$7, d0
	bcs.s      loc_0049FE
	moveq      #$0, d0
	bra.s      loc_0049FE

loc_004A10:	; $004A10
	andi.w     #$7, d0
	move.b     d0, ($FFFFFE16).w
	move.w     d0, d1
	lsl.w      #$2, d0
	movea.l    (a2, d0.w), a2
	lea        ($FFFF8000).w, a3
	move.w     #$ff, d0

loc_004A28:	; $004A28
	move.l     (a2)+, (a3)+
	dbf        d0, loc_004A28
	move.w     (a2)+, ($FFFFE426).w
	move.w     (a2)+, ($FFFFE422).w
	move.w     (a2)+, ($FFFFE424).w
	move.w     (a2)+, ($FFFFE442).w
	lsl.w      #$4, d1
	lea        ($4cb6).l, a1
	lea        ($FFFFFC80).w, a2
	movea.l    $4(a1, d1.w), a1
	move.l     a1, ($FFFFE446).w
	move.l     (a1)+, $70(a2)
	move.l     (a1)+, $74(a2)
	move.l     (a1)+, $78(a2)
	move.l     (a1)+, $7c(a2)
	move.l     $10(a1), $50(a2)
	move.w     $14(a1), $54(a2)
	bsr.w      sub_8CDC
	bsr.w      Load_SSSprite_Mappings
	clr.b      ($FFFFF711).w
	move.b     #$ff, ($FFFFE43C).w
	move.b     #$80, ($FFFFE43D).w
	move.w     #$1000, ($FFFFE444).w
	move.w     #$708, ($FFFFE43E).w
	move.w     #$0, ($FFFFEE80).w
	move.w     #$0, ($FFFFEE84).w
	move.w     #$ffff, ($FFFFEEAA).w
	move.l     #$5264, ($FFFFB000).w
	move.l     #$56c8, ($FFFFB128).w
	tst.w      ($FFFFFF0A).w
	bne.s      loc_004ACA
	move.l     #$5490, ($FFFFB04A).w
	move.l     #$572c, ($FFFFB172).w

loc_004ACA:	; $004ACA
	move.l     #$50b8, ($FFFFB094).w
	move.l     #$5100, ($FFFFB0DE).w
	jsr        ($8940).l
	bsr.w      nimate_SSRings
	bsr.w      Touch_SSSprites
	jsr        ($8b30).l
	jsr        $5ab8(pc)
	bsr.w      sub_8B9A
	move.b     #$1, ($FFFFE433).w
	move.b     #$1c, ($FFFFF62A).w
	bsr.w      Wait_VSync
	move.b     #$0, ($FFFFE433).w
	move.w     #$8c89, ($c00004).l
	moveq      #$1c, d0
	bsr.w      Z80_DefaultVariables_end
	move.w     ($FFFFF60E).w, d0
	ori.b      #$40, d0
	move.w     d0, ($c00004).l
	bsr.w      Pal_FadeFromWhite

loc_004B2C:	; $004B2C
	bsr.w      Pause_Game
	move.b     #$1c, ($FFFFF62A).w
	jsr        ($1e42).l
	bsr.w      Wait_VSync
	addq.w     #$1, ($FFFFFE04).w
	jsr        ($8940).l
	bsr.w      nimate_SSRings
	bsr.w      Touch_SSSprites
	jsr        ($8b30).l
	jsr        $5ab8(pc)
	bsr.w      sub_8B9A
	bsr.w      sub_89E2
	bsr.w      Process_Nem_Queue_Init
	jsr        ($1d50).l
	cmpi.b     #$4, ($FFFFF600).w
	beq.s      loc_004B2C
	tst.w      ($FFFFFFF0).w
	beq.s      loc_004B82
	move.b     #$0, ($FFFFF600).w

loc_004B82:	; $004B82
	move.w     #$3c, ($FFFFF614).w
	move.w     #$3f, ($FFFFF626).w
	clr.w      ($FFFFF794).w

loc_004B92:	; $004B92
	move.b     #$1c, ($FFFFF62A).w
	bsr.w      Wait_VSync
	jsr        ($8940).l
	bsr.w      nimate_SSRings
	bsr.w      Touch_SSSprites
	jsr        ($8b30).l
	jsr        $5ab8(pc)
	bsr.w      sub_8B9A
	bsr.w      sub_89E2
	bsr.w      Process_Nem_Queue_Init
	jsr        ($1d50).l
	subq.w     #$1, ($FFFFF794).w
	bpl.s      loc_004BD6
	move.w     #$2, ($FFFFF794).w
	bsr.w      Pal_ToWhite

loc_004BD6:	; $004BD6
	tst.w      ($FFFFF614).w
	bne.s      loc_004B92
	rts

Rotate_SSPal:	; $004BDE
	tst.b      ($FFFFE433).w
	bne.s      loc_004C22
	lea        ($4cb6).l, a1
	move.w     ($FFFFE420).w, d0
	cmpi.w     #$10, d0
	bcs.s      loc_004C02
	tst.b      ($FFFFE42A).w
	bpl.s      loc_004C22
	move.b     ($FFFFE42F).w, d0
	andi.w     #$f, d0

loc_004C02:	; $004C02
	andi.w     #$e, d0
	neg.w      d0
	addi.w     #$10, d0
	movea.l    ($FFFFE446).w, a1
	lea        (a1, d0.w), a1
	lea        ($FFFFFC70).w, a2
	move.w     #$7, d0

loc_004C1C:	; $004C1C
	move.w     (a1)+, (a2)+
	dbf        d0, loc_004C1C

loc_004C22:	; $004C22
	rts

Update_SSMap:	; $004C24
	lea        ($c00000).l, a6
	lea        ($4cb6).l, a1
	move.w     ($FFFFE420).w, d0
	cmp.b      ($FFFFE42C).w, d0
	beq.s      loc_004C80
	move.b     d0, ($FFFFE42C).w
	lsl.w      #$3, d0
	movea.l    (a1, d0.w), a3
	lea        $10e(a3), a1
	dc.w $23FC,$419E,$0003,$00C0,$0004	; move.l     #$419e0003, ($c00004).l
	moveq      #$9, d1

loc_004C54:	; $004C54
	move.w     (a1)+, (a6)
	dbf        d1, loc_004C54
	lea        $140(a3), a3
	move.l     #$42000003, d0
	moveq      #$27, d1
	moveq      #$17, d2
	move.l     #$800000, d4

loc_004C6E:	; $004C6E
	move.l     d0, $4(a6)
	move.w     d1, d3

loc_004C74:	; $004C74
	move.w     (a3)+, (a6)
	dbf        d3, loc_004C74
	add.l      d4, d0
	dbf        d2, loc_004C6E

loc_004C80:	; $004C80
	tst.b      ($FFFFE43C).w
	beq.s      loc_004C9A
	move.b     #$0, ($FFFFE43C).w
	move.l     #$40860003, d0
	move.w     ($FFFFE438).w, d1
	bsr.w      raw_SSNum

loc_004C9A:	; $004C9A
	tst.b      ($FFFFE43D).w
	bpl.s      loc_004CB4
	bclr       #$7, ($FFFFE43D).w
	move.l     #$40be0003, d0
	move.w     ($FFFFE43A).w, d1
	bsr.w      raw_SSNum

loc_004CB4:	; $004CB4
	rts

SS_Pal_Map_Ptrs:	; $004CB6
	dc.w $0004,$442C,$0000,$4DEE,$0004,$4CEC,$0000,$4DEE
	dc.w $0004,$442C,$0000,$4E14,$0004,$4CEC,$0000,$4E14
	dc.w $0004,$442C,$0000,$4E3A,$0004,$4CEC,$0000,$4E3A
	dc.w $0004,$442C,$0000,$4E60,$0004,$4CEC,$0000,$4E60
	dc.w $0004,$442C,$0000,$4E86,$0004,$4CEC,$0000,$4E86
	dc.w $0004,$442C,$0000,$4EAC,$0004,$4CEC,$0000,$4EAC
	dc.w $0004,$442C,$0000,$4ED2,$0004,$4CEC,$0000,$4ED2
	dc.w $0004,$442C,$0000,$4EF8,$0004,$4CEC,$0000,$4EF8
	dc.w $0004,$8A2C,$0000,$4DEE,$0004,$816C,$0000,$4DEE
	dc.w $0004,$78AC,$0000,$4DEE,$0004,$6FEC,$0000,$4DEE
	dc.w $0004,$672C,$0000,$4DEE,$0004,$5E6C,$0000,$4DEE
	dc.w $0004,$55AC,$0000,$4DEE

Pal_SStage_Main:	; $004D6E
	dc.w $0000,$0EEE,$064E,$000E,$0008,$0004,$064E,$000E
	dc.w $0E44,$0E22,$0A02,$0400,$000E,$0248,$08AE,$0A66
	dc.w $0000,$0EEE,$0EEC,$0ECC,$0666,$0222,$064E,$000E
	dc.w $00CE,$008E,$004A,$0026,$000E,$0248,$08AE,$0CAA
	dc.w $0000,$0EEE,$0EA4,$0E42,$0820,$0400,$0EA4,$0E42
	dc.w $0E40,$0EA0,$0EEA,$0EEE,$00EE,$0088,$0022,$0000
	dc.w $0000,$0EEE,$00EE,$00AE,$006A,$0004,$00EE,$00AE
	dc.w $000E,$000E,$000E,$000E,$0EEE,$0EEE,$0EEE,$0EEE

Pal_SStage_1:	; $004DEE
	dc.w $008E,$008E,$008E,$008E,$0026,$0026,$0026,$0026
	dc.w $008E,$008E,$008E,$008E,$0026,$0026,$0026,$0026
	dc.w $0E40,$0EA0,$0EEA

Pal_SStage_2:	; $004E14
	dc.w $0062,$0062,$0062,$0062,$0AE0,$0AE0,$0AE0,$0AE0
	dc.w $0062,$0062,$0062,$0062,$0AE0,$0AE0,$0AE0,$0AE0
	dc.w $0604,$0A6C,$0EEE

Pal_SStage_3:	; $004E3A
	dc.w $006E,$006E,$006E,$006E,$0AEE,$0AEE,$0AEE,$0AEE
	dc.w $006E,$006E,$006E,$006E,$0AEE,$0AEE,$0AEE,$0AEE
	dc.w $0E40,$0EA4,$0AEE

Pal_SStage_4:	; $004E60
	dc.w $0EEE,$0EEE,$0EEE,$0EEE,$000C,$000C,$000C,$000C
	dc.w $0EEE,$0EEE,$0EEE,$0EEE,$000C,$000C,$000C,$000C
	dc.w $0000,$00CE,$0AEE

Pal_SStage_5:	; $004E86
	dc.w $0424,$0424,$0424,$0424,$008E,$008E,$008E,$008E
	dc.w $0424,$0424,$0424,$0424,$008E,$008E,$008E,$008E
	dc.w $0200,$0666,$0EEA

Pal_SStage_6:	; $004EAC
	dc.w $0C40,$0C40,$0C40,$0C40,$0EEA,$0EEA,$0EEA,$0EEA
	dc.w $0C40,$0C40,$0C40,$0C40,$0EEA,$0EEA,$0EEA,$0EEA
	dc.w $0EC0,$0EE6,$0AEE

Pal_SStage_7:	; $004ED2
	dc.w $0A26,$0A26,$0A26,$0A26,$00CE,$00CE,$00CE,$00CE
	dc.w $0A26,$0A26,$0A26,$0A26,$00CE,$00CE,$00CE,$00CE
	dc.w $0E60,$0EA4,$0EEE

Pal_SStage_8:	; $004EF8
	dc.w $0E64,$0E64,$0E64,$0E64,$0E20,$0E20,$0E20,$0E20
	dc.w $0E64,$0E64,$0E64,$0E64,$0E20,$0E20,$0E20,$0E20
	dc.w $0E40,$0EA0,$0EEA

raw_SSNum:	; $004F1E
	lea        ($4f6e).l, a2
	moveq      #$2, d6
	lea        $4f74(pc), a1

loc_004F2A:	; $004F2A
	moveq      #$0, d2
	move.w     (a2)+, d3

loc_004F2E:	; $004F2E
	sub.w      d3, d1
	bcs.s      loc_004F36
	addq.w     #$1, d2
	bra.s      loc_004F2E

loc_004F36:	; $004F36
	add.w      d3, d1
	move.l     d0, $4(a6)
	add.w      d2, d2
	add.w      d2, d2
	lea        (a1, d2.w), a3
	move.l     (a3), (a6)
	addi.l     #$800000, d0
	move.l     d0, $4(a6)
	move.l     $28(a3), (a6)
	addi.l     #$800000, d0
	move.l     d0, $4(a6)
	move.l     $50(a3), (a6)
	subi.l     #$fc0000, d0
	dbf        d6, loc_004F2A
	rts

SSNum_Precision:	; $004F6E
	dc.w $0064,$000A,$0001

MapUnc_SSNum:	; $004F74
	dc.w $C781,$CF81,$C782,$C783,$C781,$CF81,$C781,$CF81
	dc.w $C784,$C785,$C786,$C787,$C781,$CF81,$CF87,$C788
	dc.w $C781,$CF81,$C781,$CF81,$C78A,$CF8A,$C78B,$C78C
	dc.w $C78D,$C78E,$C78F,$C790,$C791,$C792,$C793,$C794
	dc.w $C795,$C796,$C797,$C798,$C799,$CF99,$DF96,$DF95
	dc.w $D781,$DF81,$C79B,$D783,$DF88,$D787,$D781,$DF81
	dc.w $C79C,$C79D,$D781,$DF81,$D781,$DF81,$C79E,$C79F
	dc.w $D781,$DF81,$D781,$DF81

MapUnc_SSNum000:	; $004FEC
	dc.w $CF89,$C781,$CF81,$C781,$CF81,$C781,$CF81,$C789
	dc.w $CF9A,$C78A,$CF8A,$C78A,$CF8A,$C78A,$CF8A,$C79A
	dc.w $DF89,$D781,$DF81,$D781,$DF81,$D781,$DF81,$D789

llocateObjectAfterCurrent_SpecialStage:	; $00501C
	movea.l    a0, a1
	move.w     #$cf82, d0
	sub.w      a0, d0
	lsr.w      #$6, d0
	move.b     $5038(pc, d0.w), d0
	bmi.s      loc_005036
	lea        $4a(a1), a1
	tst.l      (a1)
	dbeq       d0, $502c

loc_005036:	; $005036
	rts
	dc.w $FF00,$0102,$0304,$0505,$0607,$0809,$0A0B,$0B0C
	dc.w $0D0E,$0F10,$1112,$1213,$1415,$1617,$1818,$191A
	dc.w $1B1C,$1D1E,$1E1F,$2021,$2223,$2425,$2526,$2728
	dc.w $292A,$2B2B,$2C2D,$2E2F,$3031,$3232,$3334,$3536
	dc.w $3738,$3839,$3A3B,$3C3D,$3E3E,$3F40,$4142,$4344
	dc.w $4545,$4647,$4849,$4A4B,$4B4C,$4D4E,$4F50,$5152
	dc.w $5253,$5455,$5657,$5858,$595A,$5B5C,$5D5E,$5E5F
	dc.w $6061,$6263,$6465,$6566,$6768,$696A,$6B6B,$6C6D

Obj_SStage_7D70:	; $0050B8
	move.b     #$80, $7(a0)
	move.b     #$80, $6(a0)
	move.w     #$0, $8(a0)
	move.l     #$50f0, $c(a0)
	move.w     #$c589, $a(a0)
	move.w     #$120, $10(a0)
	move.w     #$94, $14(a0)
	move.l     #$50ea, (a0)
	jmp        ($89e2).l

Map_SSIcons:	; $0050F0
	dc.w $0002,$0002,$F40A,$0000,$FFA8,$F40A,$0009,$0040

Obj_SStage_7DB8:	; $005100
	jsr        ($501c).l
	bne.w      loc_00511C
	move.l     #$511c, (a1)
	bset       #$0, $2a(a1)
	move.b     #$1, $22(a1)

loc_00511C:	; $00511C
	move.b     #$80, $7(a0)
	move.b     #$80, $6(a0)
	move.w     #$0, $8(a0)
	move.l     #$5218, $c(a0)
	move.w     #$a55f, $a(a0)
	move.w     #$120, $10(a0)
	move.w     #$e8, $14(a0)
	move.w     #$b4, $32(a0)
	move.l     #$5154, (a0)
	tst.w      $32(a0)
	beq.s      loc_005164
	subq.w     #$1, $32(a0)
	jmp        ($89e2).l

loc_005164:	; $005164
	cmpi.w     #$c0, $30(a0)
	bcs.s      loc_005184
	move.l     #$51a6, (a0)
	addq.b     #$2, $22(a0)
	tst.w      ($FFFFE428).w
	bne.s      loc_00518A
	move.b     #$1, ($FFFFE431).w
	bra.s      loc_00518A

loc_005184:	; $005184
	addi.w     #$10, $30(a0)

loc_00518A:	; $00518A
	move.w     $30(a0), d0
	btst       #$0, $2a(a0)
	bne.s      loc_005198
	neg.w      d0

loc_005198:	; $005198
	addi.w     #$120, d0
	move.w     d0, $10(a0)
	jmp        ($89e2).l
	tst.w      ($FFFFE442).w
	beq.s      loc_0051AE
	rts

loc_0051AE:	; $0051AE
	subi.w     #$10, $30(a0)
	bne.s      loc_0051C2
	move.l     #$51de, (a0)
	move.w     #$b4, $32(a0)

loc_0051C2:	; $0051C2
	move.w     $30(a0), d0
	btst       #$0, $2a(a0)
	bne.s      loc_0051D0
	neg.w      d0

loc_0051D0:	; $0051D0
	addi.w     #$120, d0
	move.w     d0, $10(a0)
	jmp        ($89e2).l
	tst.w      $32(a0)
	beq.s      loc_0051EE
	subq.w     #$1, $32(a0)
	jmp        ($89e2).l

loc_0051EE:	; $0051EE
	cmpi.w     #$c0, $30(a0)
	bcc.s      loc_0051FC
	addi.w     #$10, $30(a0)

loc_0051FC:	; $0051FC
	move.w     $30(a0), d0
	btst       #$0, $2a(a0)
	bne.s      loc_00520A
	neg.w      d0

loc_00520A:	; $00520A
	addi.w     #$120, d0
	move.w     d0, $10(a0)
	jmp        ($89e2).l

Map_GetBlueSpheres:	; $005218
	dc.w $0008,$001C,$0030,$003E,$0003,$F805,$0199,$FFB0
	dc.w $F809,$0000,$FFC0,$F80D,$0006,$FFE0,$0003,$F80D
	dc.w $000E,$0008,$F809,$0016,$0028,$F805,$0999,$0040
	dc.w $0002,$F805,$0199,$FFD4,$F80D,$001C,$FFE4,$0002
	dc.w $F809,$0024,$0004,$F805,$0999,$001C

Obj_SStage_7F1C:	; $005264
	move.b     #$4, $4(a0)
	move.b     #$10, $7(a0)
	move.b     #$10, $6(a0)
	move.w     #$200, $8(a0)
	move.l     #$41380, $c(a0)
	move.w     #$87d4, $a(a0)
	cmpi.w     #$2, ($FFFFFF0A).w
	bne.s      loc_0052B4
	move.l     #$42406, $c(a0)
	move.w     #$a7eb, $a(a0)
	jsr        ($501c).l
	bne.w      loc_0052B4
	move.l     #$5636, (a1)
	move.w     a0, $3e(a1)

loc_0052B4:	; $0052B4
	move.w     #$a0, $30(a0)
	move.w     #$70, $32(a0)
	move.w     #$0, $34(a0)
	move.w     #$f800, $36(a0)
	move.w     #$0, $38(a0)
	bsr.w      sub_8402
	move.b     #$ff, $3a(a0)
	move.l     #$52e2, (a0)
	tst.w      ($FFFFE43E).w
	beq.s      loc_005316
	subq.w     #$1, ($FFFFE43E).w
	bne.s      loc_005316
	move.w     #$708, ($FFFFE43E).w
	cmpi.w     #$2000, ($FFFFE444).w
	beq.s      loc_005316
	addi.w     #$400, ($FFFFE444).w
	move.b     ($FFFFE444).w, d0
	subi.b     #$20, d0
	neg.b      d0
	add.b      d0, d0
	addq.b     #$8, d0
	jsr        ($15ea).l

loc_005316:	; $005316
	bsr.w      sub_8476
	moveq      #$c, d0
	move.w     ($FFFFE428).w, d1
	beq.s      loc_005340
	asr.w      #$5, d1
	add.w      d1, $24(a0)
	moveq      #$0, d0
	move.b     $24(a0), d0
	bpl.s      loc_005336
	addi.b     #$c, d0
	bra.s      loc_005340

loc_005336:	; $005336
	cmpi.b     #$c, d0
	bcs.s      loc_005340
	subi.b     #$c, d0

loc_005340:	; $005340
	move.b     d0, $24(a0)
	lea        ($5466).l, a1
	tst.b      ($FFFFE432).w
	bpl.s      loc_005364
	lea        ($5474).l, a1
	move.w     ($FFFFE428).w, d1
	bne.s      loc_005364
	move.b     ($FFFFFE05).w, d0
	andi.w     #$3, d0

loc_005364:	; $005364
	move.b     (a1, d0.w), $22(a0)
	tst.b      ($FFFFE44C).w
	bne.s      loc_005386
	move.w     ($FFFFF604).w, d0
	andi.w     #$70, d0
	beq.s      loc_005386
	tst.b      ($FFFFE432).w
	bmi.s      loc_005386
	move.b     #$1, ($FFFFE432).w

loc_005386:	; $005386
	move.b     ($FFFFE426).w, d0
	andi.b     #$3f, d0
	bne.w      loc_0053EA
	cmpi.b     #$1, ($FFFFE432).w
	bne.s      loc_0053B6
	move.l     #$fff00000, $40(a0)
	move.b     #$80, ($FFFFE432).w
	move.b     #$0, ($FFFFE42A).w
	moveq      #$62, d0
	jsr        ($15a8).l

loc_0053B6:	; $0053B6
	tst.b      ($FFFFE432).w
	bpl.s      loc_0053EA
	move.l     $3c(a0), d0
	add.l      $40(a0), d0
	bmi.s      loc_0053D0
	moveq      #$0, d0
	move.l     d0, $40(a0)
	move.b     d0, ($FFFFE432).w

loc_0053D0:	; $0053D0
	move.w     ($FFFFE444).w, d1
	ext.l      d1
	lsl.l      #$4, d1
	add.l      d1, $40(a0)
	move.l     d0, $3c(a0)
	swap       d0
	addi.w     #$f800, d0
	move.w     d0, $36(a0)

loc_0053EA:	; $0053EA
	bsr.w      sub_8402
	bsr.w      sub_8434
	jsr        ($89e2).l
	lea        ($41398).l, a2
	move.l     #$40000, d6
	move.w     #$fa80, d4
	cmpi.w     #$2, ($FFFFFF0A).w
	bne.s      loc_005420
	lea        ($4241e).l, a2
	move.l     #$414a6, d6
	move.w     #$fd60, d4

loc_005420:	; $005420
	moveq      #$0, d0
	move.b     $22(a0), d0
	cmp.b      $3a(a0), d0
	beq.s      loc_005464
	move.b     d0, $3a(a0)
	add.w      d0, d0
	adda.w     (a2, d0.w), a2
	move.w     (a2)+, d5
	subq.w     #$1, d5
	bmi.s      loc_005464

loc_00543C:	; $00543C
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
	jsr        ($174e).l
	dbf        d5, loc_00543C

loc_005464:	; $005464
	rts

yte_811E:	; $005466
	dc.w $0206,$0708,$0706,$0203,$0405,$0403,$0100

yte_812C:	; $005474
	dc.w $090B,$0A0B,$090B,$0A0B,$090B,$0A0B,$0B00

yte_813A:	; $005482
	dc.w $090A,$0B09,$0A0B,$090A,$0B09,$0A0B,$0B00

Obj_SStage_8148:	; $005490
	move.b     #$4, $4(a0)
	move.b     #$10, $7(a0)
	move.b     #$10, $6(a0)
	move.w     #$180, $8(a0)
	move.l     #$42406, $c(a0)
	move.w     #$a7eb, $a(a0)
	move.w     #$a0, $30(a0)
	move.w     #$70, $32(a0)
	move.w     #$0, $34(a0)
	move.w     #$f800, $36(a0)
	move.w     #$ffe0, $38(a0)
	move.b     #$ff, $3a(a0)
	bsr.w      sub_82CE
	jsr        ($501c).l
	bne.w      loc_0054F2
	move.l     #$5636, (a1)
	move.w     a0, $3e(a1)

loc_0054F2:	; $0054F2
	move.l     #$54f8, (a0)
	moveq      #$c, d0
	move.w     ($FFFFE428).w, d1
	beq.s      loc_00551E
	asr.w      #$5, d1
	add.w      d1, $24(a0)
	moveq      #$0, d0
	move.b     $24(a0), d0
	bpl.s      loc_005514
	addi.b     #$c, d0
	bra.s      loc_00551E

loc_005514:	; $005514
	cmpi.b     #$c, d0
	bcs.s      loc_00551E
	subi.b     #$c, d0

loc_00551E:	; $00551E
	move.b     d0, $24(a0)
	lea        ($5466).l, a1
	tst.b      ($FFFFE440).w
	beq.s      loc_005542
	lea        ($5482).l, a1
	move.w     ($FFFFE428).w, d1
	bne.s      loc_005542
	move.b     ($FFFFFE05).w, d0
	andi.w     #$3, d0

loc_005542:	; $005542
	move.b     (a1, d0.w), $22(a0)
	bsr.w      sub_8272
	andi.w     #$70, d0
	beq.s      loc_00556E
	tst.b      ($FFFFE440).w
	bne.s      loc_00556E
	move.l     #$fff00000, $40(a0)
	move.b     #$1, ($FFFFE440).w
	moveq      #$62, d0
	jsr        ($15a8).l

loc_00556E:	; $00556E
	move.l     $3c(a0), d0
	add.l      $40(a0), d0
	bmi.s      loc_005582
	moveq      #$0, d0
	move.l     d0, $40(a0)
	move.b     d0, ($FFFFE440).w

loc_005582:	; $005582
	move.w     ($FFFFE444).w, d1
	ext.l      d1
	lsl.l      #$4, d1
	add.l      d1, $40(a0)
	move.l     d0, $3c(a0)
	swap       d0
	addi.w     #$f800, d0
	move.w     d0, $36(a0)
	bsr.w      sub_8434
	jsr        ($89e2).l
	lea        ($4241e).l, a2
	move.l     #$414a6, d6
	move.w     #$fd60, d4
	bra.w      loc_005420

sub_8272:	; $0055BA
	move.w     ($FFFFEE26).w, d0
	lea        ($FFFFE500).w, a1
	lea        (a1, d0.w), a1
	move.w     ($FFFFF604).w, (a1)
	move.b     ($FFFFE432).w, $2(a1)
	addq.b     #$4, ($FFFFEE27).w
	move.b     ($FFFFF606).w, d0
	andi.b     #$7f, d0
	beq.s      loc_0055E4
	move.w     #$258, ($FFFFF702).w

loc_0055E4:	; $0055E4
	tst.w      ($FFFFF702).w
	beq.s      loc_0055F4
	subq.w     #$1, ($FFFFF702).w
	move.w     ($FFFFF606).w, d0
	rts

loc_0055F4:	; $0055F4
	lea        ($FFFFE500).w, a1
	move.w     #$8, d1
	lsl.b      #$2, d1
	addq.b     #$4, d1
	move.w     ($FFFFEE26).w, d0
	sub.b      d1, d0
	move.b     $2(a1, d0.w), d1
	moveq      #$0, d0
	tst.b      d1
	bpl.s      loc_005614
	move.w     #$70, d0

loc_005614:	; $005614
	rts

sub_82CE:	; $005616
	lea        ($FFFFE500).w, a2
	move.w     #$3f, d0

loc_00561E:	; $00561E
	move.l     #$0, (a2)+
	dbf        d0, loc_00561E
	move.w     #$0, ($FFFFEE26).w
	move.w     #$0, ($FFFFF702).w
	rts

Obj_SStage_82EE:	; $005636
	move.b     #$4, $4(a0)
	move.b     #$10, $7(a0)
	move.b     #$10, $6(a0)
	move.w     #$100, $8(a0)
	move.l     #$42c34, $c(a0)
	move.w     #$a7b0, $a(a0)
	move.w     #$a0, $30(a0)
	move.w     #$70, $32(a0)
	move.b     #$ff, $3a(a0)
	move.b     #$1, $22(a0)
	move.l     #$567a, (a0)
	movea.w    $3e(a0), a1
	move.w     $10(a1), $10(a0)
	move.w     $14(a1), $14(a0)
	move.w     #$2aaa, d0
	move.w     ($FFFFE428).w, d1
	bmi.s      loc_005696
	add.w      d1, d0

loc_005696:	; $005696
	add.w      d0, $24(a0)
	bcc.s      loc_0056AE
	move.b     $22(a0), d0
	addq.b     #$1, d0
	cmpi.b     #$f, d0
	bcs.s      loc_0056AA
	moveq      #$1, d0

loc_0056AA:	; $0056AA
	move.b     d0, $22(a0)

loc_0056AE:	; $0056AE
	jsr        ($89e2).l
	lea        ($42c52).l, a2
	move.l     #$42534, d6
	move.w     #$f600, d4
	bra.w      loc_005420

Obj_SStage_8380:	; $0056C8
	move.w     #$0, $34(a0)
	move.w     #$f800, $36(a0)
	move.w     #$0, $38(a0)

loc_0056DA:	; $0056DA
	move.b     #$4, $4(a0)
	move.b     #$10, $7(a0)
	move.b     #$10, $6(a0)
	move.w     #$380, $8(a0)
	move.l     #$5740, $c(a0)
	move.w     #$e7a0, $a(a0)
	move.w     #$a0, $30(a0)
	move.w     #$70, $32(a0)
	move.b     #$ff, $3a(a0)
	bsr.w      sub_8434
	move.l     #$571e, (a0)
	rts
	tst.b      ($FFFFE433).w
	beq.s      loc_005726
	rts

loc_005726:	; $005726
	jmp        ($89e2).l

Obj_SStage_83E4:	; $00572C
	move.w     #$0, $34(a0)
	move.w     #$f800, $36(a0)
	move.w     #$ffe0, $38(a0)
	bra.s      loc_0056DA

Map_SStageShadow:	; $005740
	dc.w $0002,$0001,$F40F,$0000,$FFF0

sub_8402:	; $00574A
	move.w     ($FFFFE404).w, d0
	lea        ($FFFFE40E).w, a1
	bsr.w      GetScalars2
	move.w     ($FFFFE402).w, d0
	lea        ($FFFFE40A).w, a1
	bsr.w      GetScalars2
	move.w     ($FFFFE400).w, d0
	lea        ($FFFFE406).w, a1
	bsr.w      GetScalars2
	move.w     #$e0, d0
	lea        ($FFFFE41C).w, a1
	bsr.w      GetScalars2
	rts

sub_8434:	; $00577C
	move.w     $34(a0), d1
	move.w     $36(a0), d2
	move.w     $38(a0), d0
	bsr.w      sub_8FE4
	bsr.w      sub_8FBA
	bsr.w      sub_8F90
	addi.w     #$100, d0
	addi.w     #$980, d2
	bsr.w      sub_900E
	ext.l      d1
	lsl.l      #$8, d1
	divs.w     d0, d1
	ext.l      d2
	lsl.l      #$8, d2
	divs.w     d0, d2
	add.w      $30(a0), d1
	move.w     d1, $10(a0)
	add.w      $32(a0), d2
	move.w     d2, $14(a0)
	rts

sub_8476:	; $0057BE
	tst.b      ($FFFFE433).w
	beq.s      loc_0057EC
	cmpi.b     #$61, ($FFFFE433).w
	bcc.s      loc_0057D8
	moveq      #$8, d1
	add.b      d1, ($FFFFE426).w
	addq.b     #$1, ($FFFFE433).w
	rts

loc_0057D8:	; $0057D8
	move.w     ($FFFFE422).w, d0
	or.w       ($FFFFE424).w, d0
	andi.w     #$e0, d0
	beq.s      loc_0057EC
	move.b     #$0, ($FFFFE433).w

loc_0057EC:	; $0057EC
	move.w     ($FFFFE422).w, d3
	btst       #$6, ($FFFFE426).w
	bne.s      loc_0057FC
	move.w     ($FFFFE424).w, d3

loc_0057FC:	; $0057FC
	moveq      #$0, d2
	move.b     ($FFFFE42A).w, d1
	beq.s      loc_005838
	andi.w     #$e0, d3
	bne.s      loc_005838
	tst.b      ($FFFFE432).w
	bmi.s      loc_005844
	add.b      d1, ($FFFFE426).w
	move.b     ($FFFFE426).w, d0
	andi.b     #$3f, d0
	bne.w      loc_005944
	move.b     #$0, ($FFFFE42A).w
	move.b     #$0, ($FFFFE42B).w
	tst.w      ($FFFFE428).w
	beq.s      loc_005838
	move.b     #$1, ($FFFFE430).w

loc_005838:	; $005838
	andi.w     #$e0, d3
	beq.s      loc_005844
	move.b     #$0, ($FFFFE430).w

loc_005844:	; $005844
	move.b     ($FFFFF604).w, d1
	move.w     ($FFFFE428).w, d2
	tst.b      ($FFFFE44C).w
	bne.w      loc_00591C
	tst.b      ($FFFFE42B).w
	bne.s      loc_00587A
	btst       #$0, d1
	beq.s      loc_005866
	move.b     #$1, ($FFFFE431).w

loc_005866:	; $005866
	tst.b      ($FFFFE431).w
	beq.s      loc_00587A
	move.w     ($FFFFE444).w, d3
	addi.w     #$200, d2
	cmp.w      d3, d2
	blt.s      loc_00587A
	move.w     d3, d2

loc_00587A:	; $00587A
	tst.b      ($FFFFE430).w
	bne.s      loc_005898
	btst       #$2, d1
	beq.s      loc_00588C
	move.b     #$4, ($FFFFE42A).w

loc_00588C:	; $00588C
	btst       #$3, d1
	beq.s      loc_005898
	move.b     #$fc, ($FFFFE42A).w

loc_005898:	; $005898
	move.w     d2, ($FFFFE428).w
	tst.b      ($FFFFE42B).w
	beq.s      loc_00591C
	move.w     ($FFFFE422).w, d0
	btst       #$6, ($FFFFE426).w
	bne.s      loc_0058B2
	move.w     ($FFFFE424).w, d0

loc_0058B2:	; $0058B2
	andi.w     #$e0, d0
	bne.s      loc_0058F6
	move.w     ($FFFFE422).w, d0
	addi.w     #$80, d0
	lsr.w      #$8, d0
	andi.w     #$1f, d0
	move.w     ($FFFFE424).w, d1
	addi.w     #$80, d1
	lsr.w      #$8, d1
	andi.w     #$1f, d1
	lsl.w      #$5, d1
	or.b       d0, d1
	cmp.w      ($FFFFE44E).w, d1
	beq.s      loc_0058F6
	move.b     #$0, ($FFFFE42B).w
	move.w     ($FFFFE444).w, d2
	tst.w      ($FFFFE428).w
	bmi.s      loc_0058F0
	neg.w      d2

loc_0058F0:	; $0058F0
	move.w     d2, ($FFFFE428).w
	rts

loc_0058F6:	; $0058F6
	move.w     ($FFFFE428).w, d2
	bne.s      loc_00591A
	move.b     #$0, ($FFFFE42B).w
	move.b     #$1, ($FFFFE431).w
	move.w     ($FFFFE444).w, d2
	tst.w      ($FFFFE428).w
	bmi.s      loc_005914
	neg.w      d2

loc_005914:	; $005914
	move.w     d2, ($FFFFE428).w
	bra.s      loc_00591C

loc_00591A:	; $00591A
	neg.w      d2

loc_00591C:	; $00591C
	move.b     ($FFFFE426).w, d0
	jsr        ($1f72).l
	muls.w     d2, d0
	muls.w     d2, d1
	swap       d0
	sub.w      d0, ($FFFFE422).w
	swap       d1
	sub.w      d1, ($FFFFE424).w
	tst.b      ($FFFFE432).w
	bmi.s      loc_005944
	tst.b      ($FFFFE44C).w
	bne.s      loc_005944
	bsr.s      sub_85FE

loc_005944:	; $005944
	rts

sub_85FE:	; $005946
	lea        ($FFFF8000).w, a1
	move.w     ($FFFFE422).w, d0
	addi.w     #$80, d0
	lsr.w      #$8, d0
	andi.w     #$1f, d0
	move.w     ($FFFFE424).w, d1
	addi.w     #$80, d1
	lsr.w      #$8, d1
	andi.w     #$1f, d1
	lsl.w      #$5, d1
	or.b       d0, d1
	lea        (a1, d1.w), a1
	move.b     (a1), d2
	beq.w      loc_005A76
	cmpi.b     #$1, d2
	bne.s      loc_0059B6
	move.w     ($FFFFE422).w, d0
	or.w       ($FFFFE424).w, d0
	andi.w     #$e0, d0
	bne.s      loc_0059B4
	tst.b      ($FFFFE433).w
	bne.s      loc_0059B4
	move.b     #$1, ($FFFFE433).w
	move.b     #$8, ($FFFFF600).w
	tst.b      ($FFFFFE48).w
	beq.s      loc_0059AC
	move.w     ($FFFFFE4A).w, ($FFFFFE10).w
	ori.b      #$80, ($FFFFFE2A).w

loc_0059AC:	; $0059AC
	moveq      #$6a, d0
	jsr        ($15a8).l

loc_0059B4:	; $0059B4
	rts

loc_0059B6:	; $0059B6
	cmpi.b     #$2, d2
	bne.s      loc_0059D4
	bsr.w      ind_SStageCollisionResponseSlot
	bne.s      loc_0059CA
	move.b     #$2, (a2)
	move.l     a1, $4(a2)

loc_0059CA:	; $0059CA
	moveq      #$65, d0
	jsr        ($15a8).l
	rts

loc_0059D4:	; $0059D4
	cmpi.b     #$3, d2
	bne.s      loc_0059FA
	tst.b      ($FFFFE42B).w
	bne.s      loc_0059FA
	move.w     d1, ($FFFFE44E).w
	move.b     #$1, ($FFFFE42B).w
	move.b     #$0, ($FFFFE431).w
	moveq      #-86, d0
	jsr        ($15a8).l
	rts

loc_0059FA:	; $0059FA
	cmpi.b     #$4, d2
	bne.s      loc_005A76
	bsr.w      ind_SStageCollisionResponseSlot
	bne.s      loc_005A0E
	move.b     #$1, (a2)
	move.l     a1, $4(a2)

loc_005A0E:	; $005A0E
	subq.w     #$1, ($FFFFE442).w
	bne.s      loc_005A1C
	moveq      #$68, d0
	jsr        ($1580).l

loc_005A1C:	; $005A1C
	addi.w     #$1, ($FFFFE43A).w
	bset       #$7, ($FFFFE43D).w
	cmpi.w     #$32, ($FFFFE43A).w
	bcs.s      loc_005A46
	bset       #$0, ($FFFFE43D).w
	bne.s      loc_005A46
	addq.b     #$1, ($FFFFFE18).w
	move.w     #$ffac, d0
	jmp        ($1580).l

loc_005A46:	; $005A46
	moveq      #$33, d0
	cmpi.w     #$64, ($FFFFE43A).w
	bcs.s      loc_005A6E
	bset       #$1, ($FFFFE43D).w
	beq.s      loc_005A68
	cmpi.w     #$c8, ($FFFFE43A).w
	bcs.s      loc_005A6E
	bset       #$2, ($FFFFE43D).w
	bne.s      loc_005A6E

loc_005A68:	; $005A68
	addq.b     #$1, ($FFFFFE12).w
	moveq      #-71, d0

loc_005A6E:	; $005A6E
	jsr        ($15a8).l
	rts

loc_005A76:	; $005A76
	rts
	dc.w $0018,$0006,$0001,$001F,$FFFF,$001F,$0000,$0000
	dc.w $0008,$0006,$FFFF,$001F,$FFFF,$001F,$0000,$0000
	dc.w $0008,$001A,$FFFF,$001F,$0001,$001F,$0000,$0000
	dc.w $0018,$001A,$0001,$001F,$0001,$001F,$0000,$0000

raw_SSSprites:	; $005AB8
	move.b     ($FFFFE426).w, d0
	andi.w     #$c0, d0
	lsr.w      #$2, d0
	lea        $5a78(pc, d0.w), a5
	moveq      #$0, d1
	move.b     ($FFFFE422).w, d1
	move.w     ($FFFFE422).w, d0
	addi.w     #$100, d0
	move.w     ($FFFFE424).w, d2
	andi.w     #$100, d2
	add.w      d2, d0
	btst       #$6, ($FFFFE426).w
	bne.s      loc_005AF8
	move.b     ($FFFFE424).w, d1
	move.w     ($FFFFE424).w, d0
	move.w     ($FFFFE422).w, d2
	andi.w     #$100, d2
	add.w      d2, d0

loc_005AF8:	; $005AF8
	tst.b      ($FFFFE426).w
	bmi.s      loc_005B0E
	neg.w      d0
	addi.w     #$1f, d0
	move.w     d0, d2
	andi.w     #$e0, d2
	beq.s      loc_005B0E
	addq.b     #$1, d1

loc_005B0E:	; $005B0E
	andi.w     #$1e0, d0
	lsr.w      #$5, d0
	move.w     d0, ($FFFFE420).w
	move.b     d0, ($FFFFE42F).w
	move.b     ($FFFFE426).w, d0
	andi.w     #$38, d0
	beq.s      loc_005B30
	lsr.w      #$3, d0
	addi.w     #$f, d0
	move.w     d0, ($FFFFE420).w

loc_005B30:	; $005B30
	lea        ($5cbc).l, a0
	tst.w      ($FFFFE44A).w
	beq.s      loc_005B42
	lea        ($5ce0).l, a0

loc_005B42:	; $005B42
	btst       #$6, ($FFFFE426).w
	bne.w      loc_005C04
	move.w     $2(a5), d5
	add.w      d1, d5
	and.w      $a(a5), d5
	move.w     ($FFFFE420).w, d0
	add.w      d0, d0
	add.w      d0, d0
	lea        ($4b96a).l, a1
	movea.l    (a1, d0.w), a1
	lea        ($FFFF8000).w, a2
	lea        ($FFFF8400).w, a4
	lea        ($FFFFF800).w, a6
	moveq      #$4f, d7
	moveq      #$0, d6
	move.b     ($FFFFF62C).w, d6
	sub.b      d6, d7
	lsl.w      #$3, d6
	adda.w     d6, a6
	moveq      #$f, d2

loc_005B84:	; $005B84
	move.w     (a5), d4
	moveq      #$0, d0
	move.b     ($FFFFE422).w, d0
	add.w      d0, d4
	and.w      $6(a5), d4
	moveq      #$e, d3

loc_005B94:	; $005B94
	move.w     d5, d0
	lsl.w      #$5, d0
	or.b       d4, d0
	move.b     (a2, d0.w), d0
	beq.s      loc_005BE8
	move.w     (a1), d1
	andi.w     #$7c, d1
	beq.s      loc_005BE8
	lsr.w      #$2, d1
	subq.w     #$6, d1
	cmpi.w     #$10, d1
	bcc.s      loc_005BE8
	add.w      d1, d1
	andi.w     #$ff, d0
	lsl.w      #$3, d0
	movea.l    (a4, d0.w), a3
	move.w     $4(a4, d0.w), d6
	cmpi.w     #$54, (a1)
	bcs.s      loc_005BCC
	andi.w     #$7fff, d6

loc_005BCC:	; $005BCC
	move.w     $6(a4, d0.w), d0
	add.w      d0, d0
	bcc.s      loc_005BD6
	moveq      #$0, d1

loc_005BD6:	; $005BD6
	add.w      d0, d1
	adda.w     (a3, d1.w), a3
	move.w     (a3)+, d1
	subq.w     #$1, d1
	bmi.s      loc_005BE8
	jsr        (a0)
	tst.w      d7
	bmi.s      loc_005C02

loc_005BE8:	; $005BE8
	addq.w     #$6, a1
	add.w      $4(a5), d4
	and.w      $6(a5), d4
	dbf        d3, loc_005B94
	add.w      $8(a5), d5
	and.w      $a(a5), d5
	dbf        d2, loc_005B84

loc_005C02:	; $005C02
	rts

loc_005C04:	; $005C04
	move.w     $2(a5), d5
	add.w      d1, d5
	and.w      $a(a5), d5
	move.w     ($FFFFE420).w, d0
	add.w      d0, d0
	add.w      d0, d0
	lea        ($4b96a).l, a1
	movea.l    (a1, d0.w), a1
	lea        ($FFFF8000).w, a2
	lea        ($FFFF8400).w, a4
	lea        ($FFFFF800).w, a6
	moveq      #$4f, d7
	moveq      #$0, d6
	move.b     ($FFFFF62C).w, d6
	sub.b      d6, d7
	lsl.w      #$3, d6
	adda.w     d6, a6
	moveq      #$f, d2

loc_005C3C:	; $005C3C
	move.w     (a5), d4
	moveq      #$0, d0
	move.b     ($FFFFE424).w, d0
	add.w      d0, d4
	and.w      $6(a5), d4
	moveq      #$e, d3

loc_005C4C:	; $005C4C
	move.w     d4, d0
	lsl.w      #$5, d0
	or.b       d5, d0
	move.b     (a2, d0.w), d0
	beq.s      loc_005CA0
	move.w     (a1), d1
	andi.w     #$7c, d1
	beq.s      loc_005CA0
	lsr.w      #$2, d1
	subq.w     #$6, d1
	cmpi.w     #$10, d1
	bcc.s      loc_005CA0
	add.w      d1, d1
	andi.w     #$ff, d0
	lsl.w      #$3, d0
	movea.l    (a4, d0.w), a3
	move.w     $4(a4, d0.w), d6
	cmpi.w     #$54, (a1)
	bcs.s      loc_005C84
	andi.w     #$7fff, d6

loc_005C84:	; $005C84
	move.w     $6(a4, d0.w), d0
	add.w      d0, d0
	bcc.s      loc_005C8E
	moveq      #$0, d1

loc_005C8E:	; $005C8E
	add.w      d0, d1
	adda.w     (a3, d1.w), a3
	move.w     (a3)+, d1
	subq.w     #$1, d1
	bmi.s      loc_005CA0
	jsr        (a0)
	tst.w      d7
	bmi.s      loc_005CBA

loc_005CA0:	; $005CA0
	addq.w     #$6, a1
	add.w      $4(a5), d4
	and.w      $6(a5), d4
	dbf        d3, loc_005C4C
	add.w      $8(a5), d5
	and.w      $a(a5), d5
	dbf        d2, loc_005C3C

loc_005CBA:	; $005CBA
	rts

raw_SSSprite_Normal:	; $005CBC
	move.b     (a3)+, d0
	ext.w      d0
	add.w      $4(a1), d0
	move.w     d0, (a6)+
	move.b     (a3)+, (a6)+
	addq.w     #$1, a6
	move.w     (a3)+, d0
	add.w      d6, d0
	move.w     d0, (a6)+
	move.w     (a3)+, d0
	add.w      $2(a1), d0
	move.w     d0, (a6)+
	subq.w     #$1, d7
	dbmi       d1, $5cbc
	rts

raw_SSSprite_FlyAway:	; $005CE0
	move.b     (a3)+, d0
	ext.w      d0
	add.w      $4(a1), d0
	sub.w      ($FFFFE44A).w, d0
	move.w     d0, (a6)+
	move.b     (a3)+, (a6)+
	addq.w     #$1, a6
	move.w     (a3)+, d0
	add.w      d6, d0
	move.w     d0, (a6)+
	move.w     (a3)+, d0
	add.w      $2(a1), d0
	move.w     d1, -(sp)
	subi.w     #$120, d0
	move.w     ($FFFFE44A).w, d1
	addi.w     #$100, d1
	muls.w     d1, d0
	asr.l      #$8, d0
	addi.w     #$120, d0
	cmpi.w     #$1d0, d0
	bcs.s      loc_005D1E
	move.w     #$1, d0

loc_005D1E:	; $005D1E
	move.w     (sp)+, d1
	move.w     d0, (a6)+
	subq.w     #$1, d7
	dbmi       d1, $5ce0
	rts

sub_89E2:	; $005D2A
	move.b     ($FFFFE44C).w, d1
	beq.w      loc_005EA0
	subq.b     #$1, d1
	bne.w      loc_005DFE
	cmpi.w     #$100, ($FFFFE44A).w
	bcc.s      loc_005D6E
	addq.w     #$2, ($FFFFE44A).w
	cmpi.w     #$2, ($FFFFE44A).w
	bne.s      loc_005D54
	moveq      #$66, d0
	jsr        ($1580).l

loc_005D54:	; $005D54
	cmpi.w     #$40, ($FFFFE44A).w
	bcs.s      loc_005D6C
	addq.w     #$1, ($FFFFE44A).w
	cmpi.w     #$80, ($FFFFE44A).w
	bcs.s      loc_005D6C
	addq.w     #$1, ($FFFFE44A).w

loc_005D6C:	; $005D6C
	rts

loc_005D6E:	; $005D6E
	addq.b     #$1, ($FFFFE44C).w
	lea        ($FFFF8000).w, a1
	move.w     #$ff, d0

loc_005D7A:	; $005D7A
	move.l     #$0, (a1)+
	dbf        d0, loc_005D7A
	move.b     ($FFFFE426).w, d0
	jsr        ($1f72).l
	move.w     ($FFFFE422).w, d2
	move.w     ($FFFFE424).w, d3
	asl.w      #$3, d0
	asl.w      #$3, d1
	sub.w      d0, d2
	sub.w      d1, d3
	lea        ($FFFF8000).w, a1
	move.w     d2, d0
	addi.w     #$80, d0
	lsr.w      #$8, d0
	andi.w     #$1f, d0
	move.w     d3, d1
	addi.w     #$80, d1
	lsr.w      #$8, d1
	andi.w     #$1f, d1
	lsl.w      #$5, d1
	or.b       d0, d1
	move.b     #$a, (a1, d1.w)
	move.w     d1, ($FFFFE44E).w
	move.w     #$800, ($FFFFE428).w
	move.b     #$78, ($FFFFE44D).w
	moveq      #$0, d0
	move.b     ($FFFFFE16).w, d0
	lea        ($5ea2).l, a1
	lsl.w      #$3, d0
	lea        (a1, d0.w), a1
	lea        ($FFFFFC64).w, a2
	move.l     (a1)+, (a2)+
	move.l     (a1)+, (a2)+
	lea        ($43cd6).l, a1
	move.w     #$b4e0, d2
	jmp        ($1cfa).l

loc_005DFE:	; $005DFE
	subq.b     #$1, d1
	bne.s      loc_005E22
	tst.b      ($FFFFFF60).w
	bne.s      loc_005E20
	move.w     #$0, ($FFFFE44A).w
	subq.b     #$1, ($FFFFE44D).w
	bne.s      loc_005E20
	addq.b     #$1, ($FFFFE44C).w
	moveq      #$2b, d0
	jsr        ($1580).l

loc_005E20:	; $005E20
	rts

loc_005E22:	; $005E22
	subq.b     #$1, d1
	bne.s      loc_005EA0
	move.w     ($FFFFE422).w, d0
	addi.w     #$80, d0
	lsr.w      #$8, d0
	andi.w     #$1f, d0
	move.w     ($FFFFE424).w, d1
	addi.w     #$80, d1
	lsr.w      #$8, d1
	andi.w     #$1f, d1
	lsl.w      #$5, d1
	or.b       d0, d1
	cmp.w      ($FFFFE44E).w, d1
	bne.s      loc_005EA0
	move.w     ($FFFFE422).w, d0
	or.w       ($FFFFE424).w, d0
	andi.w     #$e0, d0
	bne.s      loc_005EA0
	cmpi.w     #$7, ($FFFFFFB0).w
	bcc.s      loc_005E76
	addq.w     #$1, ($FFFFFFB0).w
	lea        ($FFFFFFB2).w, a1
	moveq      #$0, d0
	move.b     ($FFFFFE16).w, d0
	move.b     #$1, (a1, d0.w)

loc_005E76:	; $005E76
	addq.b     #$1, ($FFFFE44C).w
	move.b     #$1, ($FFFFE433).w
	move.b     #$8, ($FFFFF600).w
	tst.b      ($FFFFFE48).w
	beq.s      loc_005E98
	move.w     ($FFFFFE4A).w, ($FFFFFE10).w
	ori.b      #$80, ($FFFFFE2A).w

loc_005E98:	; $005E98
	moveq      #$6a, d0
	jsr        ($15a8).l

loc_005EA0:	; $005EA0
	rts

Pal_SStage_Emeralds:	; $005EA2
	dc.w $0AE4,$00E0,$0080,$0020,$06EE,$00CC,$0068,$0024
	dc.w $0E8E,$0E0E,$0808,$0404,$0EA4,$0E42,$0820,$0400
	dc.w $0CCC,$0888,$0666,$0222,$086E,$020E,$0228,$0004
	dc.w $0EE8,$0CC2,$0880,$0220,$0CCC,$0888,$0666,$0222

sub_8B9A:	; $005EE2
	move.w     ($FFFFE422).w, d0
	sub.w      ($FFFFE434).w, d0
	btst       #$6, ($FFFFE426).w
	bne.s      loc_005EFA
	move.w     ($FFFFE424).w, d0
	sub.w      ($FFFFE436).w, d0

loc_005EFA:	; $005EFA
	tst.b      ($FFFFE426).w
	bmi.s      loc_005F02
	neg.w      d0

loc_005F02:	; $005F02
	asr.w      #$2, d0
	add.w      d0, ($FFFFF618).w
	moveq      #$0, d1
	move.b     ($FFFFE426).w, d1
	asl.w      #$2, d1
	move.w     d1, ($FFFFE002).w
	move.w     ($FFFFE422).w, ($FFFFE434).w
	move.w     ($FFFFE424).w, ($FFFFE436).w
	rts

nimate_SSRings:	; $005F22
	lea        ($FFFF8407).w, a1
	subq.b     #$1, ($FFFFFEB2).w
	bpl.s      loc_005F46
	move.b     #$7, ($FFFFFEB2).w
	addi.b     #$10, ($FFFFFEB3).w
	cmpi.b     #$30, ($FFFFFEB3).w
	bcs.s      loc_005F46
	move.b     #$0, ($FFFFFEB3).w

loc_005F46:	; $005F46
	move.b     ($FFFFFEB3).w, $20(a1)
	rts

ind_SStageCollisionResponseSlot:	; $005F4E
	lea        ($FFFF8800).w, a2
	move.w     #$1f, d0

loc_005F56:	; $005F56
	tst.b      (a2)
	beq.s      loc_005F60
	addq.w     #$8, a2
	dbf        d0, loc_005F56

loc_005F60:	; $005F60
	rts

Touch_SSSprites:	; $005F62
	lea        ($FFFF8800).w, a0
	move.w     #$1f, d7

loc_005F6A:	; $005F6A
	moveq      #$0, d0
	move.b     (a0), d0
	beq.s      loc_005F78
	lsl.w      #$2, d0
	movea.l    $5f7c(pc, d0.w), a1
	jsr        (a1)

loc_005F78:	; $005F78
	addq.w     #$8, a0
	dbf        d7, loc_005F6A
	rts
	dc.w $0000,$5F88,$0000,$5FB8

Touch_SSSprites_Ring:	; $005F88
	subq.b     #$1, $2(a0)
	bpl.s      loc_005FB0
	move.b     #$5, $2(a0)
	moveq      #$0, d0
	move.b     $3(a0), d0
	addq.b     #$1, $3(a0)
	movea.l    $4(a0), a1
	move.b     $5fb2(pc, d0.w), d0
	move.b     d0, (a1)
	bne.s      loc_005FB0
	clr.l      (a0)
	clr.l      $4(a0)

loc_005FB0:	; $005FB0
	rts

yte_8C6A:	; $005FB2
	dc.w $0506,$0708,$0000

Touch_SSSprites_BlueSphere:	; $005FB8
	subq.b     #$1, $2(a0)
	bpl.s      loc_00600A
	move.b     #$9, $2(a0)
	movea.l    $4(a0), a1
	cmpi.b     #$2, (a1)
	bne.s      loc_005FE6
	bsr.w      rement_BlueSphere_Count
	move.b     #$9, (a1)
	bsr.s      Sphere_To_Rings
	beq.s      loc_005FE4
	move.b     #$4, (a1)
	clr.l      (a0)
	clr.l      $4(a0)

loc_005FE4:	; $005FE4
	rts

loc_005FE6:	; $005FE6
	move.b     #$0, $2(a0)
	move.w     ($FFFFE422).w, d0
	or.w       ($FFFFE424).w, d0
	andi.w     #$e0, d0
	beq.s      loc_00600A
	cmpi.b     #$9, (a1)
	bne.s      loc_006004
	move.b     #$1, (a1)

loc_006004:	; $006004
	clr.l      (a0)
	clr.l      $4(a0)

loc_00600A:	; $00600A
	rts

rement_BlueSphere_Count:	; $00600C
	move.w     d0, -(sp)
	move.b     #$ff, ($FFFFE43C).w
	subq.w     #$1, ($FFFFE438).w
	bne.s      loc_006020
	move.b     #$1, ($FFFFE44C).w

loc_006020:	; $006020
	move.w     (sp)+, d0
	rts

sub_8CDC:	; $006024
	lea        ($FFFF8000).w, a3
	moveq      #$0, d1
	move.w     #$3ff, d0

loc_00602E:	; $00602E
	cmpi.b     #$2, (a3)+
	bne.s      loc_006036
	addq.w     #$1, d1

loc_006036:	; $006036
	dbf        d0, loc_00602E
	move.w     d1, ($FFFFE438).w
	rts

Sphere_To_Rings:	; $006040
	lea        ($FFFF8000).w, a2
	move.l     a1, d5
	sub.l      a2, d5
	bsr.s      ind_Red_Sphere_Loop
	moveq      #$0, d6
	move.l     a5, d1
	lea        ($FFFF8900).w, a4
	sub.l      a4, d1
	beq.s      loc_0060BE

lue_To_Ring_Next_Ring_B:	; $006056
	move.w     (a4)+, d5
	lea        ($6222).l, a3
	move.w     #$7, d0

lue_To_Ring_Next_Direction_B:	; $006062
	move.w     (a3)+, d2
	add.w      d5, d2
	cmpi.b     #$2, (a2, d2.w)
	bne.s      lue_To_Ring_Continue_B
	bsr.w      rement_BlueSphere_Count
	move.b     #$4, (a2, d2.w)
	move.w     d2, (a5)+
	addq.w     #$2, d1

lue_To_Ring_Continue_B:	; $00607C
	dbf        d0, lue_To_Ring_Next_Direction_B
	subq.w     #$2, d1
	bne.s      lue_To_Ring_Next_Ring_B
	move.l     a5, d1
	lea        ($FFFF8900).w, a4
	sub.l      a4, d1
	beq.s      loc_0060BE

lue_To_Ring_Next_Ring_R:	; $00608E
	move.w     (a4)+, d5
	lea        ($6222).l, a3
	move.w     #$7, d0

lue_To_Ring_Next_Direction_R:	; $00609A
	move.w     (a3)+, d2
	add.w      d5, d2
	cmpi.b     #$1, (a2, d2.w)
	bne.s      lue_To_Ring_Continue_R
	move.b     #$4, (a2, d2.w)

lue_To_Ring_Continue_R:	; $0060AC
	dbf        d0, lue_To_Ring_Next_Direction_R
	subq.w     #$2, d1
	bne.s      lue_To_Ring_Next_Ring_R
	moveq      #-71, d0
	jsr        ($15a8).l
	moveq      #$1, d1

loc_0060BE:	; $0060BE
	rts

ind_Red_Sphere_Loop:	; $0060C0
	lea        ($FFFF8900).w, a5
	lea        ($6222).l, a3
	moveq      #$0, d2
	move.w     #$7, d0

Red_Loop_Check_Neighbors:	; $0060D0
	move.w     (a3)+, d1
	add.w      d5, d1
	cmpi.b     #$9, (a2, d1.w)
	bne.s      loc_0060E2
	move.b     #$1, (a2, d1.w)

loc_0060E2:	; $0060E2
	cmpi.b     #$2, (a2, d1.w)
	bne.s      loc_0060EC
	addq.w     #$1, d2

loc_0060EC:	; $0060EC
	dbf        d0, Red_Loop_Check_Neighbors
	tst.w      d2
	beq.w      loc_0061D2
	moveq      #$0, d2
	move.w     d5, d1

Red_Loop_Count_Horizontal_Left:	; $0060FA
	addq.w     #$1, d2
	addi.w     #$ffff, d1
	tst.b      (a2, d1.w)
	bne.s      Red_Loop_Count_Horizontal_Left
	move.w     d5, d1

Red_Loop_Count_Horizontal_Right:	; $006108
	addq.w     #$1, d2
	addi.w     #$1, d1
	tst.b      (a2, d1.w)
	bne.s      Red_Loop_Count_Horizontal_Right
	cmpi.w     #$4, d2
	bcs.w      loc_0061D2
	moveq      #$0, d2
	move.w     d5, d1

Red_Loop_Count_Vertically_Up:	; $006120
	addq.w     #$1, d2
	addi.w     #$ffe0, d1
	tst.b      (a2, d1.w)
	bne.s      Red_Loop_Count_Vertically_Up
	move.w     d5, d1

Red_Loop_Count_Vertically_Down:	; $00612E
	addq.w     #$1, d2
	addi.w     #$20, d1
	tst.b      (a2, d1.w)
	bne.s      Red_Loop_Count_Vertically_Down
	cmpi.w     #$4, d2
	bcs.w      loc_0061D2
	lea        ($FFFF8A00).w, a4
	lea        ($6232).l, a3
	moveq      #$0, d6
	moveq      #$0, d3
	moveq      #$6, d4
	add.w      d3, d4
	move.w     d5, d0

Red_Loop_Find_Next:	; $006156
	move.w     (a3, d4.w), d1
	add.w      d0, d1
	move.b     (a2, d1.w), d2
	cmpi.b     #$89, d2
	beq.s      Red_Loop_Processes_Loop
	cmpi.b     #$1, d2
	bne.s      Red_Loop_Decrement
	cmpi.w     #$2, d6
	bcs.s      Red_Loop_Push_Stack
	move.w     d1, d2
	sub.w      -$6(a4), d2
	cmpi.w     #$ffff, d2
	beq.s      Red_Loop_Decrement
	cmpi.w     #$1, d2
	beq.s      Red_Loop_Decrement
	cmpi.w     #$20, d2
	beq.s      Red_Loop_Decrement
	cmpi.w     #$ffe0, d2
	beq.s      Red_Loop_Decrement

Red_Loop_Push_Stack:	; $006190
	ori.b      #$80, (a2, d0.w)
	move.b     d3, (a4)+
	move.b     d4, (a4)+
	move.w     d0, (a4)+
	addq.w     #$1, d6
	move.w     d4, d3
	subq.w     #$2, d3
	andi.w     #$6, d3
	move.w     #$4, d4
	add.w      d3, d4
	move.w     d1, d0
	bra.s      Red_Loop_Find_Next

Red_Loop_Decrement:	; $0061B0
	subq.w     #$2, d4
	cmp.w      d3, d4
	bge.s      Red_Loop_Find_Next

Red_Loop_Pop_Stack:	; $0061B6
	moveq      #$0, d3
	moveq      #$0, d4
	move.w     -(a4), d0
	move.b     -(a4), d4
	move.b     -(a4), d3
	subq.w     #$1, d6
	bcs.s      loc_0061D2
	andi.b     #$7f, (a2, d0.w)
	subq.w     #$2, d4
	cmp.w      d3, d4
	bge.s      Red_Loop_Find_Next
	bra.s      Red_Loop_Pop_Stack

loc_0061D2:	; $0061D2
	rts

Red_Loop_Processes_Loop:	; $0061D4
	movem.l    d0/d3/d6/a4, -(sp)
	sub.w      d5, d0
	move.w     d0, d2
	neg.w      d2
	lea        ($FFFF8A06).w, a4
	move.w     d5, d3

Red_Loop_Walk_Forward:	; $0061E4
	move.w     (a4)+, d0
	addq.w     #$2, a4
	sub.w      d3, d0
	cmp.w      d2, d0
	bne.s      Red_Loop_Blue_Check
	add.w      d0, d3
	bra.s      Red_Loop_Walk_Forward

Red_Loop_Blue_Check:	; $0061F2
	add.w      d5, d0
	cmpi.b     #$2, (a2, d0.w)
	beq.s      Red_Loop_Blue_To_Ring
	cmpi.b     #$4, (a2, d0.w)
	beq.s      Red_Loop_Return_To_DFS
	sub.w      d2, d0
	cmpi.b     #$2, (a2, d0.w)
	beq.s      Red_Loop_Blue_To_Ring
	bra.s      Red_Loop_Return_To_DFS

Red_Loop_Blue_To_Ring:	; $006210
	bsr.w      rement_BlueSphere_Count
	move.b     #$4, (a2, d0.w)
	move.w     d0, (a5)+

Red_Loop_Return_To_DFS:	; $00621C
	movem.l    (sp)+, d0/d3/d6/a4
	bra.s      Red_Loop_Decrement

SStage_8_Directions:	; $006222
	dc.w $FFDF,$FFE0,$FFE1,$FFFF,$0001,$001F,$0020,$0021

SStage_4_Directions:	; $006232
	dc.w $FFFF,$FFE0,$0001,$0020,$FFFF,$FFE0

Load_SSSprite_Mappings:	; $00623E
	lea        ($FFFF8400).w, a1
	lea        ($6262).l, a0
	moveq      #$c, d1

loc_00624A:	; $00624A
	move.l     (a0)+, (a1)+
	move.l     (a0)+, (a1)+
	dbf        d1, loc_00624A
	lea        ($FFFF8800).w, a1
	move.w     #$3f, d1

loc_00625A:	; $00625A
	clr.l      (a1)+
	dbf        d1, loc_00625A
	rts

MapPtr_8F1A:	; $006262
	dc.w $0000,$6598,$8680,$0000,$0000,$6598,$8680,$0000
	dc.w $0000,$6598,$C680,$0000,$0000,$6598,$A680,$0000
	dc.w $0000,$663E,$C5A7,$0000,$0000,$663E,$C5A7,$8030
	dc.w $0000,$663E,$C5A7,$8031,$0000,$663E,$C5A7,$8032
	dc.w $0000,$663E,$C5A7,$8033,$0000,$6598,$C680,$0000
	dc.w $0000,$67E6,$E5A7,$0000,$0000,$6598,$C680,$0000
	dc.w $0000,$6598,$C680,$0000

MapPtr_8F1A_end:	; $0062CA
	ext.l      d1
	lsl.l      #$8, d1
	divs.w     d0, d1
	ext.l      d2
	lsl.l      #$8, d2
	divs.w     d0, d2
	rts

sub_8F90:	; $0062D8
	swap       d0
	move.w     d1, d3
	move.w     d2, d4
	move.w     ($FFFFE40E).w, d0
	muls.w     d0, d3
	muls.w     d0, d4
	move.w     ($FFFFE410).w, d0
	muls.w     d0, d1
	muls.w     d0, d2
	sub.l      d4, d1
	add.l      d1, d1
	add.l      d1, d1
	swap       d1
	add.l      d3, d2
	add.l      d2, d2
	add.l      d2, d2
	swap       d2
	swap       d0
	rts

sub_8FBA:	; $006302
	swap       d2
	move.w     d0, d3
	move.w     d1, d4
	move.w     ($FFFFE40A).w, d2
	muls.w     d2, d3
	muls.w     d2, d4
	move.w     ($FFFFE40C).w, d2
	muls.w     d2, d0
	muls.w     d2, d1
	sub.l      d4, d0
	add.l      d0, d0
	add.l      d0, d0
	swap       d0
	add.l      d3, d1
	add.l      d1, d1
	add.l      d1, d1
	swap       d1
	swap       d2
	rts

sub_8FE4:	; $00632C
	swap       d1
	move.w     d0, d3
	move.w     d2, d4
	move.w     ($FFFFE406).w, d1
	muls.w     d1, d3
	muls.w     d1, d4
	move.w     ($FFFFE408).w, d1
	muls.w     d1, d0
	muls.w     d1, d2
	sub.l      d4, d0
	add.l      d0, d0
	add.l      d0, d0
	swap       d0
	add.l      d3, d2
	add.l      d2, d2
	add.l      d2, d2
	swap       d2
	swap       d1
	rts

sub_900E:	; $006356
	swap       d1
	move.w     d0, d3
	move.w     d2, d4
	move.w     ($FFFFE41C).w, d1
	muls.w     d1, d3
	muls.w     d1, d4
	move.w     ($FFFFE41E).w, d1
	muls.w     d1, d0
	muls.w     d1, d2
	sub.l      d4, d0
	add.l      d0, d0
	add.l      d0, d0
	swap       d0
	add.l      d3, d2
	add.l      d2, d2
	add.l      d2, d2
	swap       d2
	swap       d1
	rts

GetScalars2:	; $006380
	add.w      d0, d0
	andi.w     #$1fe, d0
	move.w     $6398(pc, d0.w), (a1)+
	addi.w     #$80, d0
	andi.w     #$1fe, d0
	move.w     $6398(pc, d0.w), (a1)+
	rts

ScalarTable2:	; $006398
	dc.w $0000,$0192,$0324,$04B5,$0646,$07D6,$0964,$0AF1
	dc.w $0C7C,$0E06,$0F8D,$1112,$1294,$1413,$1590,$1709
	dc.w $187E,$19EF,$1B5D,$1CC6,$1E2B,$1F8C,$20E7,$223D
	dc.w $238E,$24DA,$2620,$2760,$289A,$29CE,$2AFB,$2C21
	dc.w $2D41,$2E5A,$2F6C,$3076,$3179,$3274,$3368,$3453
	dc.w $3537,$3612,$36E5,$37B0,$3871,$392B,$39DB,$3A82
	dc.w $3B21,$3BB6,$3C42,$3CC5,$3D3F,$3DAF,$3E15,$3E72
	dc.w $3EC5,$3F0F,$3F4F,$3F85,$3FB1,$3FD4,$3FEC,$3FFB
	dc.w $4000,$3FFB,$3FEC,$3FD4,$3FB1,$3F85,$3F4F,$3F0F
	dc.w $3EC5,$3E72,$3E15,$3DAF,$3D3F,$3CC5,$3C42,$3BB6
	dc.w $3B21,$3A82,$39DB,$392B,$3871,$37B0,$36E5,$3612
	dc.w $3537,$3453,$3368,$3274,$3179,$3076,$2F6C,$2E5A
	dc.w $2D41,$2C21,$2AFB,$29CE,$289A,$2760,$2620,$24DA
	dc.w $238E,$223D,$20E7,$1F8C,$1E2B,$1CC6,$1B5D,$19EF
	dc.w $187E,$1709,$1590,$1413,$1294,$1112,$0F8D,$0E06
	dc.w $0C7C,$0AF1,$0964,$07D6,$0646,$04B5,$0324,$0192
	dc.w $0000,$FE6E,$FCDC,$FB4B,$F9BA,$F82A,$F69C,$F50F
	dc.w $F384,$F1FA,$F073,$EEEE,$ED6C,$EBED,$EA70,$E8F7
	dc.w $E782,$E611,$E4A3,$E33A,$E1D5,$E074,$DF19,$DDC3
	dc.w $DC72,$DB26,$D9E0,$D8A0,$D766,$D632,$D505,$D3DF
	dc.w $D2BF,$D1A6,$D094,$CF8A,$CE87,$CD8C,$CC98,$CBAD
	dc.w $CAC9,$C9EE,$C91B,$C850,$C78F,$C6D5,$C625,$C57E
	dc.w $C4DF,$C44A,$C3BE,$C33B,$C2C1,$C251,$C1EB,$C18E
	dc.w $C13B,$C0F1,$C0B1,$C07B,$C04F,$C02C,$C014,$C005
	dc.w $C000,$C005,$C014,$C02C,$C04F,$C07B,$C0B1,$C0F1
	dc.w $C13B,$C18E,$C1EB,$C251,$C2C1,$C33B,$C3BE,$C44A
	dc.w $C4DF,$C57E,$C625,$C6D5,$C78F,$C850,$C91B,$C9EE
	dc.w $CAC9,$CBAD,$CC98,$CD8C,$CE87,$CF8A,$D094,$D1A6
	dc.w $D2BF,$D3DF,$D505,$D632,$D766,$D8A0,$D9E0,$DB26
	dc.w $DC72,$DDC3,$DF19,$E074,$E1D5,$E33A,$E4A3,$E611
	dc.w $E782,$E8F7,$EA70,$EBED,$ED6C,$EEEE,$F073,$F1FA
	dc.w $F384,$F50F,$F69C,$F82A,$F9BA,$FB4B,$FCDC,$FE6E

Map_SStageSphere:	; $006598
	dc.w $0026,$002E,$0036,$003E,$0046,$004E,$0056,$005E
	dc.w $0066,$006E,$0076,$0076,$007E,$007E,$0086,$0086
	dc.w $008E,$0096,$009E,$0001,$F00F,$0000,$FFF0,$0001
	dc.w $F00F,$0010,$FFF0,$0001,$F00F,$0020,$FFF0,$0001
	dc.w $F00F,$0030,$FFF0,$0001,$F40A,$0040,$FFF4,$0001
	dc.w $F40A,$0049,$FFF4,$0001,$F40A,$0052,$FFF4,$0001
	dc.w $F40A,$005B,$FFF4,$0001,$F805,$0064,$FFF8,$0001
	dc.w $F805,$0068,$FFF8,$0001,$F805,$006C,$FFF8,$0001
	dc.w $F805,$0070,$FFF8,$0001,$FC00,$0074,$FFFC,$0001
	dc.w $FC00,$0075,$FFFC,$0001,$FC00,$0076,$FFFC,$0001
	dc.w $FC00,$0077,$FFFC

Map_SStageRing:	; $00663E
	dc.w $0068,$0070,$0078,$0080,$0088,$0090,$0098,$00A0
	dc.w $00A8,$00B0,$00B0,$00B0,$00B0,$00B0,$00B0,$00B0
	dc.w $00C8,$00D0,$00D8,$00E0,$00E8,$00F0,$00F8,$0100
	dc.w $0108,$0110,$0110,$0110,$0110,$0110,$0110,$0110
	dc.w $0128,$0130,$0138,$0140,$0148,$0150,$0158,$0160
	dc.w $0168,$0170,$0170,$0170,$0170,$0170,$0170,$0170
	dc.w $0188,$0190,$0198,$01A0,$0001,$F809,$0000,$FFF4
	dc.w $0001,$F809,$000C,$FFF4,$0001,$F40A,$0018,$FFF4
	dc.w $0001,$F809,$0027,$FFF4,$0001,$F805,$0033,$FFF8
	dc.w $0001,$F805,$0039,$FFF8,$0001,$F805,$003F,$FFF8
	dc.w $0001,$FC04,$0045,$FFF8,$0001,$FC00,$0048,$FFFC
	dc.w $0001,$FC00,$004A,$FFFC,$0001,$FC00,$004C,$FFFC
	dc.w $0001,$FC00,$004E,$FFFC,$0001,$F406,$0006,$FFF8
	dc.w $0001,$F406,$0012,$FFF8,$0001,$F406,$0021,$FFF8
	dc.w $0001,$F406,$002D,$FFF8,$0001,$F801,$0037,$FFFC
	dc.w $0001,$F801,$003D,$FFFC,$0001,$F801,$0043,$FFFC
	dc.w $0001,$FC00,$0047,$FFFC,$0001,$FC00,$0049,$FFFC
	dc.w $0001,$FC00,$004B,$FFFC,$0001,$FC00,$004D,$FFFC
	dc.w $0001,$FC00,$004F,$FFFC,$0001,$F406,$0806,$FFF8
	dc.w $0001,$F406,$0812,$FFF8,$0001,$F406,$0821,$FFF8
	dc.w $0001,$F406,$082D,$FFF8,$0001,$F801,$0837,$FFFC
	dc.w $0001,$F801,$083D,$FFFC,$0001,$F801,$0843,$FFFC
	dc.w $0001,$FC00,$0847,$FFFC,$0001,$FC00,$0849,$FFFC
	dc.w $0001,$FC00,$084B,$FFFC,$0001,$FC00,$084D,$FFFC
	dc.w $0001,$FC00,$084F,$FFFC,$0001,$F40A,$0050,$FFF4
	dc.w $0001,$F40A,$1850,$FFF4,$0001,$F40A,$0850,$FFF4
	dc.w $0001,$F40A,$1050,$FFF4

Map_SStageChaosEmerald:	; $0067E6
	dc.w $0020,$0028,$0030,$0038,$0040,$0048,$0050,$0058
	dc.w $0060,$0068,$0070,$0070,$0078,$0078,$0080,$0088
	dc.w $0001,$F00F,$0000,$FFF0,$0001,$F00F,$0010,$FFF0
	dc.w $0001,$F40A,$0020,$FFF4,$0001,$F40A,$0029,$FFF4
	dc.w $0001,$F40A,$0032,$FFF4,$0001,$F40A,$003B,$FFF4
	dc.w $0001,$F805,$0044,$FFF8,$0001,$F805,$0048,$FFF8
	dc.w $0001,$F805,$004C,$FFF8,$0001,$F805,$0050,$FFF8
	dc.w $0001,$FC00,$0054,$FFFC,$0001,$FC00,$0055,$FFFC
	dc.w $0001,$FC00,$0056,$FFFC,$0001,$FC00,$0057,$FFFC

SStageLayoutPtrs_Active:	; $006876
	dc.l $00006896,$00006C9E,$000070A6,$000074AE
	dc.w $0000,$78B6,$0000,$7CBE,$0000,$80C6,$0000,$84CE
SStage1_Layout_Inline:
	binclude "General/Special Stage/SStage1_Layout.bin"
SStage2_Layout_Inline:
	binclude "General/Special Stage/SStage2_Layout.bin"
SStage3_Layout_Inline:
	binclude "General/Special Stage/SStage3_Layout.bin"
SStage4_Layout_Inline:
	binclude "General/Special Stage/SStage4_Layout.bin"
SStage5_Layout_Inline:
	binclude "General/Special Stage/SStage5_Layout.bin"
SStage6_Layout_Inline:
	binclude "General/Special Stage/SStage6_Layout.bin"
SStage7_Layout_Inline:
	binclude "General/Special Stage/SStage7_Layout.bin"
SStage8_Layout_Inline:
	binclude "General/Special Stage/SStage8_Layout_Inline.bin"
