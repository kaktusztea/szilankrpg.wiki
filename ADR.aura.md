# Tervezésnapló: Aura modell
**2024-04**

- [ADR: Aura értékének kiszámítási modelljei](ADR.aura.szamitasa.magiaellenallas)
- [STUDY: Aura képessegei](STUDY.magia.aura.kepessegei)
- [ADR: Aurapárbaj módosítói](ADR.auraparbaj.modositoi)
- [ADR: Aura kiterjesztés varázsló részéről](ADR.aura.kiterjesztes)
- Hogyan számoljuk a Mágiaellenállást?

---
### → [Éles oldal: Aura, mágia akarata, mágiaellenállás](https://github.com/kaktusztea/szilankrpg/blob/master/md/103_aura_magia_akarata_magiaellenallas.md)

---

## ⭕TODO↓ Kimozgatni a hasznos részeket a lenti, elavult anyagból ADR oldalak alá. A többit törölni ⭕


# Aura, Mágia Akarata, Mágiaellenállás

Minden lélekkel rendelkező lény rendelkezik Aurával, amely az Erők Síkján öleli körbe, védelmezi a lelket. Az Aura a karakterek aktív mágikus akarata és egyben Mágiaellenállása is (Asztrál, Mentál, Fizikai).

Tehát a **Mágia Akaratát** és a **Mágiaellenállást** azonos módon kell meghatározni.

## Aura Alap

```
Aura Alap = Tsz x 2
```

Az **Aura Alap** az Aura része, annak "bázisa", ami mindig jelen van. Egy karakter élete során megedződik, sokat tapasztal. Az **Aura Alap** értéke ebből a tapasztalásból származik, nem igényel semmilyen tanult képzettséget - értéke a **Tapasztalati Szint** (TSz) emelkedésével automatikusan nő.

## Aurahangolás képzettség

Az **Aura Alapon** felül lehetséges - védelmi, vagy mágikus célokból - konkrét gyakorlati képzéssel továbbfejleszteni az Aura erejét. Ezt reprezentálja az Aurahangolás ⭕LINK⭕ képzettség.

<br />

---
## Aura aktuális értéke

Az aktuális **Aura** értékét az **Aura Alap** határozza meg, de eze kívül számos más tényező is befolyásolhatja.

```
Aura = Aura Alap

Opcionális
  + Aurahangolás próba eredménye
  - Aura kiterjesztés

Módosítók
  + amulettek, varázstárgyak
  + szituáció, összhang
  + litániák, versek mormolása
  + képzettségek másodlagos hatásai 
```


### Bónusz 1: Sikeres Aurahangolás dobás bónusza

Ez egy opcionális próba, az alkalmazó által választott Célszámra. Ő dönt mekkora rizikót vállal.

```
Aurahangolás + Önuralom +k10
```

```
Nehézség  Bónusz
9    →    +1
12   →    +3
15   →    +5
18   →    +7
21   →    +9
24   →    +11
27   →    +13
30   →    +15
```


```
Sikeres próba
 + Aura bónusz a táblázatból

Sikertelen próba:
- Aura levonás: -2
  azonnal érvényesül
- NEM automatikus kudarc
- Regeneráció: 1 / óra
```

🔆 Az ideiglenes Aura csökkenés a varázstárgyakban megkötött Aurát nem érinti.

<br />

---
### Mágia Akarata vs Mágiaellenállás

A varázsló vagy a mágiát létrehozó mágikus akarat, tárgy, terület **aktuális** Aurája. Ez feszül szembe a célpont Aurájával (ha van). A varázsló aktuális Aurája nyilván alacsonyabb lehet ha kinyúl Szellemkezével, vagy Zónában kiterjeszti akaratát. Amennyiben a varázsló dobott értéke eléri, vagy meghaladja a védekező félét, a mágia átjutott annak védelmén és kifejti rá hatását az alsóbb síkokon.


```
Mágia Akarata  vs  Mágiaellenállás
               =
   Támadó Aura vs Védekező Aura
```

Varázsláskor a varázsló és a védekező fél is meghatározza **Aura** értékékét és ezeket vetik össze. A támadónál ezt **Mágia Akaratának**, a védekezőnél **Mágiaellenállásnak** nevezzük.

Ha a **Mágia Akarata** eléri, vagy meghaladja a **Mágiellenállás** értékét, akkor a mágia átjutott a védelmen és kifejti hatását.

A Mágiaellenállás egységes, nincs külön asztrál/mentál ellenállás, vagy "pajzs". Az **Aura** mind az **Asztrál**, **Mentál** és **Fizikai** síkon érkező befolyásoló/változtató hatás ellen védelmet nyújt. Egyes hatásokkal szemben alkalmanként gyengébb/erősebb lehet.

---
### Tudatalatti mágiaellenállás (TME) / Biztos Aura

Amennyiben az áldozat nem tud róla, hogy varázsolnak rá, olyankor a **Tudatalatti Mágiaellenállása** érvényesül, amely a biztos tudásból meglevő **Aura** értékével számol (tehát ha k10-en `1`-es dobott volna, akkor mit ért volna el a próbán). Ugyanígy számoljuk ki a **Biztos Aura** értékét is - a támadó szempontjából.

```
Biztos Aura (TME):
  Önuralom + Aurahangolás + 1
  → X Aura
```

<br />

---
### Mágiaellenállás változása

A Mágiaellenállás nem statikus, körülménytől hangulattól függően, események hatására kis mértékben változhat.
Például Meglepődés / Harc / Érzelmi sokk / másra koncentrálás közben ideiglenesen csökkenhet a Mágiaellenállás, mivel egy időben nehezebb védekezni a fizikai és a felsőbb síkokon.
Ilyen esetekben a KM kérhet **Összpontosítás** próbát, hogy kap-e büntetést a karakter, vagy nem. Alább egy általános táblázat, hogy nagyjából milyen esetben mivel kell számolnia a védekező félnek.

```
Hatások, események módosítói

Érzelmi sokk
  Aura Alap diff: -3  (Asztrális)

Kiégettség
  Aura Alap diff: +1-3 (Asztrális)

Erős koncentrálás másra
  Összpontosítás próba: [6-9-12-15]
  Ha nincs meg, -3 Aura

Harci láz
  Aura Alap diff: +3
  Asztrál/Mentál hatások ellen

Papi védő áldás
  Aura Alap diff: +⭕X⭕ adott hatások ellen

Isteni kegy

Védőszellem

Olyan érzelmi befolyás, ami
  tudat alatt kedvére van a célpontnak
  Aura Alap diff: -3 ilyen Asztrál hatás ellen
```

<br />

---
### Fizikai ellenállás átalakítással szemben

Ha a mágiatudó közvetlenül a célpont testét szeretné átalakítani, akkor nagyobb fába vágta a fejszéjét, mint akár egy sima asztrális befolyásolással. Az ilyen mágia ellen a (fizikai) Mágiaellenáláshoz bónusz járul:

```
Mágiellenállás extra
fizikai behatás ellen

Aura +(2x Edzettség)
```

Ha az Edzettség értéke negatív, akkor értéke ebben az esetben `0`-nak számít.

⭕VAGY LEGYEN FIX ÉRTÉK?⭕

<br />

---
### ⚡Példa

⭕TODO⭕: hozzáigazítani a doksi változtatásokhoz⭕

#### Varázsló, mint támadó

```
TSz: 7 → Aura Alap = 14
Önuralom: +3
Aurahangolás - 7.szint

Biztos Aura (TME) = 24
  + 14 (Aura Alap)
  + 10 (3+7+1)
```

#### Gyanútlan nemesember, mint védekező fél

```
TSz: 5 → Aura Alap = 10
Önuralom: +1
Aurahangolás - 5.szint

Biztos Aura (TME) = 15
  +10 (Aura Alap)
  +5  (1+5+1)
```

A varázsló megpróbálja asztrális befolyása alá vonni a nemesembert. Úgy dönt, nem dob, neki elég a Biztos Aura (24), áldozatát jóval gyengébbnek véli.

A nemesember érzékeli az Auraérintést és úgy véli támadója jelentősen erősebb nála - kockázat.
Szeretne `+25`-öt elérni az Aurahangolás próbadobás hatására, hogy Aura alapjával együtt `25`-as Aurát (Mágiaellenállást) érjen el (`10+15`).

A `25`-ös Aurához `12`-es célszámot kell megdobnia az `Önuralom + Aurahangolás` képzettségpróbán:

```
6 + k10  vs  12
```

Azaz ha legalább `6`-ot dob k10-en, akkor sikerrel jár. Dob: `8`

Ekkor a támadó vs Védő állás így néz ki:

```
24 (Varázsló Mágiájának Akarata)
  vs
25 (Nemesember Mágiaellenálása)
```

A nemesembernek szerencséje volt. Nem tudhatta, mekkora lesz ellenfele Mágiájának Akarata, de jól taktikázott és a kockázatot is megfelelő mederben tartotta. Megpróbálhatott volna `+20` Aura értékre dobni, de mivel annak Nehézsége `15`, így annak megdobására csak `20%` esélye lett volna (`6 + k10  vs 15`).

A mágiatudó csalódottan horkant fel, mágiája csődöt mondott.
