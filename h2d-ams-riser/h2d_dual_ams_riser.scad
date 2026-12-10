// =====================================================================
//  H2D dubbele AMS 2 Pro riser — asymmetrisch (rechts max. 50 mm uitsteek)
//  Parametrisch OpenSCAD-model.  Eenheden: mm.
//
//  Assenstelsel:  x = breedte (0 = linkerzijkant printer, 492 = rechter)
//                 y = diepte  (0 = voorkant printer)
//                 z = hoogte  (0 = bovenkant printer)
//
//  Gebruik:  zet `part` op één van de waarden hieronder en exporteer STL.
//   "assembly"  overzicht met printer + AMS als spookvolumes
//   "rail_front_1" .. "rail_front_3", "rail_rear_1" .. "rail_rear_3"
//   "sled_left", "sled_right", "tie_left", "tie_right", "pad"
// =====================================================================

part = "assembly";
show_ams = true;   // AMS-spookvolumes tonen in assembly

/* ---------- maten printer & AMS (gemeten specs Bambu) ---------- */
printer_w = 492;     // H2D breedte
printer_d = 514;     // H2D diepte
printer_h = 626;     // H2D hoogte
ams_w     = 372;     // AMS 2 Pro breedte
ams_d     = 280;     // AMS 2 Pro diepte
ams_h     = 226;     // AMS 2 Pro hoogte (deksel dicht)

/* ---------- jouw beperking ---------- */
max_right = 50;      // alles (incl. randje) max. zoveel mm rechts naast printer

/* ---------- ontwerpparameters ---------- */
fit_clr   = 1.0;     // speling rond elke AMS
lip_t     = 3;       // wanddikte borglipjes
lip_h     = 10;      // hoogte borglipjes boven rail
tab_len   = 40;      // lengte hoeklipjes
gap_mid   = 2*lip_t; // tussenschot tussen beide AMS
ams_y0    = 25;      // AMS-voorkant zoveel mm achter printer-voorkant

rail_w    = 40;      // breedte rail (y)
rail_h    = 30;      // hoogte rail
sled_w    = 30;      // breedte voet op de bovenrand van de printer (x)
sled_h    = 40;      // hoogte voet
notch_d   = 15;      // diepte inkeping waar rail in valt
skirt_h   = 12;      // rok die over de zijkant van de printer valt
skirt_t   = 4;       // dikte rok
skirt_clr = 1.0;     // speling rok t.o.v. printerzijkant
pad_t     = 2;       // TPU-pad dikte (pocket diepte)
// Rechtse slede: Dual Lock i.p.v. TPU (verankert tegen optillen bij duw links).
// 3M Dual Lock SJ3550/SJ3560, 25 mm breed, gekoppeld ±5,7 mm hoog.
right_dual_lock = true;
dl_w      = 25.5;    // pocketbreedte (strip 25 mm + speling)
dl_depth  = 4.5;     // pocketdiepte: gekoppeld 5,7 mm -> steekt ±1,2 mm uit
                     // (gelijk aan TPU-pad, zodat de riser vlak blijft)
tie_w     = 20;      // breedte eind-dwarsligger (x)
tie_h     = 15;      // hoogte eind-dwarsligger

j1        = 60;      // positie las 1 (x) – zo gekozen dat delen < 320 mm zijn
j2        = 300;     // positie las 2 (x)
lap_len   = 40;      // lengte overlapping per las

m5_clear  = 5.5;
m5_head_d = 9.5;
m5_nut_af = 8.2;     // M5-moer sleutelwijdte + speling
insert_d  = 6.4;     // M5 heat-set insert gat
insert_l  = 12;

$fn = 40;

/* ---------- afgeleide maten ---------- */
slot_w   = ams_w + 2*fit_clr;
xR       = printer_w + max_right;            // uiterste rechterkant
xR_slot1 = xR - lip_t;                       // rechter AMS-slot rechts
xL_slot1 = xR_slot1 - slot_w;                // rechter AMS-slot links
xR_slot0 = xL_slot1 - gap_mid;               // linker AMS-slot rechts
xL_slot0 = xR_slot0 - slot_w;                // linker AMS-slot links
xL       = xL_slot0 - lip_t;                 // uiterste linkerkant
slot_y0  = ams_y0 - fit_clr;
slot_y1  = ams_y0 + ams_d + fit_clr;
yF0      = slot_y0 - lip_t;                  // voorste rail voorkant
yR1      = slot_y1 + lip_t;                  // achterste rail achterkant
rail_z0  = sled_h - notch_d;                 // onderkant rail
rail_z1  = rail_z0 + rail_h;                 // bovenkant rail = vloer AMS
sled_y0  = yF0 - 10;
sled_y1  = yR1 + 10;
sled_xc  = [sled_w/2, printer_w - sled_w/2];
tie_xc   = [xL + tie_w/2, xR - tie_w/2];

echo(str("Linker overhang: ", -xL, " mm  |  Rechter overhang: ", xR - printer_w, " mm"));
echo(str("Totale breedte: ", xR - xL, " mm  |  Extra hoogte op printer: ", rail_z1, " mm"));
echo(str("Totale hoogte (deksel dicht): ", printer_h + rail_z1 + ams_h, " mm"));

/* =========================== RAIL ============================== */
// side = 0 voor, 1 achter.  seg = 1..3
function seg_range(s) = s==1 ? [xL, j1 + lap_len/2]
                      : s==2 ? [j1 - lap_len/2, j2 + lap_len/2]
                      :        [j2 - lap_len/2, xR];

module rail_full(side) {
    y0 = side==0 ? yF0 : yR1 - rail_w;
    outer_y = side==0 ? yF0 : yR1 - lip_t;     // buitenrand voor lip langs x
    inner_dir = side==0 ? 1 : -1;
    difference() {
        union() {
            translate([xL, y0, rail_z0]) cube([xR - xL, rail_w, rail_h]);
            // hoeklipjes per AMS-slot
            for (sl = [[xL_slot0, xR_slot0], [xL_slot1, xR_slot1]]) {
                for (e = [0, 1]) {
                    xw = e==0 ? sl[0] - lip_t : sl[1];          // x-wand
                    xa = e==0 ? sl[0] - lip_t : sl[1] - tab_len; // y-wand start
                    // wand langs y (houdt AMS in x)
                    translate([xw, y0, rail_z1]) cube([lip_t, rail_w, lip_h]);
                    // wand langs x (houdt AMS in y)
                    translate([xa, outer_y, rail_z1]) cube([tab_len + lip_t, lip_t, lip_h]);
                }
            }
        }
        // verticale bouten naar sleden (heat-set inserts in slede)
        for (xc = concat(sled_xc, tie_xc))
            translate([xc, y0 + rail_w/2, 0]) {
                cylinder(d = m5_clear, h = 200);
                translate([0,0,rail_z1 - 6]) cylinder(d = m5_head_d, h = 50); // verzonken kop
            }
        // horizontale lasbouten (in y-richting)
        for (j = [j1, j2], dx = [-lap_len/4, lap_len/4])
            translate([j + dx, y0 - 1, rail_z0 + rail_h/2]) rotate([-90,0,0]) {
                cylinder(d = m5_clear, h = rail_w + 2);
                cylinder(d = m5_head_d, h = 1 + 4);                                 // kop
                translate([0,0,rail_w + 2 - 5]) cylinder(d = m5_nut_af/cos(30), h = 5, $fn = 6); // moer
            }
        // gewichtsbesparing: langgaten in het lijf (laat lucht door)
        for (x = [xL + 45 : 60 : xR - 45]) {
            if (abs(x - j1) > lap_len/2 + 12 && abs(x - j2) > lap_len/2 + 12
                && min([for (c = concat(sled_xc, tie_xc)) abs(x - c)]) > 30)
                translate([x, y0 - 1, rail_z0 + rail_h/2]) rotate([-90,0,0])
                    hull() for (d = [-12, 12]) translate([d,0,0]) cylinder(d = 12, h = rail_w + 2);
        }
    }
}

// half-overlap las in het y-vlak: linkerdeel houdt in de overlap de
// buitenste helft, rechterdeel de binnenste helft.
module rail_segment(side, s) {
    r  = seg_range(s);
    y0 = side==0 ? yF0 : yR1 - rail_w;
    yh = y0 + rail_w/2;
    keep_left_y  = side==0 ? [y0 - 1, yh] : [yh, y0 + rail_w + 1];
    keep_right_y = side==0 ? [yh, y0 + rail_w + 1] : [y0 - 1, yh];
    intersection() {
        rail_full(side);
        union() {
            // kern (zonder overlapzones)
            a = s==1 ? xL - 1 : r[0] + lap_len;
            b = s==3 ? xR + 1 : r[1] - lap_len;
            translate([a, -100, -100]) cube([b - a, 1000, 400]);
            if (s > 1)  // overlap links van dit segment = rechterdeel van vorige las
                translate([r[0], keep_right_y[0], -100]) cube([lap_len, keep_right_y[1]-keep_right_y[0], 400]);
            if (s < 3)  // overlap rechts = linkerdeel van volgende las
                translate([r[1] - lap_len, keep_left_y[0], -100]) cube([lap_len, keep_left_y[1]-keep_left_y[0], 400]);
        }
    }
}

/* =========================== SLEDE ============================= */
// staat op de bovenrand van de printer, rok over de zijkant
module sled(left = true) {
    xc = left ? sled_xc[0] : sled_xc[1];
    x0 = xc - sled_w/2;
    difference() {
        union() {
            translate([x0, sled_y0, 0]) cube([sled_w, sled_y1 - sled_y0, sled_h]);
            // rok
            translate([left ? -skirt_clr - skirt_t : printer_w + skirt_clr, sled_y0, -skirt_h])
                cube([skirt_t, sled_y1 - sled_y0, skirt_h + sled_h]);
            translate([left ? -skirt_clr - skirt_t : x0 + sled_w, sled_y0, 0])
                cube([skirt_clr + skirt_t, sled_y1 - sled_y0, sled_h]);
        }
        // inkepingen voor rails (+0.3 speling)
        for (y0 = [yF0, yR1 - rail_w])
            translate([x0 - 20, y0 - 0.3, rail_z0]) cube([sled_w + 40, rail_w + 0.6, 100]);
        // heat-set inserts
        for (y0 = [yF0, yR1 - rail_w])
            translate([xc, y0 + rail_w/2, rail_z0 - insert_l]) cylinder(d = insert_d, h = insert_l + 1);
        // uitsparing tussen de rails (licht + lucht)
        translate([x0 + 6, yF0 + rail_w + 12, 8]) cube([sled_w - 12 + (left?0:0), (yR1 - rail_w - 12) - (yF0 + rail_w + 12), 100]);
        // pockets onderaan: TPU-pads, of Dual Lock onder de rechtse slede
        if (!left && right_dual_lock)
            for (y = [sled_y0 + 8, (sled_y0 + sled_y1)/2 - 20, sled_y1 - 48])
                translate([xc - dl_w/2, y, -1]) cube([dl_w, 40, dl_depth + 1]);
        else
            for (y = [sled_y0 + 8, (sled_y0 + sled_y1)/2 - 20, sled_y1 - 48])
                translate([x0 + 4, y, -1]) cube([sled_w - 8, 40, pad_t + 1]);
    }
}

/* ======================= EIND-DWARSLIGGER ====================== */
module tie(left = true) {
    xc = left ? tie_xc[0] : tie_xc[1];
    difference() {
        translate([xc - tie_w/2, yF0, rail_z0 - tie_h]) cube([tie_w, yR1 - yF0, tie_h]);
        for (y0 = [yF0, yR1 - rail_w])
            translate([xc, y0 + rail_w/2, rail_z0 - insert_l]) cylinder(d = insert_d, h = insert_l + 1);
    }
}

module pad() cube([sled_w - 8.6, 39.4, pad_t + 1]);   // TPU, steekt 1 mm uit

/* ======================== ASSEMBLY ============================= */
module ghosts() {
    // printer
    %translate([0, 0, -printer_h]) cube([printer_w, printer_d, printer_h]);
    // AMS 2 Pro units
    if (show_ams) for (x0 = [xL_slot0 + fit_clr, xL_slot1 + fit_clr])
        color("SteelBlue", 0.35) translate([x0, ams_y0, rail_z1]) cube([ams_w, ams_d, ams_h]);
    // 50 mm grens
    color("red", 0.4) translate([printer_w + max_right, -20, -150]) cube([0.6, printer_d + 40, 450]);
}

module assembly() {
    ghosts();
    color("DarkOrange") { sled(true); sled(false); }
    color("Gold") { tie(true); tie(false); }
    for (side = [0, 1], s = [1:3])
        color(s==2 ? "OrangeRed" : "Tomato") rail_segment(side, s);
}

/* ===================== export (print-oriëntatie) =============== */
module lay_rail(side, s) {
    r = seg_range(s);
    y0 = side==0 ? yF0 : yR1 - rail_w;
    translate([-r[0], -y0, -rail_z0]) rail_segment(side, s);
}

if (part == "assembly") assembly();
else if (part == "rail_front_1") lay_rail(0, 1);
else if (part == "rail_front_2") lay_rail(0, 2);
else if (part == "rail_front_3") lay_rail(0, 3);
else if (part == "rail_rear_1")  lay_rail(1, 1);
else if (part == "rail_rear_2")  lay_rail(1, 2);
else if (part == "rail_rear_3")  lay_rail(1, 3);
// sleden op hun zijkant printen (geen overhang in de inkepingen)
else if (part == "sled_left")  translate([0, 0, skirt_clr + skirt_t]) rotate([0, -90, 0]) sled(true);
else if (part == "sled_right") translate([0, 0, printer_w + skirt_clr + skirt_t]) rotate([0, 90, 0]) sled(false);
else if (part == "tie_left")   translate([0, 0, -(rail_z0 - tie_h)]) tie(true);
else if (part == "tie_right")  translate([0, 0, -(rail_z0 - tie_h)]) tie(false);
else if (part == "pad")        pad();
