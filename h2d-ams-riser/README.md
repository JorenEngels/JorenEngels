# H2D dubbele AMS 2 Pro riser: asymmetrisch, rechts max. 50 mm

![Overzicht](img/overzicht.png)

Een parametrische riser die twee **AMS 2 Pro**-units naast elkaar op een **Bambu Lab H2D** zet.
De rechter unit steekt **maximaal 50 mm** buiten de rechterzijkant van de printer uit (vanwege het schuine dak).
Alles wat te breed is, schuift naar links.

| Maat | Waarde |
|---|---|
| Uitsteek rechts (incl. borglipje) | **50 mm** |
| Uitsteek links | 218 mm |
| Totale breedte | 760 mm (printer 492 mm) |
| Extra hoogte tussen printer en AMS | 55 mm (25 mm lucht boven de glasplaat) |
| Totale hoogte, deksels dicht | ca. 907 mm (+ hoogte van de tafel) |
| AMS-voorkant | 25 mm achter de voorkant van de printer, zodat er achteraan ca. 210 mm vrij blijft voor PTFE-buizen en buffers |

![Vooraanzicht](img/vooraanzicht.png)
*Vooraanzicht. De rode lijn ligt 50 mm rechts van de printer.*

---

## 1. Onderzoek: bestaande ontwerpen vergeleken

| Ontwerp (MakerWorld) | Concept | Sterk | Zwak voor jouw situatie |
|---|---|---|---|
| **H2D/H2S riser** (#1631924) + zij-extensie | Riser met verlengplaat aan één kant, tot 180 mm | De maker raadt de extensie alleen **links** aan, omdat de toevoeropeningen links zitten | Symmetrisch basisdeel. Rust volgens een gebruiker op de smalle rand rond het glas, strak passend. Draagt bij hen 2 AMS 2 + AMS HT. |
| **T-pose – slim dual AMS riser** (#1281134) | Slanke T-vormige poten op de printer | Beperkt de luchtstroom niet, dus het droogcircuit van de AMS 2 Pro blijft werken. De maker waarschuwt: **geen PLA**, gebruik materiaal dat pas boven 65 °C zacht wordt | Symmetrische overhang. Staat op het glas; de maker raadt **kurkpads** aan als de riser tijdens het printen schuift. Past strak rond de printer (optionele verlengstukken van 3 mm bij krimp). |
| **AMS 2 Pro Dual Mount for H2D** (#1305313) | Zijbeugels die klemmen, TPU-voetjes | TPU beschermt de glasplaat en geeft grip. Ventilatie-uitsparing onder de AMS | Klemt met een persfit, zonder bouten. Staat met (TPU-)voetjes **op het glas**. |
| **Amayra riser + H2D Riser Extension** (#2244559) | Modulair: zij-extensies en middenplatforms met deuvels, hoekstukken houden de AMS op zijn plaats | Modulair, CAD wordt meegeleverd | Veel onderdelen, gemaakt voor een AMS HT in het midden |
| **H Series Dual AMS 2 Pro Shelf** (#1395451) / **H2 Dual AMS Riser & Drawers** (#1307678) | Plank, eventueel met lades | Ventilatiekanalen voor het drogen, opbergruimte | Groot en symmetrisch. #1307678: de H2D wiebelt op zijn trillingsvoeten, daarom een beugel die de printer omklemt; volgens de maker stabiel met 8 volle spoelen. |
| **AMS 2 Pro Riser Feet** (#2727396) | Losse pootjes, ca. 40 mm hoog | Je kijkt nog door de glasplaat in de printkamer | Lost de overhang niet op. De maker zegt: op het gladde glas **zijn rubberen pads nodig** tegen schuiven; een gebruiker gebruikt klittenband. |
| Forumbouw met draadstangen | Stangen door de riser | Stijf. De bouwer rekent met ca. 4 kg per kant | Vraagt metalen onderdelen |

**Wat ik daaruit heb overgenomen:**
1. **Asymmetrische overhang, naar links.** Twee AMS'en naast elkaar zijn 744 mm breed, de printer is 492 mm. Er moet dus 252 mm ergens heen. Rechts mag maximaal 50, dus gaat de rest (± 210 mm) naar links. Dat sluit aan bij de bestaande "extensie alleen links"-aanpak.
2. **Open frame**, net als bij de T-pose: alleen een rail voor en achter, verder niets onder de AMS. Zo blijft de luchtstroom vrij voor het drogen.
3. **TPU-pads** op de voeten, voor grip en om lak en glas te beschermen.
4. **Hoeklipjes** in plaats van een volle bak, zoals bij de Amayra-extensie. De achterkant blijft vrij voor de toevoerbuizen.
5. **Gebouten verbindingen** in plaats van persfit. De linkerkant draagt een uitkragende last, en lijm of klemmen kunnen op 50–65 °C gaan kruipen.
6. **Materiaal: ASA, ABS of PETG(-CF), geen PLA.**

**Bekeken en afgewezen alternatieven:**
- **AMS'en 90° gedraaid** (samen maar 560 mm breed). De uitgangen aan de achterkant van de AMS komen dan zijwaarts te zitten. De buizen van de rechter unit lopen dan rechts naar buiten en overschrijden je 5 cm. Het deksel scharniert dan ook aan de buitenkant, en dat is net onder het schuine dak.
- **Eén voor, één achter** (geen zijoverhang). De buizen van de voorste unit lopen dan tegen de achterste unit, en de achterste unit is boven op de printer bijna niet bereikbaar.

> Nagekeken op 10-12-2026: de beschrijvingen en reacties van alle modellen hierboven zijn op MakerWorld gelezen. De bestanden zelf zijn niet gedownload (niet ingelogd).
>
> **Bovenkant van de H2D:** volgens de community-CAD van de H2-reeks ([#2296542](https://makerworld.com/en/models/2296542), gemeten op een H2C) dekt de glasplaat bijna de hele bovenkant; rond het glas blijft maar een rand van enkele mm over. Er is dus **geen brede vlakke rand naast het glas**: alle bekeken risers staan op het glas, met kurk-, TPU- of rubberpads. Het zijraam begint ca. 65 mm onder de bovenkant. Afmetingen van de printer (492 × 514 × 626 mm) en van de AMS 2 Pro (372 × 280 × 226 mm, 2,5 kg) komen uit Bambu's specificaties.

---

## 2. Het ontwerp

![Frame zonder AMS](img/frame.png)

- **2 sleden (oranje)** staan op de linker- en rechterbovenrand van de printer, met hun voet van 30 mm op de buitenste strook van de glasplaat, recht boven het zijframe. Een **rok** van 12 mm valt over de zijkant van de printer (ruim boven het zijraam), zodat het geheel niet zijwaarts kan schuiven. Onder de linkse slede zitten 3 TPU-pads, onder de rechtse 3 strips **3M Dual Lock** (25 × 40 mm) tegen optillen.
- **2 rails (rood), voor en achter.** Elke rail bestaat uit 3 delen (max. 298 mm, past op het H2D-bed). De delen zijn verbonden met een **overlappende las in de breedte**, met 2× M5 per las. Elk deel houdt zo zijn volle hoogte van 30 mm, wat goed is tegen doorbuigen.
- **2 eind-dwarsliggers (geel)** houden de rails aan beide uiteinden haaks en op afstand.
- **Hoeklipjes van 10 mm** per AMS en een tussenschot van 6 mm houden de units op hun plaats, met 1 mm speling rondom.

**Sterkte (grove berekening).** Een gevulde AMS weegt ca. 7,5 kg. Het linkerdeel dat buiten de printer hangt, geeft ca. 2 N·m buigmoment per rail. Dat is ongeveer 1 MPa spanning in de rail: ruim binnen wat ASA of PETG aankan, ook warm. Het gezamenlijke zwaartepunt van beide AMS'en ligt ca. 165 mm rechts van de linkerrand van de printer, dus stabiel.

### ⚠️ Belangrijk zolang er maar één AMS is

Zet je **eerste AMS in het RECHTER vak.** Een AMS alleen in het linker vak heeft zijn zwaartepunt ca. 25 mm *buiten* de printer, en dan kan het geheel kantelen. Pas als de tweede unit er is, komt die links.

---

## 3. Eerst meten

Controleer deze maten op je eigen printer voor je print. Pas ze zo nodig aan bovenaan in `h2d_dual_ams_riser.scad`:

| Parameter | Standaard | Controleren |
|---|---|---|
| `sled_w` | 30 | De voet staat op de rand van het glas, boven het zijframe. Ligt het glas vlak tot aan de rand? |
| `skirt_h`, `skirt_clr` | 12 / 1 | Zit er een afronding of uitsparing aan de bovenkant van de zijpanelen? |
| `max_right` | 50 | Bevestigd: met open AMS-deksel is er 60 mm, dus 50 is goed. |
| `right_dual_lock` | true | Dual Lock-pockets (4,5 mm diep) onder de rechtse slede. `false` = TPU-pads. |
| `ams_y0` | 25 | Hoe ver de AMS van de voorkant staat. |
| `sled_h` / `notch_d` | 40 / 15 | Ruimte boven het glas. Verhoog `sled_h` als je de glasplaat eruit wilt kunnen schuiven. |

Na elke wijziging geeft OpenSCAD in de console de nieuwe overhang links en rechts en de totale hoogte.

Meet ook de **hoogte onder het schuine dak boven de rechter AMS**. Het deksel van de AMS 2 Pro scharniert achteraan en klapt omhoog. Volgens gebruikers op het forum is het geheel met open deksel ca. 985–1010 mm hoog, vanaf de onderkant van de printer.

---

## 4. Printen

| Onderdeel | Aantal | STL |
|---|---|---|
| Rail voor, deel 1/2/3 | 1 + 1 + 1 | `stl/rail_front_*.stl` |
| Rail achter, deel 1/2/3 | 1 + 1 + 1 | `stl/rail_rear_*.stl` |
| Slede links / rechts | 1 + 1 | `stl/sled_left.stl`, `stl/sled_right.stl` (liggen al op de zijkant) |
| Dwarsligger links / rechts | 1 + 1 | `stl/tie_*.stl` |
| Pad (**TPU**) | 3 | `stl/pad.stl` (alleen linkse slede) |

Alle STL's staan al in printoriëntatie en vragen geen supports.
- **Materiaal:** ASA, ABS, PETG of PETG-CF. **Geen PLA**: het droogcircuit van de AMS en de warme printkamer kunnen boven 60 °C gaan.
- 4–5 wanden, 5 boven- en onderlagen, 25–30 % gyroid.
- Laagdikte 0,2 mm, nozzle 0,4 of 0,6 mm.

### Geslicet in Bambu Studio (H2D, 0,4 mm, Bambu ASA, Textured PEI)

Instellingen: 0,20 mm Standard @BBL H2D met 5 wanden, 5 boven- en onderlagen, 25 % gyroid, geen supports. De projecten staan in `slicer/` (één 3MF per onderdeel, zonder G-code: opnieuw slicen na openen).

| Onderdeel | Tijd | Gewicht |
|---|---|---|
| rail_front_1 / rail_rear_1 | 5 u 31 / 5 u 31 | 129 g / 129 g |
| rail_front_2 / rail_rear_2 | 4 u 39 / 4 u 39 | 114 g / 114 g |
| rail_front_3 / rail_rear_3 | 4 u 57 / 4 u 57 | 114 g / 114 g |
| sled_left / sled_right | 5 u 24 / 5 u 18 | 147 g / 146 g |
| tie_left / tie_right | 1 u 37 / 1 u 37 | 44 g / 44 g |
| **Totaal ASA** | **ca. 44 u** | **ca. 1,10 kg** |
| 3 pads, Bambu TPU 85A | 44 min | 9 g |

Alle onderdelen passen ruim op het bed (grootste: slede 308 × 52 mm).

## 5. Bevestigingsmateriaal

| Wat | Aantal | Waar |
|---|---|---|
| M5 heat-set insert (Ø 6,4 × 12) | 8 | 4 in de sleden, 4 in de dwarsliggers |
| M5 × 35 cilinderkop (DIN 912) | 8 | rail → slede en rail → dwarsligger (verzonken van boven) |
| M5 × 40 + M5-moer | 8 + 8 | 4 lassen × 2 bouten |
| 3M Dual Lock (SJ3550/SJ3560), 25 mm breed | 3 × 40 mm (gekoppelde paren) | onder de rechtse slede, tegenstuk op het glas |

## 6. Montage

1. Smelt de inserts in de sleden en de dwarsliggers. Kleef de TPU-pads in de pockets onder de linkse slede en de Dual Lock-strips onder de rechtse. Maak het glas vet- en stofvrij (isopropanol) waar de Dual Lock komt.
2. Bout de 3 raildelen aan elkaar (moeren in de zeskante uitsparingen) voor de **voorste** en de **achterste** rail.
3. Zet beide sleden op de printer, met de rokken over de zijkanten.
4. Leg de rails in de inkepingen en bout ze vast aan de sleden. Bevestig daarna de dwarsliggers aan beide uiteinden.
5. Zet de AMS'en in de vakken: **eerst rechts**. Leid de PTFE-buizen langs achteren naar de H2D.

---

## 7. Krachtverdeling (berekening: `analyse/krachten.py`, uitvoer in `analyse/resultaat.txt`)

Uitgangspunten:
- Gevulde AMS = 2,5 kg + 4 × 1,25 kg = **7,5 kg (74 N)**, verdeeld over 2 rails.
- Een rail is gerekend als balk op 2 steunpunten: de sleden op x = 15 en x = 477 mm.
- Rail 40 × 30 mm, gerekend met de verzwakte doorsnede ter hoogte van de langgaten.

| Geval (per rail) | Reactie slede links | Reactie slede rechts | Max. moment | Max. spanning |
|---|---|---|---|---|
| 2 AMS vol | 52 N | 24 N | 3,9 N·m (boven linker slede) | 0,7 MPa |
| Alleen rechts | 12 N | 28 N | 1,8 N·m | 0,3 MPa |
| **Alleen links** | 42 N | **−2,5 N → kantelt** | 3,9 N·m | 0,7 MPa |
| **2 AMS + 100 N (≈10 kg) duwen op het linkeruiteinde** | 127 N | **−1 N → kantelt** | 15,5 N·m | 2,8 MPa |

**Conclusies:**
1. **Sterkte is geen probleem.** De hoogste spanning is 2,8 MPa. Gedrukt PETG of ASA haalt ook tussen de lagen nog ≥ 20 MPa, dus de veiligheidsfactor is meer dan 7.
2. **Doorbuiging linkeruiteinde met 2 volle AMS'en:** 0,6 mm (PETG, 20 °C), 1,4 mm (PETG, 60 °C) en 0,8 mm (ASA, 60 °C). Daarom kies ik **ASA**: dat blijft stijver als het warm wordt van het drogen.
3. **Lassen:** het moment in las 1 (x = 60) is 2,4 N·m. Dat geeft ±120 N per bout, en het plastic rond het boutgat (stuikdruk) krijgt ±1 MPa. In orde. Las 2 (x = 300) ligt dicht bij een momentnulpunt (x ≈ 350): bijna geen belasting.
4. **Kantelen is het echte risico, niet breken.**
   - Met één AMS links ligt het zwaartepunt praktisch op de kantelrand.
   - Zonder verankering kantelt het met twee AMS'en bij ca. 12 kg duw op het uiterste linkeruiteinde (alleen rechts: ca. 13 kg).
   - **Daarom zit er Dual Lock onder de rechtse slede (in het model verwerkt).** Met een voorzichtige 0,05–0,10 N/mm² houvast schuift die grens naar ca. 45–80 kg. Die houvast is een aanname, niet gemeten.
   - Alleen links zal in de praktijk nooit voorkomen; alleen rechts en beide zijn stabiel.
5. **Belasting op de printer:** links ≈ 104 N en rechts ≈ 49 N (beide rails samen). Over de pads is dat < 0,05 MPa. Verwaarloosbaar voor het bovenframe.
6. **Verschuiven:** de TPU-pads houden ca. 100 N horizontaal tegen. Zijwaarts houden de rokken het geheel sowieso op zijn plaats.

## Bestanden

- `h2d_dual_ams_riser.scad`: het parametrische bronmodel (OpenSCAD). Zet `part = "assembly"` voor het overzicht.
- `stl/`: printklare onderdelen.
- `slicer/`: Bambu Studio-projecten (3MF) per onderdeel.
- `img/`: renders.
- `analyse/`: krachtberekening (Python) en resultaten.
