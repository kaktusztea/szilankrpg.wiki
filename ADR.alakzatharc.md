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
## ⚜️`1.ESET`: Egyének vs Alakzat

### Alakzatharc képzettség

Egy adott embernek az alakzat részeként mennyinek számít a képzettség-szintje.

Alakzatharc képzettség, amit...
- (Normál) kiterjeszt: "Támadó-alakzat" fortély (új)
- (Normál) kiterjeszt: "Védő-alakzat" fortély (új) - esetleg ez nem kell, a képzettségben ez default benne van

<br />

### Alakzat átlagos Alakzatharc-képzettség értéke

Ez határozza meg a harcérték bónuszokat.

🔆A.) A résztvevők **Alakzatharc** képzettség-szint átlaga számít (kiterjesztéssel).
- az ad X bónuszt TÉ-re (támadó-alakzattal kiterjesztve számít a képzettség-szint)
- az ad Y bónuszt VÉ-re (védő-alakzattal kiterjesztve számít a képzettség-szint)

🔆B.) VAGY használjuk a már kitalált modellt a [Kooperáció](ADR.kooperacio#%EF%B8%8F-2-kooper%C3%A1ci%C3%B3-azonos-ismereten-bel%C3%BCl) fejezetből. Viszont ott a `MAX(Képzettség-szint)` számít. Lehet, hogy itt is jó. Bár az inkább szellemi képzettségeknél jó.

Fontos, hogy a személyek száma is harcérték növelő! ⭕Képletbe személyek számát is!⭕

<br />

### Alakzat harcértékeinek meghatározása

```
Átlagos harcérték + Alakzatharc bónuszai
```

Az alakzat tagjainak harcérték átlaga. Ehhez jön bónuszban a fenit Alakzatharc-képzettség bónusza (`TÉ;VÉ)`.

⭕ Kinek a harcertékei adják az alapot? A.) vagy B.)?\
A fenti B.) modell esetén a legnagyobb harcérték számít. Az van szinkronban a [Kooperáció](ADR.kooperacio#%EF%B8%8F-2-kooper%C3%A1ci%C3%B3-azonos-ismereten-bel%C3%BCl) modellel.

<br />

### Kezdeményezés szabályai

Mindig az alakzat nyeri.

<br />

### VÉ csökkentés szabályai

- Egyén NEM csökkent VÉ-t!
- Alakzat: `fix ❓8 VÉ❓ vagy ❓10 VÉ❓` + `[0-5]`, ami túlerő személyenként `+1`, de max `5`. Tehát az egyén számára legrosszabb esetben minden körben `-15 VÉ csökkentést` szenved el.

### Alakzat `ÉP`

Összesített `ÉP` értéke van, tehát az alakzatban levő összes ember `ÉP` értékét egybe vesszük

Minden ember `10 ÉP`-nek számít. Minden `10. ÉP` elvesztésénél `1` fővel csökken az Alakzat száma. Ez kihat a VÉ csökkentésre és harcértékekre is.

Egyes lényeknél eltérhet ez a szám. Pl. orkok esetén vehetjük `15 ÉP` értékűnek `1` személyt.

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
