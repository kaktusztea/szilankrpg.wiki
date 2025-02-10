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
## ⚜️`1.ESET`: Egyének alakzat ellen

### Alakzatharc képzettség

- (Normál) kiterjeszti: támadó-alakzat fortély (új)
- (Normál) kiterjeszti: védő-alakzat fortély (új) - esetleg ez nem kell, a képzettségben ez default benne van

### Alakzat átlagos Alakzatharc-képzettség értéke

Ez határozza meg a harcérték bónuszokat.

A.) A résztvevők **Alakzatharc** képzettség-szint átlaga számít (kiterjesztéssel).
- az ad X bónuszt TÉ-re (támadó-alakzattal kiterjesztve számít a képzettség-szint)
- az ad Y bónuszt VÉ-re (védő-alakzattal kiterjesztve számít a képzettség-szint)

B.) VAGY használjuk a már kitalált modellt a [ADR.kooperacio](ADR.kooperacio.md) fejezetből. Viszont ott a `MAX(Képzettség-szint)` számít. Lehet, hogy itt is jó.

### Alakzat harcértékeinek meghatározása

Az alakzat tagjainak harcérték átlaga. Ehhez jön bónuszban a fenit Alakzatharc-képzettség bónusza (`TÉ;VÉ)`.

⭕ Kinek a harcertékei adják az alapot? A fenti B.) modell esetén a legnagyobb harcérték számít.

### Kezdeményezés szabályai

Mindig az alakzat nyeri.

### VÉ csökkentés szabályai

- Egyén NEM csökkent VÉ-t!
- Alakzat: `fix 10 VÉ` + `[0-5]`, ami túlerő személyenként `+1`, de max `5`. Tehát az egyén számára legrosszabb esetben minden körben `-15 VÉ csökkentést` szenved el.

### 🌀Előny-hátrány

- Jó, mert a B.) illeszkedik a Kooperáció modellbe
- Jó, mert ⭕ {érv-2}
- Semleges, mert ⭕ {érv-1}
- Rossz, mert ⭕ {érv-1}
- Rossz, mert ⭕ {érv-2}

<br />

---
## ⚜️`2.ESET`: Alakzat vs Alakzat

Maximum létszám: `25`❓ . Ennél nagyobb létszámú összecsapásokat nem modellezünk.

- Összesített `ÉP`: az alakzatban levő összes ember `ÉP` értékét egybe vesszük
	- minden ember `10 ÉP`-nek számít
- Alakzat harcértéke: átlagos harcérték (minden résztvevő átlaga)
	- `1 db` KÉ, TÉ, VÉ érték van. A VÉ is így csökken
- VÉ csökkentés: `5/kör + létszám különbség (max 5)`
- Sebzés: jellemző főfegyver sebzése
- Sérülés elszenvedésével az összesített `ÉP` csökken → létszám csökken `10`-enként
- Sérüléssel a VÉ csökkentés bónusz is csökken (amennyire változik a létszám az ellenfélhez képest)


### 🌀Előny-hátrány

- Jó, mert egyszerűbb az `ÉP` kezelés
- Jó, mert egy entitásként kezeljük az alakzatot, nem kell vesződni egyenként a tagokkal
- Semleges, mert ⭕{érv-1}
- Rossz, mert ⭕{érv-1}
- Rossz, mert ⭕{érv-2}
