# Feature teszt

Itt listázzuk, mit kéne tesztelni játékban.

<br />

---
## Hangolás: Fegyver értékek

- [STUDY.fegyvergenerator_v2](STUDY.fegyvergenerator_v2)
- Pathfinder anyag olvasása
- Paraméterek: `data/sources/fegyverek/fegyverek.yaml`
- Szempontok: középkori fegyverismeret + más fantasy RPG-k konvenciói, a Fegyvergenerátor modelljén belül (`code/fegyvergenerator/modell.py`)
- Fegyver extrák és a Felszerelés pont (`max(hossz-pont, súly-pont)`) figyelembevételével.
- Az értékek Erő=0 bázisértékek (előtte → utána).

### A) Fegyver extrák - Balansz munka

Kiosztásaikat hangolni fegyverenként.

1. fegyverek_fixed.json -- az ebben levő értékek mind érvényesülnek? Az utólag rárakott fegyver-extra elvileg ugyanúgy kéne működnie
2. **SUM-balansz** cél: 0 közeli.
3. **SUM build-gate:** a SUM a generált fegyverlistában már látszik (`STUDY.fegyvergenerator_v2_fegyverlista`, SUM oszlop). A balansz lezárása után opcionálisan build-gate (pl. |SUM| ≤ X).

<br />

### B) Távfegyverek

1. A 29 távfegyver extráit még nem néztük át.

<br />

---
### Fegyverek összehasonlítása

A régi fegyver v1 értékekkel.

<br />

---
## Sebzés mátrixot balanszolni

Mert eléggé egyenlőtlen

<br />

----
## Szimulátor taskok

- Manőver Ellenpróba Nehézség értékeinek hangolása
- Harci taktikák "ereje"

<br />

---
## Átlagemberek, városőrök harcértékei

Létrehozni néhányat.

- gladiátor
- tudós
- váorsőr
- kirurgus


<br />

---
## Harcművész karakterek

Sok féle harcművész létrehozása.

<br />

---
## Alakzatharc teszt

Támadó és Védő alkazat fortélyok használatával.

- `1.` Egyén vs alakzat
- `2.` Alakzat vs Alakzat

<br />

---
## Lovas harc

- gyalogos vs lovas
- lovas vs lovas
- lóhátról
- léglovasként
- lovas/léglovas manőverek használata
- taktikák használata
- lovas helyzet aktiválás → fortély TÉ/VÉ módosítók érvényesülnek; fortély nélkül a `0.fok` büntetés (`-9/-9`)
- kizárás mátrix (2-nél több helyzet) működik
- Lovas taktikák csak lovas helyzetnél elérhetőek
- Fegyverfogás disabled + auto-reset

<br />

---
## Harc teszt vezetővel

Milyen ha a csapatnak van egy vezetője és a többiek engedelmesked a döntéseinek?

Kéne egy ilyen harc. A M* jelenleg erősen individualista harc tekintetében. A Szilánk viszont nagyon jól alkalmazható kooperációban.

<br />

---
## Kooperáció tesztek

- Képzettségekre
- Alakzatharcra

---
