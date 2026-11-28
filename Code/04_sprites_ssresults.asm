; ============================================================================
; Sprite Renderer, SpecialStage_Results (4-char support + wait for button), HUD Art
; ROM Range: $0088D4 - $00B200
; ============================================================================


Clear_Sprites:	; $0088D4
	clr.w      ($FFFFEF3A).w
	clr.l      ($FFFFEF3C).w
	tst.w      ($FFFFFFD8).w
	beq.s      loc_008904
	lea        ($FFFFF800).w, a0
	bsr.s      Init_SpriteTable2
	bsr.s      Init_SpriteTable_2Player
	lea        ($ff7880).l, a0
	bsr.s      Init_SpriteTable2
	bsr.s      Init_SpriteTable_2Player
	lea        ($ff7b00).l, a0
	bsr.s      Init_SpriteTable2
	lea        ($ff7d80).l, a0
	bra.s      Init_SpriteTable2

loc_008904:	; $008904
	lea        ($FFFFF800).w, a0

Init_SpriteTable2:	; $008908
	moveq      #$0, d0
	moveq      #$1, d1
	moveq      #$4f, d7

loc_00890E:	; $00890E
	move.w     d0, (a0)
	move.b     d1, $3(a0)
	addq.w     #$1, d1
	addq.w     #$8, a0
	dbf        d7, loc_00890E
	move.b     d0, -$5(a0)
	rts

Init_SpriteTable_2Player:	; $008922
	lea        -$280(a0), a0
	move.l     #$eb0301, (a0)+
	move.l     #$1, (a0)+
	move.l     #$eb0302, (a0)+
	move.l     #$0, (a0)
	rts

Process_Sprites:	; $008940
	tst.b      ($FFFFF623).w
	bne.s      loc_008972
	lea        ($FFFFB000).w, a0
	tst.w      ($FFFFFFD8).w
	bne.s      loc_008960
	cmpi.b     #$c, ($FFFFB005).w
	beq.s      loc_008960
	cmpi.b     #$6, ($FFFFB005).w
	bcc.s      loc_008974

loc_008960:	; $008960
	moveq      #$6d, d7

sub_191C0:	; $008962
	move.l     (a0), d0
	beq.s      loc_00896A
	movea.l    d0, a1
	jsr        (a1)

loc_00896A:	; $00896A
	lea        $4a(a0), a0
	dbf        d7, sub_191C0

loc_008972:	; $008972
	rts

loc_008974:	; $008974
	moveq      #$3, d7
	bsr.s      sub_191C0
	moveq      #$59, d7
	bsr.s      sub_191DE
	moveq      #$f, d7
	bra.s      sub_191C0

sub_191DE:	; $008980
	move.l     (a0), d0
	beq.s      loc_00898E
	tst.b      $4(a0)
	bpl.s      loc_00898E
	jsr        $89e2(pc)

loc_00898E:	; $00898E
	lea        $4a(a0), a0
	dbf        d7, sub_191DE
	rts

MoveSprite:	; $008998
	move.w     $18(a0), d0
	ext.l      d0
	lsl.l      #$8, d0
	add.l      d0, $10(a0)
	move.w     $1a(a0), d0
	addi.w     #$38, $1a(a0)
	ext.l      d0
	lsl.l      #$8, d0
	add.l      d0, $14(a0)
	rts

MoveSprite2:	; $0089B8
	move.w     $18(a0), d0
	ext.l      d0
	lsl.l      #$8, d0
	add.l      d0, $10(a0)
	move.w     $1a(a0), d0
	ext.l      d0
	lsl.l      #$8, d0
	add.l      d0, $14(a0)
	rts

lete_Current_Sprite:	; $0089D2
	movea.l    a0, a1

lete_Referenced_Sprite:	; $0089D4
	moveq      #$11, d0
	moveq      #$0, d1

loc_0089D8:	; $0089D8
	move.l     d1, (a1)+
	dbf        d0, loc_0089D8
	move.w     d1, (a1)+
	rts

raw_Sprite:	; $0089E2
	lea        ($FFFFAC00).w, a1
	adda.w     $8(a0), a1
	cmpi.w     #$7e, (a1)
	bcc.s      loc_0089F6
	addq.w     #$2, (a1)
	adda.w     (a1), a1
	move.w     a0, (a1)

loc_0089F6:	; $0089F6
	rts

nimate_Sprite:	; $0089F8
	moveq      #$0, d0
	move.b     $20(a0), d0
	cmp.b      $21(a0), d0
	beq.s      loc_008A10
	move.b     d0, $21(a0)
	clr.b      $23(a0)
	clr.b      $24(a0)

loc_008A10:	; $008A10
	subq.b     #$1, $24(a0)
	bcc.s      loc_008A46
	add.w      d0, d0
	adda.w     (a1, d0.w), a1
	move.b     (a1), $24(a0)
	moveq      #$0, d1
	move.b     $23(a0), d1
	move.b     $1(a1, d1.w), d0
	bmi.s      loc_008A48

loc_008A2C:	; $008A2C
	move.b     d0, $22(a0)
	move.b     $2a(a0), d1
	andi.b     #$3, d1
	andi.b     #$fc, $4(a0)
	or.b       d1, $4(a0)
	addq.b     #$1, $23(a0)

loc_008A46:	; $008A46
	rts

loc_008A48:	; $008A48
	addq.b     #$1, d0
	bne.s      loc_008A58
	move.b     #$0, $23(a0)
	move.b     $1(a1), d0
	bra.s      loc_008A2C

loc_008A58:	; $008A58
	addq.b     #$1, d0
	bne.s      loc_008A6C
	move.b     $2(a1, d1.w), d0
	sub.b      d0, $23(a0)
	sub.b      d0, d1
	move.b     $1(a1, d1.w), d0
	bra.s      loc_008A2C

loc_008A6C:	; $008A6C
	addq.b     #$1, d0
	bne.s      loc_008A78
	move.b     $2(a1, d1.w), $20(a0)
	rts

loc_008A78:	; $008A78
	addq.b     #$1, d0
	bne.s      loc_008A8A
	addq.b     #$2, $5(a0)
	clr.b      $24(a0)
	addq.b     #$1, $23(a0)
	rts

loc_008A8A:	; $008A8A
	addq.b     #$1, d0
	bne.s      loc_008A96
	move.w     #$7f00, $10(a0)
	rts

loc_008A96:	; $008A96
	rts

nimate_SpriteIrregularDelay:	; $008A98
	moveq      #$0, d0
	move.b     $20(a0), d0
	cmp.b      $21(a0), d0
	beq.s      loc_008AB0
	move.b     d0, $21(a0)
	clr.b      $23(a0)
	clr.b      $24(a0)

loc_008AB0:	; $008AB0
	subq.b     #$1, $24(a0)
	bcc.s      loc_008AEA
	add.w      d0, d0
	adda.w     (a1, d0.w), a1
	moveq      #$0, d1
	move.b     $23(a0), d1
	add.w      d1, d1
	move.b     (a1, d1.w), d0
	bmi.s      loc_008AEC

loc_008ACA:	; $008ACA
	move.b     $1(a1, d1.w), $24(a0)
	move.b     d0, $22(a0)
	move.b     $2a(a0), d1
	andi.b     #$3, d1
	andi.b     #$fc, $4(a0)
	or.b       d1, $4(a0)
	addq.b     #$1, $23(a0)

loc_008AEA:	; $008AEA
	rts

loc_008AEC:	; $008AEC
	addq.b     #$1, d0
	bne.s      loc_008AFA
	move.b     #$0, $23(a0)
	move.b     (a1), d0
	bra.s      loc_008ACA

loc_008AFA:	; $008AFA
	addq.b     #$1, d0
	bne.s      loc_008B10
	move.b     $1(a1, d1.w), d0
	sub.b      d0, $23(a0)
	add.w      d0, d0
	sub.b      d0, d1
	move.b     (a1, d1.w), d0
	bra.s      loc_008ACA

loc_008B10:	; $008B10
	addq.b     #$1, d0
	bne.s      loc_008B1C
	move.b     $1(a1, d1.w), $20(a0)
	rts

loc_008B1C:	; $008B1C
	addq.b     #$1, d0
	bne.s      loc_008B2E
	addq.b     #$2, $5(a0)
	clr.b      $24(a0)
	addq.b     #$1, $23(a0)
	rts

loc_008B2E:	; $008B2E
	rts

Render_Sprites:	; $008B30
	tst.w      ($FFFFFFD8).w
	bne.w      Render_Sprites_CompetitionMode
	moveq      #$4f, d7
	moveq      #$0, d6
	lea        ($FFFFAC00).w, a5
	lea        ($FFFFEE80).w, a3
	lea        ($FFFFF800).w, a6
	tst.b      ($FFFFF711).w
	beq.s      loc_008B50
	nop

loc_008B50:	; $008B50
	tst.w      (a5)
	beq.w      Render_Sprites_NextLevel
	lea        $2(a5), a4

loc_008B5A:	; $008B5A
	movea.w    (a4)+, a0
	andi.b     #$7f, $4(a0)
	move.b     $4(a0), d6
	move.w     $10(a0), d0
	move.w     $14(a0), d1
	btst       #$6, d6
	bne.w      loc_008C4E
	btst       #$2, d6
	beq.s      loc_008BB8
	moveq      #$0, d2
	move.b     $7(a0), d2
	sub.w      (a3), d0
	move.w     d0, d3
	add.w      d2, d3
	bmi.s      Render_Sprites_NextObj
	move.w     d0, d3
	sub.w      d2, d3
	cmpi.w     #$140, d3
	bge.s      Render_Sprites_NextObj
	addi.w     #$80, d0
	sub.w      $4(a3), d1
	move.b     $6(a0), d2
	add.w      d2, d1
	and.w      ($FFFFEEAA).w, d1
	move.w     d2, d3
	add.w      d2, d2
	addi.w     #$e0, d2
	cmp.w      d2, d1
	bcc.s      Render_Sprites_NextObj
	addi.w     #$80, d1
	sub.w      d3, d1

loc_008BB8:	; $008BB8
	ori.b      #$80, $4(a0)
	tst.w      d7
	bmi.s      Render_Sprites_NextObj
	movea.l    $c(a0), a1
	moveq      #$0, d4
	btst       #$5, d6
	bne.s      loc_008BDE
	move.b     $22(a0), d4
	add.w      d4, d4
	adda.w     (a1, d4.w), a1
	move.w     (a1)+, d4
	subq.w     #$1, d4
	bmi.s      Render_Sprites_NextObj

loc_008BDE:	; $008BDE
	move.w     $a(a0), d5
	jsr        $8d62(pc)

Render_Sprites_NextObj:	; $008BE6
	subq.w     #$2, (a5)
	bne.w      loc_008B5A

Render_Sprites_NextLevel:	; $008BEC
	cmpa.l     #$ffffac00, a5
	bne.s      loc_008BFE
	cmpi.w     #$900, ($FFFFFE10).w
	bne.s      loc_008BFE
	nop

loc_008BFE:	; $008BFE
	lea        $80(a5), a5
	cmpa.l     #$ffffb000, a5
	bcs.w      loc_008B50
	move.w     d7, d6
	bmi.s      loc_008C1A
	moveq      #$0, d0

loc_008C12:	; $008C12
	move.w     d0, (a6)
	addq.w     #$8, a6
	dbf        d7, loc_008C12

loc_008C1A:	; $008C1A
	subi.w     #$4f, d6
	neg.w      d6
	move.b     d6, ($FFFFF62C).w
	tst.w      ($FFFFEF3A).w
	beq.s      loc_008C4C
	clr.w      ($FFFFEF3A).w
	lea        ($FFFFF7FC).w, a0
	move.w     #$7c0, d0
	moveq      #$4f, d1
	addq.w     #$8, a0
	cmp.w      (a0), d0
	dbeq       d1, $8c38
	bne.s      loc_008C4C
	move.w     #$1, $2(a0)
	clr.w      $a(a0)

loc_008C4C:	; $008C4C
	rts

loc_008C4E:	; $008C4E
	btst       #$2, d6
	bne.s      loc_008C98
	moveq      #$0, d2
	move.b     $7(a0), d2
	subi.w     #$80, d0
	move.w     d0, d3
	add.w      d2, d3
	bmi.w      Render_Sprites_NextObj
	move.w     d0, d3
	sub.w      d2, d3
	cmpi.w     #$140, d3
	bge.w      Render_Sprites_NextObj
	addi.w     #$80, d0
	move.b     $6(a0), d2
	subi.w     #$80, d1
	move.w     d1, d3
	add.w      d2, d3
	bmi.w      Render_Sprites_NextObj
	move.w     d1, d3
	sub.w      d2, d3
	cmpi.w     #$e0, d3
	bge.w      Render_Sprites_NextObj
	addi.w     #$80, d1
	bra.s      loc_008CDA

loc_008C98:	; $008C98
	moveq      #$0, d2
	move.b     $7(a0), d2
	sub.w      (a3), d0
	move.w     d0, d3
	add.w      d2, d3
	bmi.w      Render_Sprites_NextObj
	move.w     d0, d3
	sub.w      d2, d3
	cmpi.w     #$140, d3
	bge.w      Render_Sprites_NextObj
	addi.w     #$80, d0
	sub.w      $4(a3), d1
	move.b     $6(a0), d2
	add.w      d2, d1
	and.w      ($FFFFEEAA).w, d1
	move.w     d2, d3
	add.w      d2, d2
	addi.w     #$e0, d2
	cmp.w      d2, d1
	bcc.w      Render_Sprites_NextObj
	addi.w     #$80, d1
	sub.w      d3, d1

loc_008CDA:	; $008CDA
	ori.b      #$80, $4(a0)
	tst.w      d7
	bmi.w      Render_Sprites_NextObj
	move.w     $a(a0), d5
	movea.l    $c(a0), a2
	moveq      #$0, d4
	move.b     $22(a0), d4
	beq.s      loc_008D12
	add.w      d4, d4
	lea        (a2), a1
	adda.w     (a1, d4.w), a1
	move.w     (a1)+, d4
	subq.w     #$1, d4
	bmi.s      loc_008D12
	move.w     d6, d3
	jsr        $8e66(pc)
	move.w     d3, d6
	tst.w      d7
	bmi.w      Render_Sprites_NextObj

loc_008D12:	; $008D12
	move.w     $16(a0), d3
	subq.w     #$1, d3
	bcs.w      Render_Sprites_NextObj
	lea        $18(a0), a0
	move.w     (a0)+, d0
	move.w     (a0)+, d1
	btst       #$2, d6
	beq.s      loc_008D3C
	sub.w      (a3), d0
	addi.w     #$80, d0
	sub.w      $4(a3), d1
	addi.w     #$80, d1
	and.w      ($FFFFEEAA).w, d1

loc_008D3C:	; $008D3C
	addq.w     #$1, a0
	moveq      #$0, d4
	move.b     (a0)+, d4
	add.w      d4, d4
	lea        (a2), a1
	adda.w     (a1, d4.w), a1
	move.w     (a1)+, d4
	subq.w     #$1, d4
	bmi.s      loc_008D58
	move.w     d6, -(sp)
	jsr        $8e66(pc)
	move.w     (sp)+, d6

loc_008D58:	; $008D58
	tst.w      d7
	dbmi       d3, $8d20
	bra.w      Render_Sprites_NextObj

sub_195CE:	; $008D62
	lsr.b      #$1, d6
	bcs.s      loc_008D94
	lsr.b      #$1, d6
	bcs.w      loc_008E2E
	move.b     (a1)+, d2
	ext.w      d2
	add.w      d1, d2
	move.w     d2, (a6)+
	move.b     (a1)+, (a6)+
	addq.w     #$1, a6
	move.w     (a1)+, d2
	add.w      d5, d2
	move.w     d2, (a6)+
	move.w     (a1)+, d2
	add.w      d0, d2
	andi.w     #$1ff, d2
	bne.s      loc_008D8A
	addq.w     #$1, d2

loc_008D8A:	; $008D8A
	move.w     d2, (a6)+
	subq.w     #$1, d7
	dbmi       d4, $8d6c
	rts

loc_008D94:	; $008D94
	lsr.b      #$1, d6
	bcs.s      loc_008DDE
	move.b     (a1)+, d2
	ext.w      d2
	add.w      d1, d2
	move.w     d2, (a6)+
	move.b     (a1)+, d6
	move.b     d6, (a6)+
	addq.w     #$1, a6
	move.w     (a1)+, d2
	add.w      d5, d2
	eori.w     #$800, d2
	move.w     d2, (a6)+
	move.w     (a1)+, d2
	neg.w      d2
	move.b     $8dce(pc, d6.w), d6
	sub.w      d6, d2
	add.w      d0, d2
	andi.w     #$1ff, d2
	bne.s      loc_008DC4
	addq.w     #$1, d2

loc_008DC4:	; $008DC4
	move.w     d2, (a6)+
	subq.w     #$1, d7
	dbmi       d4, $8d98
	rts

yte_1963A:	; $008DCE
	dc.w $0808,$0808,$1010,$1010,$1818,$1818,$2020,$2020

loc_008DDE:	; $008DDE
	move.b     (a1)+, d2
	ext.w      d2
	neg.w      d2
	move.b     (a1), d6
	move.b     $8e1e(pc, d6.w), d6
	sub.w      d6, d2
	add.w      d1, d2
	move.w     d2, (a6)+
	move.b     (a1)+, d6
	move.b     d6, (a6)+
	addq.w     #$1, a6
	move.w     (a1)+, d2
	add.w      d5, d2
	eori.w     #$1800, d2
	move.w     d2, (a6)+
	move.w     (a1)+, d2
	neg.w      d2
	move.b     $8dce(pc, d6.w), d6
	sub.w      d6, d2
	add.w      d0, d2
	andi.w     #$1ff, d2
	bne.s      loc_008E14
	addq.w     #$1, d2

loc_008E14:	; $008E14
	move.w     d2, (a6)+
	subq.w     #$1, d7
	dbmi       d4, $8dde
	rts

yte_1968A:	; $008E1E
	dc.w $0810,$1820,$0810,$1820,$0810,$1820,$0810,$1820

loc_008E2E:	; $008E2E
	move.b     (a1)+, d2
	ext.w      d2
	neg.w      d2
	move.b     (a1)+, d6
	move.b     d6, $2(a6)
	move.b     $8e1e(pc, d6.w), d6
	sub.w      d6, d2
	add.w      d1, d2
	move.w     d2, (a6)+
	addq.w     #$2, a6
	move.w     (a1)+, d2
	add.w      d5, d2
	eori.w     #$1000, d2
	move.w     d2, (a6)+
	move.w     (a1)+, d2
	add.w      d0, d2
	andi.w     #$1ff, d2
	bne.s      loc_008E5C
	addq.w     #$1, d2

loc_008E5C:	; $008E5C
	move.w     d2, (a6)+
	subq.w     #$1, d7
	dbmi       d4, $8e2e
	rts

sub_196D2:	; $008E66
	lsr.b      #$1, d6
	bcs.s      loc_008EB8
	lsr.b      #$1, d6
	bcs.w      loc_008F92

loc_008E70:	; $008E70
	move.b     (a1)+, d2
	ext.w      d2
	add.w      d1, d2
	cmpi.w     #$60, d2
	bls.s      loc_008EB0
	cmpi.w     #$160, d2
	bcc.s      loc_008EB0
	move.w     d2, (a6)+
	move.b     (a1)+, (a6)+
	addq.w     #$1, a6
	move.w     (a1)+, d2
	add.w      d5, d2
	move.w     d2, (a6)+
	move.w     (a1)+, d2
	add.w      d0, d2
	cmpi.w     #$60, d2
	bls.s      loc_008EA8
	cmpi.w     #$1c0, d2
	bcc.s      loc_008EA8
	move.w     d2, (a6)+
	subq.w     #$1, d7
	dbmi       d4, $8e70
	rts

loc_008EA8:	; $008EA8
	subq.w     #$6, a6
	dbf        d4, loc_008E70
	rts

loc_008EB0:	; $008EB0
	addq.w     #$5, a1
	dbf        d4, loc_008E70
	rts

loc_008EB8:	; $008EB8
	lsr.b      #$1, d6
	bcs.s      loc_008F22

loc_008EBC:	; $008EBC
	move.b     (a1)+, d2
	ext.w      d2
	add.w      d1, d2
	cmpi.w     #$60, d2
	bls.s      loc_008F0A
	cmpi.w     #$160, d2
	bcc.s      loc_008F0A
	move.w     d2, (a6)+
	move.b     (a1)+, d6
	move.b     d6, (a6)+
	addq.w     #$1, a6
	move.w     (a1)+, d2
	add.w      d5, d2
	eori.w     #$800, d2
	move.w     d2, (a6)+
	move.w     (a1)+, d2
	neg.w      d2
	move.b     $8f12(pc, d6.w), d6
	sub.w      d6, d2
	add.w      d0, d2
	cmpi.w     #$60, d2
	bls.s      loc_008F02
	cmpi.w     #$1c0, d2
	bcc.s      loc_008F02
	move.w     d2, (a6)+
	subq.w     #$1, d7
	dbmi       d4, $8ebc
	rts

loc_008F02:	; $008F02
	subq.w     #$6, a6
	dbf        d4, loc_008EBC
	rts

loc_008F0A:	; $008F0A
	addq.w     #$5, a1
	dbf        d4, loc_008EBC
	rts

yte_1977E:	; $008F12
	dc.w $0808,$0808,$1010,$1010,$1818,$1818,$2020,$2020

loc_008F22:	; $008F22
	move.b     (a1)+, d2
	ext.w      d2
	neg.w      d2
	move.b     (a1), d6
	move.b     $8f82(pc, d6.w), d6
	sub.w      d6, d2
	add.w      d1, d2
	cmpi.w     #$60, d2
	bls.s      loc_008F7A
	cmpi.w     #$160, d2
	bcc.s      loc_008F7A
	move.w     d2, (a6)+
	move.b     (a1)+, d6
	move.b     d6, (a6)+
	addq.w     #$1, a6
	move.w     (a1)+, d2
	add.w      d5, d2
	eori.w     #$1800, d2
	move.w     d2, (a6)+
	move.w     (a1)+, d2
	neg.w      d2
	move.b     $8f12(pc, d6.w), d6
	sub.w      d6, d2
	add.w      d0, d2
	cmpi.w     #$60, d2
	bls.s      loc_008F72
	cmpi.w     #$1c0, d2
	bcc.s      loc_008F72
	move.w     d2, (a6)+
	subq.w     #$1, d7
	dbmi       d4, $8f22
	rts

loc_008F72:	; $008F72
	subq.w     #$6, a6
	dbf        d4, loc_008F22
	rts

loc_008F7A:	; $008F7A
	addq.w     #$5, a1
	dbf        d4, loc_008F22
	rts

yte_197EE:	; $008F82
	dc.w $0810,$1820,$0810,$1820,$0810,$1820,$0810,$1820

loc_008F92:	; $008F92
	move.b     (a1)+, d2
	ext.w      d2
	neg.w      d2
	move.b     (a1)+, d6
	move.b     d6, $2(a6)
	move.b     $8f82(pc, d6.w), d6
	sub.w      d6, d2
	add.w      d1, d2
	cmpi.w     #$60, d2
	bls.s      loc_008FE2
	cmpi.w     #$160, d2
	bcc.s      loc_008FE2
	move.w     d2, (a6)+
	addq.w     #$2, a6
	move.w     (a1)+, d2
	add.w      d5, d2
	eori.w     #$1000, d2
	move.w     d2, (a6)+
	move.w     (a1)+, d2
	add.w      d0, d2
	cmpi.w     #$60, d2
	bls.s      loc_008FDA
	cmpi.w     #$1c0, d2
	bcc.s      loc_008FDA
	move.w     d2, (a6)+
	subq.w     #$1, d7
	dbmi       d4, $8f92
	rts

loc_008FDA:	; $008FDA
	subq.w     #$6, a6
	dbf        d4, loc_008F92
	rts

loc_008FE2:	; $008FE2
	addq.w     #$4, a1
	dbf        d4, loc_008F92
	rts

Render_Sprites_CompetitionMode:	; $008FEA
	moveq      #$4d, d7
	moveq      #$0, d6
	lea        ($FFFFAC00).w, a5
	lea        ($FFFFEE80).w, a3
	lea        ($FFFFF810).w, a6
	tst.w      ($FFFFEF3C).w
	beq.s      loc_009006
	lea        ($ff7890).l, a6

loc_009006:	; $009006
	tst.b      ($FFFFF711).w
	beq.s      loc_00900E
	nop

loc_00900E:	; $00900E
	move.b     $1(a5), (a5)
	beq.w      loc_0090BA
	lea        $2(a5), a4

loc_00901A:	; $00901A
	movea.w    (a4)+, a0
	andi.b     #$7f, $4(a0)
	move.b     $4(a0), d6
	btst       #$4, d6
	bne.w      loc_0090B4
	move.w     $10(a0), d0
	move.w     $14(a0), d1
	btst       #$6, d6
	bne.w      loc_0091DA
	btst       #$2, d6
	beq.s      loc_009086
	moveq      #$0, d2
	sub.w      (a3), d0
	move.b     $7(a0), d2
	add.w      d2, d0
	and.w      ($FFFFEEA8).w, d0
	move.w     d2, d3
	add.w      d2, d2
	addi.w     #$140, d2
	cmp.w      d2, d0
	bcc.s      loc_0090B4
	addi.w     #$80, d0
	sub.w      d3, d0
	moveq      #$0, d2
	sub.w      $4(a3), d1
	move.b     $6(a0), d2
	add.w      d2, d1
	and.w      ($FFFFEEAA).w, d1
	move.w     d2, d3
	add.w      d2, d2
	addi.w     #$70, d2
	cmp.w      d2, d1
	bcc.s      loc_0090B4
	addi.w     #$80, d1
	sub.w      d3, d1

loc_009086:	; $009086
	ori.b      #$80, $4(a0)
	tst.w      d7
	bmi.s      loc_0090B4
	movea.l    $c(a0), a1
	moveq      #$0, d4
	btst       #$5, d6
	bne.s      loc_0090AC
	move.b     $22(a0), d4
	add.w      d4, d4
	adda.w     (a1, d4.w), a1
	move.w     (a1)+, d4
	subq.w     #$1, d4
	bmi.s      loc_0090B4

loc_0090AC:	; $0090AC
	move.w     $a(a0), d5
	jsr        $8d62(pc)

loc_0090B4:	; $0090B4
	subq.b     #$2, (a5)
	bne.w      loc_00901A

loc_0090BA:	; $0090BA
	lea        $80(a5), a5
	cmpa.l     #$ffffb000, a5
	bcs.w      loc_00900E
	tst.w      d7
	bmi.s      loc_0090D6
	moveq      #$0, d0

loc_0090CE:	; $0090CE
	move.w     d0, (a6)
	addq.w     #$8, a6
	dbf        d7, loc_0090CE

loc_0090D6:	; $0090D6
	move.l     ($FFFFAD02).w, d0
	cmpi.l     #$b000b04a, d0
	bne.s      loc_0090E8
	swap       d0
	move.l     d0, ($FFFFAD02).w

loc_0090E8:	; $0090E8
	moveq      #$4f, d7
	lea        ($FFFFAC00).w, a5
	lea        ($FFFFEE68).w, a3
	lea        ($ff7b00).l, a6
	tst.w      ($FFFFEF3C).w
	beq.s      loc_009104
	lea        ($ff7d80).l, a6

loc_009104:	; $009104
	tst.b      ($FFFFF711).w
	beq.s      loc_00910C
	nop

loc_00910C:	; $00910C
	tst.b      $1(a5)
	beq.w      loc_0091B8
	lea        $2(a5), a4

loc_009118:	; $009118
	movea.w    (a4)+, a0
	move.b     $4(a0), d6
	btst       #$3, d6
	bne.w      loc_0091B0
	move.w     $10(a0), d0
	move.w     $14(a0), d1
	btst       #$6, d6
	bne.w      loc_0092A6
	btst       #$2, d6
	beq.s      loc_00917E
	moveq      #$0, d2
	sub.w      (a3), d0
	move.b     $7(a0), d2
	add.w      d2, d0
	and.w      ($FFFFEEA8).w, d0
	move.w     d2, d3
	add.w      d2, d2
	addi.w     #$140, d2
	cmp.w      d2, d0
	bcc.s      loc_0091B0
	addi.w     #$80, d0
	sub.w      d3, d0
	moveq      #$0, d2
	sub.w      $4(a3), d1
	move.b     $6(a0), d2
	add.w      d2, d1
	and.w      ($FFFFEEAA).w, d1
	move.w     d2, d3
	add.w      d2, d2
	addi.w     #$70, d2
	cmp.w      d2, d1
	bcc.s      loc_0091B0
	addi.w     #$80, d1
	sub.w      d3, d1

loc_00917E:	; $00917E
	addi.w     #$70, d1
	ori.b      #$80, $4(a0)
	tst.w      d7
	bmi.s      loc_0091B0
	movea.l    $c(a0), a1
	moveq      #$0, d4
	btst       #$5, d6
	bne.s      loc_0091A8
	move.b     $22(a0), d4
	add.w      d4, d4
	adda.w     (a1, d4.w), a1
	move.w     (a1)+, d4
	subq.w     #$1, d4
	bmi.s      loc_0091B0

loc_0091A8:	; $0091A8
	move.w     $a(a0), d5
	jsr        $8d62(pc)

loc_0091B0:	; $0091B0
	subq.b     #$2, $1(a5)
	bne.w      loc_009118

loc_0091B8:	; $0091B8
	lea        $80(a5), a5
	cmpa.l     #$ffffb000, a5
	bcs.w      loc_00910C
	tst.w      d7
	bmi.s      loc_0091D4
	moveq      #$0, d0

loc_0091CC:	; $0091CC
	move.w     d0, (a6)
	addq.w     #$8, a6
	dbf        d7, loc_0091CC

loc_0091D4:	; $0091D4
	st         ($FFFFEF3E).w
	rts

loc_0091DA:	; $0091DA
	moveq      #$0, d2
	sub.w      (a3), d0
	move.b     $7(a0), d2
	add.w      d2, d0
	and.w      ($FFFFEEA8).w, d0
	move.w     d2, d3
	add.w      d2, d2
	addi.w     #$140, d2
	cmp.w      d2, d0
	bcc.w      loc_0090B4
	addi.w     #$80, d0
	sub.w      d3, d0
	moveq      #$0, d2
	sub.w      $4(a3), d1
	move.b     $6(a0), d2
	add.w      d2, d1
	and.w      ($FFFFEEAA).w, d1
	move.w     d2, d3
	add.w      d2, d2
	addi.w     #$70, d2
	cmp.w      d2, d1
	bcc.w      loc_0090B4
	addi.w     #$80, d1
	sub.w      d3, d1
	ori.b      #$80, $4(a0)
	tst.w      d7
	bmi.w      loc_0090B4
	move.w     $a(a0), d5
	movea.l    $c(a0), a2
	moveq      #$0, d4
	move.b     $22(a0), d4
	beq.s      loc_009258
	add.w      d4, d4
	lea        (a2), a1
	adda.w     (a1, d4.w), a1
	move.w     (a1)+, d4
	subq.w     #$1, d4
	bmi.s      loc_009258
	move.w     d6, d3
	jsr        $8e66(pc)
	move.w     d3, d6
	tst.w      d7
	bmi.w      loc_0090B4

loc_009258:	; $009258
	move.w     $16(a0), d3
	subq.w     #$1, d3
	bcs.w      loc_0090B4
	lea        $18(a0), a0
	move.w     (a0)+, d0
	sub.w      (a3), d0
	addi.w     #$80, d0
	and.w      ($FFFFEEA8).w, d0
	move.w     (a0)+, d1
	sub.w      $4(a3), d1
	addi.w     #$80, d1
	and.w      ($FFFFEEAA).w, d1
	addq.w     #$1, a0
	moveq      #$0, d4
	move.b     (a0)+, d4
	add.w      d4, d4
	lea        (a2), a1
	adda.w     (a1, d4.w), a1
	move.w     (a1)+, d4
	subq.w     #$1, d4
	bmi.s      loc_00929C
	move.w     d6, -(sp)
	jsr        $8e66(pc)
	move.w     (sp)+, d6

loc_00929C:	; $00929C
	tst.w      d7
	dbmi       d3, $9266
	bra.w      loc_0090B4

loc_0092A6:	; $0092A6
	moveq      #$0, d2
	sub.w      (a3), d0
	move.b     $7(a0), d2
	add.w      d2, d0
	and.w      ($FFFFEEA8).w, d0
	move.w     d2, d3
	add.w      d2, d2
	addi.w     #$140, d2
	cmp.w      d2, d0
	bcc.w      loc_0091B0
	addi.w     #$80, d0
	sub.w      d3, d0
	moveq      #$0, d2
	sub.w      $4(a3), d1
	move.b     $6(a0), d2
	add.w      d2, d1
	and.w      ($FFFFEEAA).w, d1
	move.w     d2, d3
	add.w      d2, d2
	addi.w     #$70, d2
	cmp.w      d2, d1
	bcc.w      loc_0091B0
	addi.w     #$f0, d1
	sub.w      d3, d1
	ori.b      #$80, $4(a0)
	tst.w      d7
	bmi.w      loc_0091B0
	move.w     $a(a0), d5
	movea.l    $c(a0), a2
	moveq      #$0, d4
	move.b     $22(a0), d4
	beq.s      loc_009324
	add.w      d4, d4
	lea        (a2), a1
	adda.w     (a1, d4.w), a1
	move.w     (a1)+, d4
	subq.w     #$1, d4
	bmi.s      loc_009324
	move.w     d6, d3
	jsr        $8e66(pc)
	move.w     d3, d6
	tst.w      d7
	bmi.w      loc_0091B0

loc_009324:	; $009324
	move.w     $16(a0), d3
	subq.w     #$1, d3
	bcs.w      loc_0091B0
	lea        $18(a0), a0
	move.w     (a0)+, d0
	sub.w      (a3), d0
	addi.w     #$80, d0
	and.w      ($FFFFEEA8).w, d0
	move.w     (a0)+, d1
	sub.w      $4(a3), d1
	addi.w     #$80, d1
	and.w      ($FFFFEEAA).w, d1
	addi.w     #$70, d1
	addq.w     #$1, a0
	moveq      #$0, d4
	move.b     (a0)+, d4
	add.w      d4, d4
	lea        (a2), a1
	adda.w     (a1, d4.w), a1
	move.w     (a1)+, d4
	subq.w     #$1, d4
	bmi.s      loc_00936C
	move.w     d6, -(sp)
	jsr        $8e66(pc)
	move.w     (sp)+, d6

loc_00936C:	; $00936C
	tst.w      d7
	dbmi       d3, $9332
	bra.w      loc_0091B0

Sprite_OnScreen_Test:	; $009376
	move.w     $10(a0), d0
	andi.w     #$ff80, d0
	sub.w      ($FFFFF7DA).w, d0
	cmpi.w     #$280, d0
	bhi.w      loc_00938E
	bra.w      raw_Sprite

loc_00938E:	; $00938E
	move.w     $48(a0), d0
	beq.s      loc_00939A
	movea.w    d0, a2
	bclr       #$7, (a2)

loc_00939A:	; $00939A
	bra.w      lete_Current_Sprite

Sprite_OnScreen_Test2:	; $00939E
	andi.w     #$ff80, d0
	sub.w      ($FFFFF7DA).w, d0
	cmpi.w     #$280, d0
	bhi.w      loc_0093B2
	bra.w      raw_Sprite

loc_0093B2:	; $0093B2
	move.w     $48(a0), d0
	beq.s      loc_0093BE
	movea.w    d0, a2
	bclr       #$7, (a2)

loc_0093BE:	; $0093BE
	bra.w      lete_Current_Sprite

lete_Sprite_If_Not_In_Range:	; $0093C2
	move.w     $10(a0), d0
	andi.w     #$ff80, d0
	sub.w      ($FFFFF7DA).w, d0
	cmpi.w     #$280, d0
	bhi.w      loc_0093D8
	rts

loc_0093D8:	; $0093D8
	move.w     $48(a0), d0
	beq.s      loc_0093E4
	movea.w    d0, a2
	bclr       #$7, (a2)

loc_0093E4:	; $0093E4
	bra.w      lete_Current_Sprite
	tst.w      ($FFFFFFD8).w
	bne.s      loc_009416
	move.w     $10(a0), d0
	andi.w     #$ff80, d0
	sub.w      ($FFFFF7DA).w, d0
	cmpi.w     #$280, d0
	bhi.w      loc_009406
	bra.w      raw_Sprite

loc_009406:	; $009406
	move.w     $48(a0), d0
	beq.s      loc_009412
	movea.w    d0, a2
	bclr       #$7, (a2)

loc_009412:	; $009412
	bra.w      lete_Current_Sprite

loc_009416:	; $009416
	move.w     $10(a0), d0
	andi.w     #$ff00, d0
	move.w     d0, d1
	sub.w      ($FFFFF7DA).w, d0
	cmpi.w     #$300, d0
	bhi.w      loc_009430
	bra.w      raw_Sprite

loc_009430:	; $009430
	sub.w      ($FFFFF7DC).w, d1
	cmpi.w     #$300, d1
	bhi.w      loc_009440
	bra.w      raw_Sprite

loc_009440:	; $009440
	move.w     $48(a0), d0
	beq.s      loc_00944C
	movea.w    d0, a2
	bclr       #$7, (a2)

loc_00944C:	; $00944C
	bra.w      lete_Current_Sprite

Sprite_CheckDeleteTouch3:	; $009450
	move.w     $10(a0), d0
	andi.w     #$ff80, d0
	sub.w      ($FFFFF7DA).w, d0
	cmpi.w     #$280, d0
	bhi.w      loc_009468
	bra.w      raw_Sprite

loc_009468:	; $009468
	move.w     $48(a0), d0
	beq.s      loc_009474
	movea.w    d0, a2
	bclr       #$7, (a2)

loc_009474:	; $009474
	bra.w      lete_Current_Sprite
	lea        ($FFFFB0DE).w, a1
	moveq      #$59, d0

Load_Sprites:	; $00947E
	bra.s      loc_009490

llocateObjectAfterCurrent:	; $009480
	movea.l    a0, a1
	move.w     #$cae2, d0
	sub.w      a0, d0
	lsr.w      #$6, d0
	move.b     $949c(pc, d0.w), d0
	bmi.s      loc_00949A

loc_009490:	; $009490
	lea        $4a(a1), a1
	tst.l      (a1)
	dbeq       d0, $9490

loc_00949A:	; $00949A
	rts
	dc.w $FF00,$0102,$0304,$0505,$0607,$0809,$0A0B,$0B0C
	dc.w $0D0E,$0F10,$1112,$1213,$1415,$1617,$1818,$191A
	dc.w $1B1C,$1D1E,$1E1F,$2021,$2223,$2425,$2526,$2728
	dc.w $292A,$2B2B,$2C2D,$2E2F,$3031,$3232,$3334,$3536
	dc.w $3738,$3839,$3A3B,$3C3D,$3E3E,$3F40,$4142,$4344
	dc.w $4545,$4647,$4849,$4A4B,$4B4C,$4D4E,$4F50,$5152
	dc.w $5253,$5455,$5657,$5858,$317C,$0007,$0016,$4EBA
	dc.w $0082,$E999,$43E8,$0018,$3428,$0010,$0442,$0038
	dc.w $3628,$0014,$7800,$7A06,$32C2,$32C3,$5249,$E999
	dc.w $3001,$0240,$000F,$6702,$7801,$D044,$12C0,$5042
	dc.w $51CD,$FFE6,$4E75,$3268,$0048,$3029,$0032,$672A
	dc.w $4A28,$0004,$6B0C,$5369,$0030,$584F,$4EF9,$0000
	dc.w $89D2,$B028,$0028,$6528,$303C,$FFE0,$4A28,$0005
	dc.w $6702,$4440,$D068,$0010,$6012,$7210,$3028,$0010
	dc.w $B068,$0046,$6706,$6D02,$4441,$D041,$3140,$0010
	dc.w $4E75,$42B8,$EF40,$43FA,$0054,$740F,$E258,$6504
	dc.w $5749,$600E,$45F8,$EF44,$0640,$0000,$C509,$C509
	dc.w $C509,$51CA,$FFE8,$2238,$EF40,$4E75,$0327,$6801
	dc.w $6384,$0081,$9200,$4096,$0020,$4800,$1024,$0005
	dc.w $1200,$0256,$0001,$2800,$0064,$0000,$3200,$0016
	dc.w $0000,$0800,$0004,$0000,$0200,$0001,$4E75

SpecialStage_Results:	; $0095EA
	dc.w $70E1,$4EB9
	dc.w $0000,$1580	; ori.b      #$80, d0
	move       #$2700, sr
	move.w     ($FFFFF60E).w, d0
	andi.b     #$bf, d0
	move.w     d0, ($c00004).l
	jsr        ($13fc).l
	lea        ($c00004).l, a6
	move.w     #$8004, (a6)
	move.w     #$8230, (a6)
	move.w     #$8407, (a6)
	move.w     #$8b00, (a6)
	move.w     #$8c81, (a6)
	move.w     #$9011, (a6)
	lea        ($FFFFAC00).w, a1
	moveq      #$0, d0
	move.w     #$ff, d1

loc_009632:	; $009632
	move.l     d0, (a1)+
	dbf        d1, loc_009632
	lea        ($FFFFB000).w, a1
	moveq      #$0, d0
	move.w     #$7ff, d1

loc_009642:	; $009642
	move.l     d0, (a1)+
	dbf        d1, loc_009642
	clr.w      ($FFFFFB00).w
	move.l     #$fffffb00, ($FFFFFBFC).w
	clr.w      ($FFFFFFD8).w
	clr.w      ($FFFFF100).w
	clr.w      ($FFFFEEA6).w
	clr.b      ($FFFFFE1E).w
	lea        $9fb2(pc), a0
	dc.w $23FC,$5780,$0003,$00C0,$0004	; move.l     #$57800003, ($c00004).l
	jsr        ($17e2).l
	lea        ($6077c).l, a1
	move.w     #$a400, d2
	jsr        ($1cfa).l
	lea        ($5ffe4).l, a1
	cmpi.w     #$1, ($FFFFFF08).w
	bls.s      loc_0096B6
	lea        ($6050a).l, a1
	cmpi.w     #$3, ($FFFFFF08).w
	beq.s      loc_0096B6
	lea        ($60276).l, a1
	tst.b      ($FFFFFFF8).w
	bpl.s      loc_0096B6
	lea        ($603c8).l, a1

loc_0096B6:	; $0096B6
	move.w     #$b000, d2
	jsr        ($1cfa).l
	lea        ($60c42).l, a1
	move.w     #$20, d2
	jsr        ($1cfa).l
	dc.w $43FA,$0B1C,$343C,$0020,$4EB9,$0000,$1CFA
	move.l     #$95e8, ($FFFFEF44).w

loc_0096E6:	; $0096E6
	move.b     #$1e, ($FFFFF62A).w
	jsr        ($1e42).l
	jsr        ($1f40).l
	jsr        ($19a8).l
	jsr        ($1d50).l
	tst.b      ($FFFFFF60).w
	bne.s      loc_0096E6
	tst.l      ($FFFFF680).w
	bne.s      loc_0096E6
	jsr        ($a7fc).l
	move.b     #$1, ($FFFFFE1F).w
	lea        $9784(pc), a0
	lea        ($FFFFFC00).w, a1
	moveq      #$1f, d0

loc_009726:	; $009726
	move.l     (a0)+, (a1)+
	dbf        d0, loc_009726
	cmpi.w     #$3, ($FFFFFF08).w
	bne.s      loc_009742
	move.l     #$84e040c, ($FFFFFC04).w
	move.w     #$206, ($FFFFFC08).w

loc_009742:	; $009742
	jsr        ($88d4).l
	move.l     #$9804, ($FFFFB128).w
	move.w     ($FFFFF60E).w, d0
	ori.b      #$40, d0
	move.w     d0, ($c00004).l

loc_00975E:	; $00975E
	move.b     #$8, ($FFFFF62A).w
	jsr        ($1f40).l
	addq.w     #$1, ($FFFFFE04).w
	jsr        ($8940).l
	jsr        ($8b30).l
	cmpi.b     #$8, ($FFFFF600).w
	beq.s      loc_00975E
	rts

Pal_Results:	; $009784
	dc.w $0EEE,$0EEE,$0E66,$0C42,$0822,$0080,$000E,$0008
	dc.w $00AE,$008E,$08AE,$046A,$0ECC,$0CAA,$0866,$0222
	dc.w $0EEE,$0E8A,$0E66,$0C42,$0822,$0000,$0000,$0000
	dc.w $0000,$0000,$0000,$0EEE,$0ECA,$0A86,$0A64,$0424
	dc.w $0EEE,$0000,$00CE,$006C,$024C,$0000,$0000,$0000
	dc.w $0C6E,$080A,$0608,$0EEE,$00E8,$0080,$0040,$0000
	dc.w $0EEE,$00E0,$0000,$0000,$0000,$06E6,$0000,$0000
	dc.w $0000,$0000,$0000,$0000,$00C0,$00A0,$0080,$0044

Obj_SpecialStage_Results:	; $009804
	moveq      #$0, d0
	move.b     $5(a0), d0
	move.w     $9812(pc, d0.w), d1
	jmp        $9812(pc, d1.w)

SpecialStage_Results_Index:	; $009812
	dc.w $000C,$006E,$00DA,$00EA,$014A,$0196
	lea        $4a(a0), a1
	lea        $99bc(pc), a2
	moveq      #$11, d1

loc_009828:	; $009828
	move.l     (a2)+, (a1)
	move.w     (a2)+, $46(a1)
	move.w     (a2)+, $10(a1)
	move.w     (a2)+, $14(a1)
	move.b     (a2)+, $22(a1)
	move.b     (a2)+, $7(a1)
	move.b     #$40, $4(a1)
	move.l     #$9c92, $c(a1)
	move.w     a0, $48(a1)
	lea        $4a(a1), a1
	dbf        d1, loc_009828
	move.w     ($FFFFE43A).w, d0
	mulu.w     #$a, d0
	move.w     d0, ($FFFFF7D4).w
	clr.w      ($FFFFF7D2).w
	tst.w      ($FFFFE442).w
	bne.s      loc_009874
	move.w     #$1388, ($FFFFF7D2).w

loc_009874:	; $009874
	move.w     #$168, $2e(a0)
	addq.b     #$2, $5(a0)
	rts
	tst.w      $2e(a0)
	beq.s      loc_00989A
	subq.w     #$1, $2e(a0)
	cmpi.w     #$121, $2e(a0)
	bne.s      loc_0098D8
	moveq      #$29, d0
	jmp        ($1580).l

loc_00989A:	; $00989A
	moveq      #$0, d0
	tst.w      ($FFFFF7D2).w
	beq.s      loc_0098AC
	addi.w     #$a, d0
	subi.w     #$a, ($FFFFF7D2).w

loc_0098AC:	; $0098AC
	tst.w      ($FFFFF7D4).w
	beq.s      loc_0098BC
	addi.w     #$a, d0
	subi.w     #$a, ($FFFFF7D4).w

loc_0098BC:	; $0098BC
	tst.w      d0
	beq.s      loc_0098DA
	jsr        ($a636).l
	move.w     ($FFFFFE04).w, d0
	andi.w     #$3, d0
	bne.s      loc_0098D8
	moveq      #$5b, d0
	jmp        ($15a8).l

loc_0098D8:	; $0098D8
	rts

loc_0098DA:	; $0098DA
	moveq      #-80, d0
	jsr        ($15a8).l
	move.w     #$78, $2e(a0)
	addq.b     #$2, $5(a0)
	tst.w      $2e(a0)
	beq.s      loc_0098F8
	subq.w     #$1, $2e(a0)
	rts

loc_0098F8:	; $0098F8
	addq.b     #$2, $5(a0)
	tst.w      $2e(a0)
	beq.s      loc_009908
	subq.w     #$1, $2e(a0)
	rts

loc_009908:	; $009908
	cmpi.w     #$1, ($FFFFFF08).w
	bhi.s      loc_00994A
	tst.w      ($FFFFE438).w
	bne.s      loc_00994A
	cmpi.b     #$7, ($FFFFFFB1).w
	bcs.s      loc_00994A
	lea        ($FFFFB57E).w, a1
	moveq      #$4, d0

loc_009924:	; $009924
	move.l     #$9c38, (a1)
	lea        $4a(a1), a1
	dbf        d0, loc_009924
	move.w     #$4, ($FFFFB640).w
	move.w     #$4, ($FFFFB6D4).w
	move.w     #$5, $30(a0)
	addq.b     #$2, $5(a0)
	rts

loc_00994A:	; $00994A
	move.b     ($FFFFF605).w, d0
	andi.w     #$f0, d0
	beq.s      loc_00995A
	move.b     #$0, ($FFFFF600).w

loc_00995A:	; $00995A
	rts
	tst.w      $30(a0)
	bne.s      loc_0099A6
	lea        ($FFFFB57E).w, a1
	lea        $9a94(pc), a2
	moveq      #$4, d1

loc_00996C:	; $00996C
	move.l     (a2)+, (a1)
	move.w     (a2)+, $46(a1)
	move.w     (a2)+, $10(a1)
	move.w     (a2)+, $14(a1)
	move.b     (a2)+, $22(a1)
	move.b     (a2)+, $7(a1)
	move.b     #$40, $4(a1)
	move.l     #$9c92, $c(a1)
	move.w     a0, $48(a1)
	lea        $4a(a1), a1
	dbf        d1, loc_00996C
	move.w     #$f0, $2e(a0)
	addq.b     #$2, $5(a0)

loc_0099A6:	; $0099A6
	rts
	tst.w      $2e(a0)
	beq.s      loc_0099B4
	subq.w     #$1, $2e(a0)
	rts

loc_0099B4:	; $0099B4
	move.b     #$0, ($FFFFF600).w
	rts

ObjDat2_2D5F0:	; $0099BC
	dc.w $0000,$9AD0,$0120,$04E0,$0100,$1760,$0000,$9AD0
	dc.w $00C0,$04C0,$0118,$1858,$0000,$9ADA,$0178,$0578
	dc.w $0118,$0140,$0000,$9AD0,$00C0,$0500,$0128,$1940
	dc.w $0000,$9AE4,$0178,$05B8,$0128,$0140,$0000,$9AF6
	dc.w $00C0,$0540,$0138,$1A48,$0000,$9B0E,$0120,$0120
	dc.w $00D0,$1B00,$0000,$9B0E,$0110,$0110,$00E8,$1C01
	dc.w $0000,$9B0E,$0130,$0130,$00E8,$1D02,$0000,$9B0E
	dc.w $0100,$0100,$00D0,$1E03,$0000,$9B0E,$0140,$0140
	dc.w $00D0,$1F04,$0000,$9B0E,$00F0,$00F0,$00E8,$2005
	dc.w $0000,$9B0E,$0150,$0150,$00E8,$2106,$0000,$9B32
	dc.w $0120,$0460,$00B8,$2260,$0000,$9B3C,$0120,$03E0
	dc.w $00B0,$1348,$0000,$9BA4,$0120,$0460,$00C8,$2464
	dc.w $0000,$9BC6,$0114,$03D4,$0098,$2520,$0000,$9BEE
	dc.w $0118,$0458,$00B0,$2610

ObjDat2_2D6D4:	; $009A94
	dc.w $0000,$9AD0,$0120,$0420,$0098,$2760,$0000,$9AD0
	dc.w $0100,$0400,$0098,$1348,$0000,$9AD0,$00C0,$0440
	dc.w $00B0,$2820,$0000,$9AD0,$00E8,$0468,$00B0,$1250
	dc.w $0000,$9AD0,$0138,$04B8,$00B0,$1348,$4EBA,$FA70
	dc.w $4EF9,$0000,$89E2,$4EBA,$FA66,$3038,$F7D4,$6008
	dc.w $4EBA,$FA5C,$3038,$F7D2,$4EBA,$FA16,$4EF9,$0000
	dc.w $89E2,$0C78,$0032,$E43A,$6000,$0166,$6500,$0162
	dc.w $4EBA,$FA3C,$4EF9,$0000,$89E2,$4E75,$43F8,$FFB2
	dc.w $7000,$1028,$0007,$4A31,$0000,$6700,$0144,$0838
	dc.w $0000,$FE05,$6706,$4EF9,$0000,$89E2,$4E75,$4A78
	dc.w $E438,$6700,$012C,$6094,$4A78,$E438
	bne.w      loc_009C64
	jsr        $9c6a(pc)
	add.w      d0, $10(a0)
	add.w      d0, $46(a0)
	add.b      d1, $22(a0)
	cmpi.b     #$7, ($FFFFFFB1).w
	bcs.s      loc_009B68
	subi.w     #$10, $10(a0)
	subi.w     #$10, $46(a0)

loc_009B68:	; $009B68
	lea        ($9ad0).l, a1
	move.l     a1, (a0)
	jmp        (a1)
	tst.w      ($FFFFE438).w
	bne.w      loc_009C64
	jsr        $9c6a(pc)
	sub.w      d0, $10(a0)
	sub.w      d0, $46(a0)
	cmpi.b     #$7, ($FFFFFFB1).w
	bcs.s      loc_009B9A
	subi.w     #$10, $10(a0)
	subi.w     #$10, $46(a0)

loc_009B9A:	; $009B9A
	lea        ($9ad0).l, a1
	move.l     a1, (a0)
	jmp        (a1)
	tst.w      ($FFFFE438).w
	bne.w      loc_009C64
	cmpi.b     #$7, ($FFFFFFB1).w
	bcs.s      loc_009BBC
	subq.w     #$8, $10(a0)
	subq.w     #$8, $46(a0)

loc_009BBC:	; $009BBC
	lea        ($9ad0).l, a1
	move.l     a1, (a0)
	jmp        (a1)
	tst.w      ($FFFFE438).w
	bne.w      loc_009C64
	cmpi.b     #$7, ($FFFFFFB1).w
	bcs.w      loc_009C64
	jsr        $9c6a(pc)
	sub.w      d0, $10(a0)
	sub.w      d0, $46(a0)
	lea        ($9ad0).l, a1
	move.l     a1, (a0)
	jmp        (a1)
	tst.w      ($FFFFE438).w
	bne.w      loc_009C64
	cmpi.b     #$7, ($FFFFFFB1).w
	bcs.s      loc_009C64
	bra.w      $9ad0
	move.l     #$9c92, $c(a0)
	move.w     #$17c, $10(a0)
	move.w     #$14c, $14(a0)
	move.w     ($FFFFFF08).w, d0
	subq.w     #$1, d0
	bcc.s      loc_009C20
	moveq      #$0, d0

loc_009C20:	; $009C20
	addi.w     #$29, d0
	move.b     d0, $22(a0)
	btst       #$3, ($FFFFFE05).w
	beq.s      loc_009C36
	jmp        ($89e2).l

loc_009C36:	; $009C36
	rts
	tst.w      $2e(a0)
	beq.s      loc_009C44
	subq.w     #$1, $2e(a0)
	bra.s      loc_009C5E

loc_009C44:	; $009C44
	tst.b      $4(a0)
	bmi.s      loc_009C58
	movea.w    $48(a0), a1
	subq.w     #$1, $30(a1)
	jmp        ($89d2).l

loc_009C58:	; $009C58
	addi.w     #$20, $10(a0)

loc_009C5E:	; $009C5E
	jmp        ($89e2).l

loc_009C64:	; $009C64
	jmp        ($89d2).l

sub_2D8A4:	; $009C6A
	moveq      #$0, d0
	moveq      #$0, d1
	cmpi.w     #$1, ($FFFFFF08).w
	bls.s      loc_009C90
	moveq      #-24, d0
	moveq      #$3, d1
	cmpi.w     #$3, ($FFFFFF08).w
	beq.s      loc_009C90
	moveq      #$0, d0
	moveq      #$1, d1
	tst.b      ($FFFFFFF8).w
	bpl.s      loc_009C90
	moveq      #$4, d0
	moveq      #$2, d1

loc_009C90:	; $009C90
	rts
	dc.w $0058,$005A,$0062,$006A,$0072,$007A,$0082,$008A
	dc.w $0092,$009A,$00A2,$00AA,$00BE,$00D2,$00DA,$00E2
	dc.w $00F0,$0116,$012A,$013E,$015E,$0172,$0180,$019A
	dc.w $01BA,$01D4,$01E8,$01FC,$0204,$020C,$0214,$021C
	dc.w $0224,$022C,$0234,$0266,$0280,$02BE,$02CC,$02D4
	dc.w $02FA,$0308,$0310,$0318,$0000,$0001,$0001,$A520
	dc.w $0000,$0001,$0001,$A522,$0000,$0001,$0001,$A524
	dc.w $0000,$0001,$0001,$A526,$0000,$0001,$0001,$A528
	dc.w $0000,$0001,$0001,$A52A,$0000,$0001,$0001,$A52C
	dc.w $0000,$0001,$0001,$A52E,$0000,$0001,$0001,$A530
	dc.w $0000,$0001,$0001,$A532,$0000,$0003,$0001,$A544
	dc.w $0000,$000D,$A542,$0008,$F606,$8534,$0024,$0003
	dc.w $000D,$A53A,$0000,$0001,$A6CA,$0020,$F606,$8534
	dc.w $0024,$0001,$000D,$A6D2,$0000,$0001,$000D,$A6DA
	dc.w $0000,$0002,$1009,$854A,$0000,$000F,$8570,$0011
	dc.w $0006,$0005,$8560,$0000,$0005,$8554,$0010,$0005
	dc.w $855C,$0020,$0005,$8558,$0030,$0005,$8564,$0040
	dc.w $000D,$8550,$0050,$0003,$0005,$8550,$0000,$0005
	dc.w $8558,$0010,$0005,$8560,$001E,$0003,$000D,$8580
	dc.w $0000,$000D,$8588,$0020,$0005,$8590,$0040,$0005
	dc.w $0005,$6005,$FFD8,$0005,$601F,$FFE8,$0005,$601F
	dc.w $FFF8,$0005,$6017,$0008,$0005,$6037,$0018,$0003
	dc.w $000D,$8580,$0006,$000D,$8588,$0026,$0001,$8590
	dc.w $0046,$0002,$000D,$8580,$0001,$000D,$8588,$0021
	dc.w $0004,$000D,$8580,$0004,$000D,$8588,$0024,$000D
	dc.w $8590,$0044,$0009,$8598,$0064,$0005,$000D,$66CA
	dc.w $FFA0,$0001,$66E2,$FFC0,$0009,$26E4,$0028,$000D
	dc.w $26EA,$0040,$F606,$0534,$FFC4,$0004,$000D,$66D2
	dc.w $0000,$000D,$653A,$0028,$0001,$66CA,$0048,$F606
	dc.w $0534,$004C,$0003,$000D,$6059,$0000,$0009,$6061
	dc.w $0020,$F606,$0534,$0034,$0003,$000D,$6067,$0000
	dc.w $000D,$606F,$0020,$F606,$0534,$003C,$0001,$F805
	dc.w $4049,$FFF8,$0001,$F805,$4045,$FFF8,$0001,$F805
	dc.w $404D,$FFF8,$0001,$F805,$2045,$FFF8,$0001,$F805
	dc.w $0055,$FFF8,$0001,$F805,$0051,$FFF8,$0001,$F805
	dc.w $2049,$FFF8,$0008,$0005,$6011,$FFBC,$0005,$6001
	dc.w $FFCC,$0005,$601B,$FFDC,$0005,$600D,$FFEC,$0005
	dc.w $601F,$0004,$0005,$602F,$0014,$0005,$600D,$0024
	dc.w $0005,$6023,$0034,$0004,$0005,$6015,$0000,$0005
	dc.w $602B,$0010,$0005,$603B,$0020,$0005,$6001,$0038
	dc.w $000A,$0005,$6033,$FFAC,$0005,$601F,$FFBC,$0005
	dc.w $602B,$FFCC,$0005,$601B,$FFE4,$0005,$6001,$FFF4
	dc.w $0005,$6009,$0004,$0005,$600D,$0014,$0001,$6015
	dc.w $002C,$0005,$6027,$0034,$0005,$6037,$0044,$0002
	dc.w $0005,$601F,$0048,$0005,$601F,$0058,$0001,$0005
	dc.w $6037,$0064,$0006,$0005,$6027,$FFA0,$0005,$602B
	dc.w $FFB0,$0009,$603F,$FFC0,$0005,$6009,$0030,$0005
	dc.w $6001,$0040,$0005,$6027,$0050,$0002,$0005,$6005
	dc.w $0000,$0005,$6011,$0010,$0001,$E80A,$0077,$FFF4
	dc.w $0001,$E80A,$0080,$FFF4,$0001,$E80A,$0089,$FFF4

ArtNem_HUD:	; $009FB2
	; HUD font art (Nemesis)
	binclude "General/HUD/ArtNem_HUD.nem"

ArtKosM_ResultsGeneral:	; $00A1EE
	; Special Stage results general art (KosM)
	binclude "General/HUD/ArtKosM_ResultsGeneral.kosm"
	dc.w $1CFC,$CDFC,$FFFE,$00FA,$1500,$80FE,$40D2,$00F0
	dc.w $0000,$0000,$0000,$0000,$0000,$0000,$0000,$0000

Render_HUD_P1:	; $00A4B0
	tst.w      ($FFFFFFFA).w
	bne.s      Render_HUD
	rts

Render_HUD:	; $00A4B8
	cmpi.b     #$13, ($FFFFFE10).w
	bcs.s      loc_00A4D4
	moveq      #$8, d4
	btst       #$3, ($FFFFFE05).w
	bne.s      loc_00A4F0
	tst.w      ($FFFFFE20).w
	bne.s      loc_00A4F0
	addq.w     #$2, d4
	bra.s      loc_00A4F0

loc_00A4D4:	; $00A4D4
	moveq      #$0, d4
	btst       #$3, ($FFFFFE05).w
	bne.s      loc_00A4F0
	tst.w      ($FFFFFE20).w
	bne.s      loc_00A4E6
	addq.w     #$2, d4

loc_00A4E6:	; $00A4E6
	cmpi.b     #$9, ($FFFFFE23).w
	bne.s      loc_00A4F0
	addq.w     #$4, d4

loc_00A4F0:	; $00A4F0
	move.b     ($FFFFF711).w, d0
	ext.w      d0
	bpl.s      loc_00A4FE
	addq.w     #$8, d0
	move.b     d0, ($FFFFF711).w

loc_00A4FE:	; $00A4FE
	addi.w     #$8f, d0
	move.w     #$108, d1
	move.w     #$86ca, d5
	lea        $a522(pc), a1
	adda.w     (a1, d4.w), a1
	move.w     (a1)+, d4
	subq.w     #$1, d4
	bmi.s      loc_00A51E
	jmp        ($8d62).l

loc_00A51E:	; $00A51E
	rts

Render_HUD_P2:	; $00A520
	rts

Map_HUD:	; $00A522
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

HUD_AddToScore:	; $00A636
	move.b     #$1, ($FFFFFE1F).w
	lea        ($FFFFFE26).w, a3
	add.l      d0, (a3)
	move.l     #$f423f, d1
	cmp.l      (a3), d1
	bhi.s      loc_00A64E
	move.l     d1, (a3)

loc_00A64E:	; $00A64E
	move.l     (a3), d0
	cmp.l      ($FFFFFFC0).w, d0
	bcs.s      loc_00A670
	addi.l     #$1388, ($FFFFFFC0).w
	addq.b     #$1, ($FFFFFE12).w
	addq.b     #$1, ($FFFFFE1C).w
	move.w     #$2a, d0
	jmp        ($1580).l

loc_00A670:	; $00A670
	rts

UpdateHUD:	; $00A672
	nop
	lea        ($c00000).l, a6
	tst.w      ($FFFFFFD8).w
	bne.w      loc_00A7DE
	tst.w      ($FFFFFFFA).w
	bne.w      loc_00A754
	tst.b      ($FFFFFE1F).w
	beq.s      loc_00A6A2
	clr.b      ($FFFFFE1F).w
	move.l     #$5c800003, d0
	move.l     ($FFFFFE26).w, d1
	bsr.w      rawSixDigitNumber

loc_00A6A2:	; $00A6A2
	tst.b      ($FFFFFE1D).w
	beq.s      loc_00A6C2
	bpl.s      loc_00A6AE
	bsr.w      HUD_DrawZeroRings

loc_00A6AE:	; $00A6AE
	clr.b      ($FFFFFE1D).w
	move.l     #$5f400003, d0
	moveq      #$0, d1
	move.w     ($FFFFFE20).w, d1
	bsr.w      rawThreeDigitNumber

loc_00A6C2:	; $00A6C2
	tst.b      ($FFFFFE1E).w
	bpl.s      loc_00A6D0
	move.b     #$1, ($FFFFFE1E).w
	bra.s      loc_00A70A

loc_00A6D0:	; $00A6D0
	beq.s      loc_00A72A
	tst.w      ($FFFFF63A).w
	bne.s      loc_00A72A
	lea        ($FFFFFE22).w, a1
	cmpi.l     #$93b3b, (a1)+
	beq.w      loc_00A73A
	addq.b     #$1, -(a1)
	cmpi.b     #$3c, (a1)
	bcs.s      loc_00A72A
	move.b     #$0, (a1)
	addq.b     #$1, -(a1)
	cmpi.b     #$3c, (a1)
	bcs.s      loc_00A70A
	move.b     #$0, (a1)
	addq.b     #$1, -(a1)
	cmpi.b     #$9, (a1)
	bcs.s      loc_00A70A
	move.b     #$9, (a1)

loc_00A70A:	; $00A70A
	move.l     #$5e400003, d0
	moveq      #$0, d1
	move.b     ($FFFFFE23).w, d1
	bsr.w      rawSingleDigitNumber
	move.l     #$5ec00003, d0
	moveq      #$0, d1
	move.b     ($FFFFFE24).w, d1
	bsr.w      rawTwoDigitNumber

loc_00A72A:	; $00A72A
	tst.b      ($FFFFFE1C).w
	beq.s      loc_00A738
	clr.b      ($FFFFFE1C).w
	bsr.w      HUD_Lives

loc_00A738:	; $00A738
	rts

loc_00A73A:	; $00A73A
	clr.b      ($FFFFFE1E).w
	lea        ($FFFFB000).w, a0
	cmpi.b     #$6, $5(a0)
	bcc.s      loc_00A74C
	movea.l    a0, a2

loc_00A74C:	; $00A74C
	move.b     #$1, ($FFFFFE1A).w
	rts

loc_00A754:	; $00A754
	bsr.w      HUD_Debug
	tst.b      ($FFFFFE1D).w
	beq.s      loc_00A778
	bpl.s      loc_00A764
	bsr.w      HUD_DrawZeroRings

loc_00A764:	; $00A764
	clr.b      ($FFFFFE1D).w
	move.l     #$5f400003, d0
	moveq      #$0, d1
	move.w     ($FFFFFE20).w, d1
	bsr.w      rawThreeDigitNumber

loc_00A778:	; $00A778
	move.l     #$5e400003, d0
	moveq      #$0, d1
	move.w     ($FFFFF628).w, d1
	bsr.w      rawSingleDigitNumber
	move.l     #$5ec00003, d0
	moveq      #$0, d1
	move.b     ($FFFFF62C).w, d1
	bsr.w      rawTwoDigitNumber
	tst.b      ($FFFFFE1C).w
	beq.s      loc_00A7A6
	clr.b      ($FFFFFE1C).w
	bsr.w      HUD_Lives

loc_00A7A6:	; $00A7A6
	tst.w      ($FFFFF63A).w
	bne.s      loc_00A7DC
	lea        ($FFFFFE22).w, a1
	cmpi.l     #$93b3b, (a1)+
	nop
	addq.b     #$1, -(a1)
	cmpi.b     #$3c, (a1)
	bcs.s      loc_00A7DC
	move.b     #$0, (a1)
	addq.b     #$1, -(a1)
	cmpi.b     #$3c, (a1)
	bcs.s      loc_00A7DC
	move.b     #$0, (a1)
	addq.b     #$1, -(a1)
	cmpi.b     #$9, (a1)
	bcs.s      loc_00A7DC
	move.b     #$9, (a1)

loc_00A7DC:	; $00A7DC
	rts

loc_00A7DE:	; $00A7DE
	tst.w      ($FFFFFFFA).w
	bne.w      HUD_Debug
	rts

HUD_DrawZeroRings:	; $00A7E8
	dc.w $23FC,$5F40,$0003,$00C0,$0004	; move.l     #$5f400003, ($c00004).l
	lea        $a858(pc), a2
	move.w     #$2, d2
	bra.s      loc_00A81E

HUD_DrawInitial:	; $00A7FC
	lea        ($c00000).l, a6
	bsr.w      HUD_Lives
	tst.w      ($FFFFFFD8).w
	bne.s      loc_00A84A
	dc.w $23FC,$5C40,$0003,$00C0,$0004	; move.l     #$5c400003, ($c00004).l
	lea        $a84c(pc), a2
	move.w     #$e, d2

loc_00A81E:	; $00A81E
	lea        $aabe(pc), a1

loc_00A822:	; $00A822
	move.w     #$f, d1
	move.b     (a2)+, d0
	bmi.s      loc_00A83E
	ext.w      d0
	lsl.w      #$5, d0
	lea        (a1, d0.w), a3

loc_00A832:	; $00A832
	move.l     (a3)+, (a6)
	dbf        d1, loc_00A832

loc_00A838:	; $00A838
	dbf        d2, loc_00A822
	rts

loc_00A83E:	; $00A83E
	move.l     #$0, (a6)
	dbf        d1, loc_00A83E
	bra.s      loc_00A838

loc_00A84A:	; $00A84A
	rts

HUD_Initial_Parts:	; $00A84C
	dc.w $16FF,$FFFF,$FFFF,$FF00,$0014,$0000

HUD_Zero_Rings:	; $00A858
	dc.w $FFFF,$0000

HUD_Debug:	; $00A85C
	dc.w $23FC,$5C40,$0003,$00C0,$0004	; move.l     #$5c400003, ($c00004).l
	move.w     ($FFFFEE78).w, d1
	swap       d1
	move.w     ($FFFFB010).w, d1
	bsr.s      sub_EC90
	move.w     ($FFFFEE7C).w, d1
	swap       d1
	move.w     ($FFFFB014).w, d1

sub_EC90:	; $00A87C
	moveq      #$7, d6
	lea        ($aefe).l, a1

loc_00A884:	; $00A884
	rol.w      #$4, d1
	move.w     d1, d2
	andi.w     #$f, d2
	cmpi.w     #$a, d2
	bcs.s      loc_00A896
	addi.w     #$7, d2

loc_00A896:	; $00A896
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
	dbf        d6, loc_00A884
	rts

rawThreeDigitNumber:	; $00A8B4
	lea        ($a980).l, a2
	moveq      #$2, d6
	bra.s      loc_00A8C6

rawSixDigitNumber:	; $00A8BE
	lea        ($a974).l, a2
	moveq      #$5, d6

loc_00A8C6:	; $00A8C6
	moveq      #$0, d4
	lea        $aabe(pc), a1

loc_00A8CC:	; $00A8CC
	moveq      #$0, d2
	move.l     (a2)+, d3

loc_00A8D0:	; $00A8D0
	sub.l      d3, d1
	bcs.s      loc_00A8D8
	addq.w     #$1, d2
	bra.s      loc_00A8D0

loc_00A8D8:	; $00A8D8
	add.l      d3, d1
	tst.w      d2
	beq.s      loc_00A8E2
	move.w     #$1, d4

loc_00A8E2:	; $00A8E2
	tst.w      d4
	beq.s      loc_00A910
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

loc_00A910:	; $00A910
	addi.l     #$400000, d0
	dbf        d6, loc_00A8CC
	rts
	dc.w $23FC,$5F80,$0003,$00C0,$0004	; move.l     #$5f800003, ($c00004).l
	lea        ($c00000).l, a6
	lea        ($a984).l, a2
	moveq      #$1, d6
	moveq      #$0, d4
	lea        $aabe(pc), a1

loc_00A93A:	; $00A93A
	moveq      #$0, d2
	move.l     (a2)+, d3

loc_00A93E:	; $00A93E
	sub.l      d3, d1
	bcs.s      loc_00A946
	addq.w     #$1, d2
	bra.s      loc_00A93E

loc_00A946:	; $00A946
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
	dbf        d6, loc_00A93A
	rts
	dc.w $0001,$86A0,$0000,$2710,$0000,$03E8,$0000,$0064
	dc.w $0000,$000A,$0000,$0001

rawSingleDigitNumber:	; $00A98C
	lea        ($a988).l, a2
	moveq      #$0, d6
	bra.s      loc_00A99E

rawTwoDigitNumber:	; $00A996
	lea        ($a984).l, a2
	moveq      #$1, d6

loc_00A99E:	; $00A99E
	moveq      #$0, d4
	lea        $aabe(pc), a1

loc_00A9A4:	; $00A9A4
	moveq      #$0, d2
	move.l     (a2)+, d3

loc_00A9A8:	; $00A9A8
	sub.l      d3, d1
	bcs.s      loc_00A9B0
	addq.w     #$1, d2
	bra.s      loc_00A9A8

loc_00A9B0:	; $00A9B0
	add.l      d3, d1
	tst.w      d2
	beq.s      loc_00A9BA
	move.w     #$1, d4

loc_00A9BA:	; $00A9BA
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
	dbf        d6, loc_00A9A4
	rts
	lea        ($a97c).l, a2
	moveq      #$3, d6
	moveq      #$0, d4
	lea        $aabe(pc), a1

loc_00A9FE:	; $00A9FE
	moveq      #$0, d2
	move.l     (a2)+, d3

loc_00AA02:	; $00AA02
	sub.l      d3, d1
	bcs.s      loc_00AA0A
	addq.w     #$1, d2
	bra.s      loc_00AA02

loc_00AA0A:	; $00AA0A
	add.l      d3, d1
	tst.w      d2
	beq.s      loc_00AA14
	move.w     #$1, d4

loc_00AA14:	; $00AA14
	tst.w      d4
	beq.s      loc_00AA44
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

loc_00AA3E:	; $00AA3E
	dbf        d6, loc_00A9FE
	rts

loc_00AA44:	; $00AA44
	moveq      #$f, d5

loc_00AA46:	; $00AA46
	move.l     #$0, (a6)
	dbf        d5, loc_00AA46
	bra.s      loc_00AA3E

HUD_Lives:	; $00AA52
	move.l     #$7ba00003, d0
	moveq      #$0, d1
	move.b     ($FFFFFE12).w, d1
	lea        ($a984).l, a2
	moveq      #$1, d6
	moveq      #$0, d4
	lea        $adbe(pc), a1

loc_00AA6C:	; $00AA6C
	move.l     d0, $4(a6)
	moveq      #$0, d2
	move.l     (a2)+, d3

loc_00AA74:	; $00AA74
	sub.l      d3, d1
	bcs.s      loc_00AA7C
	addq.w     #$1, d2
	bra.s      loc_00AA74

loc_00AA7C:	; $00AA7C
	add.l      d3, d1
	tst.w      d2
	beq.s      loc_00AA86
	move.w     #$1, d4

loc_00AA86:	; $00AA86
	tst.w      d4
	beq.s      loc_00AAAC

loc_00AA8A:	; $00AA8A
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

loc_00AAA0:	; $00AAA0
	addi.l     #$400000, d0
	dbf        d6, loc_00AA6C
	rts

loc_00AAAC:	; $00AAAC
	tst.w      d6
	beq.s      loc_00AA8A
	moveq      #$7, d5

loc_00AAB2:	; $00AAB2
	move.l     #$0, (a6)
	dbf        d5, loc_00AAB2
	bra.s      loc_00AAA0

rtUnc_HUDDigits:	; $00AABE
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

rtUnc_LivesDigits:	; $00ADBE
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

rtUnc_DebugDigits:	; $00AEFE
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

Load_Rings:	; $00B1DE
	move.w     (a0)+, d1
	move.w     (a0)+, d2
	jsr        ($1770).l
	dbf        d7, $b1ca

Load_Rings_Index:	; $00B1EC
	dc.w $4E75,$41F8
	cmpa.w     (a6)+, a0
	bsr.s      loc_00B1F8
	lea        ($FFFFB250).w, a0

loc_00B1F8:	; $00B1F8
	lea        $4a(a0), a1
	lea        $4a(a1), a2
