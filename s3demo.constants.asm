; ============================================================================
; RAM and Hardware Constants (adapted from sonicretro/skdisasm)
; ============================================================================


; Key Sonic 3 / Dec 22 Demo RAM Addresses (reference)
Ring_positions_FE0000  = $00FE0000 ; Extended/mirrored 2KB buffer for S2-grouped ring decompressor
Game_mode              = $FFFFF600 ; 3 active modes: $00 Title, $04 SpecialStage, $08 SSResults
Ctrl_1_held            = $FFFFF604 ; Bitmask $71 = A+B+C+Up (enables Title Stage Select 0-7)
Ctrl_1_pressed         = $FFFFF605
Current_zone_and_act   = $FFFFFE10
Current_special_stage  = $FFFFFE16 ; Initialized to 3 (Stage 4) at boot ($0006FE)
Super_Sonic_Knux_flag  = $FFFFFE19
Perfect_rings_left     = $FFFFFF04
Player_mode            = $FFFFFF08 ; 0=S&T, 1=Sonic, 2=Tails, 3=Knuckles
Level_select_flag      = $FFFFFFD1
Debug_cheat_flag       = $FFFFFFD2
