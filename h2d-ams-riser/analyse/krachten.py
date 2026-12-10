"""Krachtverdeling H2D dual-AMS riser: 1 rail als balk op 2 steunpunten (sleden)."""
import numpy as np
g = 9.81
# geometrie (zelfde als scad)
xL, xR = -218.0, 542.0
slots = [(-215.0, 159.0), (165.0, 539.0)]      # AMS-vakken
sup = [15.0, 477.0]                             # middens sleden
ams_kg = 2.5 + 4*1.25                           # AMS + 4 volle 1 kg-spoelen (incl. lege spoel)
# Gewichten uit Bambu Studio (ASA, 5 wanden, 5/5 lagen, 25 % gyroid), zie README
SLICER_G = {"rail_front_1": 128.87, "rail_front_2": 114.33, "rail_front_3": 114.25,
            "rail_rear_1": 128.87, "rail_rear_2": 114.33, "rail_rear_3": 114.26,
            "sled_left": 147.43, "sled_right": 146.09, "tie_left": 43.63, "tie_right": 43.63}
HARDWARE_KG = 0.10                              # M5-bouten, moeren, inserts (schatting)
rail_self = (SLICER_G["rail_front_1"] + SLICER_G["rail_front_2"] + SLICER_G["rail_front_3"])/1000  # kg per rail
riser_kg = sum(SLICER_G.values())/1000 + HARDWARE_KG
x = np.linspace(xL, xR, 3041)

def analyse(loads, label):
    """loads: lijst (x_mm, F_N) puntlasten op ÉÉN rail. return reacties, M(x)."""
    F = np.array([l[1] for l in loads]); X = np.array([l[0] for l in loads])
    a, b = sup
    Rb = np.sum(F*(X - a))/(b - a); Ra = F.sum() - Rb
    M = np.zeros_like(x)  # moment (N·mm), positief = doorbuigen naar beneden tussen steunen
    for xi, Fi in loads: M -= Fi*np.clip(x - xi, 0, None)
    M += Ra*np.clip(x - a, 0, None) + Rb*np.clip(x - b, 0, None)
    return Ra, Rb, M

def ams_loads(slot, kg, mode):
    W = kg*g/2   # per rail
    s0, s1 = slot
    if mode == "uniform":
        xs = np.linspace(s0, s1, 40); return [(xi, W/40) for xi in xs]
    # voetjes AMS ~25 mm van de hoeken: 2 puntlasten per rail
    return [(s0 + 25, W/2), (s1 - 25, W/2)]

def self_w():
    xs = np.linspace(xL, xR, 40); return [(xi, rail_self*g/40) for xi in xs]

E = {"PETG 20°C": 2000, "PETG 60°C": 900, "ASA 60°C": 1500}
b_, h_ = 40.0, 30.0
I_full = b_*h_**3/12; I_slot = I_full - b_*12**3/12; I_lap = (b_/2)*h_**3/12
c = h_/2

cases = {
 "2 AMS vol (voetjes)":                 ams_loads(slots[0], ams_kg, "feet") + ams_loads(slots[1], ams_kg, "feet"),
 "2 AMS vol (gelijkm.)":                ams_loads(slots[0], ams_kg, "uniform") + ams_loads(slots[1], ams_kg, "uniform"),
 "alleen RECHTS":                       ams_loads(slots[1], ams_kg, "feet"),
 "alleen LINKS (!)":                    ams_loads(slots[0], ams_kg, "feet"),
 "2 AMS + 100 N duw links uiteinde":    ams_loads(slots[0], ams_kg, "feet") + ams_loads(slots[1], ams_kg, "feet") + [(xL, 50.0)],
}
print(f"AMS gevuld: {ams_kg:.1f} kg  ({ams_kg*g:.0f} N)\n")
print(f"{'geval':36s} {'R links N':>9s} {'R rechts N':>10s} {'Mmax N·m':>9s} {'@x mm':>6s} {'σmax MPa':>8s}")
res = {}
for k, L in cases.items():
    Ra, Rb, M = analyse(L + self_w(), k)
    i = np.argmax(abs(M)); s = abs(M[i])*c/I_slot
    res[k] = (Ra, Rb, M)
    print(f"{k:36s} {Ra:9.1f} {Rb:10.1f} {M[i]/1000:9.2f} {x[i]:6.0f} {s:8.2f}"
          + ("   <-- KANTELT (reactie rechts < 0)" if Rb < 0 else ""))

# doorbuiging uiterste linkerpunt voor hoofdgeval (numerieke integratie, kromming M/EI)
Ra, Rb, M = res["2 AMS vol (voetjes)"]
print("\nDoorbuiging linkeruiteinde (rail ongeslot. I), hoofdgeval:")
for name, Ev in E.items():
    kappa = M/(Ev*I_slot)
    th = np.cumsum(kappa)*(x[1]-x[0]); w = np.cumsum(th)*(x[1]-x[0])
    # randvoorwaarden w(sup0)=w(sup1)=0
    i0 = np.argmin(abs(x - sup[0])); i1 = np.argmin(abs(x - sup[1]))
    A = np.array([[x[i0], 1], [x[i1], 1]]); cst = np.linalg.solve(A, -np.array([w[i0], w[i1]]))
    w = w + cst[0]*x + cst[1]
    print(f"  {name:10s}: links {w[0]:+.2f} mm, rechts {w[-1]:+.2f} mm, midden max {w[(x>sup[0])&(x<sup[1])].min():+.2f}/{w[(x>sup[0])&(x<sup[1])].max():+.2f} mm")

print("\nMoment in de lassen (hoofdgeval) en boutkracht:")
for j in [60, 300, -100, 250, 380]:
    Mj = abs(M[np.argmin(abs(x - j))])
    for spacing in [20, 40]:
        pass
    print(f"  las @x={j:4d}: M={Mj/1000:5.2f} N·m  -> boutpaar s=20 mm: {Mj/20:5.0f} N/bout,  s=40 mm: {Mj/40:5.0f} N/bout,  σ halve sectie {Mj*c/I_lap:4.2f} MPa")

# nulpunt moment tussen steunen
mid = (x > sup[0]) & (x < sup[1])
zc = x[mid][np.where(np.diff(np.sign(M[mid])))[0]]
print(f"\nMomentnulpunten tussen steunen: {zc.round(0)}")

# kantelen totaalsysteem (rond de buitenrand van de linkse slede-voet, x = 0)
# massa's als (x_mm, kg); riseronderdelen op hun eigen zwaartepunt
riser = [((xL + xR)/2, 2*rail_self),                                   # 2 rails
         (sup[0], SLICER_G["sled_left"]/1000), (sup[1], SLICER_G["sled_right"]/1000),
         (xL + 10, SLICER_G["tie_left"]/1000), (xR - 10, SLICER_G["tie_right"]/1000),
         ((xL + xR)/2, HARDWARE_KG)]
amsL, amsR = ((slots[0][0] + slots[0][1])/2, ams_kg), ((slots[1][0] + slots[1][1])/2, ams_kg)
tip_edge = 0.0                                   # buitenkant linkse slede = linkerzijkant printer
print(f"\nRiser volgens slicer: {riser_kg:.2f} kg (incl. {HARDWARE_KG:.2f} kg bouten/inserts), rail {rail_self*1000:.0f} g/stuk")
print("Kantelen rond de linkerrand van de printer (x = 0):")
for name, sel in [("beide", [amsL, amsR]), ("alleen links", [amsL]), ("alleen rechts", [amsR])]:
    ms = riser + sel
    m = sum(k for _, k in ms); xc = sum(xx*k for xx, k in ms)/m
    # herstellend moment rond x=0 (N·mm) en kracht op linkeruiteinde die nodig is om te kantelen
    Mst = sum(k*g*(xx - tip_edge) for xx, k in ms)
    Fkip = Mst/(tip_edge - xL) if Mst > 0 else 0.0
    print(f"  {name:14s}: x_cg = {xc:6.0f} mm  -> {'STABIEL' if xc > tip_edge + 30 else 'OP DE KANTELRAND' if xc > tip_edge else 'KANTELT'}"
          + (f", kantelt bij {Fkip:5.0f} N (≈{Fkip/g:4.1f} kg) duw op x={xL:.0f}" if Mst > 0 else ""))

# extra houvast van Dual Lock onder de rechtse slede (3 strips 25×40 mm)
DL_AREA = 3*25*40                                  # mm²
for sigma in [0.05, 0.10]:                          # N/mm² — voorzichtige aannames, niet gemeten
    Fdl = DL_AREA*sigma
    ms = riser + [amsL, amsR]
    Mst = sum(k*g*xx for xx, k in ms) + Fdl*sup[1]
    print(f"  + Dual Lock rechts ({sigma:.2f} N/mm² -> {Fdl:.0f} N): kantelt pas bij {Mst/(-xL):5.0f} N (≈{Mst/(-xL)/g:4.1f} kg) op x={xL:.0f}")

# wrijving / verschuiven
N = 2*ams_kg*g + riser_kg*g
print(f"\nNormaalkracht op printer: {N:.0f} N. TPU μ≈0.6 -> {0.6*N:.0f} N horizontaal nodig om te schuiven (rok houdt zijwaarts sowieso tegen).")
# AMS 2 Pro max droogtemp. ~65°C; PETG Tg ~80, PLA ~60
