# Parametric Metalio E-Ink4-Plus 360° Flip Case (PLA)

> [!NOTE]
> **AI Assistance Disclosure:** AI tools were used to assist with developing the parametric OpenSCAD script, documentation, and studio product renders in this repository. All physical dimensions, tolerances, and print-fit iterations were verified and guided by the author.

A fully parametric, **print-in-place 360° flip case** for the **Metalio E-Ink4-Plus** e-reader, designed specifically to print cleanly in rigid **PLA** with **no supports**.

![Left Hinge - Captive Buttons (Closed)](renders/02_left_hinge_captive_closed.png)

## Preset Gallery

### Left Hinge — Captive Buttons (Default)
| Print Layout (Flat) | Closed | 360° Flipped Back |
| :---: | :---: | :---: |
| ![Left Hinge Captive Open](renders/01_left_hinge_captive_open.png) | ![Left Hinge Captive Closed](renders/02_left_hinge_captive_closed.png) | ![Left Hinge Captive Flipped Back](renders/03_left_hinge_captive_flipped_back.png) |

### Top Hinge — Captive Buttons
| Print Layout (Flat) | Closed | 360° Flipped Back |
| :---: | :---: | :---: |
| ![Top Hinge Captive Open](renders/05_top_hinge_captive_open.png) | ![Top Hinge Captive Closed](renders/06_top_hinge_captive_closed.png) | ![Top Hinge Captive Flipped Back](renders/06b_top_hinge_captive_flipped_back.png) |

### Open Cutout Variants & Test Slices
| Left Hinge — Open Cutout | Top Hinge — Open Cutout | Fit & Tolerance Test Slices |
| :---: | :---: | :---: |
| ![Left Hinge Open Cutout](renders/04_left_hinge_open_cutout.png) | ![Top Hinge Open Cutout](renders/07_top_hinge_open_cutout.png) | ![Test Slices Showcase](renders/08_test_slices_showcase.png) |

---

## Features
* **360° Print-in-Place Double Hinge:** Support-free 45° conical hinge spine that folds flat over the screen (0°) and flat behind the back (360°), tuned for a firm friction hold at 0.16 mm layers.
* **Left-Edge or Top-Edge Flip:** Switch between book-style (`left`) and notepad-style (`top`) opening with one setting.
* **PLA-Friendly Snap Fit:** 4-corner relief slits and a lead-in chamfered retaining lip allow easy insertion and removal in rigid PLA without stressing the e-ink screen.
* **Slim Elastic Latches:** Low-profile recessed tooth latches designed to flex within PLA's elastic limit even with the device seated inside.
* **Modular Side Button Options:** Choose between drop-in captive buttons (with an independently split volume rocker), an open side cutaway, print-in-place captive buttons, a snap-in button cartridge, or wall cantilevers.
* **Ergonomic Beveled Profile:** Matched inner and outer bottom bevels cradle the reader's curved back while keeping solid 4-perimeter wall strength.
* **Built-In Test Slices:** Export a 10–15 minute test strip for the hinge, latch, or buttons before committing to a full print.
* **Automated STL Releases:** Includes a GitHub Actions workflow that automatically renders and publishes `.stl` files for every preset.

---

## Repository Contents
```text
.
├── .github/
│   └── workflows/
│       └── build-stls.yml   # GitHub Actions workflow to auto-render all STL presets
├── renders/                 # Studio renders of the presets and folded poses
├── metalio_flip_case.scad   # Main parametric OpenSCAD model
├── metalio_flip_case.json   # Ready-to-use OpenSCAD Customizer presets
├── LICENSE                  # CC BY-NC-SA 4.0 license
└── README.md                # Usage, slicing, and tuning guide
```

---

## Quick Start (Using Presets in OpenSCAD)

1. Download and install [OpenSCAD](https://openscad.org/) (2021.01 or newer; development snapshots with the **Manifold** backend enabled are significantly faster).
2. Keep `metalio_flip_case.scad` and `metalio_flip_case.json` in the **same folder**.
3. Open `metalio_flip_case.scad` in OpenSCAD.
4. Open the Customizer panel via **Window → Customizer** (ensure *Hide Customizer* is unchecked).
5. Select a configuration from the **Preset dropdown** at the top of the Customizer:

| Preset | Hinge Edge | Side Buttons | Notes |
| :--- | :--- | :--- | :--- |
| **Left Hinge - Captive Buttons (Default)** | Left (`-X`) | Drop-in captive caps (split rocker) | Prints flat with 4 loose button caps next to the case |
| **Left Hinge - Open Cutout** | Left (`-X`) | Open cutaway | Direct access to native orange buttons |
| **Top Hinge - Captive Buttons** | Top (`+Y`) | Drop-in captive caps (split rocker) | Rotate 45° on Z in slicer for 220–256 mm beds |
| **Top Hinge - Open Cutout** | Top (`+Y`) | Open cutaway | Rotate 45° on Z in slicer for 220–256 mm beds |
| **Test Slice - Hinge & Latch (Left / Top)** | Left / Top | — | ~10 min print to check hinge drag & latch snap |
| **Test Slice - Captive Buttons** | Left | Drop-in captive caps | ~15 min print to check button alignment & feel |

6. *(Optional)* Switch **`preview_mode`** to `"closed"` or `"flipped_back"` to inspect folded alignment.
7. Set **`preview_mode`** back to **`"print"`**, press **F6 (Render)**, then **File → Export → Export as STL**.

---

## Recommended Print Settings

| Setting | Recommendation | Why |
| :--- | :--- | :--- |
| **Material** | PLA (or PETG) | Designed around rigid PLA tolerances |
| **Nozzle** | 0.4 mm | Walls (`1.60 mm`) and latch arms (`0.80 mm`) are multiples of 0.4 mm |
| **Layer Height** | **0.16 mm** | Required for crisp hinge cones, latch teeth, and button seams |
| **Walls / Perimeters** | 3–4 | Makes the walls and latch arms 100% solid perimeters |
| **Supports** | **Off (None)** | All bevels, cones, and recesses are self-supporting (≤ 45°) |
| **Elephant's Foot Compensation** | **0.15 – 0.20 mm** | Prevents first-layer squish from fusing the hinge knuckles |
| **Bed Orientation** | Flat (`Z = 0`) | **Left Hinge:** ~163 × 126 mm. **Top Hinge:** ~76 × 264 mm — rotate **45° on Z** to fit standard 220–256 mm beds |

> **Tip:** Before printing a full case, print **`Test Slice - Hinge & Latch`** (~8 g of PLA, ~12 min). Every printer's extrusion flow varies slightly, and a quick test slice lets you dial in hinge friction and latch click first.

---

## Assembly & Break-In

1. **Free the hinge:** After the plate cools, hold the case and spine close to the knuckles and gently rock each hinge axis back and forth until both axes rotate smoothly through 360°.
2. **Install captive buttons (if using `captive_buttons`):** Drop the 4 flanged button caps into their recessed pockets from the **inside** of the right wall before inserting the device. The 2 identical medium caps go in the split middle volume slots.
3. **Insert the reader:** Hook the **right (button) edge** into the case first so the captive caps stay seated, then press the left corners down until the retaining lip clicks over the bezel.

---

## Parameter Tuning Guide

All dimensions are in millimeters (`mm`) and can be adjusted in the OpenSCAD Customizer:

### Hinge Feel
* **`hinge_tol`** *(default `0.16`)* — Radial clearance inside the conical pins.
  * Fused or too stiff? Increase to `0.18 – 0.22`.
  * Too loose/floppy? Decrease to `0.14`.
* **`hinge_gap`** *(default `0.20`)* — Axial gap between knuckles. Increase to `0.25 – 0.30` if knuckles touch on the first layer.

### Device Fit & Retention
* **`pla_clearance`** *(default `0.00`)* — Total XY inner cavity adjustment. Increase (`+0.15`) if your printer runs tight; decrease (`-0.15`) for a tighter fit.
* **`lip_overhang`** *(default `0.66`)* — How far the top retaining lip grips the front bezel. Lower to `0.45 – 0.55` for easier removal.
* **`slit_corners`** *(default `"all"`)* — `"all"` cuts relief slits at all 4 corners for easiest insertion; `"top_only"` keeps the bottom palm corners solid.

### Latch Snap
* **`latch_style`** *(default `"bevel_catch"`)* — `"bevel_catch"` (3.2 mm slim elastic snap), `"flush_clip"` (3.8 mm deeper snap), or `"none"` (flat lid).
* **`latch_count`** *(default `2`)* — `1` or `2` latches on the edge opposite the hinge.
* **`latch_grab_adjust`** *(default `0.00`)* — Fine-tune snap tooth bite in small steps (`±0.05 mm`).

### Captive Buttons
* **`captive_btn_recess`** *(default `0.55`)* — Inner clearance behind the button caps. Increase if buttons accidentally trigger when the device is inserted; decrease (`0.35 – 0.45`) if there is noticeable dead travel.
* **`captive_tol`** *(default `0.30`)* — Sliding clearance around each button stem. Increase to `0.35` if caps bind in their windows.
* **`split_rocker`** *(default `true`)* — Keeps Volume Up and Volume Down as two separate, jam-free buttons.

---

## Automated STL Builds (GitHub Actions)

This repository includes `.github/workflows/build-stls.yml`:
* **On push to `main`** (when `.scad` or `.json` changes) or via the **Actions → Run workflow** button, GitHub automatically compiles all 4 main STL presets and 3 test slices and attaches them as downloadable workflow artifacts.
* **On pushing a version tag** (e.g. `git tag v1.0.0 && git push origin v1.0.0`), GitHub automatically creates a **Release** with all pre-rendered `.stl` files attached for users who don't want to install OpenSCAD.

---

## Credits

Base device dimensions and design inspiration are credited to the [Metalio E-Ink 4 Plus Grip and Snap Cover](https://makerworld.com/en/models/3833173-metalio-e-ink-4-plus-grip-and-snap-cover#profileId-4426229) on MakerWorld.

---

## License

This project is licensed under the **Creative Commons Attribution-NonCommercial-ShareAlike 4.0 International (CC BY-NC-SA 4.0)** license. See the [LICENSE](LICENSE) file for details.
