# Parametric Metalio E-Ink4-Plus 360° Flip Case (PLA)

> [!NOTE]
> **AI Assistance Disclosure:** AI tools were used to assist with developing the parametric OpenSCAD script, documentation, and studio product renders in this repository. All physical dimensions, tolerances, and print-fit iterations were verified and guided by the author.

A fully parametric, **print-in-place 360° flip case** for the **Metalio E-Ink4-Plus** e-reader, designed specifically to print cleanly in rigid **PLA** with **separate captive button STLs** for easy multi-color printing.

![Top Hinge - Light Duo](renders/hero_top_light_duo.png)

---

## Default Variants Gallery

All 6 default variants use **drop-in captive buttons** (exported as separate STLs for easy accent-color printing), **7-knuckle 360° friction hinges**, **curved bottom & retaining-lip fillets**, **side grip textures**, and **light-pull bevel-catch latches** with a center finger pull lip. All three shell profiles share the exact same snug inner device cavity (`71.15 × 122.33 mm`) and scale strictly outward.

### Top Hinge (Notepad Style)

| Profile | Weight | Specs | Almost Closed (`10°`) & Almost Folded Over (`348°`) |
| :--- | :---: | :--- | :---: |
| **Light** *(Default)* | **~21.2 g** | `1.20 mm` walls, `0.48 mm` Isogrid panels (`0.84 mm` 2-wall ribs), outward grip ridges | ![Top Hinge - Light](renders/hero_top_light_duo.png) |
| **Standard** | **~26.0 g** | `1.20 mm` walls, `0.80 mm` solid flat floor & lid, outward grip ridges | ![Top Hinge - Standard](renders/hero_top_standard_duo.png) |
| **Heavy** | **~45.9 g** | `1.60 mm` walls, `1.50 mm` floor, `1.60 mm` lid, alternating ridge/groove grips, `2.50 mm` hinge | ![Top Hinge - Heavy](renders/hero_top_heavy_duo.png) |

### Left Hinge (Book Style)

| Profile | Weight | Specs | Almost Closed (`10°`) & Almost Folded Over (`348°`) |
| :--- | :---: | :--- | :---: |
| **Light** *(Default)* | **~21.2 g** | `1.20 mm` walls, `0.48 mm` Isogrid panels (`0.84 mm` 2-wall ribs), outward grip ridges | ![Left Hinge - Light](renders/hero_left_light_duo.png) |
| **Standard** | **~26.0 g** | `1.20 mm` walls, `0.80 mm` solid flat floor & lid, outward grip ridges | ![Left Hinge - Standard](renders/hero_left_standard_duo.png) |
| **Heavy** | **~45.9 g** | `1.60 mm` walls, `1.50 mm` floor, `1.60 mm` lid, alternating ridge/groove grips, `2.50 mm` hinge | ![Left Hinge - Heavy](renders/hero_left_heavy_duo.png) |

---

## Features
* **3 Shell Profiles (`light`, `standard`, `heavy`):** All profiles share identical inner cavity dimensions (`71.15 × 122.33 mm`), scaling strictly outward so device fit and button alignment stay consistent.
* **Pure 2-Wall Aerospace Isogrid (`light`):** `0.84 mm` diagonal ribs slice as 2 continuous `0.42 mm` wall lines with zero gap-fill over a `0.48 mm` (3-layer) semi-translucent skin. Independent front/back patterns (`isogrid`, `honeycomb`, `concentric`, `waves`, `diagonal`, `solid`) are customizable in OpenSCAD.
* **360° Print-in-Place 7-Knuckle Hinge:** Support-free 45° true-fit conical hinge spine that folds flat over the screen (`0°`) and flat behind the back (`360°`), tuned for firm damped friction at `0.16 mm` layers.
* **Left-Edge or Top-Edge Flip:** Choose book-style (`left`) or notepad-style (`top`) opening.
* **Separate Multi-Color Captive Buttons:** Full-boss-width drop-in flanged caps with a split half-pill volume rocker and tactile index dot, exported as separate STLs (`light/standard` and `heavy`) so you can print them in any accent color.
* **Ergonomic Grip & Easy One-Finger Open:** Outward `0.35 mm` beveled side grip ridges on `light`/`standard` (zero wall thinning), alternating `0.35 mm` ridges + `0.30 mm` inward grooves on `heavy`, curved 52° bottom and 55° retaining-lip fillets, 4-corner relief slits, and a center lid pull lip + case dip.
* **Automated STL Releases:** GitHub Actions automatically builds and publishes all 6 captive-button case STLs plus the 2 matching button-set STLs.

---

## Repository Contents
```text
.
├── .github/
│   └── workflows/
│       └── build-stls.yml   # GitHub Actions workflow (6 cases + 2 separate button STLs)
├── renders/                 # Studio renders of all 6 default variants
├── metalio_flip_case.scad   # Main parametric OpenSCAD model
├── metalio_flip_case.json   # Ready-to-use OpenSCAD Customizer presets
├── LICENSE                  # CC BY-NC-SA 4.0 license
└── README.md                # Usage, slicing, and tuning guide
```

---

## Pre-Built STL Files (Releases & Actions)

Every GitHub Release and workflow run publishes **8 ready-to-print STL files** (cases and buttons separated for easy multi-color printing):

| STL File | Description | Pair With Button STL |
| :--- | :--- | :--- |
| `metalio_top_hinge_light.stl` | Top Hinge — Light case + hinge + lid | `metalio_captive_buttons_light_standard.stl` |
| `metalio_top_hinge_standard.stl` | Top Hinge — Standard case + hinge + lid | `metalio_captive_buttons_light_standard.stl` |
| `metalio_top_hinge_heavy.stl` | Top Hinge — Heavy case + hinge + lid | `metalio_captive_buttons_heavy.stl` |
| `metalio_left_hinge_light.stl` | Left Hinge — Light case + hinge + lid | `metalio_captive_buttons_light_standard.stl` |
| `metalio_left_hinge_standard.stl` | Left Hinge — Standard case + hinge + lid | `metalio_captive_buttons_light_standard.stl` |
| `metalio_left_hinge_heavy.stl` | Left Hinge — Heavy case + hinge + lid | `metalio_captive_buttons_heavy.stl` |
| `metalio_captive_buttons_light_standard.stl` | 4 drop-in captive button caps (Light & Standard) | — |
| `metalio_captive_buttons_heavy.stl` | 4 drop-in captive button caps (Heavy) | — |

---

## Quick Start (Customizing in OpenSCAD)

1. Download and install [OpenSCAD](https://openscad.org/) (2021.01 or newer; development snapshots with the **Manifold** backend enabled are significantly faster).
2. Keep `metalio_flip_case.scad` and `metalio_flip_case.json` in the **same folder**.
3. Open `metalio_flip_case.scad` in OpenSCAD and open **Window → Customizer**.
4. Choose any preset from the **Preset dropdown** (including the 6 default captive-button variants, separate button-only exports, open-cutout variants, and 10–15 min fit test slices).
5. *(Optional)* Switch **`preview_mode`** to `"closed"` or `"flipped_back"` to inspect folded alignment (buttons are automatically previewed assembled in folded modes).
6. Set **`preview_mode`** back to **`"print"`**, press **F6 (Render)**, then **File → Export → Export as STL**.
   * By default, `include_buttons_in_print = false` exports the case, hinge, and lid **without** buttons so you can export or slice the buttons separately (`test_slice_mode = "buttons_only"`). Set `include_buttons_in_print = true` if you prefer everything on one STL.

---

## Recommended Print Settings

| Setting | Recommendation | Why |
| :--- | :--- | :--- |
| **Material** | PLA (or PETG) | Designed around rigid PLA tolerances |
| **Nozzle** | **0.4 mm** | Walls (`1.20` / `1.60 mm`), latch arms (`0.80 mm`), and Isogrid ribs (`0.84 mm`) slice as pure wall perimeters |
| **Layer Height** | **0.16 mm** | Required for crisp 7-knuckle hinge cones, latch teeth, and `0.48 mm` (3-layer) light panels |
| **Walls / Perimeters** | **3–4** | Makes walls, latch arms, and `0.84 mm` Isogrid ribs 100% solid continuous wall paths |
| **Supports** | **Optional — Tree Slim recommended for larger openings** | The case is designed to print support-free, but enabling **Tree Slim** supports (build plate only) for the larger side openings (USB-C, speaker, and button windows) produces cleaner bridging. Keep supports off the hinge knuckles. |
| **Elephant's Foot Compensation** | **0.15 – 0.20 mm** | Prevents first-layer squish from fusing the hinge knuckles |
| **Bed Orientation** | Flat (`Z = 0`) | **Left Hinge:** ~160 × 126 mm. **Top Hinge:** ~76 × 262 mm — rotate **45° on Z** to fit standard 220–256 mm beds |

> **Tip:** Print the buttons STL in a contrasting accent color (e.g., matte red/orange on bone white) with **Concentric** top surface pattern at `0.16 mm` layers.

---

## Assembly & Break-In

1. **Free the hinge:** After the build plate cools, hold the case and spine close to the knuckles and gently rock each hinge axis back and forth until both axes rotate smoothly through 360°.
2. **Install captive buttons:** Drop the 4 flanged button caps into their recessed pockets from the **inside** of the right wall before inserting the device. The 2 half-pill caps form the split middle volume rocker (the cap with the tactile index dot goes in the upper middle slot).
3. **Insert the reader:** Hook the **right (button) edge** into the case first so the captive caps stay seated, then press the left corners down until the curved retaining lip clicks over the bezel.

---

## Parameter Tuning Guide

All dimensions are in millimeters (`mm`) and can be adjusted in the OpenSCAD Customizer:

### Shell & Pattern
* **`shell_profile`** *(default `"light"`)* — `"light"`, `"standard"`, or `"heavy"`.
* **`ul_floor_pattern` / `ul_lid_pattern`** *(default `"isogrid"`)* — Independent inner-panel patterns when `shell_profile == "light"` (`"isogrid"`, `"honeycomb"`, `"concentric"`, `"waves"`, `"diagonal"`, `"solid"`).
* **`ul_rib_w`** *(default `0.84`)* — `0.84` = 2 pure `0.42 mm` wall lines (zero gap-fill); `1.68` = 4 wall lines.

### Hinge Feel
* **`hinge_tol`** *(default `0.14`)* — Radial clearance inside the conical pins (`0.14` = firm damped friction, `0.16` = medium, `0.20` = free / PETG).
* **`hinge_gap`** *(default `0.16`)* — Axial gap between knuckles. Increase to `0.20 – 0.24` if knuckles fuse on the first layer.

### Device Fit & Retention
* **`pla_clearance`** *(default `0.00`)* — Total XY inner cavity adjustment. Increase (`+0.15`) if your printer runs tight; decrease (`-0.10`) for a snugger fit.
* **`lip_overhang`** *(default `1.00`)* — Retaining lip overhang on thin shells (automatically capped at `0.70 mm` on `heavy` for easy PLA insertion/removal).
* **`slit_corners`** *(default `"all"`)* — `"all"` cuts relief slits at all 4 corners; `"top_only"` keeps the bottom palm corners solid.

### Latch Snap & Buttons
* **`latch_style`** *(default `"bevel_catch"`)* — `"bevel_catch"` (`2.70 mm` light elastic snap), `"flush_clip"` (`3.80 mm` firmer snap), or `"none"`.
* **`latch_grab_adjust`** *(default `0.00`)* — Fine-tune snap tooth bite in small steps (`±0.05 mm`).
* **`captive_btn_recess`** *(default `0.56`)* — Inner clearance behind the button caps to prevent accidental presses when flexing the case.
* **`captive_tol`** *(default `0.25`)* — Radial sliding clearance around each button cap.

---

## Automated STL Builds (GitHub Actions)

This repository includes [`.github/workflows/build-stls.yml`](.github/workflows/build-stls.yml):
* **On push to `main`** (when `.scad`, `.json`, or the workflow changes) or via **Actions → Run workflow**, GitHub compiles all **6 captive-button case STLs** and **2 separate captive-button STLs** and attaches them as workflow artifacts.
* **On pushing a version tag** (e.g. `git tag v2.0.0 && git push origin v2.0.0`), GitHub automatically publishes a **Release** with all 8 pre-rendered `.stl` files attached.

---

## Credits

Base device dimensions and design inspiration are credited to the [Metalio E-Ink 4 Plus Grip and Snap Cover](https://makerworld.com/en/models/3833173-metalio-e-ink-4-plus-grip-and-snap-cover#profileId-4426229) on MakerWorld.

---

## License

This project is licensed under the **Creative Commons Attribution-NonCommercial-ShareAlike 4.0 International (CC BY-NC-SA 4.0)** license. See the [LICENSE](LICENSE) file for details.
