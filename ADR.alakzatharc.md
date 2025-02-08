## Tervezésnapló: Alakzatharc
**2025-02-08**

→ [Harci alakzatok főfejezet](https://github.com/kaktusztea/km100/blob/master/md/065_03_harci_alakzatok.md)

→ [Alakzatharc fortély](https://github.com/kaktusztea/km100/blob/master/md/fortelyok.harci/alakzatharc.md)

Hogyan modellezzük a csoportos, alakzatba szerveződött harci erők értékeit, viselkedését?

Lehet, hogy nem is kell majd konkrét alakzatokat adaptálni, egyszerűen csak az "együtt mozgás" előnyei jönnek ki az egyes fortély fokokon 🤔

Ami paraméter lehet:

- alakzatban résztvevők száma (min 3)
- támadó, védő jellegű
- lovas alakzatnál a lovasharc extrái

---
## Megoldási modellek

- ✅{első modell}
  - Ezt választottuk, mert {érvek felsorolása}
  - Jó, mert {pozitív következmények felsorolása}
  - Rossz, mert {negatív következmények felsorolása}
- ❌{második modell}
- ❌{harmadik modell}

<br />

---
## ⚜️`MODELL-A`: képzettség kiterjesztésekkel

### Alakzatharc képzettség

- (Normál) kiterjeszti: támadó-alakzat fortély (új)
- (Normál) kiterjeszti: védő-alakzat fortély (új) - esetleg ez nem kell, a képzettségben ez default benne van

### Közös érték meghatározása

A.) A résztvevők képzettség-szint átlaga számít (kiterjesztéssel).
- az ad X bónuszt TÉ-re (támadó-alakzattal kiterjesztve)
- az ad Y bónuszt VÉ-re (védő-alakzattal kiterjesztve)

B.) VAGY használjuk a már kitalált modellt a [ADR.kooperacio](ADR.kooperacio.md) fejezetből. Viszont ott a `MAX(Képzettség-szint)` számít. Lehet, hogy itt is jó.


### Harcerték alapja

⭕ Kinek a harcertékei adják az alapot? A fenti B.) modell esetén a legnagyobb harcérték számít.

### Extra VÉ csökkentés

Minden tag után +1 VÉ csökkentés okozás, ami nem jár ha másik alakzattal kerülnek szembe - csak a létszám különbség alapján.

### 🌀Előny-hátrány

- Jó, mert a B.) illeszkedik a Kooperáció modellbe
- Jó, mert ⭕ {érv-2}
- Semleges, mert ⭕ {érv-1}
- Rossz, mert ⭕ {érv-1}
- Rossz, mert ⭕ {érv-2}

<br />

---
## ⚜️`MODELL-B`: Összesített `ÉP` határoz meg mindent

Az alakzatban levő összes ember összesített `ÉP` értéke adja az alakzat harcértékek alapját.

Sérüléssel az összesített `ÉP` csökken.

Sérüléssel a harcérték bónusz is csökken.

### 🌀Előny-hátrány

- Jó, mert egyszerűbb az `ÉP` kezelés
- Jó, mert egy entitásként kezeljük az alakzatot, nem kell vesződni egyenként a tagokkal
- Semleges, mert ⭕{érv-1}
- Rossz, mert ⭕{érv-1}
- Rossz, mert ⭕{érv-2}
