# Overdracht: H2D dubbele AMS 2 Pro riser

> **Status 10-12-2026:** afgewerkt en daarna omgebouwd naar **volledig geprint** (op vraag van Joren): zwaluwstaart + pen tussen raildelen, klik-vast in sleden/dwarsliggers, schoor links als klem tegen kantelen, PETG + TPU 95A (Joren heeft geen ASA). Ca. 0,79 kg PETG, ca. 25 u. Zie README. Open: proefprint van één slede + rail_front_3, en waar het zijraam links begint nameten (`window_top`).

**Voor:** een Claude-sessie die op de Mac draait, met Chrome en Bambu Studio
**Repo:** `jorenengels/jorenengels`, branch `claude/epic-ramanujan-2q3quv`, map `h2d-ams-riser/`

## Doel
Een printbare houder (riser) om **2 AMS 2 Pro-units naast elkaar** boven op een **Bambu Lab H2D** te zetten.
De tweede AMS is nog onderweg.

**Harde eis:** de rechtse AMS mag **maximaal 50 mm** buiten de rechterzijkant van de printer uitsteken, want daar zit een schuin dak. Dat is inclusief alle randjes.

## Wat al klaar is
| Bestand | Inhoud |
|---|---|
| `h2d_dual_ams_riser.scad` | Parametrisch OpenSCAD-model. Kies met `part` het onderdeel of `"assembly"` voor het geheel. |
| `stl/` | 13 printklare onderdelen in printoriëntatie, zonder supports nodig. Nog **niet** geslicet of geprint. |
| `README.md` | Vergelijking van bestaande ontwerpen, ontwerpkeuzes, print- en montage-instructies, krachtberekening. |
| `analyse/krachten.py`, `analyse/resultaat.txt` | Balkberekening per rail: reacties, moment, doorbuiging, kantelen. |
| `img/` | Renders. |

**Gebruikte maten (specificaties van Bambu, niet nagemeten):**
- H2D: 492 × 514 × 626 mm
- AMS 2 Pro: 372 × 280 × 226 mm, 2,5 kg. Gevuld gerekend als 7,5 kg.

**Ontwerp in het kort:**
- **Overhang:** rechts 50 mm, links 218 mm. Totale breedte 760 mm.
- **Opbouw:**
  - 2 sleden op de linker- en rechterbovenrand van de printer, met een rok over de zijkant en TPU-pads eronder.
  - 2 rails (voor en achter), elk in 3 delen van ≤ 298 mm, met overlappende lassen van 2× M5.
  - 2 eind-dwarsliggers.
  - Hoeklipjes van 10 mm houden de AMS'en op hun plaats.
- **Lucht en hoogte:** het frame is open (drogen blijft werken). Er zit 25 mm lucht boven het glas; de AMS staat 55 mm boven de printer.
- **Materiaal:** ASA, geen PLA.

## Bevindingen uit de berekening
- **Sterkte:** de spanning is maximaal 2,8 MPa en de doorbuiging links ≤ 1,4 mm. Ruim voldoende.
- **Het echte risico is kantelen.**
  - Eén AMS alleen in het linkse vak kantelt het geheel.
  - Met 2 AMS'en kantelt het bij ±10–13 kg druk op het uiterste linkeruiteinde.
  - **Aanbeveling:** Dual Lock in plaats van TPU-pads onder de rechtse slede (nog niet in het model verwerkt).
- **Gebruiksregel:** zet de eerste AMS altijd in het **rechtse** vak.

## Wat er nog moet gebeuren
1. **MakerWorld (Chrome):**
   - Open deze modellen, download hun bestanden (3MF of STEP), meet ze na en vergelijk ze met dit ontwerp. Let op hoe ze op de printer rusten, hoe breed hun voeten zijn, wat de makers aanraden en wat er in de reacties over wiebelen of passen staat.
     - 1631924 (H2D/H2S riser)
     - 1281134 (T-pose)
     - 1305313 (AMS 2 Pro Dual Mount)
     - 2244559 (H2D Riser Extension)
     - 1395451 (Dual AMS 2 Pro Shelf)
     - 1307678 (Dual AMS Riser & Drawers)
     - 2727396 (Riser Feet)
   - Zoek een **H2D-referentiemodel** en meet hoe breed de vlakke bovenrand naast de glasplaat is, en hoe de bovenrand van de zijpanelen gevormd is.
2. **Model bijwerken:**
   - Pas `sled_w`, `skirt_h`, `skirt_clr` en eventueel `sled_h` aan op die metingen.
   - Verwerk Dual Lock onder de rechtse slede, of een andere manier om de rechterkant tegen optillen te verankeren.
   - Herexporteer de STL's.
3. **Bambu Studio:**
   - Slice alle onderdelen in ASA: 4–5 wanden, 5 boven- en onderlagen, 25–30 % gyroid, laagdikte 0,2 mm. Neem 6 pads in TPU mee.
   - Controleer of alles op het bed past en geef het gewicht en de printtijd per onderdeel.
   - Bewaar de 3MF-projecten in de repo.
4. **Krachtberekening:** werk `analyse/krachten.py` bij met het echte gewicht van de riser uit de slicer, en draai ze opnieuw.
5. **Afronden:** werk de README bij, en commit en push naar dezelfde branch.

## Nog na te vragen of te meten bij Joren
- De echte breedte van de vlakke bovenrand van de H2D naast het glas.
- De vrije hoogte onder het schuine dak boven de rechtse AMS, met het deksel open. Met open deksel is het geheel ca. 985–1010 mm hoog, gemeten vanaf de onderkant van de printer.
- Of de 50 mm een absolute grens is, of dat er wat marge in moet (bijvoorbeeld `max_right = 45`).

## Let op
- In de vorige omgeving waren MakerWorld en het Bambu-forum **niet** rechtstreeks te openen. De vergelijking in de README steunt daarom alleen op zoekresultaten en moet nog worden nagekeken.
- Het model rendert met OpenSCAD (`openscad -o x.stl -D 'part="rail_front_1"' h2d_dual_ams_riser.scad`). Na elke wijziging toont de console de overhang en de totale hoogte.
