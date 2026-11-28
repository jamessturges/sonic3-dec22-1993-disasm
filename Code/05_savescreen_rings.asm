; ============================================================================
; SaveScreen (4-char Knuckles select + 4-site $A130F1 SRAM banking) & Unique S2-Grouped Ring Decompressor ($00FE0000)
; ROM Range: $00B200 - $00F542
; ============================================================================

	bsr.s      sub_B5D2
	bsr.s      sub_B5D2
	move.w     #$80, $8(a0)
	move.w     #$100, $8(a1)
	move.w     #$180, $8(a2)
	bset       #$7, $a(a0)
	bclr       #$7, $a(a1)
	bclr       #$7, $a(a2)
	rts

sub_B5D2:	; $00B22A
	move.w     $14(a0), d0
	cmp.w      $14(a1), d0
	bgt.s      loc_00B236
	exg        a0, a1

loc_00B236:	; $00B236
	move.w     $14(a1), d0
	cmp.w      $14(a2), d0
	bgt.s      loc_00B242
	exg        a1, a2

loc_00B242:	; $00B242
	rts

sub_B5EC:	; $00B244
	move.w     #$1, ($FFFFFFD8).w
	bra.s      loc_00B250

Set_Lives_and_Continues:	; $00B24C
	clr.w      ($FFFFFFD8).w

loc_00B250:	; $00B250
	move.b     #$3, ($FFFFFE12).w
	move.b     #$3, ($FFFFFEC6).w
	moveq      #$0, d0
	move.b     d0, ($FFFFFE2A).w
	move.b     d0, ($FFFFFE48).w
	move.w     d0, ($FFFFFE20).w
	move.l     d0, ($FFFFFE22).w
	move.l     d0, ($FFFFFE26).w
	move.w     d0, ($FFFFFED0).w
	move.l     d0, ($FFFFFED2).w
	move.l     d0, ($FFFFFED6).w
	move.b     d0, ($FFFFFE18).w
	move.l     #$1388, ($FFFFFFC0).w
	move.l     #$1388, ($FFFFFFC4).w
	rts

Load_SRAM_4SiteBanked:	; $00B294
	clr.w      ($FFFFEF56).w
	lea        ($200011).l, a0
	lea        ($2000bd).l, a1
	lea        ($FFFFE600).w, a2
	moveq      #$29, d0
	move.w     #$4c44, d1
	jsr        $b388(pc)
	beq.s      loc_00B2C8
	lea        $b304(pc), a0
	lea        ($FFFFE600).w, a1
	moveq      #$28, d0

loc_00B2BE:	; $00B2BE
	move.w     (a0)+, (a1)+
	dbf        d0, loc_00B2BE
	jsr        $b440(pc)

loc_00B2C8:	; $00B2C8
	lea        ($200169).l, a0
	lea        ($2001f5).l, a1
	lea        ($FFFFE6CC).w, a2
	moveq      #$19, d0
	move.w     #$4244, d1
	jsr        $b388(pc)
	beq.s      loc_00B2F8
	lea        $b356(pc), a0
	lea        ($FFFFE6CC).w, a1
	moveq      #$18, d0

loc_00B2EE:	; $00B2EE
	move.w     (a0)+, (a1)+
	dbf        d0, loc_00B2EE
	jsr        $b45e(pc)

loc_00B2F8:	; $00B2F8
	clr.w      ($FFFFEF4C).w
	move.b     #$1, ($FFFFEF4B).w
	rts

SaveData_GeneralDefault:	; $00B304
	dc.w $8000,$0000,$8000,$0000,$8000,$0000,$0001,$0200
	dc.w $8000,$0000,$8000,$0000,$8000,$0000,$0001,$0200
	dc.w $8000,$0000,$8000,$0000,$8000,$0000,$0001,$0200
	dc.w $8000,$0000,$8000,$0000,$8000,$0000,$0001,$0200
	dc.w $8000,$0000,$8000,$0000,$8000,$0000,$0001,$0200
	dc.w $4C44

SaveData_GameDefault:	; $00B356
	dc.w $8000,$0000,$0000,$0000,$8000,$0000,$0000,$0000
	dc.w $8000,$0000,$0000,$0000,$8000,$0000,$0000,$0000
	dc.w $8000,$0000,$0000,$0000,$8000,$0000,$0000,$0000
	dc.w $4244
	movea.l    a2, a3
	move.w     d0, d2
	bsr.s      loc_00B39A
	beq.s      loc_00B398
	movea.l    a1, a0
	movea.l    a3, a2
	move.w     d2, d0
	bsr.s      loc_00B39A

loc_00B398:	; $00B398
	rts

loc_00B39A:	; $00B39A
	tst.w      ($FFFFEF56).w
	beq.s      loc_00B3A4
	move       #$2700, sr

loc_00B3A4:	; $00B3A4
	move.b     #$1, ($a130f1).l
	movea.l    a2, a6
	move.w     d0, d6

loc_00B3B0:	; $00B3B0
	movep.w    $0(a0), d3
	move.w     d3, (a2)+
	addq.w     #$4, a0
	dbf        d0, loc_00B3B0
	move.b     #$0, ($a130f1).l
	tst.w      ($FFFFEF56).w
	beq.s      loc_00B3CE
	move       #$2300, sr

loc_00B3CE:	; $00B3CE
	subq.w     #$1, d6
	bsr.s      loc_00B3DC
	cmp.w      (a6), d7
	bne.s      loc_00B3DA
	cmp.w      -$2(a6), d1

loc_00B3DA:	; $00B3DA
	rts

loc_00B3DC:	; $00B3DC
	moveq      #$0, d7

loc_00B3DE:	; $00B3DE
	move.w     (a6)+, d5
	eor.w      d5, d7
	lsr.w      #$1, d7
	bcc.s      loc_00B3EA
	eori.w     #$8810, d7

loc_00B3EA:	; $00B3EA
	dbf        d6, loc_00B3DE
	rts

loc_00B3F0:	; $00B3F0
	movea.l    a2, a6
	move.w     d0, d6
	subq.w     #$1, d6
	bsr.s      loc_00B3DC
	move.w     d7, (a6)
	tst.w      ($FFFFEF56).w
	beq.s      loc_00B404
	move       #$2700, sr

loc_00B404:	; $00B404
	move.b     #$1, ($a130f1).l
	movea.l    a2, a3
	move.w     d0, d1

loc_00B410:	; $00B410
	move.w     (a2)+, d2
	movep.w    d2, $0(a0)
	addq.w     #$4, a0
	dbf        d0, loc_00B410

loc_00B41C:	; $00B41C
	move.w     (a3)+, d2
	movep.w    d2, $0(a1)
	addq.w     #$4, a1
	dbf        d1, loc_00B41C
	move.b     #$0, ($a130f1).l
	tst.w      ($FFFFEF56).w
	beq.s      loc_00B43A
	move       #$2300, sr

loc_00B43A:	; $00B43A
	rts
	st         ($FFFFEF56).w
	move.l     a0, -(sp)
	move.w     d7, -(sp)
	lea        ($200011).l, a0
	lea        ($2000bd).l, a1
	lea        ($FFFFE600).w, a2
	moveq      #$29, d0
	bsr.s      loc_00B3F0
	move.w     (sp)+, d7
	movea.l    (sp)+, a0
	rts
	move.l     a0, -(sp)
	move.w     d7, -(sp)
	lea        ($200169).l, a0
	lea        ($2001f5).l, a1
	lea        ($FFFFE6CC).w, a2
	moveq      #$19, d0
	jsr        $b3f0(pc)
	move.w     (sp)+, d7
	movea.l    (sp)+, a0
	rts
	tst.b      ($FFFFEE4F).w
	beq.s      loc_00B4B4
	move.l     ($FFFFE6B8).w, d0
	beq.s      loc_00B4B0
	movea.l    d0, a1
	cmpi.b     #$6, $3(a1)
	bhi.s      loc_00B4B0
	moveq      #$0, d0
	move.b     ($FFFFEE4E).w, d0
	move.b     $b4b6(pc, d0.w), $3(a1)
	clr.b      $7(a1)
	clr.b      $1(a1)
	st         ($FFFFEF56).w
	jsr        $b45e(pc)

loc_00B4B0:	; $00B4B0
	clr.l      ($FFFFFF92).w

loc_00B4B4:	; $00B4B4
	rts
	btst       d0, d2
	btst       d1, d5
	btst       d2, d6
	btst       d3, d0
	move.l     ($FFFFE6B8).w, d0
	beq.s      loc_00B502
	movea.l    d0, a1
	move.b     ($FFFFFE16).w, $4(a1)
	move.b     ($FFFFFFB1).w, $5(a1)
	lea        ($FFFFFFB2).w, a2
	moveq      #$0, d0
	moveq      #$6, d1

loc_00B4DA:	; $00B4DA
	tst.b      (a2)+
	beq.s      loc_00B4E2
	ori.w      #$1, d0

loc_00B4E2:	; $00B4E2
	lsl.b      #$1, d0
	dbf        d1, loc_00B4DA
	move.b     d0, $6(a1)
	move.l     ($FFFFFF92).w, d0
	move.b     d0, $7(a1)
	lsr.l      #$8, d0
	move.b     d0, $1(a1)
	clr.w      ($FFFFEF56).w
	jmp        $b45e(pc)

loc_00B502:	; $00B502
	rts
	rts

SaveScreen:	; $00B506
	jsr        ($333e).l
	move       #$2700, sr
	move.w     ($FFFFF60E).w, d0
	andi.b     #$bf, d0
	move.w     d0, ($c00004).l
	jsr        ($145e).l
	lea        ($c00004).l, a5
	move.w     #$8f01, (a5)
	move.l     #$940f93ff, (a5)
	move.w     #$9780, (a5)
	move.l     #$50000083, (a5)
	move.w     #$0, ($c00000).l

loc_00B546:	; $00B546
	move.w     (a5), d1
	btst       #$1, d1
	bne.s      loc_00B546
	move.w     #$8f02, (a5)
	lea        ($c00004).l, a6
	move.w     #$8004, (a6)
	move.w     #$8238, (a6)
	move.w     #$8338, (a6)
	move.w     #$8406, (a6)
	move.w     #$8700, (a6)
	move.w     #$8b00, (a6)
	move.w     #$8c81, (a6)
	move.w     #$9003, (a6)
	move.w     #$9280, (a6)
	lea        ($FFFFAC00).w, a1
	moveq      #$0, d0
	move.w     #$ff, d1

loc_00B586:	; $00B586
	move.l     d0, (a1)+
	dbf        d1, loc_00B586
	lea        ($FFFFB000).w, a1
	moveq      #$0, d0
	move.w     #$7ff, d1

loc_00B596:	; $00B596
	move.l     d0, (a1)+
	dbf        d1, loc_00B596
	clr.w      ($FFFFFB00).w
	move.l     #$fffffb00, ($FFFFFBFC).w
	clr.w      ($FFFFFE04).w
	clr.w      ($FFFFEEE2).w
	clr.w      ($FFFFEEE4).w
	lea        ($39d2a2).l, a0
	lea        ($ffff0000).l, a1
	move.w     #$1, d0
	jsr        ($1b3e).l
	lea        ($ffff0000).l, a1
	move.l     #$60000003, d0
	moveq      #$27, d1
	moveq      #$1b, d2
	jsr        ($1770).l
	lea        ($3a2020).l, a0
	lea        ($ffff0000).l, a1
	move.w     #$829f, d0
	jsr        ($1b3e).l
	lea        $b9c0(pc), a0
	jsr        $b78a(pc)
	dc.w $23FC,$6C40,$0002,$00C0,$0004	; move.l     #$6c400002, ($c00004).l
	lea        ($1eb4c6).l, a0
	jsr        ($1844).l
	lea        $c468(pc), a1
	move.w     #$cd06, d0
	jsr        $c43e(pc)
	move.w     #$cdb8, d0
	jsr        $c43e(pc)
	lea        ($39d4a4).l, a0
	lea        ($ffff0000).l, a1
	movea.w    #$20, a2
	jsr        ($b146).l
	move.l     #$b504, ($FFFFEF44).w
	move.b     #$1e, ($FFFFF62A).w
	jsr        ($1fa2).l
	lea        ($3a23aa).l, a0
	lea        ($ffff0000).l, a1
	movea.w    #$53e0, a2
	jsr        $b146(pc)
	move.b     #$1e, ($FFFFF62A).w
	jsr        ($1fa2).l
	lea        ($39d262).l, a0
	lea        ($FFFFFC80).w, a1
	moveq      #$7, d0

loc_00B67E:	; $00B67E
	move.l     (a0)+, (a1)+
	dbf        d0, loc_00B67E
	lea        $b860(pc), a0
	moveq      #$f, d0

loc_00B68A:	; $00B68A
	move.l     (a0)+, (a1)+
	dbf        d0, loc_00B68A
	lea        ($FFFFB000).w, a0
	lea        $bcac(pc), a1
	move.w     (a1)+, d0

loc_00B69A:	; $00B69A
	move.l     (a1)+, (a0)
	move.w     #$829f, $a(a0)
	move.l     #$ba12, $c(a0)
	move.w     (a1), $10(a0)
	move.w     (a1)+, $12(a0)
	move.w     (a1)+, $14(a0)
	move.b     (a1)+, $22(a0)
	move.b     (a1)+, $2e(a0)
	move.b     #$40, $4(a0)
	lea        $4a(a0), a0
	dbf        d0, loc_00B69A
	jsr        ($1a4c0).l
	jsr        ($1a52c).l
	jsr        ($1a71c).l
	lea        ($FFFFFC60).w, a0
	lea        ($FFFFFCE0).w, a1
	moveq      #$7, d0

loc_00B6E8:	; $00B6E8
	move.l     (a0), (a1)+
	clr.l      (a0)+
	dbf        d0, loc_00B6E8
	lea        ($c48a).l, a0
	lea        ($ffff0000).l, a1
	jsr        ($1cbc).l
	moveq      #$2f, d0
	jsr        ($15e2).l
	move.l     #$b7b4, ($FFFFEF44).w
	move.b     #$1e, ($FFFFF62A).w
	jsr        ($1fa2).l
	move.w     ($FFFFF60E).w, d0
	ori.b      #$40, d0
	move.w     d0, ($c00004).l
	jsr        ($3276).l

SaveScreen_MainLoop:	; $00B732
	move.b     #$1e, ($FFFFF62A).w
	jsr        ($1fa2).l
	addq.w     #$1, ($FFFFFE04).w
	jsr        ($1a52c).l
	move.w     ($FFFFEE80).w, d0
	neg.w      d0
	move.w     d0, ($FFFFE002).w
	jsr        ($1a71c).l
	lea        ($FFFFFC42).w, a0
	moveq      #$e, d0
	btst       #$0, ($FFFFFE05).w
	beq.s      loc_00B772
	lea        $b882(pc), a1

loc_00B76A:	; $00B76A
	move.w     (a1)+, (a0)+
	dbf        d0, loc_00B76A
	bra.s      loc_00B77A

loc_00B772:	; $00B772
	move.w     #$ccc, (a0)+
	dbf        d0, loc_00B772

loc_00B77A:	; $00B77A
	cmpi.b     #$4c, ($FFFFF600).w
	beq.s      SaveScreen_MainLoop
	moveq      #-81, d0
	jmp        ($160a).l

sub_BAE0:	; $00B78A
	move.w     (a0)+, d7

loc_00B78C:	; $00B78C
	movea.l    (a0)+, a1
	move.w     (a0)+, d0
	bsr.s      sub_BAF8
	move.w     (a0)+, d1
	move.w     (a0)+, d2
	jsr        ($1790).l
	dbf        d7, loc_00B78C
	rts

sub_BAF8:	; $00B7A2
	swap       d0
	clr.w      d0
	swap       d0
	lsl.l      #$2, d0
	lsr.w      #$2, d0
	ori.w      #$4000, d0
	swap       d0
	rts
	move.w     ($FFFFFE04).w, d0
	andi.w     #$c, d0
	lea        ($3a216a).l, a2
	movea.l    (a2, d0.w), a2
	lea        ($FFFFE6CC).w, a0
	move.w     #$c31a, d7
	moveq      #$5, d6

loc_00B7D0:	; $00B7D0
	lea        ($3a20de).l, a1
	tst.b      (a0)
	bmi.s      loc_00B7DC
	movea.l    a2, a1

loc_00B7DC:	; $00B7DC
	move.w     d7, d0
	bsr.s      sub_BAF8
	moveq      #$9, d1
	moveq      #$6, d2
	jsr        ($1790).l
	addi.w     #$1a, d7
	addq.w     #$8, a0
	dbf        d6, loc_00B7D0
	lea        ($FFFFE6CC).w, a0
	lea        ($FFFFB128).w, a3
	move.w     #$cb20, d7
	moveq      #$5, d3

loc_00B802:	; $00B802
	move.w     d7, d0
	subq.w     #$2, d0
	jsr        $b7a2(pc)
	move.l     d0, $4(a6)
	move.w     #$82b1, (a6)
	lea        $c477(pc), a1
	tst.b      (a0)
	bmi.s      loc_00B842
	lea        $c483(pc), a1
	cmpi.w     #$6, $36(a3)
	bhi.s      loc_00B842
	lea        $c47d(pc), a1
	move.w     d7, d0
	subq.w     #$2, d0
	jsr        $c43e(pc)
	move.w     $36(a3), d0
	move.b     $b858(pc, d0.w), d0
	addi.w     #$a562, d0
	move.w     d0, (a6)
	bra.s      loc_00B848

loc_00B842:	; $00B842
	move.w     d7, d0
	jsr        $c43e(pc)

loc_00B848:	; $00B848
	addi.w     #$1a, d7
	addq.w     #$8, a0
	lea        $4a(a3), a3
	dbf        d3, loc_00B802
	rts

taSelectS3_ZoneNums:	; $00B858
	dc.w $0102,$0304,$0505,$0600

Pal_Save_Chars:	; $00B860
	dc.w $0000,$0EEE,$0E66,$0C42,$0822,$0080,$020C,$0206
	dc.w $00AE,$008E,$08AE,$046A,$064E,$0CAA,$0866,$0222
	dc.w $0000

Pal_Save_Emeralds:	; $00B882
	dc.w $0EEE,$0AAA,$00E4,$0080,$00AE,$006E,$000E,$044E
	dc.w $0EE4,$0E60,$0E00,$0C8E,$0E4E,$0C08,$0444

Pal_Save_FinishCard1:	; $00B8A0
	dc.w $0000,$0200,$0E86,$0E64,$0E42,$0A22,$0EEE,$0AAA
	dc.w $0888,$0222,$0000,$08AE,$0000,$046A,$0000,$0000

Pal_Save_FinishCard2:	; $00B8C0
	dc.w $0000,$0660,$0AEE,$00EE,$00CE,$00AC,$0EEE,$0AAA
	dc.w $0888,$0222,$0000,$08AE,$0000,$046A,$0000,$0000

Pal_Save_ZoneCard1:	; $00B8E0
	dc.w $0000,$00E6,$00E0,$00A0,$0062,$0042,$00EE,$008C
	dc.w $004A,$0028,$0004,$0EEC,$0EE4,$0E80,$0000,$0000

Pal_Save_ZoneCard2:	; $00B900
	dc.w $0000,$02AE,$008C,$0046,$0040,$0E24,$04C0,$0080
	dc.w $0642,$0220,$0200,$0EEE,$0EE0,$0E80,$0000,$0000

Pal_Save_ZoneCard3:	; $00B920
	dc.w $0000,$00AE,$00A2,$004C,$0060,$0040,$00E6,$0A68
	dc.w $0E80,$0E22,$0C26,$0CEE,$08AA,$0466,$0222,$0000

Pal_Save_ZoneCard4:	; $00B940
	dc.w $0000,$02E0,$004E,$000E,$040C,$0600,$0CA8,$0866
	dc.w $0E80,$0E02,$0000,$0EEE,$00EE,$008E,$0008,$0000

Pal_Save_ZoneCard8:	; $00B960
	dc.w $0000,$0CAA,$0866,$0868,$0646,$0222,$0EE0,$0A60
	dc.w $0048,$0400,$0000,$0EEE,$00CE,$006C,$0000,$0000

Pal_Save_ZoneCard5:	; $00B980
	dc.w $0000,$0000,$0C86,$0A44,$0602,$0000,$0EC0,$0E26
	dc.w $0E02,$0C00,$0400,$0EEE,$0EEA,$0EA8,$0402,$0000

Pal_Save_ZoneCard6:	; $00B9A0
	dc.w $0000,$0CA0,$0E8A,$0E08,$0C06,$0602,$04EE,$00C0
	dc.w $02AA,$0066,$002C,$0ECC,$006E,$0660,$0E00,$0000
	dc.w $0007,$FFFF,$0222,$C202,$000A,$000B,$FFFF,$0000
	dc.w $C218,$000C,$0014,$FFFF,$0000,$C232,$000C,$0014
	dc.w $FFFF,$0000,$C24C,$000C,$0014,$FFFF,$0000,$C266
	dc.w $000C,$0014,$FFFF,$0000,$C280,$000C,$0014,$FFFF
	dc.w $0000,$C29A,$000C,$0014,$FFFF,$0222,$C2B4,$000A
	dc.w $000B

Map_SaveScreen:	; $00BA12
	dc.w $0036,$0038,$00A6,$00FC,$0116,$013C,$014A,$0164
	dc.w $0178,$0186,$018E,$0196,$019E,$01AC,$01C0,$01D4
	dc.w $01E2,$01EA,$01F2,$01FA,$0202,$020A,$0212,$021A
	dc.w $0240,$0266,$028C,$0000,$0012,$A800,$0107,$FFD8
	dc.w $A80C,$0108,$FFE0,$A80C,$0108,$0000,$A800,$0907
	dc.w $0020,$B003,$010C,$FFD8,$D003,$010C,$FFD8,$F003
	dc.w $010C,$FFD8,$1003,$010C,$FFD8,$3002,$010C,$FFD8
	dc.w $B003,$090C,$0020,$D003,$090C,$0020,$F003,$090C
	dc.w $0020,$1003,$090C,$0020,$3002,$090C,$0020,$4801
	dc.w $0110,$FFD8,$480D,$0112,$FFE0,$480D,$0112,$0000
	dc.w $4801,$0910,$0020,$000E,$AE00,$00F9,$FFD8,$AE0C
	dc.w $00FA,$FFE0,$AE0C,$00FA,$0000,$AE00,$08F9,$0020
	dc.w $B603,$00FE,$FFD8,$D603,$00FE,$FFD8,$F600,$00FE
	dc.w $FFD8,$B603,$00FE,$0020,$D603,$00FE,$0020,$F600
	dc.w $00FE,$0020,$FE00,$0102,$FFD8,$FE0C,$0103,$FFE0
	dc.w $FE0C,$0103,$0000,$FE00,$0902,$0020,$0004,$F40E
	dc.w $2042,$FFC8,$F40E,$204E,$FFE8,$F40E,$205A,$0008
	dc.w $F406,$2066,$0028,$0006,$D80E,$286C,$FFE8,$F009
	dc.w $2878,$FFF0,$D600,$287E,$0000,$DE0D,$287F,$FFF8
	dc.w $EE0D,$2887,$0000,$F600,$288F,$FFF8,$0002,$D80E
	dc.w $286C,$FFEE,$F009,$2878,$FFF6,$0004,$D800,$207E
	dc.w $FFFF,$E00D,$207F,$FFEF,$F00D,$2087,$FFE7,$F800
	dc.w $208F,$0007,$0003,$D80E,$2890,$FFF3,$F008,$289C
	dc.w $FFF3,$F80C,$289F,$FFF3,$0002,$B80E,$20A3,$FFE4
	dc.w $B802,$20AF,$0004,$0001,$B80A,$20B2,$FFEC,$0001
	dc.w $B802,$20BB,$FFF4,$0001,$B80A,$20B2,$FFEC,$0002
	dc.w $B80E,$20BE,$FFE4,$B802,$20CA,$0004,$0003,$D00F
	dc.w $20CD,$FFEC,$D802,$20DD,$000C,$F009,$20E0,$FFF4
	dc.w $0003,$D00F,$20E6,$FFEC,$D802,$20F6,$000C,$F009
	dc.w $20E0,$FFF4,$0002,$C605,$011E,$FFF8,$0205,$111E
	dc.w $FFF8,$0001,$CE00,$4122,$FFFC,$0001,$D800,$4123
	dc.w $FFE8,$0001,$D800,$4124,$0010,$0001,$EE00,$4125
	dc.w $FFE3,$0001,$EE00,$4126,$0015,$0001,$FF00,$4127
	dc.w $FFF1,$0001,$FF00,$4128,$0007,$0006,$800F,$631B
	dc.w $FFD8,$800F,$632B,$FFF8,$8007,$633B,$0018,$A00E
	dc.w $6343,$FFD8,$A00E,$634F,$FFF8,$A006,$635B,$0018
	dc.w $0006,$800F,$6129,$FFD8,$800F,$6139,$FFF8,$8007
	dc.w $6149,$0018,$A00E,$6151,$FFD8,$A00E,$615D,$FFF8
	dc.w $A006,$6169,$0018,$0006,$800F,$616F,$FFD8,$800F
	dc.w $617F,$FFF8,$8007,$618F,$0018,$A00E,$6197,$FFD8
	dc.w $A00E,$61A3,$FFF8,$A006,$61AF,$0018,$0002,$8005
	dc.w $011E,$FFF8,$B805,$111E,$FFF8

ObjDat_SaveScreen:	; $00BCAC
	dc.w $0009,$0001,$A5CE,$0120,$014C,$0300,$0000,$BD12
	dc.w $0120,$00E2,$0100,$0000,$C216,$0378,$00E0,$0D00
	dc.w $0000,$BE68,$00B0,$00D0,$0000,$0000,$BEF6,$0110
	dc.w $0118,$0000,$0000,$BEF6,$0178,$0118,$0001,$0000
	dc.w $BEF6,$01E0,$0118,$0002,$0000,$BEF6,$0248,$0118
	dc.w $0003,$0000,$BEF6,$02B0,$0118,$0004,$0000,$BEF6
	dc.w $0318,$0118,$0005

Obj_SaveScreen_Selector:	; $00BD12
	move.w     #$a8, d0
	moveq      #$0, d1
	moveq      #$0, d2
	move.b     ($FFFFEF4B).w, d2
	subq.w     #$1, d2
	bcs.s      loc_00BD42

loc_00BD22:	; $00BD22
	moveq      #$c, d4

loc_00BD24:	; $00BD24
	addq.w     #$8, d0
	cmpi.w     #$120, d0
	bls.s      loc_00BD3A
	subq.w     #$8, d0
	addq.w     #$8, d1
	cmpi.w     #$1f0, d1
	bls.s      loc_00BD3A
	subq.w     #$8, d1
	addq.w     #$8, d0

loc_00BD3A:	; $00BD3A
	dbf        d4, loc_00BD24
	dbf        d2, loc_00BD22

loc_00BD42:	; $00BD42
	move.w     d0, $12(a0)
	move.w     d1, ($FFFFEE80).w
	neg.w      d1
	move.w     d1, ($FFFFE002).w
	move.l     #$bd56, (a0)
	tst.w      ($FFFFEEE4).w
	bne.s      loc_00BD6E
	btst       #$4, ($FFFFF605).w
	beq.s      loc_00BD6E
	move.b     #$4, ($FFFFF600).w
	bra.w      loc_00BE2A

loc_00BD6E:	; $00BD6E
	tst.w      ($FFFFEEE2).w
	bne.w      loc_00BE2A
	tst.w      $30(a0)
	bne.s      loc_00BDE6
	moveq      #$0, d0
	btst       #$2, ($FFFFF605).w
	beq.s      loc_00BDB0
	tst.w      ($FFFFEEE4).w
	beq.s      loc_00BD94
	cmpi.b     #$1, ($FFFFEF4B).w
	beq.s      loc_00BDB0

loc_00BD94:	; $00BD94
	tst.b      ($FFFFEF4B).w
	beq.s      loc_00BDB0
	subq.b     #$1, ($FFFFEF4B).w
	moveq      #-73, d0
	tst.w      ($FFFFEEE4).w
	beq.s      loc_00BDA8
	moveq      #$7b, d0

loc_00BDA8:	; $00BDA8
	jsr        ($160a).l
	moveq      #-8, d0

loc_00BDB0:	; $00BDB0
	btst       #$3, ($FFFFF605).w
	beq.s      loc_00BDD6
	cmpi.b     #$7, ($FFFFEF4B).w
	beq.s      loc_00BDD6
	addq.b     #$1, ($FFFFEF4B).w
	moveq      #-73, d0
	tst.w      ($FFFFEEE4).w
	beq.s      loc_00BDCE
	moveq      #$7b, d0

loc_00BDCE:	; $00BDCE
	jsr        ($160a).l
	moveq      #$8, d0

loc_00BDD6:	; $00BDD6
	move.w     d0, $2e(a0)
	beq.s      loc_00BDE4
	move.w     #$d, $30(a0)
	bra.s      loc_00BDE6

loc_00BDE4:	; $00BDE4
	bra.s      loc_00BE2A

loc_00BDE6:	; $00BDE6
	move.w     $12(a0), d0
	move.w     ($FFFFEE80).w, d1
	move.w     $2e(a0), d2
	bmi.s      loc_00BE0C
	add.w      d2, d0
	cmpi.w     #$120, d0
	bls.s      loc_00BE1E
	sub.w      d2, d0
	add.w      d2, d1
	cmpi.w     #$1f0, d1
	bls.s      loc_00BE1E
	sub.w      d2, d1
	add.w      d2, d0
	bra.s      loc_00BE1E

loc_00BE0C:	; $00BE0C
	add.w      d2, d0
	cmpi.w     #$120, d0
	bcc.s      loc_00BE1E
	sub.w      d2, d0
	add.w      d2, d1
	bpl.s      loc_00BE1E
	sub.w      d2, d1
	add.w      d2, d0

loc_00BE1E:	; $00BE1E
	move.w     d0, $12(a0)
	move.w     d1, ($FFFFEE80).w
	subq.w     #$1, $30(a0)

loc_00BE2A:	; $00BE2A
	moveq      #$8, d2
	move.b     ($FFFFEF4B).w, d1
	beq.s      loc_00BE3C
	neg.w      d2
	cmpi.b     #$7, d1
	beq.s      loc_00BE3C
	moveq      #$0, d2

loc_00BE3C:	; $00BE3C
	add.w      $12(a0), d2
	move.w     d2, $10(a0)
	moveq      #$2, d0
	cmpi.w     #$f0, d2
	bcs.s      loc_00BE54
	cmpi.w     #$148, d2
	bhi.s      loc_00BE54
	moveq      #$1, d0

loc_00BE54:	; $00BE54
	move.b     d0, $22(a0)
	btst       #$2, ($FFFFFE05).w
	beq.s      loc_00BE66
	jmp        ($1a5ce).l

loc_00BE66:	; $00BE66
	rts

Obj_SaveScreen_NoSave_Slot:	; $00BE68
	move.b     #$f, $1d(a0)
	move.w     ($FFFFEF4C).w, d0
	addq.w     #$4, d0
	move.b     d0, $22(a0)
	tst.b      ($FFFFEF4B).w
	bne.s      loc_00BEEE
	move.w     ($FFFFB078).w, d0
	or.w       ($FFFFEEE4).w, d0
	bne.s      loc_00BEEE
	move.b     ($FFFFF605).w, d0
	andi.w     #$e0, d0
	beq.s      loc_00BECE
	move.b     #$c, ($FFFFF600).w
	move.w     ($FFFFEF4C).w, ($FFFFFF0A).w
	clr.w      ($FFFFFE10).w
	clr.w      ($FFFFEE4E).w
	clr.w      ($FFFFFE16).w
	clr.w      ($FFFFFFB0).w
	clr.l      ($FFFFFFB2).w
	clr.w      ($FFFFFFB6).w
	clr.b      ($FFFFFFB8).w
	clr.l      ($FFFFFF92).w
	clr.l      ($FFFFE6B8).w
	jsr        ($b24c).l
	jmp        ($1a5ce).l

loc_00BECE:	; $00BECE
	move.w     ($FFFFEF4C).w, d0
	jsr        $c176(pc)
	move.w     d0, ($FFFFEF4C).w
	addq.w     #$4, d0
	move.b     d0, $22(a0)
	move.w     #$1, $16(a0)
	btst       #$4, ($FFFFFE05).w
	bne.s      loc_00BEF2

loc_00BEEE:	; $00BEEE
	clr.w      $16(a0)

loc_00BEF2:	; $00BEF2
	bra.w      Set_ChildSprites

Obj_SaveScreen_Save_Slot:	; $00BEF6
	jsr        ($1b458).l
	bne.s      loc_00BF08
	move.l     #$c1b2, (a1)
	move.w     a0, $48(a1)

loc_00BF08:	; $00BF08
	moveq      #$0, d0
	move.b     $2e(a0), d0
	lsl.w      #$3, d0
	addi.l     #$ffffe6cc, d0
	move.l     d0, $30(a0)
	movea.l    d0, a1
	move.b     $2(a1), $35(a0)
	move.b     $3(a1), $37(a0)
	move.l     #$bf2e, (a0)
	clr.w      $16(a0)
	movea.l    $30(a0), a1
	move.b     ($FFFFEF4B).w, d0
	subq.b     #$1, d0
	cmp.b      $2e(a0), d0
	beq.s      Load_Level_Icons
	move.b     $3(a1), $37(a0)
	clr.w      $38(a0)

loc_00BF4C:	; $00BF4C
	move.w     $34(a0), d0
	addq.w     #$4, d0
	move.b     d0, $22(a0)
	bra.w      Set_ChildSprites

Load_Level_Icons:	; $00BF5A
	tst.b      (a1)
	bmi.w      loc_00C0B4
	move.w     $36(a0), d1
	jsr        $c3f0(pc)
	move.b     #$17, $23(a0)
	cmpi.w     #$6, $36(a0)
	bls.s      loc_00BF86
	addq.b     #$1, $23(a0)
	cmpi.b     #$7, $5(a1)
	bcs.s      loc_00BF86
	addq.b     #$1, $23(a0)

loc_00BF86:	; $00BF86
	tst.w      $38(a0)
	bne.s      loc_00BF98
	cmpi.w     #$6, $36(a0)
	bls.s      loc_00C00A
	st         $38(a0)

loc_00BF98:	; $00BF98
	tst.w      ($FFFFB078).w
	bne.s      loc_00BF4C
	tst.w      ($FFFFEEE4).w
	beq.s      loc_00BFB0
	clr.b      $1d(a0)
	move.w     #$2, $16(a0)
	bra.s      loc_00BF4C

loc_00BFB0:	; $00BFB0
	moveq      #$0, d2
	move.w     $36(a0), d1
	move.b     ($FFFFF605).w, d0
	btst       #$1, d0
	beq.s      loc_00BFD4
	moveq      #$5b, d2
	subq.w     #$1, d1
	bpl.s      loc_00BFCA
	moveq      #$6, d1
	bra.s      loc_00BFEE

loc_00BFCA:	; $00BFCA
	cmpi.w     #$4, d1
	bne.s      loc_00BFEE
	subq.w     #$1, d1
	bra.s      loc_00BFEE

loc_00BFD4:	; $00BFD4
	btst       #$0, d0
	beq.s      loc_00BFEE
	moveq      #$5b, d2
	addq.w     #$1, d1
	cmpi.w     #$4, d1
	bne.s      loc_00BFE6
	addq.w     #$1, d1

loc_00BFE6:	; $00BFE6
	cmpi.w     #$6, d1
	bls.s      loc_00BFEE
	moveq      #$0, d1

loc_00BFEE:	; $00BFEE
	move.w     d1, $36(a0)
	move.l     d2, d0
	jsr        ($160a).l
	move.b     #$1a, $1d(a0)
	btst       #$4, ($FFFFFE05).w
	beq.s      loc_00C012
	bra.s      loc_00C016

loc_00C00A:	; $00C00A
	tst.w      ($FFFFB078).w
	bne.w      loc_00BF4C

loc_00C012:	; $00C012
	clr.b      $1d(a0)

loc_00C016:	; $00C016
	move.w     #$2, $16(a0)
	tst.w      ($FFFFEEE4).w
	bne.w      loc_00BF4C
	move.b     ($FFFFF605).w, d0
	andi.w     #$e0, d0
	beq.w      loc_00BF4C
	move.b     #$c, ($FFFFF600).w
	clr.l      ($FFFFFF92).w
	cmpi.b     #$6, $3(a1)
	bls.s      loc_00C058
	move.w     $36(a0), d0
	cmpi.b     #$6, d0
	bls.s      loc_00C068
	move.w     #$601, d0
	move.b     #$20, ($FFFFF600).w
	bra.s      loc_00C06A

loc_00C058:	; $00C058
	move.b     $1(a1), ($FFFFFF94).w
	move.b     $7(a1), ($FFFFFF95).w
	move.b     $3(a1), d0

loc_00C068:	; $00C068
	lsl.w      #$8, d0

loc_00C06A:	; $00C06A
	move.w     d0, ($FFFFFE10).w
	move.w     d0, ($FFFFEE4E).w
	moveq      #$0, d0
	move.b     $2(a1), d0
	move.w     d0, ($FFFFFF0A).w
	move.b     $4(a1), ($FFFFFE16).w
	moveq      #$0, d0
	move.b     $5(a1), d0
	move.w     d0, ($FFFFFFB0).w
	move.b     $6(a1), d0
	lea        ($FFFFFFB2).w, a3
	moveq      #$6, d1

loc_00C096:	; $00C096
	moveq      #$0, d2
	lsl.b      #$1, d0
	bcc.s      loc_00C09E
	moveq      #$1, d2

loc_00C09E:	; $00C09E
	move.b     d2, (a3)+
	dbf        d1, loc_00C096
	move.l     a1, ($FFFFE6B8).w
	jsr        ($b24c).l
	jmp        ($1a5ce).l

loc_00C0B4:	; $00C0B4
	move.b     #$f, $1d(a0)
	clr.b      $23(a0)
	move.w     ($FFFFB078).w, d0
	or.w       ($FFFFEEE4).w, d0
	bne.w      loc_00BF4C
	move.b     ($FFFFF605).w, d0
	andi.w     #$e0, d0
	beq.s      loc_00C120
	move.b     #$c, ($FFFFF600).w
	clr.l      (a1)
	clr.l      $4(a1)
	move.w     $34(a0), d0
	move.b     d0, $2(a1)
	move.w     d0, ($FFFFFF0A).w
	clr.w      ($FFFFFE10).w
	clr.w      ($FFFFEE4E).w
	clr.w      ($FFFFFE16).w
	clr.w      ($FFFFFFB0).w
	clr.l      ($FFFFFFB2).w
	clr.w      ($FFFFFFB6).w
	clr.b      ($FFFFFFB8).w
	clr.l      ($FFFFFF92).w
	move.l     a1, ($FFFFE6B8).w
	jsr        ($b24c).l
	jsr        $b45e(pc)
	jmp        ($1a5ce).l

loc_00C120:	; $00C120
	move.w     $34(a0), d0
	jsr        $c176(pc)
	move.w     d0, $34(a0)
	addq.w     #$4, d0
	move.b     d0, $22(a0)
	move.w     #$1, $16(a0)
	btst       #$4, ($FFFFFE05).w
	bne.s      Set_ChildSprites
	clr.w      $16(a0)

Set_ChildSprites:	; $00C144
	move.w     $12(a0), d0
	sub.w      ($FFFFEE80).w, d0
	move.w     d0, $10(a0)
	move.w     $14(a0), d1
	move.w     d0, $18(a0)
	move.w     d1, $1a(a0)
	move.w     d0, $1e(a0)
	move.w     d1, $20(a0)
	cmpi.b     #$1a, $1d(a0)
	bne.s      loc_00C170
	subq.w     #$8, $1a(a0)

loc_00C170:	; $00C170
	jmp        ($1a5ce).l

SaveScreen_SelectCharacter_4Chars:	; $00C176
	moveq      #$0, d2
	tst.w      ($FFFFB07A).w
	bne.s      loc_00C1A0
	move.b     ($FFFFF605).w, d1
	lsr.w      #$1, d1
	bcc.s      loc_00C194
	moveq      #$5b, d2
	addq.w     #$1, d0
	cmpi.w     #$3, d0
	bls.s      loc_00C1A0
	moveq      #$0, d0
	bra.s      loc_00C1A0

loc_00C194:	; $00C194
	lsr.w      #$1, d1
	bcc.s      loc_00C1A0
	moveq      #$5b, d2
	subq.w     #$1, d0
	bpl.s      loc_00C1A0
	moveq      #$3, d0

loc_00C1A0:	; $00C1A0
	tst.w      d2
	beq.s      loc_00C1B0
	move.l     d0, -(sp)
	move.l     d2, d0
	jsr        ($160a).l
	move.l     (sp)+, d0

loc_00C1B0:	; $00C1B0
	rts

Obj_SaveScreen_Emeralds:	; $00C1B2
	move.b     #$40, $4(a0)
	move.w     #$829f, $a(a0)
	move.l     #$ba12, $c(a0)
	move.b     #$40, $7(a0)
	move.w     #$7, $16(a0)
	movea.w    $48(a0), a1
	movea.l    $30(a1), a2
	move.b     $6(a2), d4
	move.w     $10(a1), d0
	move.w     $14(a1), d1
	move.w     d0, $10(a0)
	move.w     d1, $14(a0)
	lea        $18(a0), a1
	moveq      #$10, d2
	moveq      #$6, d3

loc_00C1F6:	; $00C1F6
	clr.b      $5(a1)
	lsl.b      #$1, d4
	bcc.s      loc_00C208
	move.w     d0, (a1)
	move.w     d1, $2(a1)
	move.b     d2, $5(a1)

loc_00C208:	; $00C208
	addq.w     #$1, d2
	addq.w     #$6, a1
	dbf        d3, loc_00C1F6
	jmp        ($1a5ce).l

Obj_SaveScreen_Delete_Save:	; $00C216
	moveq      #$0, d0
	move.b     $5(a0), d0
	jmp        $c220(pc, d0.w)

SaveScreen_Delete_Save_Index:	; $00C220
	bra.w      loc_00C238
	bra.w      loc_00C254
	bra.w      loc_00C27E
	bra.w      loc_00C316
	bra.w      loc_00C336
	bra.w      loc_00C356

loc_00C238:	; $00C238
	move.b     #$40, $4(a0)
	move.b     #$30, $7(a0)
	move.w     #$1, $16(a0)
	move.b     #$8, $1d(a0)
	addq.b     #$4, $5(a0)

loc_00C254:	; $00C254
	cmpi.b     #$7, ($FFFFEF4B).w
	bne.w      loc_00C332
	move.b     ($FFFFF605).w, d0
	andi.w     #$e0, d0
	beq.w      loc_00C332
	moveq      #$63, d0
	jsr        ($160a).l
	st         ($FFFFEEE4).w
	addq.b     #$4, $5(a0)
	bra.w      loc_00C332

loc_00C27E:	; $00C27E
	jsr        $c398(pc)
	jsr        $c3d0(pc)
	tst.w      ($FFFFB078).w
	bne.s      loc_00C2CE
	move.b     ($FFFFF605).w, d0
	btst       #$4, d0
	bne.s      loc_00C2E6
	andi.w     #$e0, d0
	beq.s      loc_00C2CE
	cmpi.b     #$7, ($FFFFEF4B).w
	beq.s      loc_00C2E6
	moveq      #$0, d0
	move.b     ($FFFFEF4B).w, d0
	subq.w     #$1, d0
	lsl.w      #$3, d0
	addi.l     #$ffffe6cc, d0
	move.l     d0, $2e(a0)
	movea.l    d0, a1
	tst.b      (a1)
	bmi.s      loc_00C2E6
	moveq      #$63, d0
	jsr        ($160a).l
	st         ($FFFFEEE2).w
	addq.b     #$8, $5(a0)

loc_00C2CE:	; $00C2CE
	move.w     ($FFFFB05A).w, d0
	move.w     d0, $10(a0)
	move.w     d0, $18(a0)
	move.w     $14(a0), $1a(a0)
	jmp        ($1a5ce).l

loc_00C2E6:	; $00C2E6
	clr.b      $24(a0)
	clr.b      $23(a0)
	clr.b      $25(a0)
	clr.b      $28(a0)
	move.b     #$d, $22(a0)
	move.b     #$8, $1d(a0)
	move.w     ($FFFFB05A).w, d0
	add.w      ($FFFFEE80).w, d0
	move.w     d0, $12(a0)
	addq.b     #$4, $5(a0)
	bra.w      Set_ChildSprites

loc_00C316:	; $00C316
	clr.w      ($FFFFEEE4).w
	move.w     $12(a0), d0
	cmpi.w     #$378, d0
	bcs.s      loc_00C32C
	move.b     #$4, $5(a0)
	bra.s      loc_00C332

loc_00C32C:	; $00C32C
	addq.w     #$8, d0
	move.w     d0, $12(a0)

loc_00C332:	; $00C332
	bra.w      Set_ChildSprites

loc_00C336:	; $00C336
	jsr        $c398(pc)
	jsr        $c3d0(pc)
	cmpi.b     #$b, $1d(a0)
	bne.s      loc_00C350
	move.b     #$c, $1d(a0)
	addq.b     #$4, $5(a0)

loc_00C350:	; $00C350
	jmp        ($1a5ce).l

loc_00C356:	; $00C356
	jsr        $c398(pc)
	btst       #$3, ($FFFFF605).w
	bne.s      loc_00C384
	btst       #$2, ($FFFFF605).w
	beq.s      loc_00C392
	moveq      #$68, d0
	jsr        ($160a).l
	movea.l    $2e(a0), a1
	clr.l      (a1)
	clr.l      $4(a1)
	bset       #$7, (a1)
	jsr        $b45e(pc)

loc_00C384:	; $00C384
	move.b     #$8, $5(a0)
	clr.w      ($FFFFEEE2).w
	bra.w      loc_00C2E6

loc_00C392:	; $00C392
	jmp        ($1a5ce).l

sub_C6EE:	; $00C398
	subq.b     #$1, $24(a0)
	bpl.s      loc_00C3BE
	move.b     #$5, $24(a0)

loc_00C3A4:	; $00C3A4
	moveq      #$0, d0
	move.b     $23(a0), d0
	addq.b     #$1, $23(a0)
	move.b     $c3c0(pc, d0.w), d0
	bpl.s      loc_00C3BA
	clr.b      $23(a0)
	bra.s      loc_00C3A4

loc_00C3BA:	; $00C3BA
	move.b     d0, $22(a0)

loc_00C3BE:	; $00C3BE
	rts

yte_C716:	; $00C3C0
	dc.w $0D0E,$0D0E,$0D0E,$0D0E,$0D0E,$0D0D,$0D0D,$FF00

sub_C726:	; $00C3D0
	subq.b     #$1, $25(a0)
	bpl.s      loc_00C3EE
	move.b     #$3, $25(a0)
	addq.b     #$1, $28(a0)
	move.b     $28(a0), d0
	andi.b     #$3, d0
	addq.b     #$8, d0
	move.b     d0, $1d(a0)

loc_00C3EE:	; $00C3EE
	rts

Load_Icon_Art:	; $00C3F0
	cmpi.b     #$6, d1
	bhi.s      loc_00C41C
	move.l     a1, -(sp)
	move.w     d1, -(sp)
	mulu.w     #$8c0, d1
	addi.l     #$ffff0000, d1
	move.w     #$b740, d2
	move.w     #$460, d3
	jsr        ($17b0).l
	move.w     (sp)+, d0
	movea.l    (sp)+, a1
	lea        $b8e0(pc), a2
	bra.s      loc_00C42C

loc_00C41C:	; $00C41C
	lea        $b8a0(pc), a2
	moveq      #$0, d0
	cmpi.b     #$7, $5(a1)
	bcs.s      loc_00C42C
	moveq      #$1, d0

loc_00C42C:	; $00C42C
	lsl.w      #$5, d0
	adda.w     d0, a2
	lea        ($FFFFFC60).w, a3
	moveq      #$7, d0

loc_00C436:	; $00C436
	move.l     (a2)+, (a3)+
	dbf        d0, loc_00C436
	rts

sub_C794:	; $00C43E
	lea        ($c00000).l, a6
	jsr        $b7a2(pc)
	move.l     d0, $4(a6)
	move.w     #$a552, d5
	moveq      #$0, d6

loc_00C452:	; $00C452
	move.b     (a1)+, d6
	bne.s      loc_00C45C
	move.w     #$8000, (a6)
	bra.s      loc_00C452

loc_00C45C:	; $00C45C
	bmi.s      loc_00C466
	move.w     d5, d4
	add.w      d6, d4
	move.w     d4, (a6)
	bra.s      loc_00C452

loc_00C466:	; $00C466
	rts

NoSave_Delete_Text:	; $00C468
	dc.b $2B,$2C,$00,$30,$1E,$33,$22,$FF,$21,$22,$29,$22,$31,$22,$FF

lankSave_Text:	; $00C477
	dc.b $00,$00,$00,$00,$00,$FF

_S_Zone_Text:	; $00C47D
	dc.b $37,$2C,$2B,$22,$00,$FF

lear_Text:	; $00C483
	dc.b $20,$29,$22,$1E,$2F,$FF,$00

rtKos_SaveScreenS3Zone:	; $00C48A
	dc.w $2967,$22FF,$11FC,$32F4,$8C63,$FF33,$F634,$43FC
	dc.w $4234,$1DF3,$EAFF,$23FC,$3232,$33A6,$C9E6,$4244
	dc.w $FC23,$33E1,$FFFF,$0039,$21E4,$FC13,$FC33,$3C20
	dc.w $FF32,$3444,$43FC,$BC20,$03B3,$A6FC,$FB22,$44FC
	dc.w $E4EA,$43C0,$7020,$FCC0,$FC21,$12FD,$FC12,$15F5
	dc.w $B5FF,$70FC,$FE85,$FC01,$86C4,$FCFB,$2344,$FCC3
	dc.w $0433,$4435,$FC55,$55FC,$6EC4,$CFFC,$FC23,$35FC
	dc.w $FC33,$FCFD,$2912,$5532,$FC25,$DCFC,$5291,$F4FC
	dc.w $44FC,$FDC9,$9181,$DCE5,$FC85,$1245,$7D11,$FC96
	dc.w $25F7,$0800,$AC12,$BE94,$8084,$DAFC,$C4FC,$44C5
	dc.w $D7B0,$FC52,$FCF8,$0FB3,$48B4,$53FC,$F8F0,$5115
	dc.w $947C,$FCFC,$EC54,$97FF,$F81E,$122C,$DCCD,$EAFF
	dc.w $FC52,$FCFE,$3BDC,$BC33,$3BCB,$BC22,$3C37,$0EDB
	dc.w $CD22,$C2EC,$F1C4,$04CC,$D447,$E803,$CCDC,$DDFC
	dc.w $ECBC,$FCFC,$55F0,$21BC,$E055,$CBDB,$BD55,$ECC4
	dc.w $02F2,$FC25,$E4FC,$BB30,$C4DC,$ECBB,$CBFC,$CBFC
	dc.w $689E,$CCDC,$E8FC,$C3F8,$BCCC,$2200,$E4BC,$C8FC
	dc.w $F02D,$A6C4,$CDC5,$EDF1,$FC53,$FC48,$C8B5,$70FC
	dc.w $F41D,$4CFC,$11E3,$F122,$11FF,$F0E9,$21B0,$2179
	dc.w $EC43,$32E4,$FD44,$FC44,$00C5,$FCFD,$FF43,$FC30
	dc.w $3C21,$F052,$11C4,$1122,$B551,$8461,$FCC5,$C823
	dc.w $C3FD,$3432,$18BE,$FD55,$22FD,$5523,$4555,$54B1
	dc.w $C69C,$FD43,$A033,$9CF8,$0B1B,$F125,$A148,$6312
	dc.w $A198,$2243,$F754,$0409,$F7D6,$D0EB,$8149,$93FC
	dc.w $7764,$ED79,$E944,$D811,$8651,$F131,$98F9,$2344
	dc.w $F921,$C034,$77F9,$87FC,$F966,$FF38,$3358,$7666
	dc.w $4557,$76BB,$54FC,$4348,$1E86,$F034,$8776,$B959
	dc.w $88F8,$B510,$5599,$04F2,$FFF8,$1251,$49F1,$7F35
	dc.w $0EAB,$FC11,$2352,$B512,$3293,$F809,$FFF8,$13E1
	dc.w $E175,$EA43,$7F34,$5443,$3829,$5987,$FFC3,$559A
	dc.w $9877,$8789,$A876,$6779,$9887,$771F,$C698,$8766
	dc.w $6789,$88FC,$8A99,$FCFF,$0FA9,$6678,$9AAA,$7789
	dc.w $AAAA,$889A,$A9AA,$FF0F,$FD89,$A9A9,$9878,$8997
	dc.w $7777,$7997,$7BF0,$63D2,$FCB7,$7999,$8778,$9993
	dc.w $348C,$5139,$45AA,$55F5,$90E9,$1845,$AA22,$24FC
	dc.w $F3F2,$0645,$7C84,$F80C,$FCE1,$FDD4,$3244,$7772
	dc.w $80E1,$DAB5,$2221,$9872,$213F,$FC6B,$6773,$2266
	dc.w $6675,$FC67,$8522,$7778,$FFEB,$8532,$8888,$9533
	dc.w $9899,$5543,$AA7D,$E90A,$EA54,$0200,$4406,$E9FC
	dc.w $ABFB,$02A2,$FCF2,$0CE8,$4A2A,$FFFD,$E3FD,$FCFC
	dc.w $E4F4,$FCB4,$E284,$F101,$1480,$778B,$45C0,$F120
	dc.w $3EC3,$E133,$DD33,$2225,$541E,$E363,$2442,$44E3
	dc.w $14FC,$13FF,$1344,$CCCC,$2155,$CCCB,$2125,$44CB
	dc.w $F30C,$FF6A,$544C,$DB35,$5343,$3213,$5354,$01F4
	dc.w $4321,$B6D1,$EEE2,$F6E9,$54B4,$43F8,$555B,$B4BC
	dc.w $4BFC,$5CC3,$333C,$4842,$DCFC,$69FC,$F813,$D545
	dc.w $4080,$A164,$ADFF,$FFF0,$5333,$4333,$4223,$4311
	dc.w $3278,$113C,$C303,$163C,$CC2C,$91FC,$C3F8,$FD43
	dc.w $18FF,$C2FA,$BCFC,$C3BC,$0028,$E4EB,$FFFC,$BBF0
	dc.w $21DA,$FCCC,$4CCC,$CC5C,$C2C3,$FCF8,$BB33,$4CC1
	dc.w $FC3C,$40C3,$11B0,$FCCC,$C49B,$CCA0,$3544,$7199
	dc.w $F265,$DA34,$2CF2,$50D9,$23C0,$09FB,$F224,$4334
	dc.w $F68B,$0825,$24FC,$FCDF,$FC80,$51FE,$04FA,$33FA
	dc.w $FCFF,$83EA,$FFFF,$44C8,$FCFF,$FFF8,$0A9C,$DA88
	dc.w $EA34,$C372,$2551,$15F2,$2114,$3ADA,$9453,$80E8
	dc.w $FCE8,$5399,$B4F1,$23D1,$1155,$42F3,$EAD1,$4454
	dc.w $FC82,$80D0,$33EF,$1CE9,$5B84,$A40F,$8AB9,$FCC4
	dc.w $D1EA,$A08E,$FC88,$F80B,$3BEF,$9EF1,$3114,$CF5D
	dc.w $D1CA,$F057,$D3D1,$EABE,$EAC8,$CF34,$345A,$F7EF
	dc.w $99A4,$5AA9,$76E9,$9887,$8999,$9877,$78FC,$FD77
	dc.w $7078,$29FC,$6629,$88FC,$3932,$7788,$18C6,$9A88
	dc.w $76FC,$7666,$CD88,$A826,$FC83,$A0A8,$DE27,$45FC
	dc.w $FD21,$1223,$FCCE,$CCC3,$F1A4,$3AFC,$FC32,$44AA
	dc.w $5255,$999A,$43AA,$7FF8,$9889,$A499,$8878,$A487
	dc.w $A195,$7668,$7800,$239A,$AA99,$7667,$F852,$9191
	dc.w $FC78,$0CE9,$F049,$1DFC,$F0F8,$DEFC,$F80F,$C8F2
	dc.w $2331,$C858,$2BFC,$ACC9,$152D,$157A,$F3E3,$18DC
	dc.w $DD53,$64AA,$A3FC,$A40F,$0FFC,$9A44,$3AFC,$55A9
	dc.w $A999,$0030,$821D,$2AFC,$8887,$00D6,$FCA2,$FC67
	dc.w $7ED0,$21FF,$FC36,$B411,$FCFD,$22B7,$F122,$8C51
	dc.w $6BF1,$21FE,$7008,$DAF8,$F121,$A443,$3223,$958F
	dc.w $3299,$93F8,$0317,$8889,$5533,$7789,$99FC,$84AB
	dc.w $989A,$3D88,$9A97,$06E1,$30E4,$1EFF,$2CE0,$09EC
	dc.w $F819,$6679,$98EC,$1881,$1889,$1981,$4D28,$1999
	dc.w $D2C1,$32FC,$9893,$F4C4,$01FF,$3A32,$A933,$37C2
	dc.w $6036,$993B,$A998,$3F60,$FE5C,$0887,$FEBB,$FADC
	dc.w $BBDD,$FC0F,$88CC,$DCCB,$DDD5,$FAF2,$A001,$FCF6
	dc.w $FCFC,$31F8,$0F11,$38AE,$E8FC,$3113,$22CB,$E149
	dc.w $DC37,$D0F2,$8901,$239A,$AAFC,$A178,$FB40,$803C
	dc.w $3BDD,$2D09,$5155,$54C3,$0524,$E1F8,$DFE0,$DBFC
	dc.w $FECE,$D012,$BF2A,$1BCB,$5143,$2224,$3131,$E96E
	dc.w $F18D,$EC48,$E940,$0039,$A123,$4497,$003C,$3D97
	dc.w $4088,$C334,$4459,$B143,$FC9A,$D80B,$FC1D,$E114
	dc.w $00FD,$6ED0,$16A0,$A200,$14FE,$42A0,$2FEA,$A0F8
	dc.w $1300,$0042,$A0A2,$4005,$44FC,$FFFF,$ECFB,$2803
	dc.w $C15C,$F155,$FCF4,$FD28,$1087,$89FF,$12F5,$12AA
	dc.w $FF1F,$F111,$2AA9,$8A21,$1AFC,$EF22,$1130,$0E28
	dc.w $FC21,$18FC,$1188,$D018,$9FF3,$937C,$C989,$F339
	dc.w $E306,$F338,$F323,$8924,$E939,$2288,$00B2,$9380
	dc.w $EA01,$2286,$23F7,$FF39,$F880,$F0EA,$FFFC,$FF1D
	dc.w $9A88,$9DC6,$3A58,$FCF8,$24AA,$FC8A,$FCFD,$E0F8
	dc.w $1399,$2D36,$FDDC,$185F,$F111,$FC14,$4444,$11B1
	dc.w $1F3A,$4477,$211B,$1777,$6E1B,$16D1,$1117,$06C0
	dc.w $6511,$65FB,$6508,$0F22,$5C60,$8983,$22C9,$0D1F
	dc.w $FF99,$FCFE,$CAFF,$AACD,$C5CD,$8832,$94FC,$C5FC
	dc.w $EDC8,$FCFF,$7CC3,$E4FC,$FE88,$8D9D,$9DFC,$F80F
	dc.w $99FD,$9D41,$E9AA,$ADFF,$FCFE,$25C4,$FF77,$748D
	dc.w $C347,$77FF,$FC27,$FC11,$66FF,$1108,$7D12,$FCFB
	dc.w $CC63,$C2A9,$88D9,$DCFF,$01FC,$F822,$8DA9,$988D
	dc.w $88AA,$9998,$FCFD,$E9FF,$53F3,$9DDD,$5D88,$9555
	dc.w $FC55,$88D5,$2199,$894A,$F16B,$E9FF,$F80A,$4474
	dc.w $8647,$8022,$FC8F,$82FF,$FFFC,$81FB,$DFFF,$21D1
	dc.w $BC22,$38DD,$DD9C,$8988,$9AFC,$F81F,$7800,$9DFC
	dc.w $98D8,$89FC,$9A3E,$00A4,$8955,$DDF2,$8980,$AAFC
	dc.w $8D5E,$E9C4,$EE80,$F80E,$00F8,$1230,$4880,$F80D
	dc.w $FFCB,$CD80,$00F0,$4BA0,$21DC,$5CFC,$FC00,$F81F
	dc.w $BB82,$CCC0,$E082,$FF88,$D8FF,$FCF8,$10D9,$8138
	dc.w $D5D5,$FCF8,$FCD9,$3D64,$ECAA,$DAD8,$DAFC,$D9FC
	dc.w $35C0,$CCE0,$0B00,$F818,$80F0,$1FBB,$7E82,$DCAF
	dc.w $3FCB,$5555,$D5CD,$FCF8,$098B,$E999,$C9D9,$5559
	dc.w $C544,$4280,$897C,$FC83,$8230,$FCAE,$DA84,$AAC9
	dc.w $C78C,$FCC8,$FFD8,$FC40,$80FE,$FFFC,$5B10,$0CFF
	dc.w $DECA,$FDFC,$FCCA,$3B0C,$82D4,$C4FC,$FCD7,$C47E
	dc.w $D7D7,$C264,$86FC,$FC86,$C6D6,$FC81,$F5CD,$67A0
	dc.w $08E9,$C9B9,$FE88,$C561,$45DD,$C5B4,$DDD5,$FCF8
	dc.w $09FF,$FEAB,$C410,$FFDD,$CAFC,$B803,$128E,$C8FB
	dc.w $FFF6,$EB23,$F280,$FD81,$FFDA,$C4B4,$C4FF,$0004
	dc.w $80F9,$80B7,$8943,$08FF,$FCC7,$FDC6,$85D6,$F003
	dc.w $FCFF,$CCBC,$DCCC,$CDBD,$7F40,$7AC6,$31CD,$FCC8
	dc.w $CAC8,$BD38,$40FC,$D8CD,$B8FC,$EBDA,$0029,$FCEC
	dc.w $FCF8,$0BDC,$CA86,$47DC,$CADC,$BADA,$BDD8,$DC31
	dc.w $42E0,$F80E,$FCC9,$FCF3,$D920,$1CDC,$FC86,$D4C7
	dc.w $0E02,$FCD7,$B7D4,$8C80,$F809,$7F02,$0685,$807E
	dc.w $DC81,$FB00,$00F2,$CD48,$F232,$111B,$11FC,$1C06
	dc.w $FFFC,$21FF,$3212,$FF29,$0C04,$C2FC,$98FF,$99B1
	dc.w $3161,$E938,$E523,$FCE5,$23B4,$8DDD,$DCBE,$23CD
	dc.w $D298,$30F1,$861D,$06FC,$96F8,$FD98,$68FF,$8886
	dc.w $FF0D,$3BE3,$E2DD,$E133,$CE39,$8313,$C199,$1260
	dc.w $80C1,$B822,$FCC8,$C80E,$28C4,$FC45,$E189,$9863
	dc.w $CBB0,$2292,$F392,$DFD1,$93DF,$D112,$61F8,$E3D1
	dc.w $FCBD,$AD89,$8C09,$FC68,$FC69,$F8A3,$C5FF,$69A1
	dc.w $89EA,$891A,$9258,$E203,$217B,$D154,$3323,$9338
	dc.w $FA26,$C2C8,$38C4,$24A1,$88CB,$99A5,$D822,$2980
	dc.w $D592,$4BF8,$80D6,$DF00,$FCB1,$B100,$F80C,$B262
	dc.w $F841,$9CFF,$41A7,$BCC9,$CD89,$C618,$C4FF,$98DB
	dc.w $8316,$627D,$1182,$FCFF,$FF83,$C083,$4C18,$D483
	dc.w $7CD4,$B182,$2AA1,$38FD,$C0F4,$C4F2,$BCF0,$0BF8
	dc.w $D14B,$D8FC,$B0F6,$FFA9,$9A41,$FDE8,$0039,$EE1C
	dc.w $A139,$39C6,$0020,$F87B,$F8CA,$F0FC,$B1C7,$E8DC
	dc.w $60F1,$9666,$86FC,$2902,$6989,$F886,$F8FC,$8C80
	dc.w $F888,$68F8,$FF50,$A460,$6BA9,$9CF2,$F854,$01E1
	dc.w $AA9A,$FFCC,$FF38,$8830,$F483,$FC63,$D1FC,$61FC
	dc.w $F824,$9938,$FF4D,$83D1,$D938,$9931,$DD99,$DD33
	dc.w $C8E9,$D38F,$1DFC,$5555,$5DDD,$443C,$BDF2,$1228
	dc.w $C4B8,$E3D1,$F2A1,$9AA2,$9A83,$BF11,$63F1,$11D3
	dc.w $6838,$12D2,$FCF8,$2089,$FCE0,$432C,$FC9D,$12D6
	dc.w $63DD,$FC35,$6817,$FCD3,$3C89,$3D62,$DADD,$D55C
	dc.w $EA86,$1F9C,$D2DD,$9DD2,$D212,$38C9,$D986,$619E
	dc.w $C2C2,$0BC9,$C86C,$D3C9,$8C21,$FCC3,$FCD3,$FCD2
	dc.w $3575,$FCD2,$FCFC,$C2FC,$C2FC,$FCD2,$B248,$70FC
	dc.w $D6FC,$EC33,$D3D6,$1E00,$FC83,$C3B3,$FCE0,$4040
	dc.w $C5C3,$5558,$FB32,$8E9B,$F8D9,$FCEA,$CDD9,$1F20
	dc.w $E8C3,$D9C9,$C3D8,$FA93,$B97C,$00A4,$D8B3,$D9D9
	dc.w $D8FA,$E963,$00FC,$FFC8,$DDC8,$DFDE,$C823,$FCB3
	dc.w $FCD9,$B3E8,$0203,$FCAD,$FCBC,$0C00,$FCCD,$BDDC
	dc.w $FC82,$88DC,$9EDA,$FE18,$E1FC,$0200,$F796,$FDDD
	dc.w $F3DC,$2000,$FCB3,$F8A1,$8088,$FDF8,$C2D9,$BB48
	dc.w $30A1,$93FC,$7DC8,$D284,$F97F,$C83C,$B9B8,$FCD2
	dc.w $D900,$30B8,$24E8,$FCC9,$D860,$1834,$FCC2,$FCC3
	dc.w $C6E0,$3FDC,$FCDD,$CCBC,$CBDC,$CBBB,$BBDC,$201C
	dc.w $F8FC,$F7DD,$CBCC,$1E87,$FCCD,$CCCC,$ED8D,$EEEE
	dc.w $FA8D,$3188,$8785,$D77A,$FCA8,$F989,$C65F,$F99A
	dc.w $F9AA,$77A9,$9AAA,$AA4A,$D152,$55F9,$FFF8,$1E14
	dc.w $95A4,$91A8,$9181,$B295,$B618,$808E,$BCDD,$FDFC
	dc.w $7128,$F8FC,$CBCB,$FCBC,$26D2,$0430,$FDDE,$FD7E
	dc.w $83FE,$8A8E,$80FC,$AAA7,$FC8A,$80E5,$FCFB,$FCA7
	dc.w $8AF8,$2086,$4A10,$5A83,$FC84,$F812,$FF1D,$ED84
	dc.w $FF18,$FCF8,$33FB,$CDE3,$3EEE,$CDAE,$3333,$7718
	dc.w $DDAA,$3313,$F499,$3113,$9333,$3100,$01FC,$F78A
	dc.w $F055,$40F7,$00F8,$23B9,$C1FF,$FC08,$FB24,$63FC
	dc.w $F8FC,$F80D,$C3DC,$330C,$C3FC,$31FC,$C311,$EF31
	dc.w $01C2,$1BCC,$F9FC,$33FC,$C300,$0531,$F485,$1398
	dc.w $A1FF,$0018,$7EFD,$FC33,$3AC3,$31FC,$AAFC,$3AAA
	dc.w $117E,$A1F8,$1BF9,$00F8,$1E66,$55DC,$DEDE,$EEFC
	dc.w $F81F,$3C53,$04FC,$33FC,$3EFC,$F704,$43FC,$07C4
	dc.w $D93E,$FD31,$F8FF,$991B,$B3E3,$E13E,$3E3A,$EEE3
	dc.w $E3AA,$AEE4,$B0EE,$8F00,$F027,$5665,$FC26,$6556
	dc.w $555B,$DAFF,$F810,$774D,$9958,$7908,$C00B,$00F0
	dc.w $5467,$6180,$F814,$7B04,$08D4,$8960,$9988,$7778
	dc.w $FCFF,$1203,$FCFF,$FE7E,$7AFC,$508C,$FD7B,$A69E
	dc.w $6638,$0CF9,$FC66,$62F9,$6244,$C300,$F924,$55F9
	dc.w $45AA,$F603,$0088,$6455,$EAF6,$FFEC,$00F6,$AA56
	dc.w $93F3,$5446,$E9A1,$1AFC,$247F,$5285,$9F80,$F81B
	dc.w $5FCA,$6687,$0EFC,$2666,$7A77,$A271,$7772,$7F00
	dc.w $F6A7,$7742,$66A6,$6774,$F7FF,$80F0,$F7EC,$25AF
	dc.w $2662,$24FF,$3054,$5664,$455E,$6665,$55E2,$87EE
	dc.w $2684,$E1F5,$EE7C,$5EE6,$E7EE,$E6FF,$3F24,$4E3E
	dc.w $6644,$E33E,$624E,$333E,$24E3,$133E,$40B1,$F9FC
	dc.w $E354,$E9FC,$1155,$08FC,$FD1B,$80F8,$1FFF,$FEF9
	dc.w $F17A,$8780,$611C,$7B8A,$769F,$2656,$F87F,$9F2C
	dc.w $BC62,$5645,$CC45,$2646,$2264,$4640,$636F,$76FC
	dc.w $FC54,$FC55,$2CFC,$FCE3,$FCF8,$0FC7,$22E3,$E266
	dc.w $2E00,$4331,$59FC,$3E22,$FC1E,$6808,$F111,$80F8
	dc.w $1E87,$8A28,$836E,$8E62,$87FC,$F9A9,$8F69,$774A
	dc.w $76F1,$AA07,$7BF5,$F1A6,$6671,$FCF1,$67F4,$AA64
	dc.w $4446,$380C,$FB6E,$4466,$FA6A,$46E3,$30FA,$6AA4
	dc.w $F1AA,$54F7,$AA35,$FCF0,$F7AA,$1354,$466A,$13F7
	dc.w $6511,$3361,$6B54,$66FC,$E544,$FCFD,$55FC,$FEFF
	dc.w $FE45,$1D40,$E0EA,$9E69,$4224,$FAFC,$FAFC,$033E
	dc.w $82A2,$46A3,$FC42,$6426,$6408,$C21B,$FCFE,$F0FC
	dc.w $FCDE,$2218,$E865,$FC25,$C5FC,$244E,$877F,$544E
	dc.w $E55D,$FEDE,$EDDE,$ECCE,$ECCD,$DCD0,$22FE,$E4CA
	dc.w $0953,$5485,$E9B4,$2640,$AE22,$FCF6,$FDC6,$87FC
	dc.w $A462,$6642,$26FC,$8024,$26A8,$FCF8,$FCF8,$0B1D
	dc.w $FEEC,$6522,$46A2,$2252,$E44E,$44E4,$8741,$D55D
	dc.w $55DE,$A2EE,$DEA6,$83B1,$4901,$54D1,$FFCE,$64FF
	dc.w $F809,$AA21,$026E,$FC66,$F9FC,$3040,$5BFC,$BEFC
	dc.w $66FB,$F8FC,$FC22,$FCFC,$6544,$6656,$FC52,$2E55
	dc.w $1F62,$22E4,$4DEE,$44EE,$AB44,$4955,$E088,$A7FC
	dc.w $EE45,$0EB1,$A270,$D1CC,$DDA1,$66A0,$6660,$B0F4
	dc.w $F1FC,$1B61,$2469,$FCFF,$2510,$C2FC,$FC62,$628F
	dc.w $EEFC,$55F0,$87ED,$A6EE,$DD25,$44ED,$CC4E,$F50F
	dc.w $AECC,$EE55,$ECCC,$AA3E,$D2ED,$DDB4,$CA2A,$69AC
	dc.w $CAA4,$CA9C,$CA94,$CB9F,$84C9,$D6EB,$2404,$6311
	dc.w $51FC,$FE46,$FC42,$5800,$FC22,$4206,$69FC,$AFC0
	dc.w $101D,$FC55,$5E54,$0E61,$B155,$E4EE,$A6E5,$C8EE
	dc.w $DE04,$24B2,$58FF,$9E55,$C3D4,$CACC,$CAC4,$CABC
	dc.w $CBAC,$C80A,$2517,$6408,$A065,$FC58,$A9AD,$F100
	dc.w $DBFC,$F80E,$EC4C,$5662,$A1F1,$22A1,$F16F,$044E
	dc.w $ED55,$D55D,$A1F1,$ED53,$5DB1,$8A98,$C1A1,$ED94
	dc.w $DB88,$DA84,$E94C,$15F9,$FCF4,$AAF2,$C174,$DAFE
	dc.w $4163,$5665,$4624,$4664,$4622,$B4FC,$F80A,$5AA0
	dc.w $F064,$5612,$F1A6,$FC87,$0754,$45E4,$42FC,$D55E
	dc.w $E445,$A238,$E8FA,$CEEC,$CE9C,$E0ED,$B8DB,$A72A
	dc.w $68A7,$ACDC,$A5FD,$FCF8,$099A,$58E2,$EF61,$1308
	dc.w $C7FC,$66FC,$4466,$36FC,$2E14,$46FC,$F80B,$2255
	dc.w $E0E9,$FC52,$1E79,$2C18,$FCDC,$F155,$DCF3,$37DC
	dc.w $F1CE,$40B7,$FC3B,$DCF2,$80F1,$DDED,$8BF1,$ED2D
	dc.w $87CB,$91ED,$88F1,$EDE3,$F1F4,$CDFC,$5FC3,$13EE
	dc.w $31B3,$1344,$C1C9,$66A9,$63A1,$6362,$E964,$DFE9
	dc.w $FC62,$FCFD,$F464,$2553,$FC66,$5225,$FC45,$384E
	dc.w $22E5,$5E0F,$015D,$44D5,$5DEC,$A1EC,$3F0C,$173C
	dc.w $7CF4,$DD8D,$CCDC,$DED0,$E9B1,$38FC,$F8BC,$FCFD
	dc.w $F433,$323C,$68C6,$2236,$6566,$A57C,$EF74,$E80C
	dc.w $22C1,$C178,$E942,$9A51,$E44E,$3E78,$E916,$C155
	dc.w $1FE9,$EE85,$F1A5,$AA1A,$E9F0,$B9E3,$663E,$3111
	dc.w $1113,$FCB1,$2968,$FCFC,$E3FC,$1BFC,$7BCA,$1AD5
	dc.w $A28C,$11FC,$2DFC,$DDF5,$DB31,$FCAD,$FCF8,$0EAC
	dc.w $FCFD,$ADCD,$DCCC,$C6F6,$FCDC,$FCAC,$D4C8,$105A
	dc.w $55D2,$AA95,$FFAA,$A555,$55A8,$A559,$8598,$987D
	dc.w $D9A0,$DA60,$8E86,$07D4,$DECD,$F80B,$AD5D,$DADC
	dc.w $CBBC,$5202,$46FC,$F4FC,$48D5,$3483,$ABFF,$F81B
	dc.w $36B1,$3BE2,$CCC0,$AA5D,$1C86,$FDA5,$ACCA,$B3AB
	dc.w $9AF8,$F87F,$A67C,$976A,$AA59,$896A,$8A58,$88B8
	dc.w $8A88,$3182,$B680,$B880,$692C,$4680,$5775,$C9C1
	dc.w $80AB,$877C,$8AFC,$A44B,$A44A,$7C2A,$05AC,$FCD2
	dc.w $03FC,$FCF3,$DD1A,$8948,$91FC,$F80C,$A5FC,$DCF4
	dc.w $445B,$07FF,$F2F1,$FFF8,$1154,$00FE,$D500,$F824
	dc.w $20E7,$8280,$0A59,$AAA8,$FC16,$23AD,$2579,$A4A1
	dc.w $71FC,$48FC,$E0DB,$E2FC,$E44A,$AE44,$FCFE,$E3F8
	dc.w $F823,$1463,$45F4,$9EF8,$5EF8,$8E18,$62FC,$466E
	dc.w $FC48,$F849,$591D,$ECFD,$E8AC,$F809,$C4C8,$14A8
	dc.w $7481,$A8EE,$10FD,$1AAA,$E963,$A9E8,$8AFC,$EB69
	dc.w $E855,$FCE7,$6AFC,$E48B,$E1E4,$C688,$BAFC,$F80D
	dc.w $E6FC,$EBE4,$1F86,$DC9A,$EB49,$AA99,$F89A,$888B
	dc.w $21FC,$8866,$7F62,$F848,$5299,$E447,$FFE1,$7555
	dc.w $E477,$7655,$E777,$66AA,$F966,$ADBF,$8027,$6667
	dc.w $D223,$6677,$F959,$D454,$04A1,$FC98,$A46A,$FC8B
	dc.w $638C,$FFF8,$20A5,$FCA9,$FC25,$0D3E,$FC52,$8AF1
	dc.w $2DEF,$48EA,$2DDD,$A5AE,$FC3F,$FCAA,$2E22,$DD52
	dc.w $2EDD,$3C22,$2EDC,$D3C6,$04FC,$CDFC,$CCFC,$87FF
	dc.w $ECDC,$CB65,$FCBB,$7755,$EDBC,$7767,$5E50,$FDDC
	dc.w $7A75,$60DA,$FFF8,$1FD8,$B2E6,$AAAD,$AE1F,$86EE
	dc.w $A549,$EEE3,$5AF9,$33AA,$F9F8,$3B33,$F933,$7663
	dc.w $3332,$D6A3,$D9DD,$6B0E,$C1FC,$DBB3,$FCCC,$FC60
	dc.w $D1E2,$FE33,$A4C9,$FCBB,$B355,$D1CC,$3CBB,$BCCC
	dc.w $B0BB,$D3F9,$CCB2,$3339,$BCD3,$4FE9,$CD2C,$8000
	dc.w $36D1,$60F7,$FB15,$00FF,$22A0,$FF02,$B1FC,$A70D
	dc.w $00F9,$A0F8,$0C66,$A0FC,$3F18,$A022,$66BB,$B22D
	dc.w $6BFC,$60D1,$BBC0,$433F,$FF86,$D9BB,$BD2B,$FCB2
	dc.w $8A44,$FCDB,$F3FC,$383C,$EBDF,$B6D2,$EB66,$222B
	dc.w $B684,$F0FC,$33C2,$CEFC,$67CC,$E3FF,$F0E6,$75CD
	dc.w $DEEE,$55DD,$D2E9,$FC2E,$2955,$7F00,$D2E2,$DD55
	dc.w $2E2D,$C2D5,$F97D,$2380,$A0F8,$3F23,$A056,$A01F
	dc.w $EE2D,$A988,$33EE,$E555,$F999,$886E,$E9B9,$6E57
	dc.w $8259,$9886,$7AF7,$D910,$EBF8,$F082,$C988,$F8FC
	dc.w $E0F0,$FD86,$F8A0,$F81E,$18C6,$67A0,$78A0,$E78A
	dc.w $A030,$C255,$A0EA,$AAA0,$A4E5,$87FE,$5AAA,$6E68
	dc.w $F875,$64AD,$5155,$1AAA,$6642,$2388,$A1E2,$F068
	dc.w $F8FD,$88E0,$09AA,$F87E,$FCF8,$E0F8,$1738,$E200
	dc.w $E26E,$8847,$E267,$E295,$5C7B,$E152,$FC68,$51D5
	dc.w $EFB8,$FC94,$DA84,$7809,$FFF8,$0948,$D244,$D5D1
	dc.w $61DD,$5DFC,$AF5A,$555C,$FC68,$7518,$C2FC,$5675
	dc.w $F766,$A0CC,$7090,$65A0,$ACAE,$EAFE,$18E2,$FE30
	dc.w $F855,$9797,$7655,$1791,$FC57,$9510,$BAFC,$F4FC
	dc.w $0DFC,$BB22,$B58A,$FCFD,$B3FC,$FEC9,$D963,$C4DA
	dc.w $11DD,$D062,$310C,$9DC1,$FC7A,$FCC1,$77C7,$1EFC
	dc.w $A117,$6644,$66A0,$F80B,$6779,$793E,$E0A1,$7179
	dc.w $1557,$75F8,$F4BB,$0163,$677D,$A5C4,$DB45,$2BC5
	dc.w $8383,$1B41,$F80A,$3F55,$EEE9,$D83E,$C836,$E15F
	dc.w $C144,$AA46,$6AFC,$76A2,$63C1,$F744,$66F3,$A633
	dc.w $E1EE,$DBF1,$FE7F,$5D58,$F1D3,$5559,$9D23,$AAAB
	dc.w $D223,$55BB,$B233,$C414,$61FC,$B6FC,$6E63,$18FC
	dc.w $66FD,$65FD,$6855,$0061,$5226,$CFB1,$A557,$1880
	dc.w $2459,$97B2,$C810,$3BC0,$F8E9,$5908,$E1A6,$757C
	dc.w $7CF8,$7699,$66A5,$75E8,$5998,$665A,$84C5,$E069
	dc.w $3777,$F591,$FC8D,$31EE,$E51C,$F157,$F977,$F977
	dc.w $02C2,$F9FC,$C3F9,$6720,$0C67,$B253,$AA96,$766B
	dc.w $188D,$FCF9,$BBF9,$FFFE,$B631,$0CFC,$65F9,$57FC
	dc.w $6977,$C387,$F95A,$76F2,$7966,$B655,$7B6F,$DF1F
	dc.w $6896,$6657,$555A,$9751,$6755,$6BB6,$6775,$4250
	dc.w $C777,$8367,$FCE8,$B9FC,$FFA1,$80E6,$EAA2,$67A3
	dc.w $C1D5,$1843,$B9C0,$AAC0,$7AC0,$4400,$FFC0,$036C
	dc.w $9AAA,$667A,$AAA7,$6661,$187B,$AA82,$A6B7,$E8A9
	dc.w $6BFE,$A8F0,$A556,$BA66,$75AA,$6BE8,$E0FC,$872F
	dc.w $FBEB,$E22D,$22FD,$DD2D,$E2DD,$D254,$B184,$25F7
	dc.w $EDF9,$DDE2,$8BF1,$E55D,$A0BD,$E9EF,$F144,$77A9
	dc.w $F1D0,$FE80,$0846,$B8F1,$C4E4,$01A8,$C048,$F166
	dc.w $A44A,$F460,$1CF8,$EC55,$96FC,$7691,$8619,$FC77
	dc.w $95FC,$9797,$FC00,$23B2,$FFB1,$DCA9,$2028,$F9F7
	dc.w $FFEE,$FC70,$EA19,$FDA0,$49EC,$D799,$B1B1,$D67A
	dc.w $DAAA,$3AD8,$6746,$F12B,$F176,$9DFC,$24F2,$7EE8
	dc.w $E96E,$1777,$E0E9,$A66A,$E0E9,$66E0,$E976,$69E0
	dc.w $E9DE,$F6A5,$6779,$7665,$DCE9,$6685,$2A2D,$78E1
	dc.w $2DD9,$85B0,$9888,$92A2,$9629,$F8D2,$2D93,$C334
	dc.w $0922,$26A0,$DCF2,$77A1,$FD56,$358C,$6998,$C899
	dc.w $48F1,$56CC,$AAA5,$EA0D,$5820,$F026,$80E0,$1F40
	dc.w $E03F,$9997,$79FC,$FC96,$31C6,$FC97,$FC79,$F477
	dc.w $FC56,$0866,$F141,$B724,$EA08,$4FFC,$9AC2,$07DE
	dc.w $7FA9,$FCA7,$67A7,$77A6,$FA8F,$04C8,$A997,$6A7A
	dc.w $ECFC,$3FE2,$F48D,$CB77,$678D,$CCE8,$F492,$FFFF
	dc.w $1B7A,$A211,$B17A,$22B1,$1272,$2111,$82A2,$2B81
	dc.w $4FC3,$8221,$2521,$5290,$2222,$F758,$C383,$1115
	dc.w $51F8,$A522,$5822,$F831,$1AC8,$C00B,$97FF,$79FF
	dc.w $9846,$B761,$1AFF,$6799,$94FC,$A72A,$A2AC,$FCA2
	dc.w $FC16,$C9F0,$FCF8,$0F87,$1102,$D984,$BCBC,$FC52
	dc.w $5AF4,$FAC3,$8994,$0D5A,$BB12,$1B11,$BAB8,$78BB
	dc.w $DF61,$B812,$B8BB,$1512,$6AD9,$A555,$EC52,$22C4
	dc.w $8281,$E25A,$E451,$79A2,$4280,$F81F,$F379,$E7EF
	dc.w $795F,$59F7,$B61D,$00D1,$8817,$FFF8,$1392,$29FC
	dc.w $19FE,$83F9,$2122,$5952,$2B12,$2921,$2501,$1D04
	dc.w $0D81,$25CB,$4955,$5881,$F8FC,$E1B1,$7D80,$F01E
	dc.w $B867,$FCF8,$238D,$A8A1,$8DCC,$BCBC,$F801,$F552
	dc.w $5792,$1BBB,$B10A,$86FF,$22B1,$1212,$1182,$BAB8
	dc.w $5182,$BBB8,$77C0,$2152,$BB15,$5CD2,$2521,$EC01
	dc.w $D5B1,$15A5,$4109,$F9F2,$80F0,$47CD,$89FC,$8A11
	dc.w $E0DC,$FC12,$DCA2,$FC1B,$1130,$FC29,$F8B1,$22F0
	dc.w $B822,$5412,$522D,$4012,$2549,$CA52,$FFE9,$8906
	dc.w $5A52,$1EF8,$FEF1,$80F0,$5AFF,$9BB9,$F6DF,$FEBB
	dc.w $C9C4,$B9DD,$D99D,$C988,$8998,$C82A,$81DF,$35CD
	dc.w $999D,$D9CD,$7721,$A2C7,$7C80,$F047,$FCF8,$18BB
	dc.w $BCDF,$FC9C,$CCC9,$6C88,$49DD,$8999,$9887,$4E12
	dc.w $100E,$9D74,$6D81,$776D,$7CF5,$0180,$CC80,$F047
	dc.w $DCF8,$17BB,$B99B,$B481,$DAC2,$16AA,$00F9,$AA00
	dc.w $F9A8,$00F9,$749D,$A002,$D481,$C419,$00FA,$80F0
	dc.w $5E80,$40D0,$FC80,$9BFA,$92F1,$6709,$8270,$9D2C
	dc.w $A101,$F4F1,$807D,$D77C,$15E0,$5999,$80F0,$6078
	dc.w $F00C,$FC8F,$C96C,$7CE8,$D980,$DDD7,$7DFA,$67F3
	dc.w $D922,$FFE1,$8DDC,$C552,$5D55,$DA52,$855D,$FC55
	dc.w $8DFE,$FF8A,$59E9,$52A5,$A22A,$AA52,$2111,$2255
	dc.w $888A,$A83B,$8D8A,$CCCA,$C0F2,$DAAD,$FCAD,$DAD1
	dc.w $B0C4,$AAFA,$26B9,$ACE7,$AC45,$4318,$ABE1,$4445
	dc.w $CD34,$F744,$33FA,$C2F7,$A41F,$6154,$3334,$44FC
	dc.w $FFBD,$51FF,$F811,$BB25,$5CCC,$1125,$A5DD,$FC5D
	dc.w $225A,$61D8,$A855,$FC25,$55F4,$AAA2,$F2D9,$0F6F
	dc.w $11AA,$8899,$94B8,$C99C,$DD2A,$6AC9,$2AB1,$A268
	dc.w $F1A8,$AD54,$F25B,$F1E8,$2F0C,$D591,$A554,$555A
	dc.w $4271,$F943,$4A1D,$F4F9,$33DA,$6B44,$43F8,$FCFD
	dc.w $B8D9,$11D8,$300C,$853E,$5855,$3ED5,$5561,$7F3E
	dc.w $85AB,$8D55,$25D1,$2A99,$922A,$1299,$78E1,$3E88
	dc.w $8978,$8999,$E906,$DDD6,$7854,$6DFC,$9D9D,$D940
	dc.w $00E9,$7CF2,$23C8,$68E9,$9CBD,$AB20,$8C92,$DDFF
	dc.w $23BA,$F8E3,$89D8,$A211,$8815,$D8D9,$61A0,$C552
	dc.w $3EDA,$524E,$FC21,$468A,$A542,$52FC,$AAF4,$010C
	dc.w $4159,$9540,$20EF,$D949,$18A8,$D7F8,$20EA,$F999
	dc.w $6DEB,$F1E8,$CCEC,$AA93,$5A34,$55A4,$435A,$A418
	dc.w $8D34,$F333,$FBE4,$F15A,$1B0E,$FC55,$51F6,$D15C
	dc.w $9585,$A5DD,$B710,$3EA5,$5DD5,$E2F1,$85E2,$F1CA
	dc.w $9442,$DB41,$AA85,$124D,$EA84,$40EA,$A7EC,$F1A8
	dc.w $A8A2,$FC80,$F340,$EA98,$C8F2,$E198,$2DD1,$AAA5
	dc.w $345A,$44FC,$4AB0,$DAF8,$FF43,$B179,$106A,$D08E
	dc.w $4473,$C1C2,$1044,$2429,$FC14,$41FC,$1B09,$71FC
	dc.w $F4FC,$E8AB,$BA80,$FFFE,$A2AC,$BBDA,$ADDD,$CB8A
	dc.w $A861,$2888,$AC0E,$A88C,$9CAA,$0381,$0425,$FCCA
	dc.w $9F55,$8ABC,$C5B7,$4180,$5E62,$FC7B,$F1F5,$2F51
	dc.w $4355,$54FC,$60A3,$BBF1,$A5E6,$5388,$E4FC,$41FC
	dc.w $F4FC,$F815,$5A70,$3854,$C354,$A554,$644A,$A543
	dc.w $0CDD,$F6AA,$A4FC,$4AD8,$594A,$54BD,$E922,$2054
	dc.w $DE4A,$A2B5,$FCD9,$3FF4,$FCF8,$0A55,$3C26,$1DCC
	dc.w $D881,$1CCD,$8884,$90FC,$D8FC,$1D5F,$D154,$1BFC
	dc.w $E4FE,$44F0,$0B34,$F22C,$F254,$24F1,$43D5,$C3F8
	dc.w $FCFE,$39FE,$ECF8,$0DC5,$5C34,$8B5A,$30AA,$3582
	dc.w $5A31,$FC68,$F5FC,$FEB8,$4558,$F6FC,$455A,$49F1
	dc.w $A43C,$F105,$0030,$D7F9,$A286,$F155,$0448,$E653
	dc.w $9BFC,$1300,$A0FC,$39FC,$EEF4,$FC7F,$ABEC,$FFDD
	dc.w $DA6D,$ACCC,$AA6D,$0E81,$CC46,$82FF,$434E,$0AFF
	dc.w $FD24,$FC13,$3548,$49F2,$95F1,$0882,$AC61,$40BA
	dc.w $39FF,$B18F,$A2F2,$5AE0,$3AE0,$F81B,$BCCD,$2222
	dc.w $E1FF,$FCD2,$FC2D,$B2CC,$DDDB,$B26D,$DD32,$227F
	dc.w $5DA6,$62D3,$22AA,$662D,$32F0,$41E0,$8956,$623E
	dc.w $F1E9,$31D4,$A982,$55A5,$8999,$FC95,$4428,$F559
	dc.w $F1FD,$A561,$41AA,$0AFC,$F183,$FCF8,$0C6D,$F1A7
	dc.w $E9FC,$F812,$84C2,$E7FC,$8664,$9579,$3C31,$A5CC
	dc.w $23FC,$22FC,$23FC,$FFE1,$3DC6,$223D,$CC64,$23DC
	dc.w $6643,$F664,$32E1,$2026,$6A70,$6AAA,$5A74,$DE93
	dc.w $7CF8,$FC59,$9995,$585A,$7C88,$55A9,$5801,$3488
	dc.w $58F9,$FCD7,$79FC,$F816,$97C4,$91FC,$89F8,$9778
	dc.w $FCB0,$00F8,$FCE7,$FCF8,$0C75,$7F08,$B32B,$D26C
	dc.w $CC2B,$BD26,$FCBB,$C310,$F74B,$BBF7,$44BB,$F733
	dc.w $87FF,$F723,$3AF7,$23AA,$5BBB,$2A99,$5ABB,$1FA2
	dc.w $5A95,$5AAB,$A95A,$8495,$8024,$02EC,$AC3A,$A98B
	dc.w $FCBB,$F417,$FCA8,$C179,$8859,$88A8,$88A5,$90E1
	dc.w $2246,$FC98,$F8FC,$79FC,$E3E3,$D1C9,$A2FC,$228E
	dc.w $9882,$FC43,$30A4,$43FC,$8333,$FC88,$FCB8,$B893
	dc.w $8099,$DB80,$F1FC,$D2DC,$DA86,$80F1,$D591,$80F3
	dc.w $2680,$F1D2,$80F1,$DDF7,$C3F0,$22CC,$D2FB,$BCC2
	dc.w $F2BB,$CC2D,$A11B,$23BB,$F732,$E051,$2DAB,$4C89
	dc.w $AEB1,$14F7,$FCBB,$FCFD,$F4CC,$C6C3,$FCBC,$CDFC
	dc.w $43AE,$CB45,$A200,$002C,$DCA6,$F71B,$1BFC,$2CCB
	dc.w $59E1,$CCFC,$2C3D,$4A34,$C218,$FF2D,$FD32,$DCF9
	dc.w $CB3E,$60F9,$DDCB,$3333,$3DD3,$FC22,$A80B,$FCBC
	dc.w $84F1,$80F1,$DDC2,$80F1,$FF7F,$93DC,$C2D3,$3DC6
	dc.w $2DC2,$262D,$CCC2,$62DC,$CC32,$1886,$F9CD,$55F9
	dc.w $D555,$F910,$00C5,$F8DC,$FCF0,$1E23,$F4C2,$DD22
	dc.w $5541,$25FC,$081E,$505C,$8DA8,$20E1,$3343,$45C3
	dc.w $3FFC,$55A8,$4555,$B233,$5555,$B34A,$0C29,$FCC4
	dc.w $EAFC,$C2FC,$2AF4,$80FC,$BD07,$D9BB,$D225,$FC18
	dc.w $0EF7,$6734,$A223,$D4C3,$1FC3,$8BC4,$B362,$263A
	dc.w $C3AA,$C53A,$0763,$AA23,$3A5A,$FC90,$F12A,$FC8A
	dc.w $ADA1,$04F5,$00F0,$1B28,$FCFD,$00F0,$0AC7,$FC86
	dc.w $A2C6,$00F0,$2000,$E823,$86D4,$92F0,$1AA3,$F471
	dc.w $1BA3,$5578,$A55A,$00F0,$1387,$00F1,$7862,$11FC
	dc.w $87FC,$7800,$F1FC,$6C80,$F1FC,$FC8E,$FCF8,$0A8A
	dc.w $64FC,$2B7C,$9888,$9900,$F200,$E820,$FD22,$6243
	dc.w $4432,$1FFA,$E8F1,$4233,$3223,$E2CD,$E291,$CCCC
	dc.w $D3C3,$8032,$DCC6,$C9DB,$B6EA,$FF7F,$FCA3,$2BCD
	dc.w $3AA3,$2CD2,$3A5A,$3DD3,$AA55,$32D3,$5857,$7133
	dc.w $23B9,$D9FA,$C953,$35D5,$100B,$FFFF,$63B7,$85E2
	dc.w $95FC,$9A24,$D434,$4D80,$F143,$8FFF,$80F1,$4362
	dc.w $2635,$98A5,$3343,$35A5,$2339,$70DB,$95FC,$995A
	dc.w $A580,$F23A,$FCF8,$0A39,$80E0,$297A,$FF96,$80E0
	dc.w $2380,$F020,$3446,$62C3,$D166,$A953,$3433,$95C3
	dc.w $86A3,$3332,$2C3D,$CDD2,$89CC,$3CB1,$BF32,$DC17
	dc.w $DBFC,$FCA3,$2B8A,$AA83,$2C6D,$6C80,$E13D,$80E1
	dc.w $3284,$E133,$FCA3,$80E1,$A3AD,$AA84,$E17C,$E2A5
	dc.w $90E1,$FCF8,$0F80,$F3C1,$E1B6,$41D5,$C2FF,$FEBC
	dc.w $FA99,$7639,$FD49,$D292,$718E,$34F0,$EB34,$F733
	dc.w $43DD,$DD23,$33A2,$B990,$79BD,$8661,$23D1,$71D2
	dc.w $E12D,$C2E2,$DCCC,$4C00,$FCBB,$FCE2,$E071,$FCD1
	dc.w $1C61,$23DC,$C6FC,$6622,$3156,$47F1,$F944,$F943
	dc.w $B14A,$A0F8,$09C4,$1FBE,$9E23,$3DCB,$BC43,$34DE
	dc.w $309E,$3223,$4343,$2A71,$44CC,$34AA,$0C21,$F94A
	dc.w $AAF9,$5A11,$4AB4,$70FC,$4498,$F19A,$FCFD,$EA59
	dc.w $9933,$FC1F,$5733,$24A5,$5933,$2245,$A523,$220E
	dc.w $1FF7,$3D22,$2BCC,$D6B2,$2422,$6B1E,$28F3,$DDDC
	dc.w $D224,$4DFC,$CD24,$1CFC,$BBFC,$F4BD,$32B0,$E1A2
	dc.w $D734,$7E31,$44CB,$245A,$0F03,$4332,$24A9,$54BE
	dc.w $95AA,$8A08,$64AE,$C6C1,$A8FC,$ACE5,$591B,$0210
	dc.w $A9A5,$7841,$42FC,$A47A,$C0DF,$F969,$44B2,$22D3
	dc.w $422B,$6D43,$3110,$5EB6,$EF2D,$4F32,$DDDB,$BB0A
	dc.w $8130,$561C,$F879,$32F7,$3418,$E3E0,$F106,$01FC
	dc.w $EFB8,$D9FC,$BB05,$E832,$BB61,$2D2D,$3F61,$D2BA
	dc.w $42E4,$00B4,$71C1,$FC20,$F36C,$7F18,$CCF1,$66CD
	dc.w $DCC2,$466C,$32C4,$66C3,$2860,$0DF7,$24EE,$5025
	dc.w $6D00,$EAF1,$846A,$D250,$59BD,$9EFB,$5BA8,$5EB9
	dc.w $CB0A,$692D,$5CC9,$8DD2,$2459,$DF8D,$80F0,$3AA2
	dc.w $AA48,$AAAD,$5F52,$2A52,$B5C1,$5D30,$C0FC,$F6DA
	dc.w $DAFA,$FFCD,$707C,$CAFC,$CACA,$D3F6,$D4DD,$D3DB
	dc.w $6F6C,$84E9,$BBDB,$BD83,$5C3D,$FB42,$B751,$4218
	dc.w $022C,$DC42,$412D,$FCC0,$FF9E,$FC33,$4442,$2334
	dc.w $A542,$3345,$3F14,$A543,$3495,$A534,$49FC,$44E0
	dc.w $E13A,$C6A0,$A9C8,$415A,$9AA0,$55A0,$1604,$A5A0
	dc.w $F810,$D9A0,$F809,$4196,$E80B,$EF0B,$859A,$E932
	dc.w $C8D1,$A332,$A0B1,$15C3,$6022,$AA43,$F7AA,$A4F7
	dc.w $59C1,$32C3,$8785,$9943,$FC5A,$44A2,$A559,$A0C3
	dc.w $90A5,$5599,$AAA2,$59AA,$9DE2,$87A0,$25A0,$D5D9
	dc.w $D9CD,$C5FC,$5FB5,$CAC5,$D3D5,$DAD5,$A0F8,$0F3A
	dc.w $EAA1,$1A5E,$39DD,$3E1C,$BDF1,$B8F2,$43CC,$D334
	dc.w $9033,$4DBB,$E346,$F9BB,$F9BB,$346A,$E94D,$CC40
	dc.w $DD40,$A0A0,$E9A0,$F83F,$BDD4,$10F1,$0574,$BD43
	dc.w $5CF1,$F7D7,$B9C1,$DDD4,$4305,$32F1,$BDA0,$4380
	dc.w $F028,$E0F0,$0BC5,$A835,$9A23,$80F1,$E5F1,$2DDD
	dc.w $F2D8,$E5A5,$A8D2,$F9FC,$E180,$F00A,$1AA9,$DCC9
	dc.w $FCAC,$3E24,$CCB8,$522A,$33A2,$33F8,$C2F0,$2463
	dc.w $FCFE,$E0FE,$2CFC,$CA04,$8DFC,$6EF0,$FCDC,$F80D
	dc.w $6A40,$00E0,$E2FE,$ECB1,$00FC,$6CFC,$CC80,$E1FC
	dc.w $19C4,$F8C9,$F4FC,$3321,$FCCF,$791A,$AAEE,$AAEA
	dc.w $FCE1,$F82A,$A244,$B5B4,$FCF4,$2A14,$AAE5,$E12A
	dc.w $FE87,$5056,$FFF8,$2426,$66C2,$2268,$CCC2,$286C
	dc.w $C0A2,$5386,$A251,$F9FF,$FDC9,$99FA,$B2A9,$2AE6
	dc.w $E1FC,$B3FE,$F1FA,$F2D6,$E94D,$D1C0,$55FC,$F455
	dc.w $5524,$FEA9,$9EF8,$2284,$5176,$87FC,$F4B9,$2BB1
	dc.w $FCFC,$BB1D,$FC00,$61B1,$FCF5,$DDFC,$BDD5,$383C
	dc.w $FC1D,$D566,$ED55,$CCBB,$DDC0,$8FFC,$ED55,$CBB1
	dc.w $D555,$9B01,$45FC,$CBE9,$A0E7,$49FC,$1564,$18F1
	dc.w $EED1,$80F8,$09F4,$78AA,$800E,$1DA4,$2C47,$B680
	dc.w $F3AA,$B1E3,$85FC,$11FC,$1DAA,$BA52,$29FC,$FC22
	dc.w $C5FC,$1AAA,$5CAA,$D721,$FC81,$2AF8,$F0BE,$C151
	dc.w $23B2,$B1F8,$FDA9,$AEF0,$ECF8,$0BFC,$FC80,$F81F
	dc.w $D4EA,$B111,$70E9,$AFCB,$80F5,$5DDD,$1111,$29A2
	dc.w $EC41,$11D5,$E445,$1801,$F8F7,$D5F7,$F800,$30F7
	dc.w $F8F7,$F85D,$3626,$F8D5,$F8F8,$0B55,$F855,$F890
	dc.w $95FF,$695A,$FF80,$F81F,$D969,$8787,$FF6B,$61FC
	dc.w $AAA1,$1DDD,$FC4D,$10DD,$D44D,$194D,$FC92,$D487
	dc.w $8486,$D4D1,$FC4D,$FC5D,$A068,$4D8D,$994D,$15FC
	dc.w $F80B,$72F8,$38C6,$D4F8,$D4D4,$614D,$6158,$114D
	dc.w $79D4,$70FE,$80F8,$1F85,$9000,$17AA,$FFF0,$1D31
	dc.w $8DF2,$F1DB,$1DE8,$3EBD,$5612,$4015,$33F8,$0BFF
	dc.w $F826,$D0FB,$F395,$40F7,$80F8,$1FE4,$1013,$EBBF
	dc.w $3253,$4175,$FCFD,$F3FC,$FC22,$09FC,$F820,$D4FE
	dc.w $DD41,$5D87,$74F2,$80F8,$202D,$BD06,$49FC,$FE24
	dc.w $24FC,$9FD2,$3D3B,$DD6B,$B666,$FCD5,$FC5D,$2098
	dc.w $5138,$B5F2,$F9FC,$F818,$DD64,$18FC,$CCFD,$FCB4
	dc.w $2545,$0743,$FC4D,$53FF,$80F8,$1F3D,$FF4D,$98E2
	dc.w $FD31,$41F8,$34FC,$3BA0,$6A31,$FC92,$12FC,$FE96
	dc.w $2AFC,$F823,$CCF8,$0B35,$48A8,$FF45,$FC81,$80F8
	dc.w $20DE,$5074,$DCFC,$FCEE,$1B1E,$EA2D,$E1F5,$13DE
	dc.w $2E63,$C7FF,$F809,$7EFC,$77CE,$3977,$88FC,$6035
	dc.w $77F2,$586A,$765F,$4EFF,$F816,$7C6A,$E9C6,$87FC
	dc.w $EEFC,$41E9,$9698,$C661,$0499,$69A3,$1996,$B5EC
	dc.w $6823,$FFE9,$A2F8,$0911,$94F8,$0C76,$93C8,$B1A3
	dc.w $98FE,$94E7,$FCE6,$06C1,$A0F8,$13FF,$FE98,$FF03
	dc.w $11FF,$0311,$A961,$8996,$FC68,$F2F1,$B6FC,$E99B
	dc.w $0000,$F792,$F792,$C068,$F789,$B689,$80F8,$1067
	dc.w $8C8A,$9067,$2386,$61A0,$F82C,$5249,$F48C,$F1FC
	dc.w $66D9,$A9FC,$4BA9,$59DC,$FCFD,$CCE0,$F81E,$F888
	dc.w $8B14,$6111,$0188,$B6FC,$F7F2,$0811,$F7EE,$E946
	dc.w $C825,$F7E0,$FFF8,$0C69,$8686,$A97D,$23EA,$FFFF
	dc.w $86FC,$76F9,$F811,$FFFE,$6601,$146B,$86A7,$C8AD
	dc.w $5AFF,$FD03,$66F4,$68FC,$8D6B,$2934,$00DC,$FCFF
	dc.w $89C3,$FC88,$92F6,$F0FE,$B57C,$F811,$4288,$11A0
	dc.w $F80B,$A2FC,$99F9,$41AC,$FCAF,$565A,$F999,$8559
	dc.w $4115,$FCF8,$1198,$43EC,$F80F,$4DE9,$6559,$40EE
	dc.w $5441,$F7D0,$F49A,$FC80,$F00E,$4159,$FF84,$F80B
	dc.w $9548,$80F0,$3FA0,$F80F,$20F6,$04C3,$60F0,$3F49
	dc.w $0540,$F819,$BD5A,$F460,$F03B,$00F0,$0000,$0000

Render_HUD_P1_E56A:	; $00E56A
	tst.w      ($FFFFFFFA).w
	bne.s      Render_HUD_E572
	rts

Render_HUD_E572:	; $00E572
	cmpi.b     #$13, ($FFFFFE10).w
	bcs.s      loc_00E58E
	moveq      #$8, d4
	btst       #$3, ($FFFFFE05).w
	bne.s      loc_00E5AA
	tst.w      ($FFFFFE20).w
	bne.s      loc_00E5AA
	addq.w     #$2, d4
	bra.s      loc_00E5AA

loc_00E58E:	; $00E58E
	moveq      #$0, d4
	btst       #$3, ($FFFFFE05).w
	bne.s      loc_00E5AA
	tst.w      ($FFFFFE20).w
	bne.s      loc_00E5A0
	addq.w     #$2, d4

loc_00E5A0:	; $00E5A0
	cmpi.b     #$9, ($FFFFFE23).w
	bne.s      loc_00E5AA
	addq.w     #$4, d4

loc_00E5AA:	; $00E5AA
	move.b     ($FFFFF711).w, d0
	ext.w      d0
	bpl.s      loc_00E5B8
	addq.w     #$8, d0
	move.b     d0, ($FFFFF711).w

loc_00E5B8:	; $00E5B8
	addi.w     #$8f, d0
	move.w     #$108, d1
	move.w     #$86ca, d5
	lea        $e5dc(pc), a1
	adda.w     (a1, d4.w), a1
	move.w     (a1)+, d4
	subq.w     #$1, d4
	bmi.s      loc_00E5D8
	jmp        ($1a95c).l

loc_00E5D8:	; $00E5D8
	rts

Render_HUD_P2_E5DA:	; $00E5DA
	rts

Map_HUD_E5DC:	; $00E5DC
	dc.w $000C,$004A,$007C,$00B4,$00E0,$0100,$000A,$800D
	dc.w $2000,$0000,$800D,$2018,$0020,$800D,$2020,$0040
	dc.w $900D,$2010,$0000,$900D,$2028,$0028,$A00D,$2008
	dc.w $0000,$A001,$2000,$0020,$A009,$2030,$0030,$4005
	dc.w $010A,$0000,$400D,$210E,$0010,$0008,$800D,$2000
	dc.w $0000,$800D,$2018,$0020,$800D,$2020,$0040,$900D
	dc.w $2010,$0000,$900D,$2028,$0028,$A009,$2030,$0030
	dc.w $4005,$010A,$0000,$400D,$210E,$0010,$0009,$800D
	dc.w $2000,$0000,$800D,$2018,$0020,$800D,$2020,$0040
	dc.w $900D,$2028,$0028,$A00D,$2008,$0000,$A001,$2000
	dc.w $0020,$A009,$2030,$0030,$4005,$010A,$0000,$400D
	dc.w $210E,$0010,$0007,$800D,$2000,$0000,$800D,$2018
	dc.w $0020,$800D,$2020,$0040,$900D,$2028,$0028,$A009
	dc.w $2030,$0030,$4005,$010A,$0000,$400D,$210E,$0010
	dc.w $0005,$800D,$2008,$0000,$8001,$2000,$0020,$8009
	dc.w $2030,$0030,$4005,$010A,$0000,$400D,$210E,$0010
	dc.w $0003,$8009,$2030,$0030,$4005,$010A,$0000,$400D
	dc.w $210E,$0010

HUD_AddToScore_E6F0:	; $00E6F0
	move.b     #$1, ($FFFFFE1F).w
	lea        ($FFFFFE26).w, a3
	add.l      d0, (a3)
	move.l     #$f423f, d1
	cmp.l      (a3), d1
	bhi.s      loc_00E708
	move.l     d1, (a3)

loc_00E708:	; $00E708
	move.l     (a3), d0
	cmp.l      ($FFFFFFC0).w, d0
	bcs.s      loc_00E72A
	addi.l     #$1388, ($FFFFFFC0).w
	addq.b     #$1, ($FFFFFE12).w
	addq.b     #$1, ($FFFFFE1C).w
	move.w     #$2a, d0
	jmp        ($15e2).l

loc_00E72A:	; $00E72A
	rts

UpdateHUD_E72C:	; $00E72C
	nop
	lea        ($c00000).l, a6
	tst.w      ($FFFFFFD8).w
	bne.w      loc_00E89C
	tst.w      ($FFFFFFFA).w
	bne.w      loc_00E812
	tst.b      ($FFFFFE1F).w
	beq.s      loc_00E75C
	clr.b      ($FFFFFE1F).w
	move.l     #$5c800003, d0
	move.l     ($FFFFFE26).w, d1
	bsr.w      rawSixDigitNumber_E97C

loc_00E75C:	; $00E75C
	tst.b      ($FFFFFE1D).w
	beq.s      loc_00E77C
	bpl.s      loc_00E768
	bsr.w      HUD_DrawZeroRings_E8A6

loc_00E768:	; $00E768
	clr.b      ($FFFFFE1D).w
	move.l     #$5f400003, d0
	moveq      #$0, d1
	move.w     ($FFFFFE20).w, d1
	bsr.w      rawThreeDigitNumber_E972

loc_00E77C:	; $00E77C
	tst.b      ($FFFFFE1E).w
	bpl.s      loc_00E78A
	move.b     #$1, ($FFFFFE1E).w
	bra.s      loc_00E7C4

loc_00E78A:	; $00E78A
	beq.s      loc_00E7E4
	tst.w      ($FFFFF63A).w
	bne.s      loc_00E7E4
	lea        ($FFFFFE22).w, a1
	cmpi.l     #$93b3b, (a1)+
	beq.w      UpdateHUD_TimeOver_E7F4
	addq.b     #$1, -(a1)
	cmpi.b     #$3c, (a1)
	bcs.s      loc_00E7E4
	move.b     #$0, (a1)
	addq.b     #$1, -(a1)
	cmpi.b     #$3c, (a1)
	bcs.s      loc_00E7C4
	move.b     #$0, (a1)
	addq.b     #$1, -(a1)
	cmpi.b     #$9, (a1)
	bcs.s      loc_00E7C4
	move.b     #$9, (a1)

loc_00E7C4:	; $00E7C4
	move.l     #$5e400003, d0
	moveq      #$0, d1
	move.b     ($FFFFFE23).w, d1
	bsr.w      rawSingleDigitNumber_EA4A
	move.l     #$5ec00003, d0
	moveq      #$0, d1
	move.b     ($FFFFFE24).w, d1
	bsr.w      rawTwoDigitNumber_EA54

loc_00E7E4:	; $00E7E4
	tst.b      ($FFFFFE1C).w
	beq.s      loc_00E7F2
	clr.b      ($FFFFFE1C).w
	bsr.w      HUD_Lives_EB10

loc_00E7F2:	; $00E7F2
	rts

UpdateHUD_TimeOver_E7F4:	; $00E7F4
	clr.b      ($FFFFFE1E).w
	lea        ($FFFFB000).w, a0
	cmpi.b     #$6, $5(a0)
	bcc.s      loc_00E80A
	movea.l    a0, a2
	bsr.w      Kill_Character

loc_00E80A:	; $00E80A
	move.b     #$1, ($FFFFFE1A).w
	rts

loc_00E812:	; $00E812
	bsr.w      HUD_Debug_E91A
	tst.b      ($FFFFFE1D).w
	beq.s      loc_00E836
	bpl.s      loc_00E822
	bsr.w      HUD_DrawZeroRings_E8A6

loc_00E822:	; $00E822
	clr.b      ($FFFFFE1D).w
	move.l     #$5f400003, d0
	moveq      #$0, d1
	move.w     ($FFFFFE20).w, d1
	bsr.w      rawThreeDigitNumber_E972

loc_00E836:	; $00E836
	move.l     #$5e400003, d0
	moveq      #$0, d1
	move.w     ($FFFFF628).w, d1
	bsr.w      rawSingleDigitNumber_EA4A
	move.l     #$5ec00003, d0
	moveq      #$0, d1
	move.b     ($FFFFF62C).w, d1
	bsr.w      rawTwoDigitNumber_EA54
	tst.b      ($FFFFFE1C).w
	beq.s      loc_00E864
	clr.b      ($FFFFFE1C).w
	bsr.w      HUD_Lives_EB10

loc_00E864:	; $00E864
	tst.w      ($FFFFF63A).w
	bne.s      loc_00E89A
	lea        ($FFFFFE22).w, a1
	cmpi.l     #$93b3b, (a1)+
	nop
	addq.b     #$1, -(a1)
	cmpi.b     #$3c, (a1)
	bcs.s      loc_00E89A
	move.b     #$0, (a1)
	addq.b     #$1, -(a1)
	cmpi.b     #$3c, (a1)
	bcs.s      loc_00E89A
	move.b     #$0, (a1)
	addq.b     #$1, -(a1)
	cmpi.b     #$9, (a1)
	bcs.s      loc_00E89A
	move.b     #$9, (a1)

loc_00E89A:	; $00E89A
	rts

loc_00E89C:	; $00E89C
	tst.w      ($FFFFFFFA).w
	bne.w      HUD_Debug_E91A
	rts

HUD_DrawZeroRings_E8A6:	; $00E8A6
	dc.w $23FC,$5F40,$0003,$00C0,$0004	; move.l     #$5f400003, ($c00004).l
	lea        $e916(pc), a2
	move.w     #$2, d2
	bra.s      loc_00E8DC

HUD_DrawInitial_E8BA:	; $00E8BA
	lea        ($c00000).l, a6
	bsr.w      HUD_Lives_EB10
	tst.w      ($FFFFFFD8).w
	bne.s      loc_00E908
	dc.w $23FC,$5C40,$0003,$00C0,$0004	; move.l     #$5c400003, ($c00004).l
	lea        $e90a(pc), a2
	move.w     #$e, d2

loc_00E8DC:	; $00E8DC
	lea        $eb7c(pc), a1

loc_00E8E0:	; $00E8E0
	move.w     #$f, d1
	move.b     (a2)+, d0
	bmi.s      loc_00E8FC
	ext.w      d0
	lsl.w      #$5, d0
	lea        (a1, d0.w), a3

loc_00E8F0:	; $00E8F0
	move.l     (a3)+, (a6)
	dbf        d1, loc_00E8F0

loc_00E8F6:	; $00E8F6
	dbf        d2, loc_00E8E0
	rts

loc_00E8FC:	; $00E8FC
	move.l     #$0, (a6)
	dbf        d1, loc_00E8FC
	bra.s      loc_00E8F6

loc_00E908:	; $00E908
	rts

HUD_Initial_Parts_E90A:	; $00E90A
	dc.w $16FF,$FFFF,$FFFF,$FF00,$0014,$0000

HUD_Zero_Rings_E916:	; $00E916
	dc.w $FFFF,$0000

HUD_Debug_E91A:	; $00E91A
	dc.w $23FC,$5C40,$0003,$00C0,$0004	; move.l     #$5c400003, ($c00004).l
	move.w     ($FFFFEE78).w, d1
	swap       d1
	move.w     ($FFFFB010).w, d1
	bsr.s      sub_EC90_E93A
	move.w     ($FFFFEE7C).w, d1
	swap       d1
	move.w     ($FFFFB014).w, d1

sub_EC90_E93A:	; $00E93A
	moveq      #$7, d6
	lea        ($efbc).l, a1

loc_00E942:	; $00E942
	rol.w      #$4, d1
	move.w     d1, d2
	andi.w     #$f, d2
	cmpi.w     #$a, d2
	bcs.s      loc_00E954
	addi.w     #$7, d2

loc_00E954:	; $00E954
	lsl.w      #$5, d2
	lea        (a1, d2.w), a3
	move.l     (a3)+, (a6)
	move.l     (a3)+, (a6)
	move.l     (a3)+, (a6)
	move.l     (a3)+, (a6)
	move.l     (a3)+, (a6)
	move.l     (a3)+, (a6)
	move.l     (a3)+, (a6)
	move.l     (a3)+, (a6)
	swap       d1
	dbf        d6, loc_00E942
	rts

rawThreeDigitNumber_E972:	; $00E972
	lea        ($ea3e).l, a2
	moveq      #$2, d6
	bra.s      loc_00E984

rawSixDigitNumber_E97C:	; $00E97C
	lea        ($ea32).l, a2
	moveq      #$5, d6

loc_00E984:	; $00E984
	moveq      #$0, d4
	lea        $eb7c(pc), a1

loc_00E98A:	; $00E98A
	moveq      #$0, d2
	move.l     (a2)+, d3

loc_00E98E:	; $00E98E
	sub.l      d3, d1
	bcs.s      loc_00E996
	addq.w     #$1, d2
	bra.s      loc_00E98E

loc_00E996:	; $00E996
	add.l      d3, d1
	tst.w      d2
	beq.s      loc_00E9A0
	move.w     #$1, d4

loc_00E9A0:	; $00E9A0
	tst.w      d4
	beq.s      loc_00E9CE
	lsl.w      #$6, d2
	move.l     d0, $4(a6)
	lea        (a1, d2.w), a3
	move.l     (a3)+, (a6)
	move.l     (a3)+, (a6)
	move.l     (a3)+, (a6)
	move.l     (a3)+, (a6)
	move.l     (a3)+, (a6)
	move.l     (a3)+, (a6)
	move.l     (a3)+, (a6)
	move.l     (a3)+, (a6)
	move.l     (a3)+, (a6)
	move.l     (a3)+, (a6)
	move.l     (a3)+, (a6)
	move.l     (a3)+, (a6)
	move.l     (a3)+, (a6)
	move.l     (a3)+, (a6)
	move.l     (a3)+, (a6)
	move.l     (a3)+, (a6)

loc_00E9CE:	; $00E9CE
	addi.l     #$400000, d0
	dbf        d6, loc_00E98A
	rts
	dc.w $23FC,$5F80,$0003,$00C0,$0004	; move.l     #$5f800003, ($c00004).l
	lea        ($c00000).l, a6
	lea        ($ea42).l, a2
	moveq      #$1, d6
	moveq      #$0, d4
	lea        $eb7c(pc), a1

loc_00E9F8:	; $00E9F8
	moveq      #$0, d2
	move.l     (a2)+, d3

loc_00E9FC:	; $00E9FC
	sub.l      d3, d1
	bcs.s      loc_00EA04
	addq.w     #$1, d2
	bra.s      loc_00E9FC

loc_00EA04:	; $00EA04
	add.l      d3, d1
	lsl.w      #$6, d2
	lea        (a1, d2.w), a3
	move.l     (a3)+, (a6)
	move.l     (a3)+, (a6)
	move.l     (a3)+, (a6)
	move.l     (a3)+, (a6)
	move.l     (a3)+, (a6)
	move.l     (a3)+, (a6)
	move.l     (a3)+, (a6)
	move.l     (a3)+, (a6)
	move.l     (a3)+, (a6)
	move.l     (a3)+, (a6)
	move.l     (a3)+, (a6)
	move.l     (a3)+, (a6)
	move.l     (a3)+, (a6)
	move.l     (a3)+, (a6)
	move.l     (a3)+, (a6)
	move.l     (a3)+, (a6)
	dbf        d6, loc_00E9F8
	rts
	dc.w $0001,$86A0,$0000,$2710,$0000,$03E8,$0000,$0064
	dc.w $0000,$000A,$0000,$0001

rawSingleDigitNumber_EA4A:	; $00EA4A
	lea        ($ea46).l, a2
	moveq      #$0, d6
	bra.s      loc_00EA5C

rawTwoDigitNumber_EA54:	; $00EA54
	lea        ($ea42).l, a2
	moveq      #$1, d6

loc_00EA5C:	; $00EA5C
	moveq      #$0, d4
	lea        $eb7c(pc), a1

loc_00EA62:	; $00EA62
	moveq      #$0, d2
	move.l     (a2)+, d3

loc_00EA66:	; $00EA66
	sub.l      d3, d1
	bcs.s      loc_00EA6E
	addq.w     #$1, d2
	bra.s      loc_00EA66

loc_00EA6E:	; $00EA6E
	add.l      d3, d1
	tst.w      d2
	beq.s      loc_00EA78
	move.w     #$1, d4

loc_00EA78:	; $00EA78
	lsl.w      #$6, d2
	move.l     d0, $4(a6)
	lea        (a1, d2.w), a3
	move.l     (a3)+, (a6)
	move.l     (a3)+, (a6)
	move.l     (a3)+, (a6)
	move.l     (a3)+, (a6)
	move.l     (a3)+, (a6)
	move.l     (a3)+, (a6)
	move.l     (a3)+, (a6)
	move.l     (a3)+, (a6)
	move.l     (a3)+, (a6)
	move.l     (a3)+, (a6)
	move.l     (a3)+, (a6)
	move.l     (a3)+, (a6)
	move.l     (a3)+, (a6)
	move.l     (a3)+, (a6)
	move.l     (a3)+, (a6)
	move.l     (a3)+, (a6)
	addi.l     #$400000, d0
	dbf        d6, loc_00EA62
	rts
	lea        ($ea3a).l, a2
	moveq      #$3, d6
	moveq      #$0, d4
	lea        $eb7c(pc), a1

loc_00EABC:	; $00EABC
	moveq      #$0, d2
	move.l     (a2)+, d3

loc_00EAC0:	; $00EAC0
	sub.l      d3, d1
	bcs.s      loc_00EAC8
	addq.w     #$1, d2
	bra.s      loc_00EAC0

loc_00EAC8:	; $00EAC8
	add.l      d3, d1
	tst.w      d2
	beq.s      loc_00EAD2
	move.w     #$1, d4

loc_00EAD2:	; $00EAD2
	tst.w      d4
	beq.s      loc_00EB02
	lsl.w      #$6, d2
	lea        (a1, d2.w), a3
	move.l     (a3)+, (a6)
	move.l     (a3)+, (a6)
	move.l     (a3)+, (a6)
	move.l     (a3)+, (a6)
	move.l     (a3)+, (a6)
	move.l     (a3)+, (a6)
	move.l     (a3)+, (a6)
	move.l     (a3)+, (a6)
	move.l     (a3)+, (a6)
	move.l     (a3)+, (a6)
	move.l     (a3)+, (a6)
	move.l     (a3)+, (a6)
	move.l     (a3)+, (a6)
	move.l     (a3)+, (a6)
	move.l     (a3)+, (a6)
	move.l     (a3)+, (a6)

loc_00EAFC:	; $00EAFC
	dbf        d6, loc_00EABC
	rts

loc_00EB02:	; $00EB02
	moveq      #$f, d5

loc_00EB04:	; $00EB04
	move.l     #$0, (a6)
	dbf        d5, loc_00EB04
	bra.s      loc_00EAFC

HUD_Lives_EB10:	; $00EB10
	move.l     #$7ba00003, d0
	moveq      #$0, d1
	move.b     ($FFFFFE12).w, d1
	lea        ($ea42).l, a2
	moveq      #$1, d6
	moveq      #$0, d4
	lea        $ee7c(pc), a1

loc_00EB2A:	; $00EB2A
	move.l     d0, $4(a6)
	moveq      #$0, d2
	move.l     (a2)+, d3

loc_00EB32:	; $00EB32
	sub.l      d3, d1
	bcs.s      loc_00EB3A
	addq.w     #$1, d2
	bra.s      loc_00EB32

loc_00EB3A:	; $00EB3A
	add.l      d3, d1
	tst.w      d2
	beq.s      loc_00EB44
	move.w     #$1, d4

loc_00EB44:	; $00EB44
	tst.w      d4
	beq.s      loc_00EB6A

loc_00EB48:	; $00EB48
	lsl.w      #$5, d2
	lea        (a1, d2.w), a3
	move.l     (a3)+, (a6)
	move.l     (a3)+, (a6)
	move.l     (a3)+, (a6)
	move.l     (a3)+, (a6)
	move.l     (a3)+, (a6)
	move.l     (a3)+, (a6)
	move.l     (a3)+, (a6)
	move.l     (a3)+, (a6)

loc_00EB5E:	; $00EB5E
	addi.l     #$400000, d0
	dbf        d6, loc_00EB2A
	rts

loc_00EB6A:	; $00EB6A
	tst.w      d6
	beq.s      loc_00EB48
	moveq      #$7, d5

loc_00EB70:	; $00EB70
	move.l     #$0, (a6)
	dbf        d5, loc_00EB70
	bra.s      loc_00EB5E

rtUnc_HUDDigits_EB7C:	; $00EB7C
	dc.w $0000,$0000,$0111,$1F00,$1111,$11F0,$11FF,$11F0
	dc.w $11F0,$11F0,$11F0,$11F0,$11F0,$11F0,$11F0,$11F0
	dc.w $11F0,$11F0,$1111,$11F0,$0111,$1F00,$0FFF,$F000
	dc.w $0000,$0000,$0000,$0000,$0000,$0000,$0000,$0000
	dc.w $0000,$0000,$0011,$F000,$0111,$F000,$0011,$F000
	dc.w $0011,$F000,$0011,$F000,$0011,$F000,$0011,$F000
	dc.w $0011,$F000,$0011,$F000,$0011,$F000,$00FF,$F000
	dc.w $0000,$0000,$0000,$0000,$0000,$0000,$0000,$0000
	dc.w $0000,$0000,$0111,$1F00,$1111,$11F0,$11FF,$11F0
	dc.w $FFF1,$11F0,$0011,$1F00,$0111,$F000,$111F,$0000
	dc.w $111F,$0000,$1111,$11F0,$1111,$11F0,$FFFF,$FFF0
	dc.w $0000,$0000,$0000,$0000,$0000,$0000,$0000,$0000
	dc.w $0000,$0000,$0111,$1F00,$1111,$11F0,$11FF,$11F0
	dc.w $FFF0,$11F0,$0011,$1F00,$0011,$1F00,$00FF,$11F0
	dc.w $11F0,$11F0,$1111,$11F0,$0111,$1F00,$0FFF,$F000
	dc.w $0000,$0000,$0000,$0000,$0000,$0000,$0000,$0000
	dc.w $0000,$0000,$0001,$1F00,$0011,$1F00,$0111,$1F00
	dc.w $0111,$1F00,$11F1,$1F00,$11F1,$1F00,$1111,$11F0
	dc.w $1111,$11F0,$FFF1,$1FF0,$0001,$1F00,$000F,$FF00
	dc.w $0000,$0000,$0000,$0000,$0000,$0000,$0000,$0000
	dc.w $0000,$0000,$1111,$11F0,$1111,$11F0,$11FF,$FFF0
	dc.w $11F0,$0000,$1111,$1F00,$1111,$11F0,$FFFF,$11F0
	dc.w $11F0,$11F0,$1111,$11F0,$F111,$1F00,$0FFF,$F000
	dc.w $0000,$0000,$0000,$0000,$0000,$0000,$0000,$0000
	dc.w $0000,$0000,$0111,$1F00,$1111,$11F0,$11FF,$11F0
	dc.w $11F0,$FFF0,$1111,$1F00,$1111,$11F0,$11FF,$11F0
	dc.w $11F0,$11F0,$1111,$11F0,$0111,$1F00,$0FFF,$F000
	dc.w $0000,$0000,$0000,$0000,$0000,$0000,$0000,$0000
	dc.w $0000,$0000,$1111,$11F0,$1111,$11F0,$FFFF,$11F0
	dc.w $0001,$1F00,$0001,$1F00,$0011,$F000,$0011,$F000
	dc.w $0011,$F000,$0011,$F000,$0011,$F000,$00FF,$F000
	dc.w $0000,$0000,$0000,$0000,$0000,$0000,$0000,$0000
	dc.w $0000,$0000,$0111,$1F00,$1111,$11F0,$11FF,$11F0
	dc.w $11F0,$11F0,$0111,$1F00,$0111,$1F00,$11FF,$11F0
	dc.w $11F0,$11F0,$1111,$11F0,$0111,$1F00,$0FFF,$F000
	dc.w $0000,$0000,$0000,$0000,$0000,$0000,$0000,$0000
	dc.w $0000,$0000,$0111,$1F00,$1111,$11F0,$11FF,$11F0
	dc.w $11F0,$11F0,$1111,$11F0,$0111,$11F0,$0FFF,$11F0
	dc.w $11F0,$11F0,$1111,$11F0,$0111,$1F00,$0FFF,$F000
	dc.w $0000,$0000,$0000,$0000,$0000,$0000,$0000,$0000
	dc.w $0000,$0000,$0000,$0000,$0000,$0000,$0011,$F000
	dc.w $0011,$F000,$00FF,$F000,$0000,$0000,$0011,$F000
	dc.w $0011,$F000,$00FF,$F000,$0000,$0000,$0000,$0000
	dc.w $0000,$0000,$0000,$0000,$0000,$0000,$0000,$0000
	dc.w $0000,$0000,$5555,$55E0,$5555,$55E0,$55EE,$EEE0
	dc.w $55E0,$0000,$1111,$1E00,$1111,$1E00,$55EE,$EE00
	dc.w $55E0,$0000,$5555,$55E0,$5555,$55E0,$EEEE,$EEE0
	dc.w $0000,$0000,$0000,$0000,$0000,$0000,$0000,$0000

rtUnc_LivesDigits_EE7C:	; $00EE7C
	dc.w $0000,$0000,$00CC,$CCF0,$011F,$F11F,$011F,$011F
	dc.w $011F,$011F,$011F,$011F,$00CC,$CCF0,$00FF,$FF00
	dc.w $0000,$0000,$000C,$CF00,$0011,$1F00,$00F1,$1F00
	dc.w $0001,$1F00,$0001,$1F00,$000C,$CF00,$000F,$FF00
	dc.w $0000,$0000,$00CC,$CCF0,$00FF,$F11F,$0000,$11FF
	dc.w $0001,$1FF0,$0011,$FFF0,$0CCC,$CCCF,$0FFF,$FFFF
	dc.w $0000,$0000,$00CC,$CCF0,$00FF,$F11F,$0001,$11F0
	dc.w $000F,$F11F,$011F,$011F,$00CC,$CCF0,$00FF,$FF00
	dc.w $0000,$0000,$0000,$CCF0,$0001,$11F0,$001F,$11F0
	dc.w $011F,$11F0,$0111,$111F,$0FFF,$CCFF,$0000,$FFF0
	dc.w $0000,$0000,$0CCC,$CCCF,$011F,$FFFF,$0111,$11F0
	dc.w $0FFF,$F11F,$011F,$011F,$00CC,$CCF0,$00FF,$FF00
	dc.w $0000,$0000,$00CC,$CCF0,$011F,$FFF0,$0111,$11F0
	dc.w $011F,$F11F,$011F,$011F,$00CC,$CCF0,$00FF,$FF00
	dc.w $0000,$0000,$0CCC,$CCCF,$0FFF,$F11F,$0000,$11F0
	dc.w $0001,$1F00,$0011,$F000,$00CC,$F000,$00FF,$F000
	dc.w $0000,$0000,$00CC,$CCF0,$011F,$F11F,$0011,$11F0
	dc.w $011F,$F11F,$011F,$011F,$00CC,$CCF0,$00FF,$FF00
	dc.w $0000,$0000,$00CC,$CCF0,$011F,$F11F,$011F,$011F
	dc.w $0011,$111F,$00FF,$F11F,$00CC,$CCF0,$00FF,$FF00

rtUnc_DebugDigits_EFBC:	; $00EFBC
	dc.w $FF11,$1FFF,$F1FF,$11FF,$11FF,$F11F,$11FF,$F11F
	dc.w $11FF,$F11F,$F11F,$F1FF,$FF11,$1FFF,$FFFF,$FFFF
	dc.w $FFF1,$1FFF,$FF11,$1FFF,$FFF1,$1FFF,$FFF1,$1FFF
	dc.w $FFF1,$1FFF,$FFF1,$1FFF,$F111,$111F,$FFFF,$FFFF
	dc.w $F111,$11FF,$11FF,$F11F,$FFFF,$111F,$FF11,$11FF
	dc.w $F111,$1FFF,$111F,$FFFF,$1111,$111F,$FFFF,$FFFF
	dc.w $F111,$111F,$FFFF,$11FF,$FFF1,$1FFF,$FF11,$11FF
	dc.w $FFFF,$F11F,$11FF,$F11F,$F111,$11FF,$FFFF,$FFFF
	dc.w $FFF1,$11FF,$FF11,$11FF,$F11F,$11FF,$11FF,$11FF
	dc.w $1111,$111F,$FFFF,$11FF,$FFFF,$11FF,$FFFF,$FFFF
	dc.w $1111,$11FF,$11FF,$FFFF,$1111,$11FF,$FFFF,$F11F
	dc.w $FFFF,$F11F,$11FF,$F11F,$F111,$11FF,$FFFF,$FFFF
	dc.w $FF11,$11FF,$F11F,$FFFF,$11FF,$FFFF,$1111,$11FF
	dc.w $11FF,$F11F,$11FF,$F11F,$F111,$11FF,$FFFF,$FFFF
	dc.w $1111,$111F,$11FF,$F11F,$FFFF,$11FF,$FFF1,$1FFF
	dc.w $FF11,$FFFF,$FF11,$FFFF,$FF11,$FFFF,$FFFF,$FFFF
	dc.w $F111,$1FFF,$11FF,$F1FF,$111F,$F1FF,$F111,$1FFF
	dc.w $1FF1,$111F,$1FFF,$F11F,$F111,$11FF,$FFFF,$FFFF
	dc.w $F111,$11FF,$11FF,$F11F,$11FF,$F11F,$F111,$111F
	dc.w $FFFF,$F11F,$FFFF,$11FF,$F111,$1FFF,$FFFF,$FFFF
	dc.w $FFF1,$1FFF,$FF11,$111F,$F11F,$FFFF,$FF11,$11FF
	dc.w $FFFF,$F11F,$F111,$11FF,$FFF1,$1FFF,$FFFF,$FFFF
	dc.w $FFFF,$FFFF,$FFFF,$FFFF,$FFFF,$FFFF,$F111,$11FF
	dc.w $FFFF,$FFFF,$FFFF,$FFFF,$FFFF,$FFFF,$FFFF,$FFFF
	dc.w $FFFF,$FFFF,$FFFF,$FFFF,$F111,$11FF,$FFFF,$FFFF
	dc.w $F111,$11FF,$FFFF,$FFFF,$FFFF,$FFFF,$FFFF,$FFFF
	dc.w $FFFF,$FFFF,$FFFF,$1FFF,$FFFF,$11FF,$F111,$111F
	dc.w $F111,$111F,$FFFF,$11FF,$FFFF,$1FFF,$FFFF,$FFFF
	dc.w $FFFF,$FFFF,$FFFF,$1FFF,$FFFF,$11FF,$F111,$111F
	dc.w $F111,$111F,$FFFF,$11FF,$FFFF,$1FFF,$FFFF,$FFFF
	dc.w $F11F,$F11F,$F11F,$F11F,$F11F,$F11F,$FF11,$11FF
	dc.w $FFF1,$1FFF,$FFF1,$1FFF,$FFF1,$1FFF,$FFFF,$FFFF
	dc.w $1111,$111F,$FFFF,$111F,$FFF1,$11FF,$FF11,$1FFF
	dc.w $F111,$FFFF,$111F,$FFFF,$1111,$111F,$FFFF,$FFFF
	dc.w $FF11,$1FFF,$F11F,$11FF,$11FF,$F11F,$11FF,$F11F
	dc.w $1111,$111F,$11FF,$F11F,$11FF,$F11F,$FFFF,$FFFF
	dc.w $1111,$11FF,$11FF,$F11F,$11FF,$F11F,$1111,$11FF
	dc.w $11FF,$F11F,$11FF,$F11F,$1111,$11FF,$FFFF,$FFFF
	dc.w $FF11,$11FF,$F11F,$F11F,$11FF,$FFFF,$11FF,$FFFF
	dc.w $11FF,$FFFF,$F11F,$F11F,$FF11,$11FF,$FFFF,$FFFF
	dc.w $1111,$1FFF,$11FF,$11FF,$11FF,$F11F,$11FF,$F11F
	dc.w $11FF,$F11F,$11FF,$11FF,$1111,$1FFF,$FFFF,$FFFF
	dc.w $1111,$111F,$11FF,$FFFF,$11FF,$FFFF,$1111,$1FFF
	dc.w $11FF,$FFFF,$11FF,$FFFF,$1111,$111F,$FFFF,$FFFF
	dc.w $1111,$111F,$11FF,$FFFF,$11FF,$FFFF,$1111,$1FFF
	dc.w $11FF,$FFFF,$11FF,$FFFF,$11FF,$FFFF,$FFFF,$FFFF

Load_Rings_F29C:	; $00F29C
	moveq      #$0, d0
	move.b     ($FFFFF710).w, d0
	move.w     $f2aa(pc, d0.w), d0
	jmp        $f2aa(pc, d0.w)

Load_Rings_Index_F2AA:	; $00F2AA
	dc.w $0004,$0042
	addq.b     #$2, ($FFFFF710).w
	bsr.w      Load_Rings_Decompress_S2Grouped
	movea.l    ($FFFFEE42).w, a1
	lea        ($FFFFE700).w, a2
	move.w     ($FFFFEE78).w, d4
	subq.w     #$8, d4
	bhi.s      loc_00F2CE
	moveq      #$1, d4
	bra.s      loc_00F2CE

loc_00F2CA:	; $00F2CA
	addq.w     #$4, a1
	addq.w     #$2, a2

loc_00F2CE:	; $00F2CE
	cmp.w      (a1), d4
	bhi.s      loc_00F2CA
	move.l     a1, ($FFFFEE42).w
	move.w     a2, ($FFFFEE4A).w
	addi.w     #$150, d4
	bra.s      loc_00F2E2

loc_00F2E0:	; $00F2E0
	addq.w     #$4, a1

loc_00F2E2:	; $00F2E2
	cmp.w      (a1), d4
	bhi.s      loc_00F2E0
	move.l     a1, ($FFFFEE46).w
	rts
	lea        ($FFFFEF80).w, a2
	move.w     (a2)+, d1
	subq.w     #$1, d1
	bcs.s      loc_00F320

loc_00F2F6:	; $00F2F6
	move.w     (a2)+, d0
	beq.s      loc_00F2F6
	movea.w    d0, a1
	subq.b     #$1, (a1)
	bne.s      loc_00F31C
	move.b     #$6, (a1)
	addq.b     #$1, $1(a1)
	cmpi.b     #$8, $1(a1)
	bne.s      loc_00F31C
	move.w     #$ffff, (a1)
	clr.w      -$2(a2)
	subq.w     #$1, ($FFFFEF80).w

loc_00F31C:	; $00F31C
	dbf        d1, loc_00F2F6

loc_00F320:	; $00F320
	movea.l    ($FFFFEE42).w, a1
	movea.w    ($FFFFEE4A).w, a2
	move.w     ($FFFFEE78).w, d4
	subq.w     #$8, d4
	bhi.s      loc_00F338
	moveq      #$1, d4
	bra.s      loc_00F338

loc_00F334:	; $00F334
	addq.w     #$4, a1
	addq.w     #$2, a2

loc_00F338:	; $00F338
	cmp.w      (a1), d4
	bhi.s      loc_00F334
	bra.s      loc_00F342

loc_00F33E:	; $00F33E
	subq.w     #$4, a1
	subq.w     #$2, a2

loc_00F342:	; $00F342
	cmp.w      -$4(a1), d4
	bls.s      loc_00F33E
	move.l     a1, ($FFFFEE42).w
	move.w     a2, ($FFFFEE4A).w
	movea.l    ($FFFFEE46).w, a2
	addi.w     #$150, d4
	bra.s      loc_00F35C

loc_00F35A:	; $00F35A
	addq.w     #$4, a2

loc_00F35C:	; $00F35C
	cmp.w      (a2), d4
	bhi.s      loc_00F35A
	bra.s      loc_00F364

loc_00F362:	; $00F362
	subq.w     #$4, a2

loc_00F364:	; $00F364
	cmp.w      -$4(a2), d4
	bls.s      loc_00F362
	move.l     a2, ($FFFFEE46).w
	rts

Test_Ring_Collisions:	; $00F370
	cmpi.b     #$5a, $34(a0)
	bcc.w      loc_00F434
	movea.l    ($FFFFEE42).w, a1
	movea.l    ($FFFFEE46).w, a2
	cmpa.l     a1, a2
	beq.w      loc_00F434
	movea.w    ($FFFFEE4A).w, a4
	btst       #$5, $2b(a0)
	beq.s      Test_Ring_Collisions_NoAttraction
	move.w     $10(a0), d2
	move.w     $14(a0), d3
	subi.w     #$40, d2
	subi.w     #$40, d3
	move.w     #$6, d1
	move.w     #$c, d6
	move.w     #$80, d4
	move.w     #$80, d5
	bra.s      Test_Ring_Collisions_NextRing

Test_Ring_Collisions_NoAttraction:	; $00F3B6
	move.w     $10(a0), d2
	move.w     $14(a0), d3
	subi.w     #$8, d2
	moveq      #$0, d5
	move.b     $1e(a0), d5
	subq.b     #$3, d5
	sub.w      d5, d3
	move.w     #$6, d1
	move.w     #$c, d6
	move.w     #$10, d4
	add.w      d5, d5

Test_Ring_Collisions_NextRing:	; $00F3DA
	tst.w      (a4)
	bne.w      loc_00F42A
	move.w     (a1), d0
	sub.w      d1, d0
	sub.w      d2, d0
	bcc.s      loc_00F3F0
	add.w      d6, d0
	bcs.s      loc_00F3F6
	bra.w      loc_00F42A

loc_00F3F0:	; $00F3F0
	cmp.w      d4, d0
	bhi.w      loc_00F42A

loc_00F3F6:	; $00F3F6
	move.w     $2(a1), d0
	sub.w      d1, d0
	sub.w      d3, d0
	bcc.s      loc_00F408
	add.w      d6, d0
	bcs.s      loc_00F40E
	bra.w      loc_00F42A

loc_00F408:	; $00F408
	cmp.w      d5, d0
	bhi.w      loc_00F42A

loc_00F40E:	; $00F40E
	btst       #$5, $2b(a0)
	bne.s      Test_Ring_Collisions_AttractRing

loc_00F416:	; $00F416
	move.w     #$604, (a4)
	bsr.s      sub_F78C
	lea        ($FFFFEF82).w, a3

loc_00F420:	; $00F420
	tst.w      (a3)+
	bne.s      loc_00F420
	move.w     a4, -(a3)
	addq.w     #$1, ($FFFFEF80).w

loc_00F42A:	; $00F42A
	addq.w     #$4, a1
	addq.w     #$2, a4
	cmpa.l     a1, a2
	bne.w      Test_Ring_Collisions_NextRing

loc_00F434:	; $00F434
	rts

sub_F78C:	; $00F436
	subq.w     #$1, ($FFFFFF04).w
	jmp        ($1a0fc).l

Test_Ring_Collisions_AttractRing:	; $00F440
	movea.l    a1, a3
	jsr        ($1b450).l
	bne.w      loc_00F466
	move.l     #$1a320, (a1)
	move.w     (a3), $10(a1)
	move.w     $2(a3), $14(a1)
	move.w     a4, $30(a1)
	move.w     #$ffff, (a4)
	rts

loc_00F466:	; $00F466
	movea.l    a3, a1
	bra.s      loc_00F416

Load_Rings_Decompress_S2Grouped:	; $00F46A
	moveq      #$0, d0
	tst.b      ($FFFFFF97).w
	bne.s      loc_00F480
	lea        ($FFFFE700).w, a1
	move.w     #$ff, d1

loc_00F47A:	; $00F47A
	move.l     d0, (a1)+
	dbf        d1, loc_00F47A

loc_00F480:	; $00F480
	lea        ($FFFFEF80).w, a1
	moveq      #$1f, d1

loc_00F486:	; $00F486
	move.l     d0, (a1)+
	dbf        d1, loc_00F486
	lea        ($fe0000).l, a1
	move.w     #$1ff, d1

loc_00F496:	; $00F496
	move.l     d0, (a1)+
	dbf        d1, loc_00F496
	move.l     #$fe0000, ($FFFFEE42).w
	move.w     ($FFFFFE10).w, d0
	ror.b      #$1, d0
	lsr.w      #$5, d0
	lea        ($a0198).l, a1
	movea.l    (a1, d0.w), a1
	lea        ($fe0004).l, a2
	moveq      #$0, d5

loc_00F4BE:	; $00F4BE
	move.w     (a1)+, d2
	bmi.s      loc_00F4FE
	move.w     (a1)+, d3
	bmi.s      loc_00F4E2
	move.w     d3, d0
	rol.w      #$4, d0
	andi.w     #$7, d0
	andi.w     #$fff, d3

loc_00F4D2:	; $00F4D2
	move.w     d2, (a2)+
	move.w     d3, (a2)+
	addi.w     #$18, d2
	addq.w     #$1, d5
	dbf        d0, loc_00F4D2
	bra.s      loc_00F4BE

loc_00F4E2:	; $00F4E2
	move.w     d3, d0
	rol.w      #$4, d0
	andi.w     #$7, d0
	andi.w     #$fff, d3

loc_00F4EE:	; $00F4EE
	move.w     d2, (a2)+
	move.w     d3, (a2)+
	addi.w     #$18, d3
	addq.w     #$1, d5
	dbf        d0, loc_00F4EE
	bra.s      loc_00F4BE

loc_00F4FE:	; $00F4FE
	move.w     d5, ($FFFFFF04).w
	move.w     #$0, ($FFFFFF06).w
	moveq      #-1, d0
	move.l     d0, (a2)+
	subq.w     #$1, a2
	move.l     a2, ($fe0800).l

Load_Rings_BubbleSort_FE0000:	; $00F514
	lea        ($fe0000).l, a1
	move.w     #$1fe, d3

loc_00F51E:	; $00F51E
	move.w     d3, d4
	lea        $4(a1), a2
	move.w     (a1), d0

loc_00F526:	; $00F526
	move.w     (a2), d1
	beq.s      loc_00F536
	cmp.w      d1, d0
	bls.s      loc_00F536
	move.l     (a2), d0
	move.l     (a1), (a2)
	move.l     d0, (a1)
	swap       d0

loc_00F536:	; $00F536
	addq.w     #$4, a2
	dbf        d4, loc_00F526
	addq.w     #$4, a1
	dbf        d3, loc_00F51E
