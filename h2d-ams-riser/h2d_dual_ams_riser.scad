// =====================================================================
//  H2D dubbele AMS 2 Pro riser — asymmetrisch (rechts max. 50 mm uitsteek)
//  Parametrisch OpenSCAD-model.  Eenheden: mm.
//  Volledig geprint: geen bouten, inserts, magneten of kleefband.
//
//  Assenstelsel:  x = breedte (0 = linkerzijkant printer, 492 = rechter)
//                 y = diepte  (0 = voorkant printer)
//                 z = hoogte  (0 = bovenkant printer)
//
//  Verbindingen:
//   - raildelen onderling: verticale zwaluwstaart + geprinte pen
//   - rails in sleden en dwarsliggers: klik-vast (verende lipjes)
//   - schoor links: schuift met 2 zwaluwstaarten onder de rail en
//     drukt met een TPU-pad tegen de linkerzijkant; samen met de rok
//     rechts klemt de riser zo de printer in de breedte (anti-kantel)
//
//  Gebruik:  zet `part` op één van de waarden hieronder en exporteer STL.
//   "assembly"  overzicht met printer + AMS als spookvolumes
//   "rail_front_1" .. "rail_front_3", "rail_rear_1" .. "rail_rear_3"
//   "sled_left", "sled_right", "tie_left", "tie_right",
//   "brace" (2x), "pin" (4x), "pad" (TPU, 8x), "pad_strip" (TPU, 2x)
// =====================================================================

part = "assembly";
show_ams = true;   // AMS-spookvolumes tonen in assembly

/* ---------- maten printer & AMS (specs Bambu) ---------- */
printer_w = 492;     // H2D breedte
printer_d = 514;     // H2D diepte
printer_h = 626;     // H2D hoogte
ams_w     = 372;     // AMS 2 Pro breedte
ams_d     = 280;     // AMS 2 Pro diepte
ams_h     = 226;     // AMS 2 Pro hoogte (deksel dicht)
window_top = 65;     // zijraam begint ca. zoveel mm onder de bovenkant (H2-CAD, schatting)

/* ---------- jouw beperking ---------- */
max_right = 50;      // alles (incl. randje) max. zoveel mm rechts naast printer

/* ---------- ontwerpparameters ---------- */
fit_clr   = 1.0;     // speling rond elke AMS
lip_t     = 3;       // wanddikte borglipjes
lip_h     = 10;      // hoogte borglipjes boven rail
tab_len   = 40;      // lengte hoeklipjes
gap_mid   = 2*lip_t; // tussenschot tussen beide AMS
ams_y0    = 25;      // AMS-voorkant zoveel mm achter printer-voorkant

rail_w    = 32;      // breedte rail (y)
rail_h    = 26;      // hoogte rail
sled_w    = 30;      // breedte voet op de rand van het glas (x)
sled_h    = 40;      // hoogte voet
notch_d   = 15;      // diepte inkeping waar rail in valt
notch_clr = 0.3;     // speling rail in inkeping (per kant)
skirt_h   = 12;      // rok die over de zijkant van de printer valt
skirt_t   = 4;       // dikte rok
skirt_clr = 1.0;     // speling rok t.o.v. printerzijkant (TPU-pad vult dit op)
tie_w     = 20;      // breedte eind-dwarsligger (x)
tie_base  = 15;      // hoogte dwarsligger onder de rail

// TPU-pads (pocket 2 mm diep, pad 3 mm dik -> steekt 1 mm uit)
pad_t     = 2;
pad_pw    = 22;      // pocketbreedte
pad_pl    = 38;      // pocketlengte
strip_h   = 8;       // hoogte pad-strip in de rechtse rok

// raillassen: verticale zwaluwstaart
j1        = 60;      // positie las 1 (x)
j2        = 300;     // positie las 2 (x)
dt_l      = 15;      // lengte zwaluwstaart (x)
dt_wr     = 12;      // breedte aan de wortel
dt_wt     = 18;      // breedte aan de punt
dt_clr    = 0.2;     // speling zwaluwstaart
pin_d     = 6.2;     // geprinte pen
pin_hole  = 6.5;
pin_head_d = 11;
pin_head_h = 2.5;

// klik-vast lipjes (in sleden en dwarsliggers)
fin_w     = 14;      // breedte lipje in de slede (x)
fin_w_tie = 12;      // breedte lipje in de dwarsligger
fin_t     = 2.5;     // dikte lipje (y)
fin_gap   = 1.5;     // vrije ruimte achter het lipje
fin_slit  = 1.0;     // zijsleuven
barb_d    = 1.0;     // haakje steekt zoveel uit
barb_z0   = 9;       // haakje: onderkant boven railbodem
barb_z1   = 12;      //         bovenkant (schuin aanloopvlak)
groove_d  = 1.3;     // groef in de rail voor het haakje

// schoor links
brace_d   = 55;      // voet reikt zoveel onder de bovenkant (< window_top)
brace_xo  = -150;    // buitenste steunpunt onder de rail
brace_web = 12;      // dikte (y)
strut_w   = 14;      // breedte schuine stijl
foot_t    = 12;      // dikte voet (x)
foot_w    = 30;      // breedte voet (y)
bdt_r     = 10;      // zwaluwstaart schoor -> rail: breedte wortel
bdt_t     = 14;      //                              breedte top
bdt_h     = 5;       //                              hoogte
bdt_clr   = 0.1;     // klemmende passing
brace_tx  = [-142, -16];  // x-midden van de 2 zwaluwstaarten

$fn = 40;

/* ---------- afgeleide maten ---------- */
slot_w   = ams_w + 2*fit_clr;
xR       = printer_w + max_right;            // uiterste rechterkant
xR_slot1 = xR - lip_t;
xL_slot1 = xR_slot1 - slot_w;
xR_slot0 = xL_slot1 - gap_mid;
xL_slot0 = xR_slot0 - slot_w;
xL       = xL_slot0 - lip_t;                 // uiterste linkerkant
slot_y0  = ams_y0 - fit_clr;
slot_y1  = ams_y0 + ams_d + fit_clr;
yF0      = slot_y0 - lip_t;                  // voorste rail voorkant
yR1      = slot_y1 + lip_t;                  // achterste rail achterkant
rail_y0s = [yF0, yR1 - rail_w];              // voorkant van elke rail
rail_z0  = sled_h - notch_d;                 // onderkant rail
rail_z1  = rail_z0 + rail_h;                 // bovenkant rail = vloer AMS
sled_y0  = yF0 - 10;
sled_y1  = yR1 + 10;
sled_xc  = [sled_w/2, printer_w - sled_w/2];
tie_xc   = [xL + tie_w/2, xR - tie_w/2];
joints   = [j1, j2];
skirt_xo = -skirt_clr - skirt_t;             // buitenkant linkse rok

assert(brace_d < window_top - 5, "schoorvoet komt te dicht bij het zijraam");

echo(str("Linker overhang: ", -xL, " mm  |  Rechter overhang: ", xR - printer_w, " mm"));
echo(str("Totale breedte: ", xR - xL, " mm  |  Extra hoogte op printer: ", rail_z1, " mm"));
echo(str("Totale hoogte (deksel dicht): ", printer_h + rail_z1 + ams_h, " mm"));

/* ======================== HULPVORMEN =========================== */
// verticale zwaluwstaart (x-y profiel, door alle z)
module dt_shape(j, yc, d = 0)
    translate([0, 0, -100]) linear_extrude(400)
        offset(delta = d) polygon([[j, yc - dt_wr/2], [j + dt_l, yc - dt_wt/2],
                                   [j + dt_l, yc + dt_wt/2], [j, yc + dt_wr/2]]);

// zwaluwstaart schoor->rail: profiel in x-z, loopt langs y
module bdt_profile(xc, d = 0)
    offset(delta = d) polygon([[xc - bdt_r/2, 0], [xc + bdt_r/2, 0],
                               [xc + bdt_t/2, bdt_h], [xc - bdt_t/2, bdt_h]]);

/* =========================== RAIL ============================== */
// side = 0 voor, 1 achter
module rail_full(side) {
    y0 = rail_y0s[side];
    yc = y0 + rail_w/2;
    outer_y = side==0 ? yF0 : yR1 - lip_t;
    keep_x = concat(sled_xc, tie_xc, [for (j = joints) j + dt_l/2], brace_tx);
    difference() {
        union() {
            translate([xL, y0, rail_z0]) cube([xR - xL, rail_w, rail_h]);
            // hoeklipjes per AMS-slot
            for (sl = [[xL_slot0, xR_slot0], [xL_slot1, xR_slot1]])
                for (e = [0, 1]) {
                    xw = e==0 ? sl[0] - lip_t : sl[1];
                    xa = e==0 ? sl[0] - lip_t : sl[1] - tab_len;
                    translate([xw, y0, rail_z1]) cube([lip_t, rail_w, lip_h]);
                    translate([xa, outer_y, rail_z1]) cube([tab_len + lip_t, lip_t, lip_h]);
                }
        }
        // pengaten door de zwaluwstaarten (in y)
        for (j = joints)
            translate([j + dt_l/2, y0 - 1, rail_z0 + rail_h/2]) rotate([-90, 0, 0])
                cylinder(d = pin_hole, h = rail_w + 2);
        // groeven voor de klik-haakjes (beide railflanken)
        for (i = [0:3]) {
            xc = concat(sled_xc, tie_xc)[i];
            fw = i < 2 ? fin_w : fin_w_tie;
            for (yy = [y0 - 1, y0 + rail_w - groove_d])
                translate([xc - fw/2 - 1.5, yy, rail_z0 + barb_z0 - 0.4])
                    cube([fw + 3, groove_d + 1, barb_z1 - barb_z0 + 0.8]);
        }
        // zwaluwstaartsleuven onderaan voor de schoor (open aan de voorkant van de rail)
        for (xc = brace_tx)
            translate([0, y0 - 1, rail_z0 - 0.01]) rotate([90, 0, 0]) mirror([0, 0, 1])
                linear_extrude(1 + (yc - 3 - y0) + 0.2) bdt_profile(xc, bdt_clr);
        // gewichtsbesparing: langgaten in het lijf (laat lucht door)
        for (x = [xL + 45 : 60 : xR - 45])
            if (min([for (c = keep_x) abs(x - c)]) > 32)
                translate([x, y0 - 1, rail_z0 + rail_h/2]) rotate([-90, 0, 0])
                    hull() for (d = [-12, 12]) translate([d, 0, 0]) cylinder(d = 12, h = rail_w + 2);
    }
}

module rail_segment(side, s) {
    yc = rail_y0s[side] + rail_w/2;
    a = s==1 ? xL - 1 : joints[s-2];
    b = s==3 ? xR + 1 : joints[s-1];
    intersection() {
        rail_full(side);
        difference() {
            union() {
                translate([a, -100, -100]) cube([b - a, 1000, 400]);
                if (s < 3) dt_shape(joints[s-1], yc);          // tong rechts
            }
            if (s > 1) dt_shape(joints[s-2], yc, dt_clr);       // sok links
        }
    }
}

/* ====================== KLIK-LIPJES ============================ */
// snijdt een verend lipje vrij in de wand naast een railinkeping.
// face_y = vlak van de inkeping, dir = +1 als de inkeping aan +y ligt
module fin_cut(xc, fw, face_y, dir, ztop) {
    fz0 = rail_z0 - 10;
    yb  = face_y - dir*fin_t;                // achterkant lipje
    // ruimte achter het lipje
    translate([xc - fw/2 - fin_slit, min(yb, yb - dir*fin_gap), fz0])
        cube([fw + 2*fin_slit, fin_gap, ztop - fz0 + 1]);
    // zijsleuven
    for (sx = [xc - fw/2 - fin_slit, xc + fw/2])
        translate([sx, min(face_y + dir*fin_slit, yb - dir*fin_gap), fz0])
            cube([fin_slit, fin_t + fin_gap + fin_slit, ztop - fz0 + 1]);
    // los van het materiaal onder de rail
    translate([xc - fw/2 - fin_slit, min(face_y, face_y + dir*fin_slit), fz0])
        cube([fw + 2*fin_slit, fin_slit, rail_z0 - fz0]);
}
// haakje: schuin aanloopvlak boven, rechte borgrand onder
module fin_barb(xc, fw, face_y, dir)
    translate([xc - fw/2, face_y, rail_z0 + barb_z0]) rotate([90, 0, 90])
        linear_extrude(fw) polygon([[0, 0], [dir*barb_d, 0], [0, barb_z1 - barb_z0]]);

module snap_ops(xc, fw, ztop) {
    for (y0 = rail_y0s) {
        fin_cut(xc, fw, y0 - notch_clr, 1, ztop);
        fin_cut(xc, fw, y0 + rail_w + notch_clr, -1, ztop);
    }
}
module snap_barbs(xc, fw) {
    for (y0 = rail_y0s) {
        fin_barb(xc, fw, y0 - notch_clr, 1);
        fin_barb(xc, fw, y0 + rail_w + notch_clr, -1);
    }
}

/* =========================== SLEDE ============================= */
// staat op de rand van het glas, rok over de zijkant
module sled(left = true) {
    xc = left ? sled_xc[0] : sled_xc[1];
    x0 = xc - sled_w/2;
    sx = left ? skirt_xo : printer_w + skirt_clr;           // rok x-begin
    union() {
        difference() {
            union() {
                translate([x0, sled_y0, 0]) cube([sled_w, sled_y1 - sled_y0, sled_h]);
                translate([sx, sled_y0, -skirt_h]) cube([skirt_t, sled_y1 - sled_y0, skirt_h + sled_h]);
                translate([left ? skirt_xo : x0 + sled_w, sled_y0, 0])
                    cube([skirt_clr + skirt_t, sled_y1 - sled_y0, sled_h]);
            }
            // inkepingen voor de rails
            for (y0 = rail_y0s)
                translate([x0 - 20, y0 - notch_clr, rail_z0]) cube([sled_w + 40, rail_w + 2*notch_clr, 100]);
            snap_ops(xc, fin_w, sled_h);
            // uitsparing tussen de rails (licht + lucht)
            // tussen de rails blijft alleen een vloer van 8 mm + de rok eronder
            translate([left ? skirt_xo - 1 : x0 - 1, yF0 + rail_w + 12, 8])
                cube([sled_w + skirt_t + skirt_clr + 2, (yR1 - rail_w - 12) - (yF0 + rail_w + 12), 100]);
            // TPU-pad pockets onderaan
            for (y = [sled_y0 + 8, (sled_y0 + sled_y1)/2 - pad_pl/2, sled_y1 - 8 - pad_pl])
                translate([xc - pad_pw/2, y, -1]) cube([pad_pw, pad_pl, pad_t + 1]);
            // rechts: TPU-strips aan de binnenkant van de rok (klem tegen de zijkant)
            if (!left)
                for (y0 = rail_y0s)
                    translate([printer_w + skirt_clr - 1, y0 + rail_w/2 - pad_pl/2, -skirt_h + 2])
                        cube([pad_t + 1, pad_pl, strip_h]);
        }
        snap_barbs(xc, fin_w);
    }
}

/* ======================= EIND-DWARSLIGGER ====================== */
module tie(left = true) {
    xc = left ? tie_xc[0] : tie_xc[1];
    ztop = rail_z0 + notch_d;
    union() {
        difference() {
            translate([xc - tie_w/2, sled_y0, rail_z0 - tie_base]) cube([tie_w, sled_y1 - sled_y0, tie_base + notch_d]);
            for (y0 = rail_y0s)
                translate([xc - tie_w, y0 - notch_clr, rail_z0]) cube([2*tie_w, rail_w + 2*notch_clr, 100]);
            snap_ops(xc, fin_w_tie, ztop);
            // gewichtsbesparing tussen de rails
            translate([xc - tie_w/2 - 1, yF0 + rail_w + 15, rail_z0 - tie_base + 8])
                cube([tie_w + 2, (yR1 - rail_w - 15) - (yF0 + rail_w + 15), 100]);
        }
        snap_barbs(xc, fin_w_tie);
    }
}

/* ============================ SCHOOR =========================== */
// gemodelleerd onder de voorste rail (side 0); de achterste is dezelfde
// vorm, verschoven in y.  Web loopt van yc-15 tot yc-3.
module brace(side = 0) {
    y0 = rail_y0s[side]; yc = y0 + rail_w/2;
    yw0 = yc - foot_w/2;                   // web begint aan de voorkant van de voet
    xin = skirt_xo - 1;                    // blijft 1 mm buiten de rok
    difference() {
        union() {
            translate([0, yw0, 0]) rotate([90, 0, 0]) mirror([0, 0, 1])
                linear_extrude(brace_web) union() {
                    // bovenregel onder de rail
                    translate([brace_xo, rail_z0 - 10]) square([xin - brace_xo, 10]);
                    // verticale stijl langs de rok
                    translate([-foot_t - 1, -skirt_h - 2]) square([xin + foot_t + 1, rail_z0 + skirt_h + 2]);
                    // schuine stijl van voet naar buitenste steunpunt
                    hull() {
                        translate([-foot_t - 1, -brace_d]) square([strut_w*0.8, strut_w]);
                        translate([brace_xo, rail_z0 - 10 - strut_w*0.6]) square([strut_w, strut_w*0.6]);
                    }
                    // zwaluwstaarten naar de rail
                    for (xc = brace_tx) translate([0, rail_z0]) bdt_profile(xc);
                }
            // voet die tegen de zijkant drukt
            translate([-foot_t - 1, yw0, -brace_d]) cube([foot_t, foot_w, brace_d - skirt_h - 2]);
        }
        // TPU-pad pocket aan de binnenkant van de voet
        translate([-1 - pad_t, yc - pad_pw/2, -brace_d + 2]) cube([pad_t + 1, pad_pw, pad_pl]);
    }
}

/* ============================ KLEIN ============================ */
module pad()       cube([pad_pw - 0.6, pad_pl - 0.6, pad_t + 1]);   // TPU, steekt 1 mm uit
module pad_strip() cube([strip_h - 0.6, pad_pl - 0.6, pad_t + 1]);
// pen met platte onderkant (print liggend zonder support)
module pin() {
    L = rail_w + 1;
    translate([0, 0, pin_d/2 - 0.6]) intersection() {
        rotate([0, 90, 0]) translate([0, 0, 0]) union() {
            cylinder(d = pin_head_d, h = pin_head_h);
            cylinder(d = pin_d, h = pin_head_h + L);
            translate([0, 0, pin_head_h + L]) cylinder(d1 = pin_d, d2 = pin_d - 1.5, h = 1);
        }
        translate([-1, -50, -pin_d/2 + 0.6]) cube([200, 100, 100]);
    }
}

/* ======================== ASSEMBLY ============================= */
module ghosts() {
    %translate([0, 0, -printer_h]) cube([printer_w, printer_d, printer_h]);
    if (show_ams) for (x0 = [xL_slot0 + fit_clr, xL_slot1 + fit_clr])
        color("SteelBlue", 0.35) translate([x0, ams_y0, rail_z1]) cube([ams_w, ams_d, ams_h]);
    color("red", 0.4) translate([printer_w + max_right, -20, -150]) cube([0.6, printer_d + 40, 450]);
}

module assembly() {
    ghosts();
    color("DimGray") { sled(true); sled(false); }
    color("Gray") { tie(true); tie(false); }
    color("SlateGray") for (side = [0, 1]) brace(side);
    for (side = [0, 1], s = [1:3])
        color(s==2 ? "DarkSlateGray" : "Black") rail_segment(side, s);
}

/* ===================== export (print-oriëntatie) =============== */
module lay_rail(side, s) {
    a = s==1 ? xL : joints[s-2];
    translate([-a, -rail_y0s[side], -rail_z0]) rail_segment(side, s);
}

if (part == "assembly") assembly();
else if (part == "rail_front_1") lay_rail(0, 1);
else if (part == "rail_front_2") lay_rail(0, 2);
else if (part == "rail_front_3") lay_rail(0, 3);
else if (part == "rail_rear_1")  lay_rail(1, 1);
else if (part == "rail_rear_2")  lay_rail(1, 2);
else if (part == "rail_rear_3")  lay_rail(1, 3);
// sleden en dwarsliggers op hun zijkant: lipjes buigen dan in het laagvlak
else if (part == "sled_left")  translate([0, 0, -skirt_xo]) rotate([0, -90, 0]) sled(true);
else if (part == "sled_right") translate([0, 0, printer_w + skirt_clr + skirt_t]) rotate([0, 90, 0]) sled(false);
else if (part == "tie_left")   translate([0, 0, -(tie_xc[0] - tie_w/2)]) rotate([0, -90, 0]) tie(true);
else if (part == "tie_right")  translate([0, 0, tie_xc[1] + tie_w/2]) rotate([0, 90, 0]) tie(false);
// schoor plat: voorkant van de voet op het bed
else if (part == "brace")      translate([0, 0, -(rail_y0s[0] + rail_w/2 - foot_w/2)]) rotate([-90, 0, 0]) mirror([0,1,0]) brace(0);
else if (part == "pin")        pin();
else if (part == "pad")        pad();
else if (part == "pad_strip")  pad_strip();
// alle TPU-delen samen op één plaat: 8 pads + 2 strips
else if (part == "pads_set") {
    for (i = [0:7]) translate([(i % 4)*(pad_pw + 5), floor(i/4)*(pad_pl + 5), 0]) pad();
    for (i = [0:1]) translate([4*(pad_pw + 5) + i*(strip_h + 5), 0, 0]) pad_strip();
}
