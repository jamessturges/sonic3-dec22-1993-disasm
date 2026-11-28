; ============================================================================
; Sonic the Hedgehog 3 (Dec 22, 1993 Demo / Winter CES 1994 Prototype)
; Bit-Perfect Labeled 68000 Disassembly (Macro Assembler AS)
;
; Original ROM: Sonic The Hedgehog 3 (Dec 22, 1993 demo).bin (1,048,576 bytes)
; SHA-256:      5dec3b623ce0171f802c93e5452d237f38aee6f210ae8ac676ece4542a21d731
; ============================================================================

	cpu 68000
	padding off
	supmode on

	include "s3demo.constants.asm"

	org $000000

; --- Core 68000 Engine & Leftover Dec 22, 1993 4MB S3&K Dev Code ($000000-$040000) ---
	include "Code/01_header_boot_vint.asm"
	include "Code/02_title_screen.asm"
	include "Code/03_special_stage.asm"
	include "Code/04_sprites_ssresults.asm"
	include "Code/05_savescreen_rings.asm"
	include "Code/06_sonic_tails.asm"
	include "Code/07_early_knuckles.asm"
	include "Code/08_objects_events.asm"

; --- Repacked Demo Graphics, Title Screen Art & Palettes ($040000-$062AC0) ---
	org $040000
ArtUnc_SStageSonic:          binclude "General/Special Stage/ArtUnc_SStageSonic.bin"
Map_SStageSonic:             binclude "General/Special Stage/Map_SStageSonic.bin"
ArtUnc_SStageTails:          binclude "General/Special Stage/ArtUnc_SStageTails.bin"
Map_SStageTails:             binclude "General/Special Stage/Map_SStageTails.bin"
ArtUnc_SStageTailstails:     binclude "General/Special Stage/ArtUnc_SStageTailstails.bin"
Map_SStageTailstails:        binclude "General/Special Stage/Map_SStageTailstails.bin"
; (ArtNem_SphereTest stripped here - saved $960 bytes vs Retail Sonic 3)
ArtNem_SStageShadow:         binclude "General/Special Stage/ArtNem_SStageShadow.nem"
ArtNem_GetBlueSpheres:       binclude "General/Special Stage/ArtNem_GetBlueSpheres.nem"
ArtNem_GBSArrow:             binclude "General/Special Stage/ArtNem_GBSArrow.nem"
ArtNem_SStageDigits:         binclude "General/Special Stage/ArtNem_SStageDigits.nem"
ArtNem_SStageIcons:          binclude "General/Special Stage/ArtNem_SStageIcons.nem"
ArtNem_SStageSphere:         binclude "General/Special Stage/ArtNem_SStageSphere.nem"
ArtNem_SStageRing:           binclude "General/Special Stage/ArtNem_SStageRing.nem"
ArtKosM_SStageChaosEmerald:  binclude "General/Special Stage/ArtKosM_SStageChaosEmerald.kosm"
MapEni_SStageBG:             binclude "General/Special Stage/MapEni_SStageBG.eni"
ArtNem_SStageBG:             binclude "General/Special Stage/ArtNem_SStageBG.nem"
MapUnc_SStageLayout:         binclude "General/Special Stage/MapUnc_SStageLayout.bin"
ArtNem_SStageLayout:         binclude "General/Special Stage/ArtNem_SStageLayout.nem"

SStage_PerspectiveMapPtrs:
	dc.l $0004B9C6
	dc.l $0004BF66
	dc.l $0004C506
	dc.l $0004CAA6
	dc.l $0004D046
	dc.l $0004D5E6
	dc.l $0004DB86
	dc.l $0004E126
	dc.l $0004B9C6
	dc.l $0004BF66
	dc.l $0004C506
	dc.l $0004CAA6
	dc.l $0004D046
	dc.l $0004D5E6
	dc.l $0004DB86
	dc.l $0004E126
	dc.l $0004E6C6
	dc.l $0004EC66
	dc.l $0004F206
	dc.l $0004F7A6
	dc.l $0004FD46
	dc.l $000502E6
	dc.l $00050886
SStage_PerspectiveMaps:      binclude "General/Special Stage/SStage_PerspectiveMaps.bin"
Title_Screen_ArtAndMaps:     binclude "General/Title/Title_Screen_ArtAndMaps.bin"
ArtNem_Title_SonicSprites:   binclude "General/Title/ArtNem_Title_SonicSprites.nem"

	include "General/Palettes/palettes.asm"

Results_And_TitleCard_Art:   binclude "General/HUD/Results_And_TitleCard_Art.bin"

; --- $062AC0 - $0A0000: $FF Padding (251,200 bytes) ---
	org $0A0000

; --- Level Object Layouts, S2-Grouped Ring Layouts, AutoTunnels & SStage Layouts ($0A0000-$0ACB92) ---
	include "Levels/level_layouts.asm"

; --- $0ACB92 - $0C7190: $FF Padding (108,030 bytes) ---
	org $0C7190

; --- Retail Sonic 3 Sound Bank ($0C7190-$100000, 0-byte diff from Sonic 3 Final) ---
SoundBank_S3Final:           binclude "Sound/SoundBank_S3Final.bin"

EndOfROM:
	end
