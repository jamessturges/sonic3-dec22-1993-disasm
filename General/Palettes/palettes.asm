; ============================================================================
; Palette Pointer Table & Palette Data ($05EBE4 - $05FFE4)
; Includes UNDOCUMENTED Early LRZ2 palette ($05FAA4) alongside Early LRZ1 ($05FA44),
; plus restored Nov 3 prototype palettes for FBZ ($05F524) and MHZ ($05F8C4).
; ============================================================================

PalPoint:
	dc.l Pal_S2Sega              	; #00
	dc.w $FC00, $001F
	dc.l Pal_S2Title             	; #01
	dc.w $FC20, $0007
	dc.l Pal_S2LevSel            	; #02
	dc.w $FC00, $001F
	dc.l Pal_SonicTails          	; #03
	dc.w $FC00, $0007
	dc.l Pal_S2Menu              	; #04
	dc.w $FC00, $001F
	dc.l Pal_Knuckles            	; #05
	dc.w $FC00, $0007
	dc.l Pal_S2Sega              	; #06
	dc.w $FC00, $001F
	dc.l Pal_S2Sega              	; #07
	dc.w $FC00, $001F
	dc.l Pal_S2Sega              	; #08
	dc.w $FC00, $001F
	dc.l Pal_S2Sega              	; #09
	dc.w $FC00, $001F
	dc.l Pal_AIZIntro            	; #10
	dc.w $FC20, $0017
	dc.l Pal_AIZFire             	; #11
	dc.w $FC20, $0017
	dc.l Pal_HCZ1                	; #12
	dc.w $FC20, $0017
	dc.l Pal_HCZ2                	; #13
	dc.w $FC20, $0017
	dc.l Pal_MGZ                 	; #14
	dc.w $FC20, $0017
	dc.l Pal_MGZ                 	; #15
	dc.w $FC20, $0017
	dc.l Pal_CNZ                 	; #16
	dc.w $FC20, $0017
	dc.l Pal_CNZ                 	; #17
	dc.w $FC20, $0017
	dc.l Pal_FBZ1_Nov3           	; #18
	dc.w $FC20, $0017
	dc.l Pal_FBZ2_Nov3           	; #19
	dc.w $FC20, $0017
	dc.l Pal_ICZ1                	; #20
	dc.w $FC20, $0017
	dc.l Pal_ICZ2                	; #21
	dc.w $FC20, $0017
	dc.l Pal_LBZ1                	; #22
	dc.w $FC20, $0017
	dc.l Pal_LBZ2                	; #23
	dc.w $FC20, $0017
	dc.l Pal_MHZ1_Nov3           	; #24
	dc.w $FC20, $0017
	dc.l Pal_MHZ2_Nov3           	; #25
	dc.w $FC20, $0017
	dc.l Pal_SOZ1_Placeholder    	; #26
	dc.w $FC20, $0017
	dc.l Pal_SOZ2_Placeholder    	; #27
	dc.w $FC20, $0017
	dc.l Pal_LRZ1_Early          	; #28
	dc.w $FC20, $0017
	dc.l Pal_LRZ2_Early          	; #29
	dc.w $FC20, $0017
	dc.l Pal_SSZ1_Placeholder    	; #30
	dc.w $FC20, $0017
	dc.l Pal_SSZ2_Placeholder    	; #31
	dc.w $FC20, $0017
	dc.l Pal_DEZ1_Placeholder    	; #32
	dc.w $FC20, $0017
	dc.l Pal_DEZ2_Placeholder    	; #33
	dc.w $FC20, $0017
	dc.l Pal_DDZ_Placeholder     	; #34
	dc.w $FC20, $0017
	dc.l Pal_DDZ_Placeholder     	; #35
	dc.w $FC20, $0017
	dc.l Pal_ALZ                 	; #36
	dc.w $FC20, $0017
	dc.l Pal_ALZ                 	; #37
	dc.w $FC20, $0017
	dc.l Pal_ALZ                 	; #38
	dc.w $FC20, $0017
	dc.l Pal_ALZ                 	; #39
	dc.w $FC20, $0017
	dc.l Pal_BPZ                 	; #40
	dc.w $FC20, $0017
	dc.l Pal_BPZ                 	; #41
	dc.w $FC20, $0017
	dc.l Pal_AIZ                 	; #42
	dc.w $FC20, $0017
	dc.l Pal_AIZ_Water           	; #43
	dc.w $FC00, $001F
	dc.l Pal_AIZ2_Water          	; #44
	dc.w $FC00, $001F
	dc.l Pal_LBZ_Water           	; #45
	dc.w $FC00, $001F
	dc.l Pal_LBZ_Water           	; #46
	dc.w $FC00, $001F
	dc.l Pal_LBZ_Water2          	; #47
	dc.w $FC20, $0017
	dc.l Pal_AIZBoss             	; #48
	dc.w $FC20, $0017
	dc.l Pal_HCZ1_Water          	; #49
	dc.w $FC00, $001F
	dc.l Pal_HCZ2_Water          	; #50
	dc.w $FC00, $001F
	dc.l Pal_Gumball_Special     	; #51
	dc.w $FC20, $0017
	dc.l Pal_DPZ                 	; #52
	dc.w $FC20, $0017
	dc.l Pal_CGZ                 	; #53
	dc.w $FC20, $0017
	dc.l Pal_EMZ                 	; #54
	dc.w $FC20, $0017
	dc.l Pal_Pachinko_Special    	; #55
	dc.w $FC20, $0017
	dc.l Pal_Slot_Special        	; #56
	dc.w $FC20, $0017
	dc.l Pal_ICZ2_Water          	; #57
	dc.w $FC00, $001F
	dc.l Pal_CNZ_Water           	; #58
	dc.w $FC00, $001F
	dc.l Pal_AIZ                 	; #59
	dc.w $FC20, $0017

Pal_S2Sega:	; $05EDC4
	binclude "General/Palettes/Pal_S2Sega.bin"
Pal_S2Title:	; $05EE44
	binclude "General/Palettes/Pal_S2Title.bin"
Pal_S2LevSel:	; $05EE64
	binclude "General/Palettes/Pal_S2LevSel.bin"
Pal_SonicTails:	; $05EEC4
	binclude "General/Palettes/Pal_SonicTails.bin"
Pal_S2Menu:	; $05EF04
	binclude "General/Palettes/Pal_S2Menu.bin"
Pal_Knuckles:	; $05EF84
	binclude "General/Palettes/Pal_Knuckles.bin"
Pal_AIZIntro:	; $05EFA4
	binclude "General/Palettes/Pal_AIZIntro.bin"
Pal_AIZ:	; $05F004
	binclude "General/Palettes/Pal_AIZ.bin"
Pal_AIZFire:	; $05F064
	binclude "General/Palettes/Pal_AIZFire.bin"
Pal_AIZBoss:	; $05F0C4
	binclude "General/Palettes/Pal_AIZBoss.bin"
Pal_AIZ_Water:	; $05F124
	binclude "General/Palettes/Pal_AIZ_Water.bin"
Pal_AIZ2_Water:	; $05F1A4
	binclude "General/Palettes/Pal_AIZ2_Water.bin"
Pal_HCZ1:	; $05F224
	binclude "General/Palettes/Pal_HCZ1.bin"
Pal_HCZ2:	; $05F284
	binclude "General/Palettes/Pal_HCZ2.bin"
Pal_HCZ1_Water:	; $05F2E4
	binclude "General/Palettes/Pal_HCZ1_Water.bin"
Pal_HCZ2_Water:	; $05F364
	binclude "General/Palettes/Pal_HCZ2_Water.bin"
Pal_MGZ:	; $05F3E4
	binclude "General/Palettes/Pal_MGZ.bin"
Pal_CNZ:	; $05F444
	binclude "General/Palettes/Pal_CNZ.bin"
Pal_CNZ_Water:	; $05F4A4
	binclude "General/Palettes/Pal_CNZ_Water.bin"
Pal_FBZ1_Nov3:	; $05F524
	binclude "General/Palettes/Pal_FBZ1_Nov3.bin"
Pal_FBZ2_Nov3:	; $05F584
	binclude "General/Palettes/Pal_FBZ2_Nov3.bin"
Pal_ICZ1:	; $05F5E4
	binclude "General/Palettes/Pal_ICZ1.bin"
Pal_ICZ2:	; $05F644
	binclude "General/Palettes/Pal_ICZ2.bin"
Pal_ICZ2_Water:	; $05F6A4
	binclude "General/Palettes/Pal_ICZ2_Water.bin"
Pal_LBZ1:	; $05F724
	binclude "General/Palettes/Pal_LBZ1.bin"
Pal_LBZ2:	; $05F784
	binclude "General/Palettes/Pal_LBZ2.bin"
Pal_LBZ_Water:	; $05F7E4
	binclude "General/Palettes/Pal_LBZ_Water.bin"
Pal_LBZ_Water2:	; $05F864
	binclude "General/Palettes/Pal_LBZ_Water2.bin"
Pal_MHZ1_Nov3:	; $05F8C4
	binclude "General/Palettes/Pal_MHZ1_Nov3.bin"
Pal_MHZ2_Nov3:	; $05F924
	binclude "General/Palettes/Pal_MHZ2_Nov3.bin"
Pal_SOZ1_Placeholder:	; $05F984
	binclude "General/Palettes/Pal_SOZ1_Placeholder.bin"
Pal_SOZ2_Placeholder:	; $05F9E4
	binclude "General/Palettes/Pal_SOZ2_Placeholder.bin"
Pal_LRZ1_Early:	; $05FA44
	binclude "General/Palettes/Pal_LRZ1_Early.bin"
Pal_LRZ2_Early:	; $05FAA4
	binclude "General/Palettes/Pal_LRZ2_Early.bin"
Pal_SSZ1_Placeholder:	; $05FB04
	binclude "General/Palettes/Pal_SSZ1_Placeholder.bin"
Pal_SSZ2_Placeholder:	; $05FB64
	binclude "General/Palettes/Pal_SSZ2_Placeholder.bin"
Pal_DEZ1_Placeholder:	; $05FBC4
	binclude "General/Palettes/Pal_DEZ1_Placeholder.bin"
Pal_DEZ2_Placeholder:	; $05FC24
	binclude "General/Palettes/Pal_DEZ2_Placeholder.bin"
Pal_DDZ_Placeholder:	; $05FC84
	binclude "General/Palettes/Pal_DDZ_Placeholder.bin"
Pal_ALZ:	; $05FCE4
	binclude "General/Palettes/Pal_ALZ.bin"
Pal_BPZ:	; $05FD44
	binclude "General/Palettes/Pal_BPZ.bin"
Pal_DPZ:	; $05FDA4
	binclude "General/Palettes/Pal_DPZ.bin"
Pal_CGZ:	; $05FE04
	binclude "General/Palettes/Pal_CGZ.bin"
Pal_EMZ:	; $05FE64
	binclude "General/Palettes/Pal_EMZ.bin"
Pal_Gumball_Special:	; $05FEC4
	binclude "General/Palettes/Pal_Gumball_Special.bin"
Pal_Pachinko_Special:	; $05FF24
	binclude "General/Palettes/Pal_Pachinko_Special.bin"
Pal_Slot_Special:	; $05FF84
	binclude "General/Palettes/Pal_Slot_Special.bin"
