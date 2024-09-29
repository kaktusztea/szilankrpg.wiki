# TODO

→ [Manőverek](https://github.com/kaktusztea/km100/blob/master/md/065_00_manoverek.md)

---
## [Manőver Bónusz (MBP) pont](https://github.com/kaktusztea/km100/blob/master/md/017_03_mbp.md)

- Nem csak az alkalmazó, hanem a védekező fél is felhasználhat pontokat? Ha igen, mikor? 
- vagy csak a 2. alkalomnál, mikor tudja, hogy jön a próbálkozás? Vagy akkor se?

---
## Túl magas Manőver Pont sok elköltött HM-nél

A Manőver Ellenpróba fázisa valójában egy sima képzettségpróba volt eredetileg, mikor a `HM`-et még nem vettük bele:

```
Harcmodor képzettség + k10  vs.  Harcmodor képzettség + Manőver Nehézsége
```

Ami hiányzott a "képzettségpróbából", az a **Tulajdonság**, ami gyakorlatilag egy `[0-5]`-ös skálán mozog. A képzettségpróba rendszer erre lett kalibrálva.

Amikor bejött az `(elköltött HM / 10)` rész mindkét oldalon, annak ezen a `[0-5]`-ös skálán _kellett volna_ mozognia, hogy kijöjjön a matek.

Viszont ehelyett:

Max `HM/10` a `21.TSz`-en:
```
- Ügy:+2  →  (8 x21)/10 ~= 17 (!)
- Ügy:+4  →  (10x21)/10  = 21 (!)
```

A fenti két érték ugye messze van a `[0-5]`-ös értékektől, sokkal nagyobbak.

Megoldás: egy `[0-5]`-ös skálára vetítve így kéne osztani:

```
- Ügy:+2  →  (8 x21)/33 ~= 5
- Ügy:+4  →  (10x21)/40  = 5,2
```

Tehát a `10`-zel osztás kevés volt, valahol `33-40` közti számmal kéne inkább osztani. Talán a `40` lenne a jobb.

Ez elég fura, de még gondolkodom alternatíván.


---
## Manőver-rendszer - érvek az aktuális modell mellett (MODELL-A)

Fontos szemléleti elem, hogy a harc nem vizsgálható 1-1 csapásként. A harc egy szekvencia, aminek változó szakaszai vannak. Ebben kiemelt szerepet játszik a VÉ csökkenés és vele kéz a kézben a támadások száma.

### Általános gondolatok a Manőverekről

A Manőverek kiemelkednek a harci taktikából és szituációkból. A valós harci tapasztalat során "begyűjtött" trükkök alkalmazását jelentik, kiemelt pillanatok.

Az, hogy épp magasabb a TÉ értéked, mert szálfegyver van nálad, nem jelenti, hogy ügyesebben tudsz lefegyverezni.

Fontos paraméter a manőverek különböző nehézsége és ennek skálázása.
Az elv: a harci tapasztalatom bevetésével (Ellenpróba) előnyös helyzetbe hozom magam, amit aztán kihasználok (Végrehajtás TÉ:+20-szal).

Problémáim a Márk által javasolt sima TÉ dobáshoz rendelt Manőver-alkalmazással (MODELL-B).

### MODELL-B (Márk)

Ennél sima támadó dobással történik a Manőver végrehajtása.

1. Ha nem támadó jellegű Manőver (15-ből 5 ilyen), akkor a Támadó dobásnak nincs értelme.

2. Ennél a modellnél nincs `TÉ:+20` bónusz, így a harc elejen egyáltalán nem éri meg manőverezni az ellen magas VÉ-je miatt. Ha meg amúgy is betalálok, akkor többet érek egy sebzéssel, ami VÉ-t (és esélyesen TÉ-t is) csökkent.

3. A fentire jön ekkor a (rossz) válasz: legyen akkor rajta TÉ bónusz. Ha így lenne, akkor csak Manővereket hajtanék végre, mert sokkal jobban megéri.

4. A Manőverek különböző nehézsége (skálázás) hogy valósulna meg?
Adja magát a (rossz) megoldás: legyen változó +VÉ a célponton. Így viszont még nehezebb megdobni, újra csak értelmetlen Manővert alkalmazni.

5. A fejlesztett Manőverek bónusza hogy jelenne meg ebben a modellben? Csak a saját TÉ és az ellen VÉ-je áll rendelkezésre mint hangolható változók és egyik sem alkalmas a feladatra.

### Érv a mostani (MODELL-A) mellett, terv

- Ha megdobod az Ellenpróbát, akkor bármikor `TÉ:+20`-szal dobhatsz Végrehajtást, amire már az 1. csapásnál is van esély egyenlő tudású ellenfelek esetén is.

### Terv
- A többfázisú Manőver (Megakasztás, Ellenpróba, Végrehajtás (TÉ:+20-szal)) megmaradna.
- Amin tényleg gondolkodni kell az az Ellenpróba dobás (milyen értékek számítsanak bele az MP-be). Lásd a lenti 6 modellt 🙂.

---
## 🔆 Ellenpróbához MP számítás modellek

El kellene dönteni, hogy az **általános harci tapasztalatba** mennyire számítson bele a HM és mennyire az adott Harcmodor szintje, esetleg alternatívaként az általa kapott harcérték bónuszok.

### Általános - mindegyikre igaz
- `MFP: (össz harcmodor szint) / 3` - ahogy most is. Ezekből lehet fejleszteni egyes Manővereket. Minden pont `+2` Bónuszt ad az Ellenpróbánál.
- `Ellenpróba dobás: k10 (10: rádobás)`
- Az MP érték az, amire dobunk Ellenpróba fázisnál, ennek megállapítására próbálunk új modellt találni itt lenn:

### v1. - ez jelenleg az aktuális
`MP == Adott harcmodor szint + (HM/10)`

### v2.
`MP == Adott harcmodor harcérték (TÉ)`

Ebben benne van a TÉ alap, HM, harcmodor bónuszok, más nem.

(de ha épp Kibontakoznék...? Akkor miért TÉ?)

### v3.
`MP == Adott harcmodor harcérték (TÉ) + VÉ alap (/10?)`

### v4.
`MP == (Adott harcmodor TÉ bónusz + Adott harcmodor VÉ bónusz + HM) / 10`

### v5.
`MP=(össz harcmodor szint + össz HM) / 10`

### v6.
`MP == (össz HM / 10)`

De mi van, ha pl. 1.szintű Kardvívással akar Lefegyverezni...?

1,2,3. képzettség szinten büntivel??



<br />

---
## Belharcos Manőverek

Mindegyikre vonatkozzon ez?? Ha igen, akkor kitenni a legelejére??

"Ellenfél minden **Belharc** foka után `+2`"

---
##  MFP költés

Ha mindegyik Manőverre lehet pontot költeni, akkor mindegyikhez beírni a max fokot és annak a követelményét.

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

