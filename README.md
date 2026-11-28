# DISCLAIMER

Any and all content presented in this repository is presented for informational, historical preservation, and educational research purposes only. Commercial usage is expressly prohibited. No ownership is claimed over any original code, artwork, or audio belonging to SEGA. You assume full responsibility for using this repository responsibly.

---

# Sonic the Hedgehog 3 (Dec 22, 1993 Demo) Disassembly

A bit-perfect, labeled Macro Assembler AS (`asl`) split disassembly of **`Sonic The Hedgehog 3 (Dec 22, 1993 demo).bin`** (cartridge label **`Sonic 3 CES 12/22/93`**, also known as the **Winter CES 1994 prototype** or **[Sonic 3 Special Stage Demo](https://tcrf.net/Proto:Sonic_the_Hedgehog_3/Sonic_3_Special_Stage_Demo)** on The Cutting Room Floor), released by [Hidden Palace](https://hiddenpalace.org/Sonic_The_Hedgehog_3_(Dec_22,_1993_demo)) during *A Blue Sphere Thanksgiving* from the collection of former Sega Technical Institute director Roger Hector.

Compiled roughly one month **after** retail *Sonic 3* was finalized (Nov 20, 1993), this 1 MB cartridge strips regular zones to showcase the Blue Spheres Special Stages—while inadvertently preserving a snapshot of Sega Technical Institute's active **4 MB combined *Sonic 3 & Knuckles* development codebase** from late December 1993.

## ROM Identification

| Field | Value |
|---|---|
| **Release Name** | `Sonic The Hedgehog 3 (Dec 22, 1993 demo).bin` |
| **Cartridge Label** | `Sonic 3 CES 12/22/93` |
| **TCRF Article** | [`Proto:Sonic_the_Hedgehog_3/Sonic_3_Special_Stage_Demo`](https://tcrf.net/Proto:Sonic_the_Hedgehog_3/Sonic_3_Special_Stage_Demo) |
| **Hidden Palace** | [`Sonic The Hedgehog 3 (Dec 22, 1993 demo)`](https://hiddenpalace.org/Sonic_The_Hedgehog_3_(Dec_22,_1993_demo)) |
| **Size** | 1,048,576 bytes (1 MB / 8 Mbit) |
| **CRC32** | `f3243231` |
| **MD5** | `9fb6fbc9911767ca9df4d27cb577530f` |
| **SHA-1** | `bf762d4cd8af3bf6367f3ff70d93ed235ade8f7d` |
| **SHA-256** | `5dec3b623ce0171f802c93e5452d237f38aee6f210ae8ac676ece4542a21d731` |

---

## Building & Bit-Perfect Verification

This repository bundles cross-platform Macro Assembler AS (`asl` / `asw.exe`) and `p2bin` binaries in `build_tools/` (sourced from [`sonicretro/skdisasm`](https://github.com/sonicretro/skdisasm)), so you can clone and build a bit-perfect ROM out of the box with no external dependencies.

### macOS / Linux / FreeBSD
```bash
./build.sh
```

### Windows
```bat
build.bat
```

Both scripts assemble `s3demo.asm` into `s3demo.bin` (1,048,576 bytes) and verify its SHA-256 hash against the original prototype dump:

```text
Expected SHA-256: 5dec3b623ce0171f802c93e5452d237f38aee6f210ae8ac676ece4542a21d731
```

---

## Repository Structure

```text
.
├── s3demo.asm               # Top-level ROM layout ($000000–$100000)
├── s3demo.constants.asm     # RAM and hardware constants
├── build.sh / build.bat     # Cross-platform build & SHA-256 verification scripts
├── build_tools/             # Bundled AS (asl/asw.exe) and p2bin binaries
├── Code/                    # Split, labeled 68000 source ($000000–$040000)
│   ├── 01_header_boot_vint.asm
│   ├── 02_title_screen.asm
│   ├── 03_special_stage.asm
│   ├── 04_sprites_ssresults.asm
│   ├── 05_savescreen_rings.asm
│   ├── 06_sonic_tails.asm
│   ├── 07_early_knuckles.asm
│   └── 08_objects_events.asm
├── General/                 # Split Title, Special Stage, HUD, and Palette assets
│   ├── Title/
│   ├── Special Stage/
│   ├── HUD/
│   └── Palettes/            # palettes.asm + all 47 extracted palettes
├── Levels/                  # level_layouts.asm + sprite layouts & 14 S2-grouped ring layouts
├── Sound/                   # Retail Sonic 3 sound bank ($0C7190–$100000)
└── FINDINGS.md              # Full technical analysis & undocumented discoveries
```

---

## High-Level ROM Map

| Range | Size | Contents |
|---|---|---|
| `$000000–$000200` | 512 B | 68000 vectors & Genesis header (`JUE`, 1 MB, stale checksum `$1221`) |
| `$000200–$0034FE` | 12.7 KB | Boot (`Current_special_stage = 3`), 3-entry `GameModes`, VInt, Pause, VDP, decompressors |
| `$0034FE–$004810` | 4.8 KB | Sega/Title screen, `A+B+C+Up` stage select (`0–7`), custom `ArtNem_TitleDemoText` (`$0046C6`) |
| `$004810–$0088D4` | 16.2 KB | Blue Spheres Special Stage engine + active inline `SStage1_Layout`–`SStage8_Layout` |
| `$0088D4–$00B200` | 10.3 KB | Sprite renderer, `SpecialStage_Results`, `ArtNem_HUD`, `ArtKosM_ResultsGeneral`, HUD |
| `$00B200–$00F542` | 16.8 KB | `SaveScreen` (4-character Knuckles select + 4-site `$A130F1` SRAM banking) & **S2-grouped ring decompressor** |
| `$00F542–$016C42` | 29.8 KB | Sonic & Tails player engine (with 4 MB `$300000` art pointers) |
| `$016C42–$018284` | 5.6 KB | **Early Knuckles object** (glide-launch / infinite Tails-flap hybrid, unique anims, `$100000` art) |
| `$018284–$040000` | 159.4 KB | Remaining Sonic 3 objects, collision, level resize, screen & BG events (4 MB dev pointers) |
| `$040000–$05EBE4` | 122.9 KB | Repacked Special Stage & Title Screen art/maps (`ArtNem_SphereTest` stripped) |
| `$05EBE4–$05FFE4` | 5.0 KB | `PalPoint` + 47 palettes (**Early LRZ1 & Early LRZ2**, restored Nov 3 FBZ/MHZ palettes) |
| `$05FFE4–$062AC0` | 10.7 KB | Results & Title Card art (byte-identical to Retail Sonic 3) |
| `$062AC0–$0A0000` | 245.3 KB | `$FF` padding |
| `$0A0000–$0ACB92` | 50.9 KB | `Character_Speeds`, `Start_Locations`, S3 sprite layouts, **14 S2-grouped ring layouts**, AutoTunnels, duplicate SStage 1–8 layouts |
| `$0ACB92–$0C7190` | 105.5 KB | `$FF` padding |
| `$0C7190–$100000` | 227.6 KB | Retail Sonic 3 Sound Bank (**0 bytes different** from Retail Sonic 3) |

---

## Summary of Undocumented Findings

Full technical details, hex tables, and disassembly citations are documented in **[`FINDINGS.md`](FINDINGS.md)**. Highlights include:

- **Unique Sonic 2-Style Grouped Ring Compression & Runtime Bubble-Sorter (`$00F46A`, `$0A1816–$0A9F06`):** Absent from the Nov 3 prototype, retail *Sonic 3*, and retail *Sonic & Knuckles*. All 14 zone ring tables were compressed into Sonic 2's grouped format (saving 5,516 bytes / 38.2%) and decompressed + bubble-sorted at runtime into `$00FE0000` (extended dev-kit RAM; aliases `Chunk_table` on retail hardware).
- **Early Lava Reef Zone Act 2 Palette (`$05FAA4`):** Alongside the previously noted early LRZ1 palette (`$05FA44`), `PalPoint #29` contains an early LRZ2 palette (37/48 colors match final S&K `Pal_LRZ2`, with bright molten lava still active in Line 2 instead of final S&K's cooled dark stone). Nov 3 prototype palettes for FBZ (`$05F524`) and MHZ (`$05F8C4`) also remain intact.
- **Reconstructed 4 MB Combined *Sonic 3 & Knuckles* Dev ROM Layout:** 125 dangling pointers (`$100000–$3ED3D4`) reveal a 4 MB combined build with `ArtUnc_Knuckles` (`$100000`, 130 KB), `Map_Knuckles` (`$11FD40`), `DPLC_Knuckles` (`$1211B8`), and Sonic 3's entire upper 1 MB shifted up by exactly `+$200000` to `$300000–$3FFFFF`.
- **4-Character Data Select & S&K-Style 4-Site `$A130F1` SRAM Banking (`$00B3A8–$00C19E`):** `SaveScreen` already wraps character selection `0..3` to include Knuckles and toggles `$A130F1` around every SRAM read/write (required for >2 MB ROMs).
- **Early Knuckles Physics & 3 Unique Animations (`$016C42–$018284`):** Midair A/B/C launches at `±$400` X-velocity (final glide launch speed) into an **infinite** Tails-style flapping loop with no exhaustion timer and no wall climbing. Normal jump is already `$600`, while Super Knuckles jumps higher at `$700` and copies Super Sonic's `$A00` speed. `AniKnuckles_Early` (`$01806A`) preserves 3 unique animations (`Wait`, `Balance`, `Look`) not found in S3 or final S&K.
- **Custom CES Demo Title Art & Special Stage Details:** `ArtNem_TitleDemoText` (`$0046C6`) contains custom `"PRESS START"` art and digits `0–9` (with `'8'` and `'9'` unused). Boot (`$0006FE`) defaults to Special Stage 4 (`$FE16 = 3`), post-stage auto-advance is removed, and Special Stage speed (`$1000` / `$0708`) is verified **identical** to retail *Sonic 3*.

---

## Credits

- **[`sonicretro/skdisasm`](https://github.com/sonicretro/skdisasm) & Sonic Retro Contributors** — Base *Sonic 3 & Knuckles* disassembly labels, RAM/hardware constants, directory conventions, and cross-platform Macro Assembler AS (`asl` / `p2bin`) build tools.
- **[`Awuwunya/Sonic-3-93-Nov-03`](https://github.com/Awuwunya/Sonic-3-93-Nov-03)** — November 3, 1993 prototype reference used for cross-version palette and ring-format comparison.
- **Hidden Palace, drx, Ashley Rojas, Sazpaimon, Liliam, and the "A Blue Sphere Thanksgiving" Donors** — For acquiring, preserving, and releasing the December 22, 1993 prototype cartridge from Roger Hector's collection.
