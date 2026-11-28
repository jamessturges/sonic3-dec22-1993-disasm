# Sonic the Hedgehog 3 (Dec 22, 1993 Demo) — Disassembly & Undocumented Findings

**ROM:** `Sonic The Hedgehog 3 (Dec 22, 1993 demo).bin` (1,048,576 bytes / 1 MB)  
**SHA-256:** `5dec3b623ce0171f802c93e5452d237f38aee6f210ae8ac676ece4542a21d731`  
**Disassembly:** [`s3demo.asm`](s3demo.asm) — verified **100% bit-perfect** via `./build.sh` (Macro Assembler AS).

Reference builds compared against:
- **Sonic 3 Nov 3, 1993 Prototype** (`Sonic-3-93-Nov-03`)
- **Sonic 3 Final (Nov 20, 1993)** (`sonicretro/skdisasm` `s3.asm`)
- **Sonic & Knuckles Final (1994)** (`sonicretro/skdisasm` `sonic3k.asm`)

---

## Executive Summary: What This ROM Actually Is

This ROM was compiled on **December 22, 1993**—roughly one month **after** retail *Sonic 3* was finalized (Nov 20, 1993)—as a 1 MB Winter CES 1994 Blue Spheres showcase.

Disassembly reveals that it was **not** built from a standalone 2 MB *Sonic 3* tree. Instead, it was cut directly from an active **4 MB (32-megabit) combined *Sonic 3 & Knuckles* development build** in progress at Sega Technical Institute in late December 1993, with normal zones stripped, Special Stage & Title graphics repacked into `$040000–$062AC0`, and the entire retail *Sonic 3* sound bank kept byte-for-byte intact at `$0C7190–$100000`.

---

## Newly Discovered / Undocumented Findings

*(Items not listed on the Hidden Palace / release notes page as of Nov 28, 2026.)*

### 1. Unique Sonic 2-Style Grouped Ring Format + Runtime Decompressor & Bubble Sorter (`$00F46A–$00F542`, `$0A1816–$0A9F06`)
- **Not present in Nov 3 proto, Retail Sonic 3, or Retail Sonic & Knuckles.**
- All 14 zone ring tables (`AIZ1`–`LBZ2`, plus `FBZ1`/`FBZ2`) at `$0A1816–$0A9F06` were re-encoded from Sonic 3's uncompressed 4-byte-per-ring format into **Sonic 2's grouped ring format** (`X`, `(vert<<15) | ((count-1)<<12) | Y`, spacing `+$18`), saving **5,516 bytes (38.2%)** (`8,908` bytes vs `14,424` bytes in retail S3).
- Decoded ring coordinates are **100% identical** (0 added, 0 removed across all 14 acts) to Retail Sonic 3.
- `Load_Rings_Decompress_S2Grouped` ([`Code/05_savescreen_rings.asm`](Code/05_savescreen_rings.asm), `$00F46A`) decompresses these ring groups at runtime into **`$00FE0000–$00FE07FF`**, writes total ring count to `($FFFFFF04).w` (`Perfect_rings_left`), stores end-1 at `$00FE0800`, and runs an in-place **511-entry bubble sort** (`$00F514–$00F540`) by X-coordinate.
- **Dev-kit RAM artifact:** On a retail 64 KB Mega Drive, `$00FE0000` mirrors `$FFFF0000` (`Chunk_table`), so this routine would overwrite the first 2 KB of level chunks unless run on extended-RAM development hardware (and was reverted before final S&K).

### 2. An Early Lava Reef Zone Act 2 Palette (`$05FAA4`) — Plus Restored Nov 3 FBZ & MHZ Palettes
Hidden Palace noted only an early **LRZ Act 1** palette. Auditing all 60 `PalPoint` entries (`$05EBE4–$05FFE4`, [`General/Palettes/palettes.asm`](General/Palettes/palettes.asm)) reveals:
- **Early LRZ1 (`PalPoint #28`, `$05FA44`):** 29/48 colors match final S&K `Pal_LRZ1`. Line 2 uses magenta/purple accents (`0424 0826 0E2A`) instead of final orange/gold (`0024 024A 028E`), and blue crystal highlights (`0642 0A62 0C84 0EA6`).
- **Early LRZ2 (`PalPoint #29`, `$05FAA4`):** **37/48 colors match final S&K `Pal_LRZ2`** (Line 1 is 16/16 identical; Line 3 is 15/16 identical). Unlike final S&K's cooled dark-stone Line 2 (`0222 0222 0224 0422 0222`), Dec 22 LRZ2 still has **bright molten lava** (`00EE 00AE 006E 000E 000A`) in Line 2 colors 1–5 and darker blue-gray crystals (`0642 0A62 0C84 0EA6` vs final `0842 0C62 0CA4 0EE6`).
- **Restored Nov 3 Prototype Palettes:** `Pal_FBZ1/2` (`$05F524`, `$05F584`) and `Pal_MHZ1/2` (`$05F8C4`, `$05F924`) contain the Nov 3 prototype's Flying Battery and Mushroom Hill palettes (which had been stripped/replaced in retail Sonic 3), while SOZ/SSZ/DEZ/DDZ (`$05F984–$05FCE4`) still carry Nov 3 placeholder palettes.

### 3. Reconstructed 4 MB (32-Megabit) Combined S3&K Dev ROM Memory Map
Leftover pointers in `$00B200–$040000` (125 unique pointers in `$100000–$3FFFFF`) prove the Dec 22, 1993 source tree was a **4 MB combined *Sonic 3 & Knuckles* ROM** with the following exact layout:

| Dec 22 Dev ROM Range | Contents (from dangling pointers) | Shift vs Retail S3 |
|---|---|---|
| `$000000–$040000` | Core engine, Sonic, Tails, **Early Knuckles**, objects, events | `+$1392` after Knuckles |
| `$100000–$1211B8+` | **`ArtUnc_Knuckles` (`$100000`, 130,368 B)**, `Map_Knuckles` (`$11FD40`, 5,240 B), `DPLC_Knuckles` (`$1211B8`) | New S&K bank |
| `$180000–$19BB60` | `HCZ_WaterlineScroll_Data` (`$180000`), `AngleMap` (`$1834A0`), `CollArray1` (`$1836A0`), `Solid_Slots` (`$19BB60`) | `+$113000` .. `+$11A800` |
| `$1C5300–$1EEF6A` | `Map_Sonic2P` (`$1C5300`), animated BG art (`$1E6386`, `$1E8446`), Save Screen art (`$1EB4C6`) | `+$1256C6` .. `+$1282C6` |
| `$300000–$3ED3D4+` | **Entire Sonic 3 upper 1 MB shifted by exactly `+$200000`**: `ArtUnc_Sonic` (`$300000`), `ArtUnc_Tails` (`$3200E0`), `DPLC_Sonic` (`$3428AC`), `DPLC_SuperSonic` (`$342A60`), all AIZ–LBZ chunks/art (`$3A458A–$3ED3D4`) | **`+$200000` exact** |

### 4. Data Select Already Expanded to 4 Characters (Knuckles) + S&K 4-Site `$A130F1` SRAM Banking
- **`SaveScreen_SelectCharacter_4Chars` (`$00C18A` & `$00C19E`):** Character selection wraps `0..3` (`cmpi.w #$3, d0` / `moveq #$3, d0`) instead of Retail Sonic 3's `0..2`, already adding **Knuckles as playable character slot #3**.
- **4-Site `$A130F1` SRAM Bank Switching (`$00B3A8`, `$00B3C0`, `$00B408`, `$00B42C`):** Retail Sonic 3 (2 MB) enabled `$A130F1` once at boot (`$00B640`) and left it on; Nov 3 prototype didn't touch `$A130F1` at all. Dec 22 already uses **Sonic & Knuckles's 4-site toggle-per-access SRAM banking**, required specifically because the ROM exceeded 2 MB (`$200000–$3FFFFF` held ROM data, not SRAM).

### 5. Detailed Breakdown of Early Knuckles (`$016C42–$018284`, [`Code/07_early_knuckles.asm`](Code/07_early_knuckles.asm))
Beyond "based on Tails's flight code", full disassembly reveals:
- **Glide-Launch + Infinite Tails-Flap Hybrid (`$01794C–$0179D8`, `$017060–$017130`):** Pressing A/B/C in midair uncurls Knuckles and snaps horizontal velocity to at least `±$400` (identical to final Knuckles's glide launch speed), then enters Tails's vertical flap loop (`+$8` gravity/frame, `-$20` upward flap up to `-$100` Y-vel) **with no 8-second exhaustion timer**, allowing **infinite flight**. No wall-climbing or wall-sticking code exists yet.
- **Jump & Super Physics:** Normal jump velocity is already Knuckles's signature **`$600`** (`$017868`, vs Sonic's `$680`; underwater `$300`), while **Super Knuckles jumps higher at `$700`** (`$017872`; reduced to `$600` in final S&K) and still copies Super Sonic's ground speeds (`$A00` / `$30` / `$100` at `$016EA2`, vs final S&K `$800` / `$18` / `$C0`).
- **3 Unique Animations Not in S3 or Final S&K (`AniKnuckles_Early`, `$01806A`):**
  - `anim[$05]` (Wait/Idle): `0F D2×10 D3 D4 D5 D6 D7 D8 D9 DA DB DC DD DE FF` — an early 13-frame idle sequence completely replaced in final S&K.
  - `anim[$06]` (Balance 1): `07 9F A0 A1 FF` — early 3-frame balance (expanded to 9 frames `$9F–$A7` at speed `03` in final S&K).
  - `anim[$13]` (Look/Teeter): `07 B1 B3×6 B2 B3 B4 B3 FE 04` — copied from Sonic's structure shifted +1 frame (rewritten in final S&K).
  - `anim[$20]` (Flying, triggered at `$0170D0`): `1F C0 FF` — single static placeholder frame `$C0`.
- **Super Knuckles Placeholder DPLC (`$018240`):** `Knuckles_Load_PLC_Early` uses `DPLC_Knuckles` (`$1211B8`) with `ArtUnc_Knuckles` (`$100000`), but when Super (`$FFFFFE19 != 0`) falls back to `DPLC_SuperSonic` (`$342A60`) while keeping `$100000` as art base.
- **Debug Frame Viewer (`$016C5E`):** Cycles `0..$F9` (250 frames), matching final S&K's `Map_Knuckles` frame count.

### 6. Custom CES Demo Title Art (`$0046C6`) — Including Unused Digits `'8'` and `'9'`
- `ArtNem_TitleDemoText_Custom` (`$0046C6–$004810`, 22 Nemesis tiles, unique to this build) contains custom `"PRESS START"` text (tiles `0–11`, mapped by `Map_TitleScreenText_Demo` frame 8 at `$004394`) and digits **`'0'`–`'9'`** (tiles `12–21`).
- Holding **A+B+C+Up** (`cmpi.b #$71, (Ctrl_1_held).w` at `$00409C`) spawns `Obj_TitleStageSelect_Hidden` (`$0040B6`), which lets Up/Down select stages `0–7` (`$FFFFFE16`) using tiles `12–19` (`'0'`–`'7'`). Tiles `20–21` (**`'8'`** and **`'9'`**) are **unused**.

### 7. Special Stage Demo Modifications & Myth Check
- **Defaults to Stage 4 on Boot (`$0006FE`):** `move.b #$3, ($FFFFFE16).w` hardcodes `Current_special_stage = 3` (Special Stage 4) on cold boot—added specifically for this demo.
- **No Auto-Advance (`$004BDC`):** Retail S3's post-stage `addq.b #1, (Current_special_stage).w` was stripped so the demo stays on the selected stage.
- **Special Stage Speed Is Identical to Retail Sonic 3:** Both `BlueSphere_speed_rate` (`$1000` at `$004A86`) and `BlueSphere_speedup_timer` (`$0708` at `$004A8C`) and the entire Special Stage core (`$004C00–$006876`) are **100% identical** to retail Sonic 3 except for two `Game_mode` constants (`$08` vs `$48` at `$005996` and `$005E82`).
- **Duplicate Special Stage Layouts:** All 8 layouts (`SStage1_Layout`–`SStage8_Layout`, 100% identical to retail S3) exist **twice** in the ROM: the active inline copy at `$006896–$0088D4` (referenced by `SStageLayoutPtrs_Active` at `$006876`) and an unused duplicate in the leftover `$0A0000` bank at `$0AAB54–$0ACB92`.
- **Stripped `ArtNem_SphereTest` (`$042D1A`):** The unused 3D sphere test art (`$960` bytes in retail S3) was removed from the Special Stage art bank.
- **3-Entry `GameModes` Table (`$000744`):** Only modes `$00` (`Sega_And_Title_Screen`), `$04` (`SpecialStage`), and `$08` (`SpecialStage_Results`) remain; Title demo timeout (`$00395E`) loops back to mode `$00`; `SpecialStage_Results` (`$00994A`) waits for any button (`A/B/C/Start`) before returning to Title; `Load_PLC` (`$001928`) points to dummy address `$0012E0` (`Init_Controllers`).
- **Sound Bank (`$0C7190–$100000`):** Verified **0 bytes different** from Retail Sonic 3 (full Z80 driver, all S3 music including prototype/unused slots, all SFX, all DAC samples, and SEGA PCM).
- **Header Quirks (`$000100–$0001FF`):** Region code is `"JUE"` (vs US retail `"U  "`), ROM end is `$000FFFFF` (1 MB), date still reads `(C)SEGA 1993.NOV`, and checksum `$1221` is invalid (calculated `$BD89`, ignored because checksum check is NOPped).

---

## ROM Memory Map

| Range | Size | Description |
|---|---|---|
| `$000000–$000200` | 512 B | 68000 vectors & Genesis header (`JUE`, 1 MB, stale checksum `$1221`) |
| `$000200–$0034FE` | 12.7 KB | Boot (`$FE16=3`), 3-entry `GameModes`, VInt, Pause, VDP, PalCycle, decompressors |
| `$0034FE–$004810` | 4.8 KB | Sega/Title screen, `A+B+C+Up` stage select, custom `ArtNem_TitleDemoText` (`$0046C6`) |
| `$004810–$006896` | 8.1 KB | Blue Spheres Special Stage engine + `SStageLayoutPtrs_Active` (`$006876`) |
| `$006896–$0088D4` | 8.1 KB | Active inline copies of `SStage1_Layout`–`SStage8_Layout` |
| `$0088D4–$00B200` | 10.3 KB | Sprite renderer, `SpecialStage_Results`, `ArtNem_HUD`, `ArtKosM_ResultsGeneral`, HUD |
| `$00B200–$00F542` | 16.8 KB | `SaveScreen` (4-char Knuckles + 4-site `$A130F1` SRAM) & **S2-Grouped Ring Decompressor (`$00FE0000`)** |
| `$00F542–$016C42` | 29.8 KB | Sonic & Tails player engine (4 MB `$300000` art pointers) |
| `$016C42–$018284` | 5.6 KB | **Early Knuckles object** (infinite flap/glide hybrid, unique anims, `$100000` art) |
| `$018284–$040000` | 159.4 KB | Remaining Sonic 3 objects, collision, level resize, screen & BG events (4 MB pointers) |
| `$040000–$05EBE4` | 122.9 KB | Repacked Special Stage & Title Screen art/maps (`ArtNem_SphereTest` stripped) |
| `$05EBE4–$05FFE4` | 5.0 KB | `PalPoint` + 47 palettes (**Early LRZ1 & LRZ2**, Nov 3 FBZ/MHZ/etc.) |
| `$05FFE4–$062AC0` | 10.7 KB | Results & Title Card art (100% identical to Retail S3) |
| `$062AC0–$0A0000` | 245.3 KB | `$FF` padding |
| `$0A0000–$0ACB92` | 50.9 KB | `Character_Speeds`, `Start_Locations`, S3 Sprite layouts, **14 S2-Grouped Ring layouts**, AutoTunnels, duplicate SStage 1–8 layouts |
| `$0ACB92–$0C7190` | 105.5 KB | `$FF` padding |
| `$0C7190–$100000` | 227.6 KB | Retail Sonic 3 Sound Bank (**0 bytes different** from Sonic 3 Final) |
