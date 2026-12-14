# Feature teszt

Itt listázzuk, mit kéne tesztelni játékban.

<br />

---
## Hangolás: Fegyver értékek

- DEVSTATE elem: "Fegyverek: hangolás és utómunka"
- Pathfinder anyag olvasása
- [STUDY.fegyvergenerator_v2](STUDY.fegyvergenerator_v2)

### Fegyver extrákat kiosztani több fegyverre - ha indokolt

Javaslat: a szerkezetből következő extrákat a paraméter hozza (068_10 "Paraméterből származó extrák"). Kiosztás a mai paraméterekből számolva:

### Sebzés mátrixot balanszolni

Mert eléggé egyenlőtlen

### ❗Összehasonlítás

 A régi fegyver v1 értékekkel.

### Bemenő paraméterek hangolása (javaslat, jóváhagyásra vár)

Forrás: DEVSTATE. Paraméterek: `data/sources/fegyverek/fegyverek.yaml`. Szempontok: középkori fegyverismeret + más fantasy RPG-k konvenciói, a Fegyvergenerátor modelljén belül (`code/fegyvergenerator/modell.py`), a Fegyver extrák és a Felszerelés pont (`max(hossz-pont, súly-pont)`) figyelembevételével. Az értékek Erő=0 bázisértékek (előtte → utána).


#### A) Fegyver ellentmondások

1. **Ostor, Ostorkard: hosszú, de egykezes.** Döntés: felülírható `forgatás` mező (`konstansok.yaml` + séma bővítés), addig marad hossz 9.

#### B) Balansz munka

2. **SUM-balansz:** az átlag +1,87, a cél 0 közeli.
    - A rövid fegyverek a Belharcos miatt +4-ről indulnak.
    - A hosszú szálfegyverek negatívak (Pikák -8).
    - Több fegyver +8-on áll (hárítók, Jatagán, Sequor, Tőr, páncélszúró).
3. **Távfegyverek:** a 29 távfegyver extráit még nem néztük át.
4. **Táp a yaml-ban:** a táp csak md-ben él. `táp` mező kell az `extrak.yaml`-ba, utána jöhet a gépi SUM-riport és esetleg build-gate is.

#### C) Kisebb technikai tételek

5. **"Lóhátról hatékony" (`TÉ` +2):** csak az Extrák gombon jelenik meg, a `TÉ`-be nem épül be. Az md "hangolandó"-nak jelöli.
6. **Extrák popup:** a hárító (bal kéz) extráit nem listázza. A manőver-sorok auto-matchje már igen.

Kapcsolódik: [Fegyverek véglegesítése, egyedi fegyver](LATER#fegyverek-véglegesítése-egyedi-fegyver) (LATER)

<br />

----
## Szimulátor taskok

- Manőver Ellenpróba Nehézség értékeinek hangolása
- Harci taktikák "ereje"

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
## Harc teszt vezetővel

Milyen ha a csapatnak van egy vezetője és a többiek engedelmesked a döntéseinek?

Kéne egy ilyen harc. A M* jelenleg erősen individualista harc tekintetében. A Szilánk viszont nagyon jól alkalmazható kooperációban.

<br />

---
## Kooperáció tesztek

- Képzettségekre
- Alakzatharcra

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

---
