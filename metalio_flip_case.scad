// =========================================================
// Parametric Metalio E-Ink4-Plus 360° Flip Case
// 0.16mm PLA: Friction Hinge + Elastic Latch + Split Captive Buttons
// License: CC BY-NC-SA 4.0
// =========================================================

/* [Flip Orientation, Preview & Test Print] */
// "left" = hinged on left (-X) edge | "top" = hinged on top (+Y) edge
flip_edge       = "left"; // ["left", "top"]
// "heavy" = thick 1.6mm armor shell (~46g) | "standard" = solid 1.2mm wall / 0.8mm floor & lid (~26g) | "light" = 1.2mm wall + patterned 0.48mm inner panels (~21g)
shell_profile    = "light"; // ["heavy", "standard", "light"]
// Independent inner-panel patterns when shell_profile == "light" ("solid" fills flat like standard)
ul_floor_pattern = "isogrid";    // ["solid", "isogrid", "honeycomb", "concentric", "waves", "diagonal"]
ul_lid_pattern   = "isogrid";    // ["solid", "isogrid", "honeycomb", "concentric", "waves", "diagonal"]
ul_rib_w         = 0.84;         // 0.84 = 2 pure 0.42mm wall lines (zero gap-fill) | 1.68 = 4 wall lines
// "print" = flat on bed for STL export | "closed" = folded shut | "flipped_back" = 360° behind case
preview_mode    = "print"; // ["print", "closed", "flipped_back"]
// "none" = full case | "buttons" = 72mm right-wall button test | "buttons_only" = drop-in caps only | "hinge_latch" = hinge+latch test strip
test_slice_mode          = "none"; // ["none", "hinge_latch", "buttons", "buttons_only"]
// false = export case+hinge+lid only (recommended for multi-color button printing) | true = include loose buttons next to case
include_buttons_in_print = false;

/* [Right (+X) Side Buttons] */
// "captive_buttons"  = 4 drop-in flanged caps (recommended for crisp feel)
// "pip_captive"      = print-in-place dovetail floating buttons
// "button_cartridge" = flush 1-piece snap-in modular cartridge
// "flex_buttons"     = print-in-place wall cantilevers
// "cutout"           = open side cutaway
right_button_style = "captive_buttons"; // ["captive_buttons", "cutout", "pip_captive", "button_cartridge", "flex_buttons"]
split_rocker       = true;  // Splits long middle rocker into 2 independent buttons (prevents jamming)
rocker_split_gap   = 1.40;  // Solid wall divider between Volume Down & Volume Up
btn_z_rel          = 4.20;  // Button center height above inner floor
btn_h              = 4.20;  // Full-boss-width pill window height (Z)

// Drop-in Captive Cap settings ("captive_buttons")
btn_boss_out            = 0.85;  // Slim beveled swell on right wall (2 solid perimeters on thin walls, 3 on heavy)
captive_tol             = 0.25;  // Radial sliding clearance around each cap
captive_flange_t        = 0.64;  // Rear retaining flange thickness (4 layers @ 0.16mm)
captive_btn_recess      = 0.56;  // Inner recess clearance so wall flex doesn't pre-press switches
captive_cap_protr       = 0.99;  // Tactile protrusion past outer boss
captive_cap_chamfer     = 0.30;  // Tip chamfer on outer face of each cap
captive_tactile_dot     = true;  // Raised tactile index dot on upper split-rocker cap
captive_dot_h           = 0.32;  // Tactile index dot height (2 layers @ 0.16mm)
captive_pocket_y_margin = 0.55;  // Extra inner pocket Y clearance around flange
captive_pocket_z_margin = 0.35;  // Extra inner pocket Z clearance around flange

// Print-in-Place Captive Floating settings ("pip_captive")
pip_xy_tol         = 0.30;  // Horizontal Y & dovetail clearance
pip_z_gap          = 0.32;  // Vertical Z clearance (2 layers @ 0.16mm)
pip_dovetail       = 0.75;  // Internal 45° retention flare per end
pip_btn_recess     = 0.50;  // Inner face clearance from inner wall
pip_cap_protr      = 0.45;  // Tactile protrusion past outer boss
pip_breakaway_tabs = true;  // Tiny 0.45mm breakaway nibs under buttons

// Flush Snap-In Cartridge settings ("button_cartridge")
cart_tol           = 0.18;
cart_flange_t      = 0.65;
cart_slot_gap      = 0.45;
cart_flex_t        = 0.90;
cart_outer_bump    = 0.50;

// Wall cantilever settings ("flex_buttons")
btn_slot_gap       = 0.65;
btn_flex_t         = 0.85;
btn_outer_bump     = 0.45;
btn_plunger_reach  = 0.00;

// Button Y positions & lengths (measured from outer bottom edge Y = 0)
btn1_y_center = 42.95;
btn1_len      = 7.6;
btn1_flex_len = 11.5;

btn2_y_center = 67.25;
btn2_len      = 27.3;

btn3_y_center = 94.4;
btn3_len      = 13.5;

/* [Elastic PLA Latch Style & Count] */
// "bevel_catch" = 3.2mm elastic tooth snap | "flush_clip" = 3.8mm deeper elastic snap | "none" = flat lid
latch_style        = "bevel_catch"; // ["bevel_catch", "flush_clip", "none"]
latch_count        = 2;     // [1, 2]
latch_w            = 10.0;
latch_grab_adjust  = 0.00;  // +0.06 = firmer, -0.06 = lighter (keep small for PLA)
latch_y_bottom     = 22.5;  // Used when flip_edge == "left"
latch_y_top        = 111.7; // Used when flip_edge == "left"
top_latch_x_offset = 18.5;  // Used when flip_edge == "top"

/* [Cover Finger Pull Lip & Case Dip (Center of Latching Edge)] */
enable_pull_tab = true;
pull_tab_w      = 14.0; // Width of subtle lid pull lip
pull_tab_out    = 0.85; // Very slight outward lip on lid center
pull_dip_depth  = 0.70; // Very slight finger-catch dip on case rim under lip

/* [Device Cavity Dimensions (mm) — Snug Fit] */
dev_base_w         = 71.15;
dev_base_l         = 122.33;
dev_base_r         = 5.71;
dev_wall_h         = 4.90;
dev_total_h        = 8.70;
pla_clearance      = 0.00;
inner_bottom_bevel = 1.85;

/* [Slim Solid-Perimeter Shell (mm)] */
wall_t        = 1.60;
floor_t       = 1.50;
lid_t         = 1.60;

/* [Edge Bevels (mm)] */
bottom_bevel  = 2.60; // Larger curved 52°-start bottom fillet height (support-free @ 0.16mm)
top_bevel     = 0.55;
lid_bevel     = 0.55;

/* [PLA Retaining Lip (mm)] */
lip_overhang  = 1.00;
lip_z_rel     = 7.30;
lip_flat      = 0.25;
lip_lead_in   = 0.50;

/* [Corner Relief Slits (All 4 Corners for Easy Insertion)] */
enable_relief_slits = true;
slit_corners        = "all"; // ["all", "top_only"]
slit_w              = 1.10;
slit_z_margin       = 0.35;

/* [Damped Friction 360° Hinge — Tuned for 0.16mm] */
hinge_r             = 2.50;
hinge_z             = 2.35;
hinge_wall_gap      = 0.20;
left_hinge_knuckles = 7;
top_hinge_knuckles  = 7;
hinge_gap           = 0.16;
hinge_tol           = 0.14; // 0.14 = firm damped friction | 0.16 = medium | 0.20 = free/PETG
hinge_pin_r         = 1.35;
hinge_pin_h         = 1.15;
spine_chamfer       = 0.35;

/* [Front (-Y) USB-C Cutout & Floor Relief] */
usbc_w          = 15.20;
usbc_z_min_rel  = 0.00;
usbc_z_max_rel  = 6.53;
usbc_r          = 1.60;
usbc_relief_w   = 12.80;
usbc_relief_in  = 6.24;
usbc_relief_dep = 0.00; // 0 = no floor relief recess

/* [Front (-Y) Speaker Cutout] */
front_pill_z_min_rel = 3.25;
front_pill_z_max_rel = 5.55;
front_pills = [
    [19.90, 18.2]
];

/* [Top (+Y) Microphone Cutouts — Aligned] */
back_pill_z_min_rel = 3.10;
back_pill_z_max_rel = 5.70;
back_pills = [
    [-14.85, 3.4],
    [ 14.85, 3.4]
];

/* [Legacy Open Cutout Dimensions] */
right_cut_y_min_rel = 34.53;
right_cut_y_max_rel = 103.53;
right_cut_inset     = 2.19;
right_cut_r         = 3.50;

/* [Side Grip Ridges / Grooves] */
enable_grips      = true;
grip_style        = "ridges"; // ["ridges", "grooves"]
grip_protr        = 0.35;     // Outward ridge protrusion ("ridges" mode — zero wall thinning)
grip_depth        = 0.30;     // Inward groove depth (alternating ridge+groove wave on heavy 1.6mm walls)
grip_w            = 1.25;
grip_pitch        = 2.80;
grip_z_margin     = 0.20;
grip_z_top_margin = 0.45;
grip_y_margin     = 4.00;

/* [Resolution] */
$fn = 36;

// =========================================================
// Derived Dimensions & Hinge Kinematics
// =========================================================
is_thin  = (shell_profile != "heavy");
is_light = (shell_profile == "light");

// Effective shell, bevel, hinge & grip dimensions (all profiles share exact inner cavity, scaling outward only)
eff_wall_t        = is_thin ? 1.20 : wall_t;
eff_floor_t       = is_thin ? 0.80 : floor_t;
eff_lid_t         = is_thin ? 0.80 : lid_t;
eff_lip_overhang  = is_thin ? lip_overhang : min(lip_overhang, 0.70); // Keeps 1.6mm heavy walls easy to snap in PLA
eff_bottom_bevel  = is_thin ? 2.40 : bottom_bevel;
eff_top_bevel     = is_thin ? 0.32 : top_bevel;
eff_lid_bevel     = is_thin ? 0.32 : lid_bevel;
eff_hinge_r       = is_thin ? 2.05 : hinge_r;
eff_hinge_z       = is_thin ? 1.90 : hinge_z;
eff_hinge_pin_r   = is_thin ? 1.20 : hinge_pin_r;
eff_hinge_pin_h   = is_thin ? 1.10 : hinge_pin_h;
eff_spine_chamfer = is_thin ? 0.25 : spine_chamfer;
eff_grip_depth    = is_thin ? 0.00 : grip_depth;

// Preserve exact switch & latch alignment relative to inner cavity when wall thickness changes
y_wall_shift    = eff_wall_t - wall_t;
eff_btn1_y      = btn1_y_center + y_wall_shift;
eff_btn2_y      = btn2_y_center + y_wall_shift;
eff_btn3_y      = btn3_y_center + y_wall_shift;
eff_latch_y_bot = latch_y_bottom + y_wall_shift;
eff_latch_y_top = latch_y_top + y_wall_shift;

// Light inner weight-relief pocket settings (0.48mm = 3 solid layers @ 0.16mm)
ul_skin_t     = 0.48;
ul_pocket_dep = max(0, eff_floor_t - ul_skin_t);
ul_lid_dep    = max(0, eff_lid_t - ul_skin_t);
ul_border     = 2.6;
ul_rib_pitch  = 16.0;

in_w    = dev_base_w + pla_clearance;
in_l    = dev_base_l + pla_clearance;
in_r    = dev_base_r + pla_clearance / 2;

outer_w = in_w + 2 * eff_wall_t;
outer_l = in_l + 2 * eff_wall_t;
outer_r = in_r + eff_wall_t;
outer_h = eff_floor_t + dev_total_h;

cavity_z_top = eff_floor_t + dev_wall_h;
lip_z_peak   = eff_floor_t + lip_z_rel;
btn_z_c      = eff_floor_t + btn_z_rel;

h_offset  = eff_hinge_r + hinge_wall_gap;
spine_len = outer_h + eff_lid_t - 2 * eff_hinge_z;

// Left-edge hinge coordinates
hinge1_x       = -h_offset;
hinge2_x       = hinge1_x - spine_len;
left_hinge_len = outer_l - 2 * outer_r - 4.0;
left_hinge_y0  = (outer_l - left_hinge_len) / 2;
lid_x_right    = hinge2_x + hinge1_x;
lid_x_left     = lid_x_right - outer_w;

// Top-edge hinge coordinates
hinge1_y      = outer_l + h_offset;
hinge2_y      = hinge1_y + spine_len;
top_hinge_len = outer_w - 2 * outer_r - 4.0;
top_hinge_x0  = (outer_w - top_hinge_len) / 2;
lid_y_bot     = hinge2_y + h_offset;
lid_y_top     = lid_y_bot + outer_l;

// Active latch positions
left_latch_ys = (latch_style == "none" || flip_edge != "left") ? [] :
                (latch_count >= 2) ? [eff_latch_y_bot, eff_latch_y_top] :
                                     [eff_latch_y_bot];

top_latch_xs  = (latch_style == "none" || flip_edge != "top") ? [] :
                (latch_count >= 2) ? [outer_w / 2 - top_latch_x_offset, outer_w / 2 + top_latch_x_offset] :
                                     [outer_w / 2 - top_latch_x_offset];

// Elastic PLA latch parameters (~1.6% peak bending strain, safe even with device inside)
l_drop        = (latch_style == "bevel_catch") ? 2.70 : 3.80;
l_thick       = 0.80; // 2 solid 0.4mm perimeters for flexible PLA spring arm
l_pad_out     = is_thin ? 0.35 : 0.00; // Subtle local beveled latch pad on thin walls so recess never pierces wall
l_recess_dep  = is_thin ? 0.65 : 0.75;
l_gap         = 0.14;
l_tooth_depth = ((latch_style == "bevel_catch") ? 0.28 : 0.44) + latch_grab_adjust;
l_tooth_z_off = 0.90;

// Shared boss & captive geometry
c_pocket_dep = captive_flange_t + captive_btn_recess;
c_outer_wall = eff_wall_t + btn_boss_out - c_pocket_dep;
c_flange_my  = 0.65;
c_flange_mz  = 0.40;
c_boss_y0    = eff_btn1_y - btn1_len / 2 - 3.4;
c_boss_y1    = eff_btn3_y + btn3_len / 2 + 3.4;

// Active captive button list: [y_center, length, is_single_rocker, pip_tab_offsets, has_tactile_dot, pill_shape]
rocker_half_l  = (btn2_len - rocker_split_gap) / 2;
rocker_half_dy = (rocker_split_gap + rocker_half_l) / 2;

captive_btn_specs = split_rocker ? [
    [eff_btn1_y,                  btn1_len,      false, [0],           false, "pill"    ],
    [eff_btn2_y - rocker_half_dy, rocker_half_l, false, [-3.0, 3.0],   false, "half_bot"],
    [eff_btn2_y + rocker_half_dy, rocker_half_l, false, [-3.0, 3.0],   true,  "half_top"],
    [eff_btn3_y,                  btn3_len,      false, [-3.5, 3.5],   false, "pill"    ]
] : [
    [eff_btn1_y, btn1_len, false, [0],            false, "pill"],
    [eff_btn2_y, btn2_len, true,  [-9.0, 0, 9.0], false, "pill"],
    [eff_btn3_y, btn3_len, false, [-3.5, 3.5],    false, "pill"]
];

// Flush cartridge geometry
cart_y0      = eff_btn1_y - btn1_len / 2 - 3.6;
cart_y1      = eff_btn3_y + btn3_len / 2 + 2.8;
cart_len     = cart_y1 - cart_y0;
cart_y_mid   = (cart_y0 + cart_y1) / 2;
cart_win_h   = 4.20;
cart_fl_my   = 1.10;
cart_fl_mz   = 0.85;

function near_any_pos(p, list, margin) =
    len([for (v = list) if (abs(p - v) <= margin) 1]) > 0;

// =========================================================
// Base Case Modules
// =========================================================

module rounded_rect_2d(w, l, r) {
    offset(r = r) offset(r = -r) square([w, l]);
}

module pill_2d(w, h) {
    r = min(w, h) / 2 - 0.01;
    offset(r = r) offset(r = -r) square([w, h], center = true);
}

// Half-pill helper: "pill" = both ends round | "half_bot" = -Y round, +Y flat | "half_top" = +Y round, -Y flat
module shaped_pill_2d(w, h, shape = "pill") {
    if (shape == "pill") {
        pill_2d(w, h);
    } else {
        r  = min(w, h) / 2 - 0.01;
        rf = min(0.45, w / 4, h / 4);
        hull() {
            if (shape == "half_bot") {
                translate([0, -h / 2 + r]) circle(r = r);
                translate([-w / 2 + rf, h / 2 - rf]) circle(r = rf);
                translate([ w / 2 - rf, h / 2 - rf]) circle(r = rf);
            } else {
                translate([0,  h / 2 - r]) circle(r = r);
                translate([-w / 2 + rf, -h / 2 + rf]) circle(r = rf);
                translate([ w / 2 - rf, -h / 2 + rf]) circle(r = rf);
            }
        }
    }
}

module corner_post(r, h, bb, tb) {
    // Aggressive curved bottom fillet (-52° to 0° arc): deep ergonomic curve, clean @ 0.16mm layers
    arc_steps = 10;
    start_ang = 52;
    R_arc     = bb / sin(start_ang);
    arc_pts   = [for (i = [0 : arc_steps])
        let(a = -start_ang + start_ang * (i / arc_steps))
        [r - R_arc * (1 - cos(a)), bb + R_arc * sin(a)]
    ];
    rotate_extrude() {
        polygon(concat(
            [[0, 0]],
            arc_pts,
            [[r, h - tb], [r - tb, h], [0, h]]
        ));
    }
}

module outer_shell() {
    hull() {
        translate([outer_r, outer_r, 0])
            corner_post(outer_r, outer_h, eff_bottom_bevel, eff_top_bevel);
        translate([outer_w - outer_r, outer_r, 0])
            corner_post(outer_r, outer_h, eff_bottom_bevel, eff_top_bevel);
        translate([outer_r, outer_l - outer_r, 0])
            corner_post(outer_r, outer_h, eff_bottom_bevel, eff_top_bevel);
        translate([outer_w - outer_r, outer_l - outer_r, 0])
            corner_post(outer_r, outer_h, eff_bottom_bevel, eff_top_bevel);
    }
}

module inner_cavity() {
    ib = inner_bottom_bevel;
    bot_off = eff_wall_t + ib;
    bot_w   = in_w - 2 * ib;
    bot_l   = in_l - 2 * ib;
    bot_r   = max(0.5, in_r - ib);

    lip_off = eff_wall_t + eff_lip_overhang;
    lip_w   = outer_w - 2 * lip_off;
    lip_l   = outer_l - 2 * lip_off;
    lip_r   = max(0.5, outer_r - lip_off);

    top_off = max(eff_top_bevel + 0.55, lip_off - lip_lead_in);
    top_w   = outer_w - 2 * top_off;
    top_l   = outer_l - 2 * top_off;
    top_r   = max(0.5, outer_r - top_off);

    if (ib > 0.01) {
        // Larger curved inner bottom profile (-52° to 0°) mirroring the device's curved back edge
        ib_steps  = 7;
        ib_ang    = 52;
        R_ib      = ib / sin(ib_ang);
        for (i = [0 : ib_steps - 1]) {
            a0 = -ib_ang + ib_ang * (i / ib_steps);
            a1 = -ib_ang + ib_ang * ((i + 1) / ib_steps);
            off0 = eff_wall_t + R_ib * (1 - cos(a0));
            off1 = eff_wall_t + R_ib * (1 - cos(a1));
            z0   = eff_floor_t + ib + R_ib * sin(a0);
            z1   = eff_floor_t + ib + R_ib * sin(a1);
            hull() {
                translate([off0, off0, z0])
                    linear_extrude(height = 0.02)
                        rounded_rect_2d(outer_w - 2 * off0, outer_l - 2 * off0, max(0.5, outer_r - off0));
                translate([off1, off1, z1])
                    linear_extrude(height = 0.02)
                        rounded_rect_2d(outer_w - 2 * off1, outer_l - 2 * off1, max(0.5, outer_r - off1));
            }
        }
    }

    translate([eff_wall_t, eff_wall_t, eff_floor_t + ib])
        linear_extrude(height = cavity_z_top - (eff_floor_t + ib))
            rounded_rect_2d(in_w, in_l, in_r);

    // Larger aggressive curved cavity-side retaining lip fillet (vertical tangent -> ~48° at lip_z_peak)
    lip_steps = 7;
    lip_ang   = 55;
    lip_dz    = lip_z_peak - cavity_z_top;
    for (i = [0 : lip_steps - 1]) {
        a0   = lip_ang * (i / lip_steps);
        a1   = lip_ang * ((i + 1) / lip_steps);
        off0 = eff_wall_t + eff_lip_overhang * ((1 - cos(a0)) / (1 - cos(lip_ang)));
        off1 = eff_wall_t + eff_lip_overhang * ((1 - cos(a1)) / (1 - cos(lip_ang)));
        z0   = cavity_z_top + lip_dz * (sin(a0) / sin(lip_ang));
        z1   = cavity_z_top + lip_dz * (sin(a1) / sin(lip_ang));
        hull() {
            translate([off0, off0, z0 - 0.01])
                linear_extrude(height = 0.02)
                    rounded_rect_2d(outer_w - 2 * off0, outer_l - 2 * off0, max(0.5, outer_r - off0));
            translate([off1, off1, z1])
                linear_extrude(height = 0.02)
                    rounded_rect_2d(outer_w - 2 * off1, outer_l - 2 * off1, max(0.5, outer_r - off1));
        }
    }

    translate([lip_off, lip_off, lip_z_peak])
        linear_extrude(height = lip_flat)
            rounded_rect_2d(lip_w, lip_l, lip_r);

    hull() {
        translate([lip_off, lip_off, lip_z_peak + lip_flat - 0.01])
            linear_extrude(height = 0.02)
                rounded_rect_2d(lip_w, lip_l, lip_r);
        translate([top_off, top_off, outer_h + 0.05])
            linear_extrude(height = 0.02)
                rounded_rect_2d(top_w, top_l, top_r);
    }
}

module corner_slit(cx, cy, angle) {
    r_start  = max(0, outer_r - eff_wall_t - eff_lip_overhang - 2.0);
    r_len    = (outer_r - r_start) + 4.0;
    rad      = slit_w / 2;
    z_bottom = max(eff_bottom_bevel * 0.75, eff_floor_t + slit_z_margin);

    translate([cx, cy, 0])
        rotate([0, 0, angle])
            translate([r_start, 0, 0])
                rotate([90, 0, 90])
                    linear_extrude(height = r_len)
                        hull() {
                            translate([0, z_bottom + rad]) circle(r = rad);
                            translate([-rad, outer_h + 2]) square([slit_w, 0.1]);
                        }
}

module y_wall_slot(cx, w, z_min, z_max, r, y_pos) {
    h = z_max - z_min;
    rad = min(r, w / 2 - 0.01, h / 2 - 0.01);
    cut_depth = eff_wall_t * 2 + 4;
    translate([cx, y_pos, (z_min + z_max) / 2])
        rotate([90, 0, 0])
            linear_extrude(height = cut_depth, center = true)
                offset(r = rad) offset(r = -rad)
                    square([w, h], center = true);
}

module grip_ridge(x_pos, y_pos, dir_sign, z_min, z_max) {
    // Support-free 45-deg beveled outward vertical micro-rib (zero wall thinning!)
    p  = grip_protr;
    h  = z_max - z_min;
    w0 = grip_w;
    w1 = max(0.35, w0 - 2 * p);
    h1 = max(0.50, h - 2 * p);
    zc = (z_min + z_max) / 2;
    hull() {
        translate([x_pos - dir_sign * 0.25, y_pos, zc])
            cube([0.50, w0, h], center = true);
        translate([x_pos + dir_sign * p, y_pos, zc])
            cube([0.05, w1, h1], center = true);
    }
}

module grip_groove(x_pos, y_pos, dir_sign, z_min, z_max) {
    // Support-free 45-deg beveled inward micro-groove (exact mirror of grip_ridge, for heavy 1.6mm walls)
    d  = eff_grip_depth;
    h  = z_max - z_min;
    w0 = grip_w;
    w1 = max(0.35, w0 - 2 * d);
    h1 = max(0.50, h - 2 * d);
    zc = (z_min + z_max) / 2;
    hull() {
        translate([x_pos - dir_sign * 0.25, y_pos, zc])
            cube([0.50, w0, h], center = true);
        translate([x_pos + dir_sign * d, y_pos, zc])
            cube([0.05, w1, h1], center = true);
    }
}

module right_side_cutout() {
    y_min = eff_wall_t + right_cut_y_min_rel;
    y_max = eff_wall_t + right_cut_y_max_rel;
    x_in  = outer_w - eff_wall_t - right_cut_inset;
    cut_l = y_max - y_min;
    cut_w = (outer_w - x_in) + 4;
    translate([x_in, y_min, -1])
        linear_extrude(height = outer_h + 3)
            offset(r = right_cut_r) offset(r = -right_cut_r)
                square([cut_w, cut_l]);
}

module captive_button_boss() {
    z0   = eff_bottom_bevel * 0.55;
    z1   = outer_h - eff_top_bevel - 0.15;
    zc   = (z0 + z1) / 2;
    yc   = (c_boss_y0 + c_boss_y1) / 2;
    h0   = z1 - z0;
    l0   = c_boss_y1 - c_boss_y0;
    b    = btn_boss_out;
    hull() {
        translate([outer_w - 0.6, yc, zc])
            rotate([0, 90, 0])
                linear_extrude(height = 0.65)
                    pill_2d(h0, l0);
        translate([outer_w + b - 0.05, yc, zc])
            rotate([0, 90, 0])
                linear_extrude(height = 0.05)
                    pill_2d(h0 - 2 * b, l0 - 2 * b);
    }
}

module ul_wave_rib_2d(half_w, y_base, amp, wave_len, rib_w, steps = 40) {
    dx = (2 * half_w) / steps;
    top_pts = [for (k = [0 : steps])
        let(x = -half_w + k * dx)
        [x, y_base + amp * cos(360 * x / wave_len) + rib_w / 2]
    ];
    bot_pts = [for (k = [steps : -1 : 0])
        let(x = -half_w + k * dx)
        [x, y_base + amp * cos(360 * x / wave_len) - rib_w / 2]
    ];
    polygon(concat(top_pts, bot_pts));
}

module ultralight_ribbed_pocket_cutout(x0, y0, w, l, z_bottom, depth, pattern = "diagonal") {
    if (depth > 0.05 && pattern != "solid") {
        pw = w - 2 * ul_border;
        pl = l - 2 * ul_border;
        pr = max(1.0, outer_r - ul_border); // Concentric with outer_r for uniform ul_border width at all 4 corners
        cx = x0 + w / 2;
        cy = y0 + l / 2;
        diag_span = pw + pl;

        translate([0, 0, z_bottom])
            linear_extrude(height = depth + 0.10)
                if (pattern == "honeycomb") {
                    // Symmetrical hexagonal cells centered on (cx, cy)
                    hex_pitch = 10.5;
                    hex_r     = (hex_pitch - ul_rib_w) / sqrt(3);
                    dx        = hex_pitch * sqrt(3) / 2;
                    dy        = hex_pitch;
                    nx        = ceil((pw / 2) / dx) + 1;
                    ny        = ceil((pl / 2) / dy) + 1;

                    intersection() {
                        translate([x0 + ul_border, y0 + ul_border])
                            rounded_rect_2d(pw, pl, pr);
                        translate([cx, cy])
                            for (ix = [-nx : 1 : nx])
                                for (iy = [-ny : 1 : ny]) {
                                    y_off = (abs(ix) % 2 == 1) ? dy / 2 : 0;
                                    translate([ix * dx, iy * dy + y_off])
                                        circle(r = hex_r, $fn = 6);
                                }
                    }
                } else {
                    difference() {
                        translate([x0 + ul_border, y0 + ul_border])
                            rounded_rect_2d(pw, pl, pr);

                        translate([cx, cy]) {
                            if (pattern == "isogrid") {
                                // Aerospace 60-deg equilateral triangle grid fitted to exact 4x8 frame borders
                                iso_s  = (pw + ul_rib_w) / 4;
                                h_step = iso_s * sqrt(3) / 2;
                                n_iso  = ceil(diag_span / (2 * h_step)) + 1;
                                for (ang = [0, 60, -60]) {
                                    rotate([0, 0, ang])
                                        for (i = [-n_iso : 1 : n_iso]) {
                                            translate([0, i * h_step])
                                                square([diag_span, ul_rib_w], center = true);
                                        }
                                }
                            } else if (pattern == "concentric") {
                                // Nested rounded rings echoing the case silhouette + central crosshair
                                step = 9.5;
                                n_rings = floor((min(pw, pl) / 2 - 4.0) / step);
                                for (k = [1 : 1 : n_rings]) {
                                    rw = pw - 2 * k * step;
                                    rl = pl - 2 * k * step;
                                    rr = max(1.0, pr - k * step);
                                    if (rw > 2 * ul_rib_w + 1 && rl > 2 * ul_rib_w + 1) {
                                        difference() {
                                            translate([-rw / 2, -rl / 2])
                                                rounded_rect_2d(rw, rl, rr);
                                            translate([-(rw - 2 * ul_rib_w) / 2, -(rl - 2 * ul_rib_w) / 2])
                                                rounded_rect_2d(rw - 2 * ul_rib_w, rl - 2 * ul_rib_w, max(0.5, rr - ul_rib_w));
                                        }
                                    }
                                }
                                square([ul_rib_w, pl + 2], center = true);
                                square([pw + 2, ul_rib_w], center = true);
                            } else if (pattern == "waves") {
                                // Zen ripples: smooth parallel flowing cosine waves
                                w_pitch = 9.5;
                                w_amp   = 2.2;
                                w_len   = 32.0;
                                n_w     = ceil((pl / 2) / w_pitch) + 1;
                                for (i = [-n_w : 1 : n_w]) {
                                    ul_wave_rib_2d(pw / 2 + 2, i * w_pitch, w_amp, w_len, ul_rib_w);
                                }
                            } else {
                                // Default "diagonal": symmetrical 45-deg diamond lattice
                                n_ribs = ceil(diag_span / (2 * ul_rib_pitch));
                                for (ang = [45, -45]) {
                                    rotate([0, 0, ang])
                                        for (i = [-n_ribs : 1 : n_ribs]) {
                                            translate([i * ul_rib_pitch, 0])
                                                square([ul_rib_w, diag_span], center = true);
                                        }
                                }
                            }
                        }
                    }
                }
    }
}

// =========================================================
// Option 2: Print-in-Place Captive Dovetail Buttons ("pip_captive")
// =========================================================

module pip_dovetail_2d(y_c, len_y, extend_ends = false) {
    x0     = outer_w - eff_wall_t + pip_btn_recess;
    x_fl   = x0 + 0.60;
    x_tap  = x_fl + pip_dovetail;
    x_boss = outer_w + btn_boss_out;
    x_tip  = x_boss + pip_cap_protr;
    half_y = len_y / 2;
    fl_y   = half_y + pip_dovetail;

    if (extend_ends) {
        polygon([
            [x0 - 1.4,    y_c - fl_y],
            [x_fl,        y_c - fl_y],
            [x_tap,       y_c - half_y],
            [x_boss + 2., y_c - half_y],
            [x_boss + 2., y_c + half_y],
            [x_tap,       y_c + half_y],
            [x_fl,        y_c + fl_y],
            [x0 - 1.4,    y_c + fl_y]
        ]);
    } else {
        polygon([
            [x0,     y_c - fl_y],
            [x_fl,   y_c - fl_y],
            [x_tap,  y_c - half_y],
            [x_boss, y_c - half_y],
            [x_tip,  y_c - half_y + 0.35],
            [x_tip,  y_c + half_y - 0.35],
            [x_boss, y_c + half_y],
            [x_tap,  y_c + half_y],
            [x_fl,   y_c + fl_y],
            [x0,     y_c + fl_y]
        ]);
    }
}

module pip_captive_cutouts() {
    for (b = captive_btn_specs) {
        translate([0, 0, btn_z_c - btn_h / 2 - pip_z_gap])
            linear_extrude(height = btn_h + 2 * pip_z_gap)
                offset(r = pip_xy_tol)
                    pip_dovetail_2d(b[0], b[1], extend_ends = true);
    }
}

module pip_captive_buttons() {
    x_tab = outer_w - eff_wall_t + pip_btn_recess + 0.55;

    for (b = captive_btn_specs) {
        yc = b[0]; ly = b[1]; is_rocker = b[2]; tab_offs = b[3];

        difference() {
            union() {
                translate([0, 0, btn_z_c - btn_h / 2])
                    linear_extrude(height = btn_h)
                        pip_dovetail_2d(yc, ly, extend_ends = false);

                if (pip_breakaway_tabs) {
                    for (dy = tab_offs) {
                        translate([x_tab, yc + dy - 0.225, btn_z_c - btn_h / 2 - pip_z_gap - 0.08])
                            cube([1.15, 0.45, pip_z_gap + 0.16]);
                    }
                }
            }

            x_boss = outer_w + btn_boss_out;
            translate([x_boss + pip_cap_protr + 0.2, yc, btn_z_c + btn_h / 2 + 0.15])
                rotate([0, 45, 0])
                    cube([0.85, ly + 2, 0.85], center = true);
            translate([x_boss + pip_cap_protr + 0.2, yc, btn_z_c - btn_h / 2 - 0.15])
                rotate([0, 45, 0])
                    cube([0.85, ly + 2, 0.85], center = true);

            if (is_rocker) {
                translate([x_boss + pip_cap_protr + 0.15, yc, btn_z_c])
                    rotate([0, 0, 45])
                        cube([0.9, 0.9, btn_h + 2], center = true);
            }
        }
    }
}

// =========================================================
// Option 4: Flush Snap-In Button Cartridge ("button_cartridge")
// =========================================================

module cartridge_bay_cutout() {
    x_in   = outer_w - eff_wall_t;
    fl_t   = min(cart_flange_t, eff_wall_t * 0.55);
    fl_len = cart_len + 2 * cart_fl_my + 2 * cart_tol;
    fl_h   = cart_win_h + 2 * cart_fl_mz + 2 * cart_tol;
    z_fl0  = btn_z_c - fl_h / 2;

    translate([x_in + fl_t - 0.2, cart_y_mid, btn_z_c])
        rotate([0, 90, 0])
            linear_extrude(height = eff_wall_t + 1.5)
                offset(r = 0.6) offset(r = -0.6)
                    square([cart_win_h + 2 * cart_tol, cart_len + 2 * cart_tol], center = true);

    hull() {
        translate([x_in - 0.8, cart_y_mid - fl_len / 2, z_fl0])
            cube([fl_t + 0.8, fl_len, fl_h]);
        translate([x_in - 0.8, cart_y_mid - fl_len / 2, z_fl0 + fl_h + fl_t])
            cube([0.1, fl_len, 0.05]);
    }
}

module cart_slit_cut(y_anchor, y_free, arm_h) {
    y0  = min(y_anchor, y_free);
    y1  = max(y_anchor, y_free);
    g   = cart_slot_gap;
    x0  = -arm_h / 2 - g;
    x1  =  arm_h / 2;

    translate([x0, y0, -1]) cube([g, y1 - y0, eff_wall_t + 2]);
    translate([x1, y0, -1]) cube([g, y1 - y0, eff_wall_t + 2]);

    ys = (y_free > y_anchor) ? y_free - g : y_free;
    translate([x0, ys, -1]) cube([arm_h + 2 * g, g, eff_wall_t + 2]);

    if (eff_wall_t > cart_flex_t + 0.05) {
        translate([x0, y0, -0.5])
            cube([arm_h + 2 * g, y1 - y0, eff_wall_t - cart_flex_t + 0.5]);
    }
}

module cart_ridge_pad(yc_local, len_y, pad_h, z_start, depth) {
    c = min(abs(depth), pad_h / 2 - 0.25, len_y / 2 - 0.25);
    hull() {
        translate([-pad_h / 2, yc_local - len_y / 2, z_start])
            cube([pad_h, len_y, 0.05]);
        translate([-(pad_h - 2 * c) / 2, yc_local - (len_y - 2 * c) / 2, z_start + depth])
            cube([pad_h - 2 * c, len_y - 2 * c, 0.05]);
    }
}

module button_cartridge_part() {
    b1_y = eff_btn1_y - cart_y_mid;
    b2_y = eff_btn2_y - cart_y_mid;
    b3_y = eff_btn3_y - cart_y_mid;

    arm_h  = 2.60;
    fl_t   = min(cart_flange_t, eff_wall_t * 0.55);
    fl_len = cart_len + 2 * cart_fl_my;
    fl_h   = cart_win_h + 2 * cart_fl_mz;

    union() {
        difference() {
            union() {
                linear_extrude(height = fl_t)
                    offset(r = 0.5) offset(r = -0.5)
                        square([fl_h, fl_len], center = true);

                translate([0, 0, fl_t - 0.05])
                    linear_extrude(height = eff_wall_t - fl_t + 0.05)
                        offset(r = 0.55) offset(r = -0.55)
                            square([cart_win_h, cart_len], center = true);

                for (sy = [-1, 1]) {
                    translate([0, sy * (cart_len / 2 + 0.06), fl_t + (eff_wall_t - fl_t) / 2])
                        cube([2.2, 0.22, min(0.65, eff_wall_t - fl_t)], center = true);
                }
            }

            b1_free   = b1_y + btn1_len / 2 + 0.3;
            b1_anchor = b1_free - btn1_flex_len;
            cart_slit_cut(b1_anchor, b1_free, arm_h);

            rocker_web = 2.40;
            cart_slit_cut(b2_y - rocker_web / 2, b2_y - btn2_len / 2 - 0.3, arm_h);
            cart_slit_cut(b2_y + rocker_web / 2, b2_y + btn2_len / 2 + 0.3, arm_h);

            cart_slit_cut(b3_y + btn3_len / 2 + 0.3, b3_y - btn3_len / 2 - 0.3, arm_h);
        }

        cart_ridge_pad(b1_y, btn1_len - 0.8, arm_h - 0.1, eff_wall_t - 0.05, cart_outer_bump + 0.05);

        arm_half = btn2_len / 4;
        cart_ridge_pad(b2_y - arm_half - 0.5, btn2_len / 2 - 2.4, arm_h - 0.1, eff_wall_t - 0.05, cart_outer_bump + 0.05);
        cart_ridge_pad(b2_y + arm_half + 0.5, btn2_len / 2 - 2.4, arm_h - 0.1, eff_wall_t - 0.05, cart_outer_bump + 0.05);

        cart_ridge_pad(b3_y, btn3_len - 1.0, arm_h - 0.1, eff_wall_t - 0.05, cart_outer_bump + 0.05);

        for (pad = [
            [b1_y,                  btn1_len - 2.2],
            [b2_y - arm_half - 1.5, 6.0],
            [b2_y + arm_half + 1.5, 6.0],
            [b3_y - 1.0,            btn3_len - 5.0]
        ]) {
            translate([-(arm_h - 0.4) / 2, pad[0] - pad[1] / 2, 0.25])
                cube([arm_h - 0.4, pad[1], max(0.1, eff_wall_t - cart_flex_t - 0.20)]);
        }
    }
}

module button_cartridge_placed(assembled = false) {
    if (!assembled) {
        translate([outer_w + 7.5, cart_y_mid, 0])
            button_cartridge_part();
    } else {
        color("DarkOrange")
        translate([outer_w - eff_wall_t, cart_y_mid, btn_z_c])
            rotate([0, 90, 0])
                button_cartridge_part();
    }
}

// =========================================================
// Separate Drop-In Captive Caps ("captive_buttons") — Improved Clearance
// =========================================================

module captive_button_pocket(y_c, len_y, shape = "pill") {
    x_in   = outer_w - eff_wall_t;
    my_neg = (shape == "half_top") ? 0.35 : c_flange_my;
    my_pos = (shape == "half_bot") ? 0.35 : c_flange_my;
    ym_neg = (shape == "half_top") ? 0.15 : captive_pocket_y_margin / 2;
    ym_pos = (shape == "half_bot") ? 0.15 : captive_pocket_y_margin / 2;
    y0_p   = y_c - len_y / 2 - my_neg - ym_neg;
    y1_p   = y_c + len_y / 2 + my_pos + ym_pos;
    p_len  = y1_p - y0_p;
    p_h    = btn_h + 2 * c_flange_mz + captive_pocket_z_margin;
    z_bot  = btn_z_c - p_h / 2;
    z_roof = min(z_bot + p_h + c_pocket_dep, outer_h - 0.64);

    translate([x_in + c_pocket_dep - 0.2, y_c, btn_z_c])
        rotate([0, 90, 0])
            linear_extrude(height = c_outer_wall + 1.5)
                shaped_pill_2d(btn_h, len_y, shape);

    // Pocket body open into the inner cavity (below lip_z_peak)
    translate([x_in - 1.1, y0_p, z_bot])
        cube([c_pocket_dep + 1.1, p_len, p_h]);

    // 45-deg self-supporting roof strictly inside wall (x >= x_in) so it never pierces the retaining lip bevel
    hull() {
        translate([x_in, y0_p, z_bot + p_h - 0.05])
            cube([c_pocket_dep, p_len, 0.05]);
        translate([x_in, y0_p, z_roof])
            cube([0.05, p_len, 0.05]);
    }
}

module captive_buttons_cutouts() {
    for (b = captive_btn_specs) {
        captive_button_pocket(b[0], b[1], b[5]);
    }
}

module captive_button_cap(len_y, is_rocker = false, tactile_dot = false, shape = "pill") {
    my_neg = (shape == "half_top") ? 0.35 : c_flange_my;
    my_pos = (shape == "half_bot") ? 0.35 : c_flange_my;
    f_len  = len_y + my_neg + my_pos;
    f_yoff = (my_pos - my_neg) / 2;
    f_h    = btn_h + 2 * c_flange_mz;
    c_len  = len_y - 2 * captive_tol;
    c_h    = btn_h - 2 * captive_tol;
    stem_h = c_outer_wall + captive_cap_protr;
    ch     = min(captive_cap_chamfer, captive_cap_protr, c_h / 2 - 0.35);

    difference() {
        union() {
            translate([0, f_yoff, 0])
                linear_extrude(height = captive_flange_t)
                    offset(r = 0.4) offset(r = -0.4)
                        square([f_h, f_len], center = true);

            translate([0, 0, captive_flange_t - 0.05])
                linear_extrude(height = stem_h - ch + 0.05)
                    shaped_pill_2d(c_h, c_len, shape);

            hull() {
                translate([0, 0, captive_flange_t + stem_h - ch - 0.02])
                    linear_extrude(height = 0.02)
                        shaped_pill_2d(c_h, c_len, shape);
                translate([0, 0, captive_flange_t + stem_h - 0.02])
                    linear_extrude(height = 0.02)
                        shaped_pill_2d(c_h - 2 * ch, c_len - 2 * ch, shape);
            }

            if (tactile_dot && captive_tactile_dot && captive_dot_h > 0.05) {
                translate([0, 0, captive_flange_t + stem_h - 0.02])
                    cylinder(d1 = 1.15, d2 = 0.65, h = captive_dot_h + 0.02);
            }
        }

        if (is_rocker) {
            translate([0, 0, captive_flange_t + stem_h + 0.15])
                rotate([0, 90, 0])
                    rotate([0, 0, 45])
                        cube([0.9, 0.9, c_h + 2], center = true);
        }
    }
}

module captive_buttons_parts(assembled = false) {
    for (b = captive_btn_specs) {
        if (!assembled) {
            translate([outer_w + btn_boss_out + 6.5, b[0], 0])
                captive_button_cap(b[1], b[2], b[4], b[5]);
        } else {
            color("DarkOrange")
            translate([outer_w - eff_wall_t + captive_btn_recess, b[0], btn_z_c])
                rotate([0, 90, 0])
                    captive_button_cap(b[1], b[2], b[4], b[5]);
        }
    }
}

// =========================================================
// Print-in-Place Wall Cantilevers ("flex_buttons")
// =========================================================

module button_pad(x_base, depth, y_c, len_y, h_z) {
    c = min(abs(depth), h_z / 2 - 0.25, len_y / 2 - 0.25);
    hull() {
        translate([x_base, y_c - len_y / 2, btn_z_c - h_z / 2])
            cube([0.05, len_y, h_z]);
        translate([x_base + depth, y_c - (len_y - 2 * c) / 2, btn_z_c - (h_z - 2 * c) / 2])
            cube([0.05, len_y - 2 * c, h_z - 2 * c]);
    }
}

module flex_arm_cutout(y_anchor, y_free) {
    y0     = min(y_anchor, y_free);
    y1     = max(y_anchor, y_free);
    gap    = btn_slot_gap;
    flex_t = min(btn_flex_t, eff_wall_t);
    z_bot  = btn_z_c - btn_h / 2 - gap;
    z_top  = btn_z_c + btn_h / 2;

    if (eff_wall_t > flex_t + 0.05) {
        translate([outer_w - eff_wall_t - 0.6, y0, z_bot])
            cube([eff_wall_t - flex_t + 0.6, y1 - y0, btn_h + 2 * gap]);
    }
    translate([outer_w - eff_wall_t - 0.6, y0, z_bot])
        cube([eff_wall_t + 1.4, y1 - y0, gap]);
    translate([outer_w - eff_wall_t - 0.6, y0, z_top])
        cube([eff_wall_t + 1.4, y1 - y0, gap]);

    ys = (y_free > y_anchor) ? y_free - gap : y_free;
    translate([outer_w - eff_wall_t - 0.6, ys, z_bot])
        cube([eff_wall_t + 1.4, gap, btn_h + 2 * gap]);
}

module right_buttons_cutouts() {
    b1_free   = eff_btn1_y + btn1_len / 2 + 0.4;
    b1_anchor = b1_free - btn1_flex_len;
    flex_arm_cutout(b1_anchor, b1_free);

    rocker_web = 2.40;
    flex_arm_cutout(eff_btn2_y - rocker_web / 2, eff_btn2_y - btn2_len / 2 - 0.4);
    flex_arm_cutout(eff_btn2_y + rocker_web / 2, eff_btn2_y + btn2_len / 2 + 0.4);

    flex_arm_cutout(eff_btn3_y + btn3_len / 2 + 0.4, eff_btn3_y - btn3_len / 2 - 0.4);
}

module right_buttons_additions() {
    flex_t      = min(btn_flex_t, eff_wall_t);
    x_flex_in   = outer_w - flex_t;
    plunger_dep = max(0, (eff_wall_t - flex_t) + btn_plunger_reach);
    ph          = btn_h - 0.30;

    button_pad(outer_w - 0.05, btn_outer_bump + 0.05, eff_btn1_y, btn1_len - 0.8, btn_h - 0.1);
    if (plunger_dep > 0.05) {
        button_pad(x_flex_in + 0.05, -(plunger_dep + 0.05), eff_btn1_y, btn1_len - 2.0, ph);
    }

    arm_half = btn2_len / 4;
    button_pad(outer_w - 0.05, btn_outer_bump + 0.05, eff_btn2_y - arm_half - 0.5, btn2_len / 2 - 2.6, btn_h - 0.1);
    button_pad(outer_w - 0.05, btn_outer_bump + 0.05, eff_btn2_y + arm_half + 0.5, btn2_len / 2 - 2.6, btn_h - 0.1);
    if (plunger_dep > 0.05) {
        button_pad(x_flex_in + 0.05, -(plunger_dep + 0.05), eff_btn2_y - arm_half - 1.5, 6.0, ph);
        button_pad(x_flex_in + 0.05, -(plunger_dep + 0.05), eff_btn2_y + arm_half + 1.5, 6.0, ph);
    }

    button_pad(outer_w - 0.05, btn_outer_bump + 0.05, eff_btn3_y, btn3_len - 1.2, btn_h - 0.1);
    if (plunger_dep > 0.05) {
        button_pad(x_flex_in + 0.05, -(plunger_dep + 0.05), eff_btn3_y - 1.0, btn3_len - 5.0, ph);
    }
}

// =========================================================
// Canonical Print-in-Place Conical Hinge (Left or Top Edge)
// =========================================================

module barrel_segment(x_axis, y0, y1) {
    intersection() {
        translate([x_axis, y0, eff_hinge_z])
            rotate([-90, 0, 0])
                cylinder(r = eff_hinge_r, h = y1 - y0);
        translate([x_axis - eff_hinge_r - 1, y0 - 1, 0])
            cube([2 * eff_hinge_r + 2, (y1 - y0) + 2, eff_hinge_z + eff_hinge_r + 1]);
    }
}

module canonical_outer_knuckles(x_axis, web_x_target, h_len, n_knuckles) {
    k_step = h_len / n_knuckles;
    difference() {
        union() {
            for (i = [0 : 2 : n_knuckles - 1]) {
                y0 = i * k_step + (i == 0 ? 0 : hinge_gap / 2);
                y1 = (i + 1) * k_step - (i == n_knuckles - 1 ? 0 : hinge_gap / 2);
                barrel_segment(x_axis, y0, y1);

                x_min = min(x_axis, web_x_target);
                x_max = max(x_axis, web_x_target);
                translate([x_min, y0, 0])
                    cube([x_max - x_min, y1 - y0, eff_lid_t]);
            }
        }

        for (i = [1 : 2 : n_knuckles - 2]) {
            ym0 = i * k_step + hinge_gap / 2;
            ym1 = (i + 1) * k_step - hinge_gap / 2;

            translate([x_axis, ym0 + 0.05, eff_hinge_z])
                rotate([90, 0, 0])
                    cylinder(r1 = eff_hinge_pin_r + hinge_tol,
                             r2 = 0.25,
                             h  = eff_hinge_pin_h + hinge_tol + 0.15);
            translate([x_axis, ym1 - 0.05, eff_hinge_z])
                rotate([-90, 0, 0])
                    cylinder(r1 = eff_hinge_pin_r + hinge_tol,
                             r2 = 0.25,
                             h  = eff_hinge_pin_h + hinge_tol + 0.15);
        }
    }
}

module canonical_spine(h_len, n_knuckles) {
    k_step = h_len / n_knuckles;
    union() {
        for (x_axis = [hinge1_x, hinge2_x]) {
            for (i = [1 : 2 : n_knuckles - 2]) {
                y0 = i * k_step + hinge_gap / 2;
                y1 = (i + 1) * k_step - hinge_gap / 2;
                barrel_segment(x_axis, y0, y1);

                translate([x_axis, y0 + 0.05, eff_hinge_z])
                    rotate([90, 0, 0])
                        cylinder(r1 = eff_hinge_pin_r, r2 = 0.25, h = eff_hinge_pin_h + 0.05);
                translate([x_axis, y1 - 0.05, eff_hinge_z])
                    rotate([-90, 0, 0])
                        cylinder(r1 = eff_hinge_pin_r, r2 = 0.25, h = eff_hinge_pin_h + 0.05);
            }
        }

        spine_t = max(eff_lid_t, 1.44);
        bar_x0  = hinge2_x + eff_hinge_r + hinge_wall_gap;
        bar_x1  = hinge1_x - eff_hinge_r - hinge_wall_gap;
        if (bar_x1 > bar_x0 + 2 * eff_spine_chamfer + 0.2) {
            hull() {
                translate([bar_x0 + eff_spine_chamfer, 0, 0])
                    cube([bar_x1 - bar_x0 - 2 * eff_spine_chamfer, h_len, 0.05]);
                translate([bar_x0, 0, eff_spine_chamfer])
                    cube([bar_x1 - bar_x0, h_len, spine_t - eff_spine_chamfer]);
            }
        }

        for (i = [1 : 2 : n_knuckles - 2]) {
            y0 = i * k_step + hinge_gap / 2;
            y1 = (i + 1) * k_step - hinge_gap / 2;
            translate([hinge2_x, y0, 0])
                cube([hinge1_x - hinge2_x, y1 - y0, spine_t]);
        }
    }
}

module place_on_hinge_edge() {
    if (flip_edge == "left") {
        translate([0, left_hinge_y0, 0])
            children();
    } else {
        translate([top_hinge_x0, outer_l, 0])
            rotate([0, 0, -90])
                children();
    }
}

module spine_assembly() {
    place_on_hinge_edge()
        canonical_spine(
            flip_edge == "left" ? left_hinge_len      : top_hinge_len,
            flip_edge == "left" ? left_hinge_knuckles : top_hinge_knuckles
        );
}

// =========================================================
// Front Flip Cover + Elastic Low-Strain PLA Latches
// =========================================================

module lid_plate_at(x0, y0) {
    difference() {
        hull() {
            translate([x0, y0, 0])
                linear_extrude(height = 0.05)
                    offset(r = -eff_lid_bevel)
                        rounded_rect_2d(outer_w, outer_l, outer_r);
            translate([x0, y0, eff_lid_bevel])
                linear_extrude(height = eff_lid_t - eff_lid_bevel)
                    rounded_rect_2d(outer_w, outer_l, outer_r);
        }
        if (is_light) {
            ultralight_ribbed_pocket_cutout(x0, y0, outer_w, outer_l, ul_skin_t, ul_lid_dep, ul_lid_pattern);
        }
    }
}

module left_flip_latch_clip(ly) {
    x_edge  = lid_x_left - l_pad_out;
    x_inner = x_edge + l_recess_dep - l_gap;
    x_outer = x_inner - l_thick;
    z_tip   = eff_lid_t + l_drop;
    z_apex  = z_tip - l_tooth_z_off;
    z_base  = z_apex - l_tooth_depth;

    union() {
        if (l_pad_out > 0.01) {
            // Support-free flat-on-bed lid tab under the outward-shifted latch arm
            tab_w = (lid_x_left + 1.0) - x_outer;
            hull() {
                translate([x_outer + eff_lid_bevel, ly - latch_w / 2 + eff_lid_bevel, 0])
                    cube([tab_w - eff_lid_bevel, latch_w - 2 * eff_lid_bevel, 0.05]);
                translate([x_outer, ly - latch_w / 2, eff_lid_bevel])
                    cube([tab_w, latch_w, eff_lid_t - eff_lid_bevel]);
            }
        } else {
            hull() {
                translate([lid_x_left, ly - latch_w / 2, eff_lid_bevel])
                    cube([l_thick, latch_w, 0.1]);
                translate([x_outer, ly - latch_w / 2, eff_lid_t])
                    cube([l_thick, latch_w, 0.1]);
            }
        }

        hull() {
            translate([x_outer, ly - latch_w / 2, eff_lid_t - 0.05])
                cube([l_thick, latch_w, l_drop - 0.45]);
            translate([x_outer + 0.20, ly - latch_w / 2 + 0.5, z_tip - 0.1])
                cube([l_thick - 0.20, latch_w - 1.0, 0.1]);
        }

        translate([0, ly, 0])
            rotate([90, 0, 0])
                linear_extrude(height = latch_w - 1.2, center = true)
                    polygon([
                        [x_inner - 0.10,          z_base],
                        [x_inner + l_tooth_depth, z_apex],
                        [x_inner + l_tooth_depth, z_apex + 0.14],
                        [x_inner - 0.10,          z_tip - 0.05]
                    ]);
    }
}

module top_flip_latch_clip(lx) {
    y_edge  = lid_y_top + l_pad_out;
    y_inner = y_edge - l_recess_dep + l_gap;
    z_tip   = eff_lid_t + l_drop;
    z_apex  = z_tip - l_tooth_z_off;
    z_base  = z_apex - l_tooth_depth;

    union() {
        if (l_pad_out > 0.01) {
            // Support-free flat-on-bed lid tab under the outward-shifted latch arm
            y_outer = y_inner + l_thick;
            tab_l   = y_outer - (lid_y_top - 1.0);
            hull() {
                translate([lx - latch_w / 2 + eff_lid_bevel, lid_y_top - 1.0, 0])
                    cube([latch_w - 2 * eff_lid_bevel, tab_l - eff_lid_bevel, 0.05]);
                translate([lx - latch_w / 2, lid_y_top - 1.0, eff_lid_bevel])
                    cube([latch_w, tab_l, eff_lid_t - eff_lid_bevel]);
            }
        } else {
            hull() {
                translate([lx - latch_w / 2, lid_y_top - l_thick, eff_lid_bevel])
                    cube([latch_w, l_thick, 0.1]);
                translate([lx - latch_w / 2, y_inner, eff_lid_t])
                    cube([latch_w, l_thick, 0.1]);
            }
        }

        hull() {
            translate([lx - latch_w / 2, y_inner, eff_lid_t - 0.05])
                cube([latch_w, l_thick, l_drop - 0.45]);
            translate([lx - latch_w / 2 + 0.5, y_inner, z_tip - 0.1])
                cube([latch_w - 1.0, l_thick - 0.20, 0.1]);
        }

        translate([lx, 0, 0])
            rotate([90, 0, 90])
                linear_extrude(height = latch_w - 1.2, center = true)
                    polygon([
                        [y_inner + 0.10,          z_base],
                        [y_inner - l_tooth_depth, z_apex],
                        [y_inner - l_tooth_depth, z_apex + 0.14],
                        [y_inner + 0.10,          z_tip - 0.05]
                    ]);
    }
}

module lid_pull_tab() {
    if (enable_pull_tab && pull_tab_out > 0.05) {
        b = min(eff_lid_bevel, pull_tab_out);
        taper = 1.6;
        if (flip_edge == "left") {
            yc = outer_l / 2;
            hull() {
                translate([lid_x_left - 0.5, yc - pull_tab_w / 2, eff_lid_bevel])
                    cube([0.55, pull_tab_w, eff_lid_t - eff_lid_bevel]);
                translate([lid_x_left - pull_tab_out, yc - (pull_tab_w - 2 * taper) / 2, b])
                    cube([0.05, pull_tab_w - 2 * taper, eff_lid_t - b]);
                translate([lid_x_left - pull_tab_out + b, yc - (pull_tab_w - 2 * taper - 2 * b) / 2, 0])
                    cube([pull_tab_out - b + 0.5, pull_tab_w - 2 * taper - 2 * b, 0.05]);
            }
        } else {
            xc = outer_w / 2;
            hull() {
                translate([xc - pull_tab_w / 2, lid_y_top - 0.05, eff_lid_bevel])
                    cube([pull_tab_w, 0.55, eff_lid_t - eff_lid_bevel]);
                translate([xc - (pull_tab_w - 2 * taper) / 2, lid_y_top + pull_tab_out - 0.05, b])
                    cube([pull_tab_w - 2 * taper, 0.05, eff_lid_t - b]);
                translate([xc - (pull_tab_w - 2 * taper - 2 * b) / 2, lid_y_top - 0.5, 0])
                    cube([pull_tab_w - 2 * taper - 2 * b, pull_tab_out - b + 0.5, 0.05]);
            }
        }
    }
}

module case_pull_dip_cutout() {
    if (enable_pull_tab && pull_dip_depth > 0.05) {
        dip_w   = pull_tab_w + 2.0;
        dip_in  = min(eff_wall_t * 0.65, 0.75); // Scoops outer top rim only, leaves inner lip intact
        taper   = 2.2;
        z_bot   = outer_h - pull_dip_depth;
        if (flip_edge == "left") {
            yc = outer_l / 2;
            hull() {
                translate([outer_w - dip_in, yc - (dip_w - 2 * taper) / 2, z_bot])
                    cube([dip_in + 1.5, dip_w - 2 * taper, 0.05]);
                translate([outer_w - dip_in, yc - dip_w / 2, outer_h + 0.2])
                    cube([dip_in + 1.5, dip_w, 0.05]);
            }
        } else {
            xc = outer_w / 2;
            hull() {
                translate([xc - (dip_w - 2 * taper) / 2, -1.5, z_bot])
                    cube([dip_w - 2 * taper, dip_in + 1.5, 0.05]);
                translate([xc - dip_w / 2, -1.5, outer_h + 0.2])
                    cube([dip_w, dip_in + 1.5, 0.05]);
            }
        }
    }
}

module lid_assembly() {
    union() {
        if (flip_edge == "left") {
            lid_plate_at(lid_x_left, 0);
            for (ly = left_latch_ys) {
                left_flip_latch_clip(ly);
            }
        } else {
            lid_plate_at(0, lid_y_bot);
            for (lx = top_latch_xs) {
                top_flip_latch_clip(lx);
            }
        }
        lid_pull_tab();

        place_on_hinge_edge()
            canonical_outer_knuckles(
                hinge2_x, lid_x_right - 1.2,
                flip_edge == "left" ? left_hinge_len      : top_hinge_len,
                flip_edge == "left" ? left_hinge_knuckles : top_hinge_knuckles
            );
    }
}

// =========================================================
// Main Case Assembly
// =========================================================

module case_latch_pad_right(ly) {
    if (l_pad_out > 0.01) {
        b  = l_pad_out;
        pw = latch_w + 2.80;
        z0 = outer_h - l_drop - 1.50;
        z1 = outer_h - eff_top_bevel;
        hull() {
            translate([outer_w - 0.50, ly - pw / 2, z0])
                cube([0.55, pw, z1 - z0]);
            translate([outer_w + b - 0.05, ly - pw / 2 + b, z0 + b])
                cube([0.05, pw - 2 * b, (z1 - z0) - b]);
        }
    }
}

module case_latch_pad_bottom(lx) {
    if (l_pad_out > 0.01) {
        b  = l_pad_out;
        pw = latch_w + 2.80;
        z0 = outer_h - l_drop - 1.50;
        z1 = outer_h - eff_top_bevel;
        hull() {
            translate([lx - pw / 2, -0.05, z0])
                cube([pw, 0.55, z1 - z0]);
            translate([lx - pw / 2 + b, -b, z0 + b])
                cube([pw - 2 * b, 0.05, (z1 - z0) - b]);
        }
    }
}

module case_latch_recess_right(ly) {
    rec_w    = latch_w + 0.70;
    rec_h    = l_drop + 0.30;
    x_face   = outer_w + l_pad_out;
    x_back   = x_face - l_recess_dep;
    z_tip_c  = outer_h - l_drop;
    z_apex_c = z_tip_c + l_tooth_z_off;
    z_base_c = z_apex_c + l_tooth_depth;
    x_notch  = x_back - (l_tooth_depth - l_gap) - 0.08;

    hull() {
        translate([x_back, ly - rec_w / 2, outer_h - rec_h])
            cube([l_recess_dep + 1.0, rec_w, rec_h + 1.0]);
        translate([x_face, ly - rec_w / 2, outer_h - rec_h - l_recess_dep])
            cube([1.0, rec_w, 0.1]);
    }

    translate([0, ly, 0])
        rotate([90, 0, 0])
            linear_extrude(height = latch_w - 0.5, center = true)
                polygon([
                    [x_back + 0.15, z_base_c + 0.08],
                    [x_notch,       z_apex_c + 0.06],
                    [x_notch,       z_apex_c - 0.22],
                    [x_back + 0.15, z_tip_c  - 0.10]
                ]);
}

module case_latch_recess_bottom(lx) {
    rec_w    = latch_w + 0.70;
    rec_h    = l_drop + 0.30;
    y_face   = -l_pad_out;
    y_back   = y_face + l_recess_dep;
    z_tip_c  = outer_h - l_drop;
    z_apex_c = z_tip_c + l_tooth_z_off;
    z_base_c = z_apex_c + l_tooth_depth;
    y_notch  = y_back + (l_tooth_depth - l_gap) + 0.08;

    hull() {
        translate([lx - rec_w / 2, y_face - 1.0, outer_h - rec_h])
            cube([rec_w, l_recess_dep + 1.0, rec_h + 1.0]);
        translate([lx - rec_w / 2, y_face - 1.0, outer_h - rec_h - l_recess_dep])
            cube([rec_w, 1.0, 0.1]);
    }

    translate([lx, 0, 0])
        rotate([90, 0, 90])
            linear_extrude(height = latch_w - 0.5, center = true)
                polygon([
                    [y_back - 0.15, z_base_c + 0.08],
                    [y_notch,       z_apex_c + 0.06],
                    [y_notch,       z_apex_c - 0.22],
                    [y_back - 0.15, z_tip_c  - 0.10]
                ]);
}

module case_assembly() {
    uses_boss = (right_button_style == "captive_buttons") || (right_button_style == "pip_captive");

    union() {
        difference() {
            union() {
                outer_shell();
                place_on_hinge_edge()
                    canonical_outer_knuckles(
                        hinge1_x, max(eff_wall_t * 0.65, eff_bottom_bevel + 0.60),
                        flip_edge == "left" ? left_hinge_len      : top_hinge_len,
                        flip_edge == "left" ? left_hinge_knuckles : top_hinge_knuckles
                    );
                if (uses_boss) {
                    captive_button_boss();
                }
                for (ly = left_latch_ys) {
                    case_latch_pad_right(ly);
                }
                for (lx = top_latch_xs) {
                    case_latch_pad_bottom(lx);
                }
                if (enable_grips && grip_style == "ridges" && grip_protr > 0.05) {
                    gz_min   = eff_bottom_bevel * 0.72;
                    gz_max   = outer_h - eff_top_bevel - grip_z_top_margin;
                    gy_start = outer_r + grip_y_margin;
                    gy_end   = outer_l - outer_r - grip_y_margin;
                    if (gz_max > gz_min + 1.0) {
                        for (y = [gy_start : grip_pitch : gy_end]) {
                            in_btn_zone = (right_button_style != "cutout") && (y >= c_boss_y0 - 1.2 && y <= c_boss_y1 + 1.2);
                            if (!in_btn_zone && !near_any_pos(y, left_latch_ys, latch_w / 2 + 2.0)) {
                                grip_ridge(outer_w, y, 1, gz_min, gz_max);
                            }
                            if (flip_edge == "top") {
                                grip_ridge(0, y, -1, gz_min, gz_max);
                            }
                        }
                    }
                }
            }

            inner_cavity();

            if (is_light) {
                ultralight_ribbed_pocket_cutout(0, 0, outer_w, outer_l, ul_skin_t, ul_pocket_dep, ul_floor_pattern);
            }

            if (enable_relief_slits) {
                corner_slit(outer_r,           outer_l - outer_r, 135);
                corner_slit(outer_w - outer_r, outer_l - outer_r,  45);
                if (slit_corners == "all") {
                    corner_slit(outer_r,           outer_r, 225);
                    corner_slit(outer_w - outer_r, outer_r, 315);
                }
            }

            y_wall_slot(outer_w / 2, usbc_w,
                        eff_floor_t + usbc_z_min_rel, eff_floor_t + usbc_z_max_rel,
                        usbc_r, 0);
            if (usbc_relief_dep > 0) {
                translate([(outer_w - usbc_relief_w) / 2, -1, eff_floor_t - usbc_relief_dep])
                    cube([usbc_relief_w, eff_wall_t + usbc_relief_in + 1, usbc_relief_dep + 0.5]);
            }

            for (p = front_pills) {
                z1 = eff_floor_t + front_pill_z_min_rel;
                z2 = eff_floor_t + front_pill_z_max_rel;
                y_wall_slot(outer_w / 2 + p[0], p[1], z1, z2, (z2 - z1) / 2, 0);
            }

            for (p = back_pills) {
                z1 = eff_floor_t + back_pill_z_min_rel;
                z2 = eff_floor_t + back_pill_z_max_rel;
                y_wall_slot(outer_w / 2 + p[0], p[1], z1, z2, (z2 - z1) / 2, outer_l);
            }

            if (right_button_style == "cutout") {
                right_side_cutout();
            } else if (right_button_style == "flex_buttons") {
                right_buttons_cutouts();
            } else if (right_button_style == "captive_buttons") {
                captive_buttons_cutouts();
            } else if (right_button_style == "pip_captive") {
                pip_captive_cutouts();
            } else if (right_button_style == "button_cartridge") {
                cartridge_bay_cutout();
            }

            for (ly = left_latch_ys) {
                case_latch_recess_right(ly);
            }
            for (lx = top_latch_xs) {
                case_latch_recess_bottom(lx);
            }
            case_pull_dip_cutout();

            if (enable_grips && eff_grip_depth > 0.01 && (grip_style == "grooves" || grip_style == "ridges")) {
                gz_min   = eff_bottom_bevel * 0.72;
                gz_max   = outer_h - eff_top_bevel - grip_z_top_margin;
                gy_start = outer_r + grip_y_margin;
                gy_end   = outer_l - outer_r - grip_y_margin;
                y_off    = (grip_style == "ridges") ? (grip_pitch / 2) : 0;
                if (gz_max > gz_min + 1.0) {
                    for (y = [gy_start : grip_pitch : gy_end]) {
                        yg = y + y_off;
                        if (yg <= gy_end + 0.01) {
                            in_btn_zone = (right_button_style != "cutout") && (yg >= c_boss_y0 - 1.2 && yg <= c_boss_y1 + 1.2);
                            if (!in_btn_zone && !near_any_pos(yg, left_latch_ys, latch_w / 2 + 2.0)) {
                                grip_groove(outer_w, yg, -1, gz_min, gz_max);
                            }
                            if (flip_edge == "top") {
                                grip_groove(0, yg, 1, gz_min, gz_max);
                            }
                        }
                    }
                }
            }
        }

        if (right_button_style == "flex_buttons") {
            right_buttons_additions();
        } else if (right_button_style == "pip_captive") {
            pip_captive_buttons();
        }
    }
}

// =========================================================
// Render with Kinematic Preview & Optional Test Slices
// =========================================================

module rotate_about_y(ax, az, deg) {
    translate([ax, 0, az])
        rotate([0, deg, 0])
            translate([-ax, 0, -az])
                children();
}

module rotate_about_x(ay, az, deg) {
    translate([0, ay, az])
        rotate([deg, 0, 0])
            translate([0, -ay, -az])
                children();
}

module external_button_parts(assembled = false) {
    if (right_button_style == "captive_buttons") {
        captive_buttons_parts(assembled = assembled);
    } else if (right_button_style == "button_cartridge") {
        button_cartridge_placed(assembled = assembled);
    }
}

module full_assembly() {
    case_assembly();

    if (preview_mode == "print") {
        spine_assembly();
        lid_assembly();
        if (include_buttons_in_print) {
            external_button_parts(assembled = false);
        }
    } else if (preview_mode == "closed") {
        external_button_parts(assembled = true);
        if (flip_edge == "left") {
            rotate_about_y(hinge1_x, eff_hinge_z, 90) {
                spine_assembly();
                rotate_about_y(hinge2_x, eff_hinge_z, 90)
                    lid_assembly();
            }
        } else {
            rotate_about_x(hinge1_y, eff_hinge_z, 90) {
                spine_assembly();
                rotate_about_x(hinge2_y, eff_hinge_z, 90)
                    lid_assembly();
            }
        }
    } else if (preview_mode == "flipped_back") {
        external_button_parts(assembled = true);
        ang1 = -asin((2 * eff_hinge_z) / spine_len);
        if (flip_edge == "left") {
            rotate_about_y(hinge1_x, eff_hinge_z, ang1) {
                spine_assembly();
                rotate_about_y(hinge2_x, eff_hinge_z, -180 - ang1)
                    lid_assembly();
            }
        } else {
            rotate_about_x(hinge1_y, eff_hinge_z, ang1) {
                spine_assembly();
                rotate_about_x(hinge2_y, eff_hinge_z, -180 - ang1)
                    lid_assembly();
            }
        }
    }
}

if (test_slice_mode == "hinge_latch") {
    intersection() {
        full_assembly();
        if (flip_edge == "left") {
            translate([-200, 14.0, -50])
                cube([400, 32.0, 100]);
        } else {
            translate([8.0, -50, -50])
                cube([36.0, 400, 100]);
        }
    }
} else if (test_slice_mode == "buttons") {
    intersection() {
        union() {
            case_assembly();
            external_button_parts(assembled = (preview_mode != "print"));
        }
        translate([0, 34.0, -1])
            cube([outer_w + 25, 72.0, outer_h + 5]);
    }
} else if (test_slice_mode == "buttons_only") {
    translate([-(outer_w + btn_boss_out + 6.5), -eff_btn2_y, 0])
        external_button_parts(assembled = false);
} else {
    full_assembly();
}
