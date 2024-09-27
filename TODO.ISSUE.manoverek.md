# TODO

→ [Manőverek](https://github.com/kaktusztea/km100/blob/master/md/065_05_manoverek.md)


## Túl magas Manőver Pont sok elköltött HM-nél

A Manőver Ellenpróba fázisa valójában egy sima képzettségpróba volt eredetileg, mikor a `HM`-et még nem vettük bele:

```
Harcmodor képzettség + k10  vs.  Harcmodor képzettség + Manőver Nehézsége
```

Ami hiányzott a "képzettségpróbából", az a **Tulajdonság**, ami gyakorlatilag egy `[0-5]`-ös skálán mozog. A képzettségpróba rendszer erre lett kalibrálva.

Amikor bejött az `(elköltött HM / 10)` rész mindkét oldalon, annak ezen a `[0-5]`-ös skálán _kellett volna_ mozognia, hogy kijöjjön a matek.

Viszont ehelyett:

Max HM/10 a 21.TSz-en:
```
- Ügy:+2  →  (8 x21)/10 ~= 17 (!)
- Ügy:+4  →  (10x21)/10  = 21 (!)
```

A fenti két érték ugye messze van a `[0-5]`-ös értékektől, sokkal nagyobbak.

MEgoldás: egy `[0-5]`-ös skálára vetítve így kéne osztani:

```
- Ügy:+2  →  (8 x21)/33 ~= 5
- Ügy:+4  →  (10x21)/40  = 5,2
```

Tehát a `10`-zel osztás kevés volt, valahol `33-40` közti számmal kéne inkább osztani. Talán a `40` lenne a jobb.

Ez elég fura, de még gondolkodom alternatíván.


---
## Belharcos Manőverek

Mindegyikre vonatkozzon ez?? Ha igen, akkor kitenni a legelejére??

"Ellenfél minden **Belharc** foka után `+2`"

---
##  MFP költés

Ha mindegyik Manőverre lehet pontot költeni, akkor mindegyikhez beírni a max fokot és annak a követelményét.

---
## Átsiklást különszedni

- ne csak harcoló felek között átvágni, hanem pl. útunkat elálló őrök között is
- Megakasztás támadások: +20-szal mennek?
- Átsiklásnál több MP ellenpróba
- fegyverméret kategóriák számítsanak be!!

---
## Reform MP számításra

- Nem HM-et vesszük be
- más kockával dobunk
- Manőver dobást máshogy?
- Manővereket egyszerűsíteni?

---
## Minden manővernél meghatározni

- A Végrehajtás követelményét
- Ha fejleszthető a manőver, akkor az 1.fok, 2.fok... felvételének követelményét
- Hatását

---
## Átnézni az összes Manővert a táblázatban

- ami piros, azt javítani/kidolgozni (követelményekkel)  

---
## Ellenfél páncéljának hatása belharci Manőverekre

Nehezítsen. Pár helyen már be van írva (Kéztörés, Nyaktörés), betenni az idokolt többi helyre is.


---
## "Öklelés" és "Pajzzsal öklelés"

Összevonjuk őket?

