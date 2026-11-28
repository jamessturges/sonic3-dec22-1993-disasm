; ============================================================================
; Level Object Layouts, S2-Grouped Ring Layouts, AutoTunnels & SStage Layouts
; ($0A0000 - $0ACB92)
; NOTE: All 14 zone ring layouts (AIZ1-LBZ2, FBZ1-2) use Sonic 2's grouped
; format (decompressed & bubble-sorted at runtime to $00FE0000 by Load_Rings)!
; ============================================================================

Character_Speeds:	; $0A0000
	binclude "Levels/CharacterSpeeds_And_StartLocs.bin"

SpriteLocPtrs:	; $0A00D8
	dc.l $000A02FE
	dc.l $000A0688
	dc.l $000A1C8C
	dc.l $000A257A
	dc.l $000A3876
	dc.l $000A485A
	dc.l $000A5318
	dc.l $000A5E04
	dc.l $000A71F2
	dc.l $000A7204
	dc.l $000A722E
	dc.l $000A77B6
	dc.l $000A85AE
	dc.l $000A8FC2
	dc.l $000AA4BE
	dc.l $000AA5C0
	dc.l $000AA692
	dc.l $000AA69E
	dc.l $000AA6BC
	dc.l $000AA6C8
	dc.l $000AA6E6
	dc.l $000AA6F2
	dc.l $000AA710
	dc.l $000AA71C
	dc.l $000AA740
	dc.l $000AA74C
	dc.l $000AA76A
	dc.l $000AA776
	dc.l $000AA794
	dc.l $000AA7CA
	dc.l $000AA7E8
	dc.l $000AA848
	dc.l $000AA866
	dc.l $000AA8D2
	dc.l $000AA8F0
	dc.l $000AA950
	dc.l $000AA96E
	dc.l $000AA9CE
	dc.l $000AA9EC
	dc.l $000AAAAC
	dc.l $000AAACA
	dc.l $000AAAD6
	dc.l $000AAAF4
	dc.l $000AAB00
	dc.l $000AAB1E
	dc.l $000AAB24
	dc.l $000AAB3C
	dc.l $000AAB42

RingLocPtrs:	; $0A0198
	dc.l $000A1816	; AIZ1_Rings
	dc.l $000A194C	; AIZ2_Rings
	dc.l $000A3150	; HCZ1_Rings
	dc.l $000A35C2	; HCZ2_Rings
	dc.l $000A430E	; MGZ1_Rings
	dc.l $000A5010	; MGZ2_Rings
	dc.l $000A6D88	; CNZ1_Rings
	dc.l $000A6FFE	; CNZ2_Rings
	dc.l $000A721C	; FBZ1_Rings
	dc.l $000A7222	; FBZ2_Rings
	dc.l $000A7F60	; ICZ1_Rings
	dc.l $000A80DA	; ICZ2_Rings
	dc.l $000A9ACC	; LBZ1_Rings
	dc.l $000A9C92	; LBZ2_Rings
	dc.l $000AA680	; MHZ1_Rings
	dc.l $000AA686	; MHZ2_Rings
	dc.l $000AA6AA	; SOZ1_Rings
	dc.l $000AA6B0	; SOZ2_Rings
	dc.l $000AA6D4	; LRZ1_Rings
	dc.l $000AA6DA	; LRZ2_Rings
	dc.l $000AA6FE	; SSZ1_Rings
	dc.l $000AA704	; SSZ2_Rings
	dc.l $000AA72E	; DEZ1_Rings
	dc.l $000AA734	; DEZ2_Rings
	dc.l $000AA758	; DDZ1_Rings
	dc.l $000AA75E	; DDZ2_Rings
	dc.l $000AA782	; Ending1_Rings
	dc.l $000AA788	; Ending2_Rings
	dc.l $000AA7D6	; ALZ1_Rings
	dc.l $000AA7DC	; ALZ2_Rings
	dc.l $000AA854	; BPZ1_Rings
	dc.l $000AA85A	; BPZ2_Rings
	dc.l $000AA8DE	; DPZ1_Rings
	dc.l $000AA8E4	; DPZ2_Rings
	dc.l $000AA95C	; CGZ1_Rings
	dc.l $000AA962	; CGZ2_Rings
	dc.l $000AA9DA	; EMZ1_Rings
	dc.l $000AA9E0	; EMZ2_Rings
	dc.l $000AAAB8	; Gumball1_Rings
	dc.l $000AAABE	; Gumball2_Rings
	dc.l $000AAAE2	; Pachinko1_Rings
	dc.l $000AAAE8	; Pachinko2_Rings
	dc.l $000AAB0C	; Slots1_Rings
	dc.l $000AAB12	; Slots2_Rings
	dc.l $000AAB2A	; LRZ3_Rings
	dc.l $000AAB30	; HPZ_Rings
	dc.l $000AAB48	; DEZ3_Rings
	dc.l $000AAB4E	; HPZMini_Rings

AutoTunnel_Data:	; $0A0258
	dc.l $000A9F08
	dc.l $000A9F16
	dc.l $000A9F16
	dc.l $000A9F50
	dc.l $000A9F7A
	dc.l $000A9FB4
	dc.l $000A9FDE
	dc.l $000AA018
	dc.l $000AA042
	dc.l $000AA07C
	dc.l $000AA0A6
	dc.l $000AA0E0
	dc.l $000AA10A
	dc.l $000AA210
	dc.l $000AA276
	dc.l $000AA2B0
	dc.l $000AA2EA
	dc.l $000AA368
	dc.l $000AA3E6
	dc.l $000AA464
	dc.l $000AA48E
	dc.l $000AA4B8
	dc.l $000AA4B8
	dc.l $000AA4B8
	dc.l $000AA4B8
	dc.l $000AA4B8
	dc.l $000AA4B8
	dc.l $000AA4B8
	dc.l $000AA4B8
	dc.l $000AA4B8
	dc.l $000AA4B8
	dc.l $000AA4B8

SStageLayoutPtrs_BankA:	; $0A02D8
	dc.l SStage1_Layout_BankA
	dc.l SStage2_Layout_BankA
	dc.l SStage3_Layout_BankA
	dc.l SStage4_Layout_BankA
	dc.l SStage5_Layout_BankA
	dc.l SStage6_Layout_BankA
	dc.l SStage7_Layout_BankA
	dc.l SStage8_Layout_BankA

SpriteTerminat1:	; $0A02F8
	binclude "Levels/Level_Sprites_Rings_AutoTunnel.bin"

SStage1_Layout_BankA:
	binclude "General/Special Stage/SStage1_Layout.bin"
SStage2_Layout_BankA:
	binclude "General/Special Stage/SStage2_Layout.bin"
SStage3_Layout_BankA:
	binclude "General/Special Stage/SStage3_Layout.bin"
SStage4_Layout_BankA:
	binclude "General/Special Stage/SStage4_Layout.bin"
SStage5_Layout_BankA:
	binclude "General/Special Stage/SStage5_Layout.bin"
SStage6_Layout_BankA:
	binclude "General/Special Stage/SStage6_Layout.bin"
SStage7_Layout_BankA:
	binclude "General/Special Stage/SStage7_Layout.bin"
SStage8_Layout_BankA:
	binclude "General/Special Stage/SStage8_Layout.bin"
