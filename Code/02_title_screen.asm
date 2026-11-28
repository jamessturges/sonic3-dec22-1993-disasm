; ============================================================================
; Sega/Title Screen, Custom 'PRESS START' + Hidden A+B+C+Up Stage Select (0-7), Custom ArtNem@0x46C6
; ROM Range: $0034FE - $004810
; ============================================================================


Sega_And_Title_Screen:	; $0034FE
	moveq      #-31, d0
	bsr.w      Z80_DefaultVariables_end
	bsr.w      lear_Nem_Queue
	bsr.w      Pal_FadeToBlack
	move       #$2700, sr
	lea        ($c00004).l, a6
	move.w     #$8004, (a6)
	move.w     #$8230, (a6)
	move.w     #$8407, (a6)
	move.w     #$9011, (a6)
	move.w     #$9200, (a6)
	move.w     #$8b03, (a6)
	move.w     #$8700, (a6)
	clr.b      ($FFFFF64E).w
	move.w     #$8c81, (a6)
	bsr.w      lear_DisplayData
	lea        ($FFFFAC00).w, a1
	moveq      #$0, d0
	move.w     #$ff, d1

loc_003548:	; $003548
	move.l     d0, (a1)+
	dbf        d1, loc_003548
	lea        ($FFFFB000).w, a1
	moveq      #$0, d0
	move.w     #$7ff, d1

loc_003558:	; $003558
	move.l     d0, (a1)+
	dbf        d1, loc_003558
	lea        ($FFFFF700).w, a1
	moveq      #$0, d0
	move.w     #$3f, d1

loc_003568:	; $003568
	move.l     d0, (a1)+
	dbf        d1, loc_003568
	lea        ($FFFFEE00).w, a1
	moveq      #$0, d0
	move.w     #$3f, d1

loc_003578:	; $003578
	move.l     d0, (a1)+
	dbf        d1, loc_003578
	jsr        ($88d4).l
	lea        ($FFFFFC00).w, a1
	moveq      #$0, d0
	move.w     #$3f, d1

loc_00358E:	; $00358E
	move.l     d0, (a1)+
	dbf        d1, loc_00358E
	move.b     #$0, ($FFFFFE2A).w
	move.b     #$0, ($FFFFFE48).w
	move.w     #$0, ($FFFFFE08).w
	move.w     #$0, ($FFFFFFF0).w
	move.w     #$0, ($FFFFF634).w
	move.w     #$0, ($FFFFFFD8).w
	move.b     #$0, ($FFFFF711).w
	move.b     #$0, ($FFFFFFFA).w
	move.w     #$0, ($FFFFFFD8).w
	move.w     #$0, ($FFFFFFD4).w
	move.w     #$0, ($FFFFFFD6).w
	move.w     #$167, ($FFFFF614).w
	clr.w      ($FFFFFB00).w
	move.l     #$fffffb00, ($FFFFFBFC).w
	lea        ($524ac).l, a0
	lea        ($ffff0000).l, a1
	bsr.w      Kos_Decomp
	move.w     a1, d3
	lsr.w      #$1, d3
	move.l     #$ffff0000, d1
	move.w     #$0, d2
	andi.l     #$ffffff, d1
	jsr        ($174e).l
	lea        ($FFFF8000).w, a1
	lea        ($50e26).l, a0
	move.w     #$0, d0
	bsr.w      ni_Decomp
	lea        ($FFFF8000).w, a1
	move.l     #$40000003, d0
	moveq      #$27, d1
	moveq      #$1b, d2
	jsr        ($170e).l
	lea        ($3c96).l, a0
	lea        ($FFFFFC80).w, a1
	moveq      #$7, d0

loc_003644:	; $003644
	move.l     (a0)+, (a1)+
	dbf        d0, loc_003644
	move.w     #$f0, ($FFFFF614).w
	move.w     ($FFFFF60E).w, d0
	ori.b      #$40, d0
	move.w     d0, ($c00004).l
	bsr.w      Pal_FadeFromBlack
	moveq      #-1, d0
	bsr.w      Z80_DefaultVariables_end
	move.w     #$b4, ($FFFFF614).w

Wait_Sega:	; $00366E
	move.b     #$14, ($FFFFF62A).w
	bsr.w      Wait_VSync
	move.b     ($FFFFF605).w, d0
	andi.b     #$80, d0
	bne.w      loc_00368A
	tst.w      ($FFFFF614).w
	bne.s      Wait_Sega

loc_00368A:	; $00368A
	moveq      #-2, d0
	bsr.w      Z80_DefaultVariables_end
	lea        ($3c26).l, a1

loc_003696:	; $003696
	move.b     #$2, ($FFFFF62A).w
	bsr.w      Wait_VSync
	lea        ($FFFFFC00).w, a2
	move.l     (a1)+, (a2)+
	move.l     (a1)+, (a2)+
	move.l     (a1)+, (a2)+
	move.w     (a1)+, (a2)+
	tst.w      -$e(a1)
	bne.s      loc_003696
	clr.w      ($FFFFF660).w
	clr.w      ($FFFFF662).w
	move.b     #$ff, ($FFFFFFBC).w
	move.b     #$0, ($FFFFFFBD).w
	move.w     #$1, ($FFFFFFBE).w
	moveq      #$1, d0
	bsr.w      TitleSonic_LoadFrame
	move.w     #$384, ($FFFFF614).w
	lea        ($5340c).l, a1
	lea        ($ffff0000).l, a2
	jsr        ($1e00).l
	moveq      #$25, d0
	bsr.w      Z80_DefaultVariables_end

Wait_Title:	; $0036F0
	move.b     #$4, ($FFFFF62A).w
	jsr        ($1e42).l
	bsr.w      Wait_VSync
	bsr.w      Iterate_TitleSonicFrame
	jsr        ($8940).l
	jsr        ($8b30).l
	move.b     ($FFFFF605).w, d0
	andi.b     #$80, d0
	bne.w      loc_003724
	cmpi.w     #$c, ($FFFFFFBE).w
	bcs.s      Wait_Title

loc_003724:	; $003724
	move.w     #$c, ($FFFFFFBE).w
	lea        ($FFFFFC00).w, a1
	moveq      #$3f, d1

loc_003730:	; $003730
	move.w     #$eee, (a1)+
	dbf        d1, loc_003730
	move.b     #$3, ($FFFFFFBD).w
	move.b     #$4, ($FFFFF62A).w
	bsr.w      Wait_VSync
	move       #$2700, sr
	lea        ($5b74c).l, a0
	lea        ($ffff0000).l, a1
	bsr.w      Kos_Decomp
	move.w     a1, d3
	lsr.w      #$1, d3
	move.l     #$ffff0000, d1
	move.w     #$0, d2
	andi.l     #$ffffff, d1
	jsr        ($174e).l
	lea        ($FFFF8000).w, a1
	lea        ($5179e).l, a0
	move.w     #$8000, d0
	bsr.w      ni_Decomp
	lea        ($FFFF8000).w, a1
	move.l     #$40000003, d0
	moveq      #$27, d1
	moveq      #$1b, d2
	jsr        ($170e).l
	lea        ($FFFF8000).w, a1
	lea        ($51898).l, a0
	move.w     #$4000, d0
	bsr.w      ni_Decomp
	lea        ($FFFF8000).w, a1
	move.l     #$60000003, d0
	moveq      #$27, d1
	moveq      #$1b, d2
	jsr        ($170e).l
	move.b     #$4, ($FFFFF62A).w
	bsr.w      Wait_VSync
	move       #$2700, sr
	lea        ($3e36).l, a0
	lea        ($FFFFFC80).w, a1
	moveq      #$1f, d0

loc_0037DC:	; $0037DC
	move.l     (a0)+, (a1)+
	dbf        d0, loc_0037DC
	dc.w $23FC,$6000,$0002,$00C0,$0004	; move.l     #$60000002, ($c00004).l
	lea        ($519f2).l, a0
	bsr.w      Nem_Decomp
	dc.w $23FC,$5000,$0003,$00C0,$0004	; move.l     #$50000003, ($c00004).l
	lea        ($43a8).l, a0
	bsr.w      Nem_Decomp
	dc.w $23FC,$5600,$0003,$00C0,$0004	; move.l     #$56000003, ($c00004).l
	lea        ($46c6).l, a0
	bsr.w      Nem_Decomp
	dc.w $23FC,$4000,$0002,$00C0,$0004	; move.l     #$40000002, ($c00004).l
	lea        ($5df8c).l, a0
	bsr.w      Nem_Decomp
	move.l     #$3eb6, ($FFFFB000).w
	move.l     #$4066, ($FFFFB04A).w
	move.l     #$4028, ($FFFFB0DE).w
	move.l     #$4120, ($FFFFB128).w
	move.l     #$4184, ($FFFFB172).w
	move.l     #$41d6, ($FFFFB1BC).w
	nop
	nop
	nop
	nop
	nop
	nop
	move.b     #$0, ($FFFFFFBD).w

loc_003874:	; $003874
	move.b     #$4, ($FFFFF62A).w
	bsr.w      Wait_VSync
	jsr        ($8940).l
	jsr        ($8b30).l
	tst.l      ($FFFFB094).w
	beq.s      loc_003874
	tst.w      ($FFFFF614).w
	beq.w      loc_003926
	move.b     ($FFFFF605).w, d0
	andi.b     #$80, d0
	beq.w      loc_003874
	move.b     #$0, ($FFFFF600).w
	move.b     #$3, ($FFFFFE12).w
	move.b     #$3, ($FFFFFEC6).w
	moveq      #$0, d0
	move.w     d0, ($FFFFFE20).w
	move.l     d0, ($FFFFFE22).w
	move.l     d0, ($FFFFFE26).w
	move.w     d0, ($FFFFFED0).w
	move.l     d0, ($FFFFFED2).w
	move.l     d0, ($FFFFFED6).w
	move.b     d0, ($FFFFFE18).w
	move.l     #$1388, ($FFFFFFC0).w
	move.l     #$1388, ($FFFFFFC4).w
	moveq      #-31, d0
	bsr.w      Play_SFX
	moveq      #$0, d0
	move.w     d0, ($FFFFFFB0).w
	move.l     d0, ($FFFFFFB2).w
	move.l     d0, ($FFFFFFB6).w
	move.b     #$4, ($FFFFF600).w
	rts
	moveq      #$0, d0
	move.b     ($FFFFFF86).w, d0
	bne.w      loc_003912
	move.b     #$0, ($FFFFF600).w
	rts

loc_003912:	; $003912
	subq.b     #$1, d0
	bne.s      loc_00391E
	move.b     #$0, ($FFFFF600).w
	rts

loc_00391E:	; $00391E
	move.b     #$0, ($FFFFF600).w
	rts

loc_003926:	; $003926
	moveq      #-31, d0
	bsr.w      Play_SFX
	move.w     ($FFFFFFF2).w, d0
	andi.w     #$7, d0
	add.w      d0, d0
	move.w     $399c(pc, d0.w), d0
	move.w     d0, ($FFFFFE10).w
	move.w     d0, ($FFFFEE4E).w
	move.w     d0, ($FFFFFE2C).w
	addq.w     #$1, ($FFFFFFF2).w
	cmpi.w     #$3, ($FFFFFFF2).w
	bcs.s      loc_003958
	move.w     #$0, ($FFFFFFF2).w

loc_003958:	; $003958
	move.w     #$1, ($FFFFFFF0).w
	move.b     #$0, ($FFFFF600).w
	move.b     #$3, ($FFFFFE12).w
	move.b     #$3, ($FFFFFEC6).w
	moveq      #$0, d0
	move.w     d0, ($FFFFFE20).w
	move.l     d0, ($FFFFFE22).w
	move.l     d0, ($FFFFFE26).w
	move.w     d0, ($FFFFFED0).w
	move.l     d0, ($FFFFFED2).w
	move.l     d0, ($FFFFFED6).w
	move.l     #$1388, ($FFFFFFC0).w
	move.l     #$1388, ($FFFFFFC4).w
	rts

moLevels:	; $00399C
	dc.w $0000,$0100	; ori.b      #$0, d0
	dc.w $0200,$4A38	; andi.b     #$38, d0
	dc.w       $ffbd
	bne.s      loc_0039FC
	move.b     #$3, ($FFFFFFBD).w
	cmpi.w     #$c, ($FFFFFFBE).w
	bcc.s      loc_003A02
	move.b     #$3, ($FFFFFFBD).w
	lea        ($FFFFFC80).w, a0
	lea        ($FFFFFC00).w, a1
	moveq      #$f, d0

loc_0039C6:	; $0039C6
	move.l     (a0)+, (a1)+
	dbf        d0, loc_0039C6
	eori.b     #$ff, ($FFFFFFBC).w
	tst.b      ($FFFFFFBC).w
	beq.s      loc_0039EA
	move.w     #$8406, ($c00004).l
	move.w     #$8230, ($c00004).l
	rts

loc_0039EA:	; $0039EA
	move.w     #$8407, ($c00004).l
	move.w     #$8238, ($c00004).l
	rts

loc_0039FC:	; $0039FC
	subq.b     #$1, ($FFFFFFBD).w
	rts

loc_003A02:	; $003A02
	lea        ($FFFFFC80).w, a0
	lea        ($FFFFFC00).w, a1
	moveq      #$1f, d0

loc_003A0C:	; $003A0C
	move.l     (a0)+, (a1)+
	dbf        d0, loc_003A0C
	move.w     #$8407, ($c00004).l
	move.w     #$8230, ($c00004).l
	rts

Iterate_TitleSonicFrame:	; $003A24
	cmpi.b     #$1, ($FFFFFFBD).w
	bne.s      loc_003A40
	move.w     ($FFFFFFBE).w, d0
	move.b     $3a52(pc, d0.w), d0
	ext.w      d0
	bmi.s      loc_003A42
	bsr.w      TitleSonic_LoadFrame
	addq.w     #$1, ($FFFFFFBE).w

loc_003A40:	; $003A40
	rts

loc_003A42:	; $003A42
	move.w     #$c, ($FFFFFFBE).w
	move.b     #$3, ($FFFFFFBD).w
	bra.w      loc_003A5E

SonicFrameIndex:	; $003A52
	dc.w $0102,$0304,$0506,$0708,$090A,$0BFF

loc_003A5E:	; $003A5E
	rts
	move.b     ($FFFFFFBC).w, d2
	cmpi.b     #$1, d2
	beq.s      loc_003AB8
	move.w     ($FFFFEE02).w, d0
	ext.l      d0
	lsl.l      #$8, d0
	add.l      d0, ($FFFFEE7C).w
	move.w     ($FFFFEE7C).w, d0
	move.w     d0, ($FFFFF616).w
	move.b     #$0, ($FFFFFFBC).w
	move.w     #$40, d1
	cmpi.w     #$0, d0
	blt.s      loc_003AAA
	bne.s      loc_003AA0
	cmpi.w     #$ffa5, ($FFFFEE02).w
	bne.s      loc_003AA0
	move.b     #$1, ($FFFFFFBC).w
	bra.s      loc_003AB8

loc_003AA0:	; $003AA0
	move.b     #$ff, ($FFFFFFBC).w
	move.w     #$ffc0, d1

loc_003AAA:	; $003AAA
	add.w      d1, ($FFFFEE02).w
	cmp.b      ($FFFFFFBC).w, d2
	beq.s      loc_003AB8
	asr.w      ($FFFFEE02).w

loc_003AB8:	; $003AB8
	rts

TitleSonic_LoadFrame:	; $003ABA
	move.w     d0, d7
	add.w      d0, d0
	add.w      d0, d0
	move.w     d0, d1
	add.w      d0, d0
	add.w      d1, d0
	lea        ($3b8a).l, a2
	lea        (a2, d0.w), a2
	move.w     #$2c60, d3
	move.l     (a2)+, d0
	cmpi.w     #$7, d7
	beq.s      loc_003AF4
	bcs.s      loc_003B14
	andi.l     #$ffffff, d0
	movea.l    d0, a0
	lea        ($ffff0000).l, a1
	bsr.w      Kos_Decomp
	move.w     a1, d3
	lsr.w      #$1, d3

loc_003AF4:	; $003AF4
	move.l     #$ffff0000, d1
	move.w     #$0, d2
	tst.b      ($FFFFFFBC).w
	beq.s      loc_003B08
	move.w     #$6000, d2

loc_003B08:	; $003B08
	andi.l     #$ffffff, d1
	jsr        ($174e).l

loc_003B14:	; $003B14
	movea.l    (a2)+, a0
	lea        ($FFFFFC80).w, a1
	moveq      #$f, d0

loc_003B1C:	; $003B1C
	move.l     (a0)+, (a1)+
	dbf        d0, loc_003B1C
	tst.b      ($FFFFFFBC).w
	bne.s      loc_003B54
	lea        ($FFFF8000).w, a1
	movea.l    (a2)+, a0
	move.w     #$0, d0
	bsr.w      ni_Decomp
	move       #$2700, sr
	lea        ($FFFF8000).w, a1
	move.l     #$40000003, d0
	moveq      #$27, d1
	moveq      #$1b, d2
	jsr        ($170e).l
	move       #$2300, sr
	rts

loc_003B54:	; $003B54
	lea        ($FFFF8000).w, a1
	movea.l    (a2)+, a0
	move.w     #$300, d0
	cmpi.w     #$7, d7
	bcc.s      loc_003B68
	move.w     #$0, d0

loc_003B68:	; $003B68
	bsr.w      ni_Decomp
	move       #$2700, sr
	lea        ($FFFF8000).w, a1
	move.l     #$60000003, d0
	moveq      #$27, d1
	moveq      #$1b, d2
	jsr        ($170e).l
	move       #$2300, sr
	rts
	dc.w $0005,$24AC,$0000,$3C96,$0005,$0E26,$0005,$24AC
	dc.w $0000,$3CB6,$0005,$0EE2,$0005,$24AC,$0000,$3CD6
	dc.w $0005,$0FA4,$0005,$24AC,$0000,$3CF6,$0005,$1068
	dc.w $0005,$24AC,$0000,$3D16,$0005,$112C,$0005,$24AC
	dc.w $0000,$3D36,$0005,$11F0,$0005,$24AC,$0000,$3D56
	dc.w $0005,$12B6,$0005,$340C,$0000,$3D76,$0005,$13B4
	dc.w $0005,$5A6C,$0000,$3D96,$0005,$149E,$0005,$7D6C
	dc.w $0000,$3DB6,$0005,$156C,$0005,$924C,$0000,$3DD6
	dc.w $0005,$1630,$0005,$A56C,$0000,$3DF6,$0005,$16CE
	dc.w $0005,$B74C,$0000,$3E36,$0005,$179E,$0EEE,$0EEE
	dc.w $0ECC,$0ECA,$0EC8,$0000,$0EA6,$0CCC,$0CCC,$0CAA
	dc.w $0EA8,$0EA6,$0000,$0EA6,$0AAA,$0CAA,$0C88,$0C88
	dc.w $0CA6,$0000,$0E84,$0888,$0A88,$0A66,$0C66,$0C84
	dc.w $0000,$0C84,$0666,$0866,$0A66,$0A64,$0C64,$0000
	dc.w $0C62,$0444,$0644,$0844,$0A42,$0A42,$0000,$0C62
	dc.w $0222,$0622,$0822,$0822,$0A42,$0000,$0C40,$0000
	dc.w $0400,$0600,$0800,$0A20,$0000,$0C40

Pal_TitleSonic1:	; $003C96
	dc.w $0EEE,$0EEE,$0ECC,$0ECA,$0EC8,$0000,$0EA6,$0000
	dc.w $0000,$0000,$0E60,$0000,$0000,$0000,$0000,$0000

Pal_TitleSonic2:	; $003CB6
	dc.w $0000,$0400,$0600,$0800,$0A20,$0C20,$0C40,$0000
	dc.w $0E20,$0E40,$0E60,$0000,$0000,$0EA2,$0EC4,$0000

Pal_TitleSonic3:	; $003CD6
	dc.w $0000,$0400,$0600,$0800,$0A20,$0C20,$0C40,$0E00
	dc.w $0E20,$0E40,$0E60,$0E62,$0E82,$0EA2,$0EC4,$0000

Pal_TitleSonic4:	; $003CF6
	dc.w $0000,$0400,$0600,$0800,$0A20,$0C20,$0C40,$0E00
	dc.w $0E20,$0E40,$0E60,$0E62,$0E82,$0EA2,$0EC4,$0000

Pal_TitleSonic5:	; $003D16
	dc.w $0000,$0400,$0600,$0800,$0A20,$0C20,$0C40,$0E00
	dc.w $0E20,$0E40,$0E60,$0E62,$0E82,$0EA2,$0EC4,$0000

Pal_TitleSonic6:	; $003D36
	dc.w $0000,$0400,$0600,$0800,$0A20,$0C20,$0C40,$0E00
	dc.w $0E20,$0E40,$0E60,$0E62,$0E82,$0EA2,$0EC4,$0000

Pal_TitleSonic7:	; $003D56
	dc.w $0000,$0400,$0600,$0800,$0A20,$0C20,$0C40,$0E00
	dc.w $0E20,$0E40,$0E60,$0E62,$0E82,$0EA2,$0EC4,$0000

Pal_TitleSonic8:	; $003D76
	dc.w $0000,$0620,$0664,$0820,$0A20,$0A88,$0C64,$0E00
	dc.w $0E40,$0E42,$0E62,$0E84,$0E88,$0EA8,$0ECC,$0000

Pal_TitleSonic9:	; $003D96
	dc.w $0000,$0444,$0800,$0844,$086C,$0A20,$0A66,$0A68
	dc.w $0C42,$0C44,$0C8A,$0E20,$0E84,$0E88,$0ECA,$0EEE

Pal_TitleSonicA:	; $003DB6
	dc.w $0000,$0204,$0E20,$0866,$0600,$0A00,$0E64,$0644
	dc.w $0EA6,$0EEE,$0CCE,$0AAE,$0888,$088E,$064A,$022C

Pal_TitleSonicB:	; $003DD6
	dc.w $0000,$0846,$0444,$0E20,$0666,$0600,$0800,$0E84
	dc.w $0A44,$0EA6,$0888,$0CCC,$0EEE,$088C,$08CE,$000E

Pal_TitleSonicC:	; $003DF6
	dc.w $0000,$0642,$0024,$0E20,$0888,$0600,$0A00,$0E82
	dc.w $0EA6,$0ECA,$0468,$048C,$0EEE,$0446,$08CE,$000E
	dc.w $0000,$0EEE,$0E84,$0E62,$0E40,$0E00,$0600,$08CE
	dc.w $04AE,$048C,$046A,$0246,$0ECA,$0866,$0444,$0000

Pal_TitleSonicD:	; $003E36
	dc.w $0000,$0EEE,$0EA6,$0E84,$0E62,$0E40,$0E00,$0600
	dc.w $00EE,$02AC,$008C,$006A,$0048,$0026,$0444,$0000
	dc.w $0000,$0EEE,$0E84,$0E62,$0E40,$0E00,$0600,$08CE
	dc.w $04AE,$048C,$046A,$0246,$0ECA,$0866,$0444,$0000
	dc.w $00E0,$0EEE,$00AE,$0268,$0246,$0440,$0EEA,$0EC6
	dc.w $0E82,$0E42,$0E22,$00E6,$0082,$0E42,$0EC6,$0000
	dc.w $0000,$0EEE,$0A66,$0604,$0602,$0200,$0AEE,$04EE
	dc.w $00AE,$006E,$0CCC,$000E,$000A,$0408,$0206,$0000

Obj_TitleBanner:	; $003EB6
	move.l     #$51966, $c(a0)
	move.w     #$e500, $a(a0)
	move.w     #$80, $8(a0)
	move.b     #$80, $7(a0)
	move.b     #$40, $6(a0)
	move.w     #$120, $10(a0)
	move.w     #$f0, $14(a0)
	move.w     #$400, $1a(a0)
	move.l     #$ffa00000, $30(a0)
	move.l     #$3ef6, (a0)

Obj_TitleBanner_Main:	; $003EF6
	move.b     $34(a0), d2
	move.w     $1a(a0), d0
	ext.l      d0
	lsl.l      #$8, d0
	add.l      d0, $30(a0)
	move.w     $30(a0), d0
	move.b     #$0, $34(a0)
	move.w     #$40, d1
	cmpi.w     #$0, d0
	blt.s      loc_003F3E
	bne.s      loc_003F34
	cmpi.w     #$ffa5, $1a(a0)
	bne.s      loc_003F34
	move.l     #$3f5a, (a0)
	move.l     #$3fa2, ($FFFFB094).w
	bra.s      loc_003F4C

loc_003F34:	; $003F34
	move.b     #$ff, $34(a0)
	move.w     #$ffc0, d1

loc_003F3E:	; $003F3E
	add.w      d1, $1a(a0)
	cmp.b      $34(a0), d2
	beq.s      loc_003F4C
	asr.w      $1a(a0)

loc_003F4C:	; $003F4C
	move.w     $30(a0), d0
	neg.w      d0
	addi.w     #$f0, d0
	move.w     d0, $14(a0)

Obj_TitleBanner_Display:	; $003F5A
	subq.b     #$1, $24(a0)
	bpl.s      loc_003F70
	move.b     #$9, $24(a0)
	addq.b     #$4, $23(a0)
	andi.b     #$1c, $23(a0)

loc_003F70:	; $003F70
	moveq      #$0, d0
	move.b     $23(a0), d0
	move.l     $3f82(pc, d0.w), ($FFFFFCDA).w
	jmp        ($89e2).l

Pal_TitleWaterRot:	; $003F82
	dc.w $0E42,$0EC6,$0E82,$0EC6,$0EC6,$0E42,$0EC6,$0E82
	dc.w $0EC6,$0E42,$0EC6,$0EC6,$0EC6,$0E42,$0E82,$0EC6

Obj_TitleTM:	; $003FA2
	move.l     #$51966, $c(a0)
	move.w     #$e500, $a(a0)
	move.w     #$188, $10(a0)
	move.w     #$108, $14(a0)
	move.w     #$80, $8(a0)
	move.b     #$c, $7(a0)
	move.b     #$4, $6(a0)
	move.b     #$1, $22(a0)
	move.l     #$3fda, (a0)

Obj_TitleTM_Display:	; $003FDA
	jmp        ($89e2).l

OldDebugCode:	; $003FE0
	lea        ($401c).l, a1
	move.w     ($FFFFFFD6).w, d0
	adda.w     d0, a1
	move.b     ($FFFFF749).w, d0
	andi.b     #$7f, d0
	beq.s      loc_00401A
	move.b     ($FFFFF748).w, d0
	cmp.b      (a1), d0
	bne.s      loc_004014
	addq.w     #$1, ($FFFFFFD6).w
	tst.b      $1(a1)
	bne.s      loc_00401A
	move.w     #$101, ($FFFFFFD2).w
	moveq      #-71, d0
	bsr.w      Play_SFX

loc_004014:	; $004014
	move.w     #$0, ($FFFFFFD6).w

loc_00401A:	; $00401A
	rts

OldDebugCodeDat:	; $00401C
	dc.w $2030,$7010,$5070,$4060,$7071,$7200

Obj_TitleCopyright:	; $004028
	move.l     #$42b4, $c(a0)
	move.w     #$e680, $a(a0)
	move.w     #$158, $10(a0)
	move.w     #$14c, $14(a0)
	move.w     #$80, $8(a0)
	move.b     #$c, $7(a0)
	move.b     #$4, $6(a0)
	move.b     #$3, $22(a0)
	move.l     #$4060, (a0)

Obj_TitleCopyright_Display:	; $004060
	jmp        ($89e2).l

Obj_TitleSelection_Demo:	; $004066
	move.w     #$f0, $10(a0)
	move.w     #$140, $14(a0)
	move.l     #$4342, $c(a0)
	move.w     #$c6b0, $a(a0)
	andi.b     #$1, ($FFFFFF86).w
	move.b     ($FFFFFF86).w, $22(a0)
	move.b     #$8, $22(a0)
	move.l     #$4098, (a0)
	move.b     ($FFFFF604).w, d0
	cmpi.b     #$71, d0
	bne.s      loc_0040B0
	move.l     #$40b6, ($FFFFB206).w
	move.w     #$0, ($FFFFF604).w

loc_0040B0:	; $0040B0
	jmp        ($89e2).l

Obj_TitleStageSelect_Hidden:	; $0040B6
	move.w     #$158, $10(a0)
	move.w     #$140, $14(a0)
	move.l     #$4342, $c(a0)
	move.w     #$c6b0, $a(a0)
	move.b     ($FFFFFE16).w, $22(a0)
	move.l     #$40dc, (a0)
	moveq      #$0, d2
	move.b     ($FFFFFE16).w, d2
	move.b     ($FFFFF605).w, d0
	btst       #$0, d0
	beq.s      loc_0040F4
	subq.b     #$1, d2
	bcc.s      loc_0040F4
	move.b     #$7, d2

loc_0040F4:	; $0040F4
	btst       #$1, d0
	beq.s      loc_004104
	addq.b     #$1, d2
	cmpi.b     #$8, d2
	bcs.s      loc_004104
	moveq      #$0, d2

loc_004104:	; $004104
	move.b     d2, $22(a0)
	move.b     d2, ($FFFFFE16).w
	andi.b     #$3, d0
	beq.s      loc_00411A
	moveq      #$5b, d0
	jsr        ($15a8).l

loc_00411A:	; $00411A
	jmp        ($89e2).l

Obj_TitleSonicFinger:	; $004120
	move.l     #$460a, $c(a0)
	move.w     #$a400, $a(a0)
	move.w     #$148, $10(a0)
	move.w     #$dc, $14(a0)
	move.w     #$180, $8(a0)
	move.b     #$18, $7(a0)
	move.b     #$1c, $6(a0)
	move.l     #$4152, (a0)

Obj_TitleSonicFinger_Display:	; $004152
	lea        ($4164).l, a1
	jsr        ($89f8).l
	jmp        ($89e2).l

ni_TitleSonicFinger:	; $004164
	dc.w $0002,$0504,$0404,$0404,$0400,$0401,$0400,$0401
	dc.w $0400,$0401,$0404,$0404,$0404,$0404,$0404,$04FF

Obj_TitleSonicWink:	; $004184
	move.l     #$460a, $c(a0)
	move.w     #$a400, $a(a0)
	move.w     #$f8, $10(a0)
	move.w     #$c8, $14(a0)
	move.w     #$180, $8(a0)
	move.b     #$10, $7(a0)
	move.b     #$18, $6(a0)
	move.l     #$41b6, (a0)

Obj_TitleSonicWink_Display:	; $0041B6
	lea        ($41c8).l, a1
	jsr        ($8a98).l
	jmp        ($89e2).l

ni_TitleSonicWink:	; $0041C8
	dc.w $0002,$0201,$0307,$0205,$0467,$042F,$FF00

Obj_TitleTailsPlane:	; $0041D6
	move.l     #$4666, $c(a0)
	move.w     #$6400, $a(a0)
	move.w     #$0, $10(a0)
	move.w     #$c0, $14(a0)
	move.w     #$380, $8(a0)
	move.b     #$18, $7(a0)
	move.b     #$8, $6(a0)
	move.l     #$4208, (a0)

Obj_TitleTailsPlane_Main:	; $004208
	tst.b      $30(a0)
	bne.s      loc_00422E
	addq.w     #$1, $10(a0)
	cmpi.w     #$240, $10(a0)
	bne.s      loc_00422C
	move.b     #$1, $30(a0)
	bset       #$0, $2a(a0)
	move.w     #$d0, $14(a0)

loc_00422C:	; $00422C
	bra.s      loc_00424C

loc_00422E:	; $00422E
	subq.w     #$1, $10(a0)
	cmpi.w     #$0, $10(a0)
	bne.s      loc_00424C
	move.b     #$0, $30(a0)
	bclr       #$0, $2a(a0)
	move.w     #$c0, $14(a0)

loc_00424C:	; $00424C
	lea        ($425e).l, a1
	jsr        ($89f8).l
	jmp        ($89e2).l

ni_TitleTailsPlane:	; $00425E
	dc.w $0002,$0100,$0102,$0304,$05FF

S3_Level_Select_Code:	; $004268
	lea        ($42aa).l, a1
	move.w     ($FFFFFFD4).w, d0
	adda.w     d0, a1
	move.b     ($FFFFF749).w, d0
	andi.b     #$7f, d0
	beq.s      loc_0042A8
	move.b     ($FFFFF748).w, d0
	cmp.b      (a1), d0
	bne.s      loc_0042A2
	addq.w     #$1, ($FFFFFFD4).w
	tst.b      $1(a1)
	bne.s      loc_0042A8
	move.w     #$101, ($FFFFFFD0).w
	move.w     #$101, ($FFFFFFD2).w
	moveq      #$33, d0
	bsr.w      Play_SFX

loc_0042A2:	; $0042A2
	move.w     #$0, ($FFFFFFD4).w

loc_0042A8:	; $0042A8
	rts

LSelect3CodeDat:	; $0042AA
	dc.w $0101,$0202,$0101,$0101,$0000

Map_TitleScreenText:	; $0042B4
	dc.w $0008,$0034,$0060,$007A,$0007,$000C,$2000,$0000
	dc.w $000C,$2004,$0020,$000C,$2008,$0040,$100C,$000C
	dc.w $0000,$100C,$0010,$0020,$100C,$0014,$0040,$0004
	dc.w $2024,$FFEC,$0007,$000C,$0000,$0000,$000C,$0004
	dc.w $0020,$000C,$0008,$0040,$100C,$200C,$0000,$100C
	dc.w $2010,$0020,$100C,$2014,$0040,$1004,$2024,$FFEC
	dc.w $0004,$080C,$2018,$0000,$080C,$201C,$0020,$080C
	dc.w $2020,$0040,$0804,$2024,$FFEC,$0003,$0000,$0026
	dc.w $0000,$000C,$0027,$0010,$000C,$002B,$0038

Map_TitleScreenText_Demo:	; $004342
	dc.w $0012,$001A,$0022,$002A,$0032,$003A,$0042,$004A
	dc.w $0052,$0001,$0000,$000C,$0000,$0001,$0000,$000D
	dc.w $0000,$0001,$0000,$000E,$0000,$0001,$0000,$000F
	dc.w $0000,$0001,$0000,$0010,$0000,$0001,$0000,$0011
	dc.w $0000,$0001,$0000,$0012,$0000,$0001,$0000,$0013
	dc.w $0000,$0003,$000C,$2000,$0000,$000C,$2004,$0020
	dc.w $000C,$2008,$0040

ArtNem_TitleScreenText:	; $0043A8
	; Title screen menu text (Nemesis)
	binclude "General/Title/ArtNem_TitleScreenText.nem"

Map_TitleSonicSprites:	; $00460A
	dc.w $000A,$0024,$003E,$004C,$005A,$0004,$E40B,$0000
	dc.w $FFE8,$E40B,$000C,$0000,$040A,$0018,$FFE8,$040A
	dc.w $0021,$0000,$0004,$E40B,$002A,$FFE8,$E40B,$0036
	dc.w $0000,$040A,$0042,$FFE8,$040A,$004B,$0000,$0002
	dc.w $E80F,$0054,$FFF0,$080D,$0064,$FFF0,$0002,$E80F
	dc.w $006C,$FFF0,$080D,$007C,$FFF0,$0000,$000C,$001A
	dc.w $0028,$0036,$0044,$0052,$0002,$F40E,$0084,$FFE8
	dc.w $F406,$009C,$0008,$0002,$F40E,$0090,$FFE8,$F406
	dc.w $00A2,$0008,$0002,$F40E,$0084,$FFE8,$F406,$00A8
	dc.w $0008,$0002,$F40E,$0090,$FFE8,$F406,$009C,$0008
	dc.w $0002,$F40E,$0084,$FFE8,$F406,$00A2,$0008,$0002
	dc.w $F40E,$0090,$FFE8,$F406,$00A8,$0008

ArtNem_TitleDemoText_Custom:	; $0046C6
	; CUSTOM CES DEMO title text: 'PRESS START' & '0-9' (Nemesis)
	binclude "General/Title/ArtNem_TitleDemoText.nem"
