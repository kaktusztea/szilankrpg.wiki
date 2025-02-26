# Tervezésnapló: Alakzatharc
**2025-02-08**

→ [Harci alakzatok főfejezet](https://github.com/kaktusztea/szilankrpg/blob/master/md/065_03_harci_alakzatok.md)

→ [Alakzatharc fortély](https://github.com/kaktusztea/szilankrpg/blob/master/md/fortelyok.harci/alakzatharc.md)

Hogyan modellezzük a csoportos, alakzatba szerveződött harci erők értékeit, viselkedését?

Lehet, hogy nem is kell majd konkrét alakzatokat adaptálni, egyszerűen csak az "együtt mozgás" előnyei jönnek ki az egyes fortély fokokon 🤔

Ami paraméter lehet:

- alakzatban résztvevők száma (min 3)
- támadó, védő jellegű
- lovas alakzatnál a lovasharc extrái

<br />

---
# ⚜️`1.ESET`: Egyének vs Alakzat

### Alakzat harcértékeinek meghatározása

```
Átlagos harcérték + Alakzatharc csoportos bónuszai
```

**TÉ SUMMA**
- Alakzat tagjainak harcérték `TÉ` átlaga 
- Alakzatharc-képzettség csoportos TÉ bónusza (**Támadó-alakzatra**)

**VÉ SUMMA**
- Alakzat tagjainak harcérték `VÉ` átlaga (lovaglás bónuszok is ha hátasokon van az alakzat)
- Alakzatharc-képzettség csoportos VÉ bónusza (**Védő-alakzatra**)
- Személyek száma utáni `VÉ` bónusz (`+3 VÉ / fő`)

🔆**Megjegyzés**
- Fegyveres `TÉ/VÉ` harcértékeket vesszük
- Lovaglás bónuszok is beszámítanak az alapértékekbe, ha hátasokon harcol az alakzat

<br />

## Alakzatharc képzettség-szint - az alakzat tagjának egyéni értéke

Egy adott ember Alakzatharc képzettség-szintje az alakzat részeként így állapítható meg:

**TÁMADÓ Alakzatharc képzettség-szint**
- Alakzatharc képzettség
- Normál kiterjesztéssel: "Támadó-alakzat" fortély (új). Ha nincs meg, akkor szokásos `-3`.

**VÉDŐ Alakzatharc képzettség-szint**
- Alakzatharc képzettség
- Normál kiterjesztéssel: "Védő-alakzat" fortély (új). Ha nincs meg, akkor szokásos `-3`.

<br />

## Alakzatharc csoportos bónuszainak számítása (X és Y)

Alapul vesszük: a fenti Alakzatharc képzettség-szint értéket minden résztvevőnél az alakzatban külön **TÁMADÓ** és **VÉDŐ** típus szerint, majd ezekből meghatározzuk a teljes alakzat **Alakzatharc képzettség-szint** értékét (**TÁMADÓ** és **VÉDŐ** típus szerint itt is) .

🔆`MODELL-A.)`: Alakzatharc képzettség-szintek **ÁTLAGA** számít

```
AVG (Alakzatharc képzettség-szint)
```

<br />

🔆`MODELL-B.)`: "[1. Ne csesszük el](ADR.kooperacio#%EF%B8%8F-1-csoportos-pr%C3%B3bat%C3%A9tel-ne-csessz%C3%BCk-el)" kooperáció modell

```
MIN (Alakzatharc képzettség-szint)
```

<br />

🔆`MODELL-C.)`: "[2. Kooperáció azonos ismereten belül](ADR.kooperacio#%EF%B8%8F-2-kooper%C3%A1ci%C3%B3-azonos-ismereten-bel%C3%BCl)" kooperáció modell

```
MAX (Alakzatharc képzettség-szint)
```

Bár az a modell inkább szellemi képzettségeknél jó...

<br />

### Személyek száma utáni `VÉ` bónusz

```
⭕+3 VÉ / fő
```

A személyek száma is növeli az alakzat harcértékét. Egyszerűbb, ha ez fix érték, bár nyilván felmerül, hogy egy képzett harcosoknál ez többet kéne adjon, **viszont** ezt az Alakzatharc képzettség-szintből adódó bónuszokkal szimuláljuk. Belátható, hogy egy szuper harcos nem ad hozzá túl sokat az alakzathoz, ha képzetlen az alakzatharcban.

Miért csak `VÉ` bónuszt ad?\
Mert a támadás bónuszok az **Alakzatharc képzettség-szintből** jönnek.\
Az alakzat tagjainak nagyobb száma inkább a nehezebb megtámadhatóságot (`VÉ` bónusz) ((és ugye a durvább `VÉ-csökkentést`)) adja.

<br />

### Végső bónusz érték

Ha a fenti valamelyik `A/B/C` modellből kiválasztottuk a megfelelőt, akkor megvannak a **Teljes alakzat Alakzatharc képzettség-szintjei** (**TÁMADÓ** és **VÉDŐ**).

#### 🔆`MODELL-A`: `TÉ; VÉ bónusz`

A Teljes Alakzatharc-szint érték (TÁMADÓ ÉS VÉDŐ) `TÉ és VÉ` harcérték növelést okoz az alakzatnak.

**SUMMA TÉ bónusz**
- Teljes Alakzatharc-szint érték (TÁMADÓ) bónusza
  - ⭕TODO: képlet: `Támadó képzettség-szint → képlet → +TÉ`⭕

<br />

  **SUMMA VÉ bónusz**
- Teljes Alakzatharc-szint érték (VÉDŐ) bónusza
  - ⭕TODO: képlet: `Védő képzettség-szint → képlet → +VÉ`⭕
- személyek száma utáni `VÉ` bónusz

<br />

#### 🔆`MODELL-B`: `VÉ` csökkentés bónusz

Minél képzettebb az alakzat az Alakzatharcban, annál több `VÉ` csökkentést tudnak okozni.

```
VÉ csökkentés == Teljes Alakzatharc-szint érték
```

⭕Probléma: így nincs TÁMADÓ és VÉDŐ érték és a két új fortélynak sincs értelme⭕

<br />

---
## Kezdeményezés szabályai

Mindig az alakzat nyeri a kezdeményzést a személyekkel szemben.

<br />

---
## VÉ regenerálódás

Az Alakzat `VÉ` értéke minden kör elején visszaáll eredeti értékére (mint az élőhalottaknál).

Látható, hogy `1` körön belül kell annyira "leverni" az alakzat Védő Értékét, hogy aztán találatot érhessünk el.

Tipp: erre használható esetlegesen a Plusz támadás taktika. ⭕TODO: relative link⭕

<br />

---
## VÉ csökkentés és pengeméret különbségek

Az alakzat jellemző főfegyvere vs egyén pengehosszának különbsége adja a pengeméret különbség megállapítását.

### Alakzat VÉ csökkentése (fix értékek)

```
-2 penge különbség (alakzaté)
  VÉ csökkentés: 3

-1 penge különbség (alakzaté)
  VÉ csökkentés: 5

Azonos pengehossznál:
  VÉ csökkentés: 7

+1 penge különbség (alakzaté)
  VÉ csökkentés: 10

+2 penge különbség (alakzaté)
  VÉ csökkentés: 15
```

#### Túlerő módosítója

```
3 fő: +0 VÉ csökkentés
4 fő: +1 VÉ csökkentés
5+ fő: +2 VÉ csökkentés
```

Tehát az egyén számára legrosszabb esetben minden körben `-17 VÉ csökkenést` szenved el.

### Egyén VÉ csökkentése

Az alakzat ellen harcoló **egyén** ugyanúgy kis/nagykockával csökkent, mint normál harc esetében - pengeméret különbségtől függően.

<br />

---
## Támadások száma

```
Minden egyéni ellenfélre 1-1 támadás jut,
  akikkel az alakzat harcol.
```

Egyértelműsítés:
- Ha `1` emberrel harcolnak, akkor rá `1`-et támad az alakzat.
- Ha `3` emberrel harcolnak, akkor mindegyik egyénre `1-1`-et támad az alakzat.

<br />

---
## Alakzat `ÉP`

Összesített `ÉP` értéke van, tehát az alakzatban levő összes ember `ÉP` értékét egybe vesszük egy "masszába".

Minden ember `10 ÉP`-nek számít. Minden `10. ÉP` elvesztésénél `1` fővel csökken az Alakzat száma. Ez kihat a `VÉ` csökkentésre és harcértékekre is.

Egyes lényeknél eltérhet ez a szám. Pl. orkok esetén vehetjük `15 ÉP` értékűnek `1` személyt.

<br />

---
## Alakzat sebzése

A jellemző főfegyver sebzése.

<br />

---
## Alakzat taktikái, Manőverek

Kizárólag az alábbi taktikák engedélyezettek
- Támadó - fixen `TÉ:+10 / VÉ:-20`
- Védő - fixen `TÉ:+10 / VÉ:-20`
- Roham - `TÉ:+20`, `VÉ:-40`
- Fárasztó - `+5`; sebzés helyett  `+10` VÉ csökkentés

Manőverek használata nem lehetséges.

<br />

---
# ⚜️`2.ESET`: Alakzat vs Alakzat

Maximum létszám: `20`❓

Ennél nagyobb létszámú összecsapásokat nem modellezünk.

Minden mint, az `1.ESETBEN`, kivéve...

```
1 támadás / kör minden alakzatnak

VÉ csökkentés/kör: 5  (csak)
  + 1 túlerő személyenként (max: +5)

A VÉ értéke NEM áll vissza kör elején
```

<br />

---
# ⚜️Példa alakzat

⭕TODO⭕
