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
| Extra hoogte tussen printer en AMS | 51 mm (25 mm lucht boven de glasplaat) |
| Totale hoogte, deksels dicht | ca. 903 mm (+ hoogte van de tafel) |
| Materiaal | **Volledig geprint**: ca. 0,76 kg PETG + 19 g TPU 95A. Geen bouten, inserts of kleefband. |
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
3. **TPU-pads** op de voeten, voor grip en om het glas te beschermen (zoals de kurk- en TPU-voetjes bij de T-pose en de Dual Mount).
4. **Hoeklipjes** in plaats van een volle bak, zoals bij de Amayra-extensie. De achterkant blijft vrij voor de toevoerbuizen.
5. **Vormgesloten verbindingen** (zwaluwstaart, pen, klik-lipjes) in plaats van lijm of persfit, die bij 50–65 °C kunnen gaan kruipen.
6. **Materiaal: PETG, geen PLA.**

**Bekeken en afgewezen alternatieven:**
- **AMS'en 90° gedraaid** (samen maar 560 mm breed). De uitgangen aan de achterkant van de AMS komen dan zijwaarts te zitten. De buizen van de rechter unit lopen dan rechts naar buiten en overschrijden je 5 cm. Het deksel scharniert dan ook aan de buitenkant, en dat is net onder het schuine dak.
- **Eén voor, één achter** (geen zijoverhang). De buizen van de voorste unit lopen dan tegen de achterste unit, en de achterste unit is boven op de printer bijna niet bereikbaar.

> Nagekeken op 10-12-2026: de beschrijvingen en reacties van alle modellen hierboven zijn op MakerWorld gelezen. De bestanden zelf zijn niet gedownload (niet ingelogd).
>
> **Bovenkant van de H2D:** volgens de community-CAD van de H2-reeks ([#2296542](https://makerworld.com/en/models/2296542), gemeten op een H2C) dekt de glasplaat bijna de hele bovenkant; rond het glas blijft maar een rand van enkele mm over. Er is dus **geen brede vlakke rand naast het glas**: alle bekeken risers staan op het glas, met kurk-, TPU- of rubberpads. Het zijraam begint ca. 65 mm onder de bovenkant. Afmetingen van de printer (492 × 514 × 626 mm) en van de AMS 2 Pro (372 × 280 × 226 mm, 2,5 kg) komen uit Bambu's specificaties.

---

## 2. Het ontwerp

![Frame zonder AMS](img/frame.png)

Alles is geprint: **geen bouten, inserts, moeren of kleefband**.

- **2 sleden** staan met een voet van 30 mm op de buitenste strook van het glas, recht boven het zijframe. Een **rok** van 12 mm valt over de zijkant (ruim boven het zijraam). Onder elke slede zitten 3 TPU-pads. In de rok rechts zitten 2 TPU-strips tegen de zijkant.
- **2 rails** (32 × 26 mm), voor en achter, elk in 3 delen (max. 293 mm). De delen zijn verbonden met een **verticale zwaluwstaart**: je laat het volgende deel er van bovenaf in zakken en zet het vast met een **geprinte pen** dwars erdoor.
- **Klik-vast:** de rails vallen in de inkepingen van de sleden en dwarsliggers. Twee verende lipjes per inkeping haken in een groef in de rail. Losmaken: lipje met een schroevendraaier opzij duwen en de rail optillen.
- **2 schoren links** schuiven met 2 zwaluwstaarten onder de rails (van voor naar achter). Hun voet drukt met een TPU-pad tegen de linkerzijkant, ca. 55 mm onder de bovenkant (het zijraam begint op ca. 65 mm).
- **2 eind-dwarsliggers** houden de rails aan beide uiteinden op afstand.
- **Hoeklipjes van 10 mm** per AMS en een tussenschot van 6 mm houden de units op hun plaats, met 1 mm speling rondom.

![Schoor links, vooraanzicht](img/schoor.png)
*Schoor links: twee zwaluwstaarten onder de rail, voet met TPU-pad tegen de zijkant.*

**Waarom de schoor het kantelen tegenhoudt.** De lage voet links en de hoge rok rechts klemmen de printer samen in de breedte. Als iemand hard op het linkeruiteinde duwt, zou de riser rond de linkerbovenrand moeten draaien. Dan moet de voet links de zijkant in en de rok rechts ook: dat kan niet. Als bonus draagt de schoor het overhangende deel, zodat de rails minder doorbuigen.

### Gebruiksregel

Zet je **eerste AMS in het RECHTER vak.** Een AMS alleen links kan zonder de klem niet blijven staan; met de klem houdt hij wel, maar dan rust alles op de schoren.

---

## 3. Eerst meten

Controleer deze maten op je eigen printer voor je print. Pas ze zo nodig aan bovenaan in `h2d_dual_ams_riser.scad`:

| Parameter | Standaard | Controleren |
|---|---|---|
| `sled_w` | 30 | De voet staat op de rand van het glas, boven het zijframe. Ligt het glas vlak tot aan de rand? |
| `skirt_clr` | 1 | De TPU-pads steken 1 mm uit en vullen deze speling op. Zit de riser te los of te strak, pas dit aan. |
| `brace_d`, `window_top` | 55 / 65 | **Meet waar het zijraam links begint.** De schoorvoet moet er minstens 5 mm boven blijven. |
| `max_right` | 50 | Bevestigd: met open AMS-deksel is er 60 mm, dus 50 is goed. |
| `ams_y0` | 25 | Hoe ver de AMS van de voorkant staat. |

Na elke wijziging geeft OpenSCAD in de console de nieuwe overhang links en rechts en de totale hoogte.

---

## 4. Printen

**Materiaal:** PETG (bv. Bambu PETG Basic, zwart) en TPU 95A voor de pads. **Geen PLA**: de printkamer en het droogcircuit van de AMS kunnen boven 60 °C gaan.

Geslicet in Bambu Studio: H2D, 0,4 mm, 0,20 mm Standard met **4 boven- en onderlagen, 15 % gyroid**; **rails 2 wanden**, de rest 3 wanden (de klik-lipjes van 2,5 mm moeten massief zijn), geen supports, Textured PEI. De projecten staan in `slicer/` (één 3MF per onderdeel, zonder G-code: na openen opnieuw slicen).

| Onderdeel | Aantal | Tijd | Gewicht |
|---|---|---|---|
| rail_front_1 / rail_rear_1 | 1 + 1 | 2 u 40 per stuk | 76 g per stuk |
| rail_front_2 / rail_rear_2 | 1 + 1 | 2 u 16 per stuk | 67 g per stuk |
| rail_front_3 / rail_rear_3 | 1 + 1 | 2 u 15 per stuk | 64 g per stuk |
| sled_left / sled_right | 1 + 1 | 2 u 38 / 2 u 40 | 93 g / 93 g |
| tie_left / tie_right | 1 + 1 | 1 u 19 per stuk | 46 g per stuk |
| brace (schoor) | 2 | 2 u 03 samen | 64 g samen |
| pin (pen) | 4 | 14 min samen | 4 g samen |
| **Totaal PETG** | | **ca. 25 u** | **ca. 0,76 kg** |
| pads_set, TPU 95A (8 pads + 2 strips) | 1 plaat | 36 min | 19 g |

- Alle STL's staan in printoriëntatie. Sleden en dwarsliggers liggen op hun zijkant, zodat de klik-lipjes in het laagvlak buigen (sterk).
- **TPU 95A:** print hem vanaf de externe spoelhouder, niet via de AMS.
- Print **eerst één slede en rail_front_3** als proef: dan zie je of de klik en de speling goed zijn voor je alles print.

## 5. Montage

1. Duw de TPU-pads in de pockets: 3 onder elke slede, 1 in elke schoorvoet, en de 2 strips in de rok van de rechtse slede.
2. Zet beide sleden op de printer, met de rokken over de zijkanten.
3. Leg rail-deel 1 (voor en achter) in de linkse slede en klik het vast. Laat deel 2 er van bovenaf in zakken (zwaluwstaart), dan deel 3. Steek de pennen erdoor.
4. Klik de rails in de rechtse slede en in beide dwarsliggers.
5. Schuif de schoren van voor naar achter onder de rails, tot ze tegen de stop zitten. De voet komt tegen de linkerzijkant.
6. Zet de AMS'en in de vakken: **eerst rechts**. Leid de PTFE-buizen langs achteren naar de H2D.

---

### Vergelijking met de modellen op MakerWorld

Uit het standaard-printprofiel van de makers (10-12-2026):

| Model | Printtijd | Filament |
|---|---|---|
| AMS 2 Pro Dual Mount (#1305313) | 2,6–3,3 u | ca. 100 g |
| AMS 2 Pro Riser Feet (#2727396) | 3,7 u | 160 g |
| T-pose (#1281134) | 10,1–10,6 u | 417–437 g |
| **Dit ontwerp** | **ca. 25 u** | **ca. 760 g + 19 g TPU** |
| H2D Riser Extension (#2244559), zonder basisriser | 22,6 u | 1873 g |
| Dual AMS Riser & Drawers (#1307678) | 80,3 u | 2917 g |
| H2D/H2S riser (#1631924) | 82,7 u | 3011 g |
| H Series Dual AMS 2 Pro Shelf (#1395451) | 82,9 u | 2578 g |

De T-pose is lichter omdat hij symmetrisch is (ca. 126 mm overhang aan elke kant) en geen lange linkse overhang met schoor nodig heeft. 2 wanden i.p.v. 3 op de rails scheelt maar ca. 35 g en geen tijd.

## 6. Krachtverdeling (berekening: `analyse/krachten.py`, uitvoer in `analyse/resultaat.txt`)

Uitgangspunten:
- Gevulde AMS = 2,5 kg + 4 × 1,25 kg = **7,5 kg (74 N)**, verdeeld over 2 rails.
- Een rail is gerekend als balk op 2 steunpunten (de sleden), **zonder** de hulp van de schoor. Dat is aan de veilige kant.
- Rail 32 × 26 mm, gerekend met de verzwakte doorsnede ter hoogte van de langgaten.
- Gewicht van de riser uit de slicer: 0,76 kg.

| Geval (per rail) | Reactie slede links | Reactie slede rechts | Max. moment | Max. spanning |
|---|---|---|---|---|
| 2 AMS vol | 52 N | 24 N | 3,9 N·m (boven linker slede) | 1,2 MPa |
| Alleen rechts | 11 N | 28 N | 1,8 N·m | 0,5 MPa |
| Alleen links | 42 N | −2,7 N → zou kantelen zonder klem | 3,9 N·m | 1,2 MPa |
| 2 AMS + 100 N (≈10 kg) duw op het linkeruiteinde | 127 N | −1 N | 15,5 N·m | 4,8 MPa |

**Conclusies:**
1. **Sterkte is geen probleem.** De hoogste spanning is 4,8 MPa. Gedrukt PETG haalt ook tussen de lagen nog ≥ 20 MPa: veiligheidsfactor ruim 4, ook in het uiterste geval.
2. **Doorbuiging linkeruiteinde**, zonder schoor gerekend: 1,2 mm (20 °C) en 2,7 mm (60 °C). Met de schoor is dat veel minder.
3. **Zwaluwstaartlassen:** las 1 (x = 60) krijgt 2,4 N·m: ca. 180 N trek in de hals, 0,6 MPa. Las 2 (x = 300) ligt vlak bij een momentnulpunt.
4. **Kantelen:**
   - Zonder klem kantelt het met twee AMS'en bij ca. 12 kg duw op het uiterste linkeruiteinde.
   - Daarboven neemt de klem het over. De schuine stijl van de schoor is gerekend als holle schil (3 wanden, vulling niet meegeteld): hij knikt bij ca. 1170 N (20 °C) of 530 N (60 °C). Met veiligheidsfactor 2 houdt het geheel ca. **26 kg** duw (koud) en ca. **18 kg** (warm).
5. **Belasting op de printer:** links ≈ 104 N en rechts ≈ 48 N (beide rails samen), over de pads verdeeld. Verwaarloosbaar.
6. **Verschuiven:** de TPU-pads houden ca. 90 N horizontaal tegen. Zijwaarts houden de rokken en de klem het geheel op zijn plaats.

## Bestanden

- `h2d_dual_ams_riser.scad`: het parametrische bronmodel (OpenSCAD). Zet `part = "assembly"` voor het overzicht.
- `stl/`: printklare onderdelen (`pads_set.stl` = alle TPU-delen samen).
- `slicer/`: Bambu Studio-projecten (3MF) per onderdeel.
- `img/`: renders.
- `analyse/`: krachtberekening (Python) en resultaten.
