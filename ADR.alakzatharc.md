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
## TODO

- Meglevő [Alakzatharc fortély](https://github.com/kaktusztea/szilankrpg/blob/master/md/fortelyok.harci/alakzatharc.md) szűnjön meg.
- Legyen új képzettség: Alakzatharc



---
## Az alakzat csoportos Támadó szintje

```
Alakzatharc képzettség-szint
 → csoportos fizikai próbatétel szerint
```

 A fenti **Alakzatharc képzettség-szint** értéket a "[Csoportos fizikai próbatétel](037_kepzettsegproba_kooperacio.md#%EF%B8%8F-1-csoportos-fizikai-pr%C3%B3bat%C3%A9tel)" típusú kooperációs modellt használva állapítjuk meg.

```
Alakzat csoportos képzettség-szint
→ Kiterjeszti:  MIN(Támadó-alakzat fortély)
```

Alakzat csoportos képzettség-szintjét Normál módban kiterjeszti a Támadó-alakzat fortély.\
Az alakzat összes résztvevő karaktere közül a legalacsonyabb 🔆**Támadó-alakzat** fortély fok számít (`0, 1, 2. fok`).
  - `0.fok`: szokásos `-3` szint büntetés
  - `1.fok`: képzettség alapértéke
  - `2.fok`: képzettség alapértéke `+2 szint`

```
TÉ bónusz =
  Támadó képzettség-szint
  mint harcmodor
```

<br />

---
## Az alakzat csoportos Védekező szintje

```
Alakzatharc képzettség-szint
 → csoportos fizikai próbatétel szerint
```

 A fenti **Alakzatharc képzettség-szint** értéket a "[Csoportos fizikai próbatétel](037_kepzettsegproba_kooperacio.md#%EF%B8%8F-1-csoportos-fizikai-pr%C3%B3bat%C3%A9tel)" típusú kooperációs modellt használva állapítjuk meg.

```
Alakzat csoportos képzettség-szint
→ Kiterjeszti:  MIN(Védekező-alakzat fortély)
```

Alakzat csoportos képzettség-szintjét Normál módban kiterjeszti a **Védekező-alakzat** fortély.\
Az alakzat összes résztvevő karaktere közül a legalacsonyabb 🔆**Védekező-alakzat** fortély fok számít (`0, 1, 2. fok`).
  - `0.fok`: szokásos `-3` szint büntetés
  - `1.fok`: képzettség alapértéke
  - `2.fok`: képzettség alapértéke `+2 szint`

```
VÉ bónusz =
  Védekező képzettség-szint
  mint harcmodor
```

<br />

---
## Alakzat harcértékeinek meghatározása

```
Átlagos harcérték
  + Alakzatharc csoportos bónuszai
  (TÉ és VÉ külön)
```

**TÉ SUMMA**
- Alakzat tagjainak `TÉ` átlaga 
- Lovaglás bónuszok is beszámítanak ha hátasokon van az alakzat
- `TÉ bónusz`
	- Alakzatharc-képzettség csoportos TÉ bónusza (**Támadó-alakzatra**)
	- `TÉ` bónusz úgy működik, mintha egy extra harcmodorból adódó érték lenne

**VÉ SUMMA**
- Alakzat tagjainak `VÉ` átlaga 
- Lovaglás bónuszok is beszámítanak ha hátasokon van az alakzat
- `VÉ bónusz`
	- Alakzatharc-képzettség csoportos VÉ bónusza (**Védő-alakzatra**)
	- `VÉ` bónusz úgy működik, mintha egy extra harcmodorból adódó érték lenne
- Személyek száma utáni `VÉ` bónusz (`+3 VÉ / fő`)

🔆**Megjegyzés**
- Fegyveres `TÉ/VÉ` harcértékeket vesszük
- Lovaglás bónuszok is beszámítanak az alapértékekbe, ha hátasokon harcol az alakzat

<br />

---
## ⚡Példa: 5 fős alakzat

Borz
- Alakzatharc: `6.szint`
- Támadó-alakzat fortély: `2.fok`
- Védekező-alakzat fortély: `2.fok`

Tetves
- Alakzatharc: `7.szint`
- Támadó-alakzat fortély: `1.fok`
- Védekező-alakzat fortély: `2.fok`

Rühes
- Alakzatharc: `8.szint`
- Támadó-alakzat fortély: `0.fok`
- Védekező-alakzat fortély: `2.fok`

<br />

TÁMADÓ Alakzatharc képzettség-szint (csoportos): `1`
- `1 == 6 -(2x1) -3`
- legalacsonyabb képzettség: `6`
- mindkét társ `3`-on belül van, tehát tehát `-(2x1)` büntetés
- Kiterjeszti: MIN(Támadó-alakzat fortély): `0.fok` →  `-3` büntetés


VÉDEKEZŐ Alakzatharc képzettség-szint (csoportos): `6`
- `6 == 6 -(2x1) +2`
- legalacsonyabb képzettség: `6`
- mindkét társ `3`-on belül van, tehát tehát `-(2x1)` büntetés
- Kiterjeszti: MIN(Védekező-alakzat fortély): `2.fok` →  `+2` bónusz

⭕TODO: TÉ bónusz, VÉ bónusz meghatározása⭕
⭕TODO: végső harcérték meghatározása⭕

<br />

---
## Személyek száma utáni `VÉ` bónusz

```
⭕+3 VÉ / fő
```

A személyek száma is növeli az alakzat harcértékét. Egyszerűbb, ha ez fix érték, bár nyilván felmerül, hogy egy képzett harcosoknál ez többet kéne adjon, **viszont** ezt az Alakzatharc képzettség-szintből adódó bónuszokkal szimuláljuk. Belátható, hogy egy szuper harcos nem ad hozzá túl sokat az alakzathoz, ha képzetlen az alakzatharcban.

Miért csak `VÉ` bónuszt ad?\
Mert a támadás bónuszok az **Alakzatharc képzettség-szintből** jönnek.\
Az alakzat tagjainak nagyobb száma inkább a nehezebb megtámadhatóságot (`VÉ` bónusz) ((és ugye a durvább `VÉ-csökkentést`)) adja.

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
## Alakzat vs Alakzat

Maximum létszám: `20`❓

Ennél nagyobb létszámú összecsapásokat nem modellezünk.

Minden mint, az `1.ESETBEN`, kivéve...

```
1 támadás / kör minden alakzatnak

VÉ csökkentés/kör: 5  (csak)
  + 1 túlerő személyenként (max: +5)

A VÉ értéke NEM áll vissza kör elején
```
