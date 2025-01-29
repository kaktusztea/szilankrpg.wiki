# Fortély kiterjesztések

Kapcsolódik: [Fortélyok táp kategóriái](ADR.fortelyok.tap.kategoriai)

## MODELL-A

- Alap KP
  - `(50 + Intelligencia) / TSz`
  - mindenre költhetsz belőle
- Szekunder KP
  - `(20 + Emlékezet) / TSz`
  - Csak Szekunder ismeretekre költhetsz belőle
- Szabad Fortélyok
  - Ingyen jár `1 fok / TSz`
  - Lehet ingyen is kapni a KM-től kaland során/után
  - Lehet KP-ból is venni, ha nem elég a Tapasztalati Szintenkénti 1 fok

### Képzettségek és fortélyok kapcsolata

- Normál kiterjesztés
  - `0.fok`: `-3`
  - `1.fok`: `+0`
  - `2.fok`: `+2`

- Erős kiterjesztés
  - `0.fok`: letiltja a képzettség használatát a szituációnál szükséges fortély hiányakor
  - `1.fok`: unlock és `+0`
  - `2.fok`: `+2`

- Bónusz
  - `1.fok`: valamilyen bónuszt ad. Ha számszerűsíteni kell, akkor standard `+2`
  - `2.fok`: valamilyen bónuszt ad. Ha számszerűsíteni kell, akkor standard `+4`
  - `3.fok`: valamilyen bónuszt ad. Ha számszerűsíteni kell, akkor standard `+6`
  - ...

### Képzettség template

[Lásd itt](https://github.com/kaktusztea/km100/blob/master/md/template/kepzettseg_template.md)

---
## MODELL-B

### Karakteralkotó Pontok

- Arany KP
  - `(50 + Intelligencia) / TSz`
  - mindenre költhetsz belőle (vagy csak Arany és Ezüstre?)
- Ezüst KP
  - `(20 + Emlékezet) / TSz`
  - Ezüstre és Bronzra költhetsz belőle   (vagy csak Ezüstre?)
- Bronz KP
  - `6 / TSz`  (1 fortély foknyi)
  - **Szabad Pont** új neve
  - csak Bronz ismeretekre költhető

Név változások mindenhol (ismeretek, KP, Képzettség, Fortély):
- Primer → Arany
- Szekunder → Ezüst
- Szabad Pont → Bronz

Alternatív elnevezések a három KP típusra:
- Alap KP / Szekunder KP / Tercier KP
- Primer KP / Szekunder KP / Tercier KP

<br />

### Bronz Fortélyok

- ❗Szabad Hátterek új neve❗
- Alternatív név lehet: "Tercier fortélyok"
- ❗Előnyei❗:
  - integrálható a fortély rendszerbe
  - képzettségek adatlapján a kapcsolat szekciónál (volt követelmények/kiterjesztések) sem kell külön szekció neki, mehet egybe a listában a többi fortéllyal (Arany, Ezüst  ((ex Primer, Szekunder)) ).
  - nem kell Lexikum és Kvantikum kivétel-szabályokat használni. Ez nagyon fontos.
- 1 fokúak. Ne legyenek több fokúak (!), mert akkor megint kreáltunk értékesebb és kevésbé értékes fortélyokat egy kategórián belül és a játékos tuti arra költi majd a pontjait.
- `6 KP / fok` mint bármelyik normál fortély
- ❗Hátrányai❗:
  - egy teljes alrendszer oszthatóvá válik 6-tal, és ezzel 1 Szabad ponttá válik 
  - vagy a szintenként kapott mértékének kell nem szigorúan 6-nak lennie, vagy kell valami, amit nem pontosan 6-os egységekben vásárolhat meg ezekből a KP-kból (Bronz képzettségek, vagy esetleg Antiss HM-et?)



### Képzettségek és fortélyok kapcsolata

A "Követelmény" és "Kiterjesztés" vegyes használata helyett ezzel az egységes kifejezéssel: "xy kiterjesztés"

- Normál kiterjesztés
  - `0.fok`: `-3`
  - `1.fok`: `+0`
  - `2.fok`: `+2`

- Erős kiterjesztés
  - `0.fok`: letiltja a képzettség használatát a szituációnál szükséges fortély hiányakor
  - `1.fok`: unlock és `+0`
  - `2.fok`: `+2`

- Bónusz
  - `1.fok`: valamilyen bónuszt ad. Ha számszerűsíteni kell, akkor standard `+2`
  - `2.fok`: valamilyen bónuszt ad. Ha számszerűsíteni kell, akkor standard `+4`

<br />

### Alternatív elnevezések
- `A.)` Erős kapcsolat / Gyenge kapcsolat
- `B.)` Erős kapcsolat / Normál kapcsolat
- `C.)` Szigorú kapcsolat / Megengedő kapcsolat
- `D.)` Tiltó kapcsolat / Laza kapcsolat
- `E.)` Erős követelmény / Gyenge követelmény
- `F.)` Követelmény / Kiterjesztés
- `G.)` Kötött, Megkötő / Enyhe
- `H.)` Normál kiterjesztés, Erős kiterjesztés  → ez van használva fenn, ez a javasolt

<br />

### 🔵 Lexikum - MODELL-B szerint

#### Erős kapcsolat
- Írástudó
- Élettan
- Történelemismeret
- Belső síkok lényeinek ismerete
- Külső síkok lényeinek ismerete

#### Gyenge kapcsolat
- Kultúrkör: az adott, kapcsolódó **Kultúrkör** ismerete sokszor (nem mindig) szükséges, hiánya esetén jár a standard levonás.
- Helyismeret: csak ha konkrétan helyi témával kapcsolatos ismeretről van szó, akkor szükséges. Ne legyünk túl szigorúak.
- Heraldika
- Jogismeret
- Stratégia: "Kevesen tudják, hogy a legutóbbi Zászlóháború döntő csatájában a párás idő okozta a t0roni S0gron papok összhangjainak elvesztését, amely Antoh szolgáinak irányába billentette a mérleget."

<br />

---
## MODELL-C

```
SzH nélkül: -3
Szh megvan: 0   (most)
```

Fortélyok:
```
- 1 fok megnyit (unlock, lehet dobni +0-val)
- 2. fok bónusz (+2).
- Lejjebb letisztázva a 4 fontos fortély, ami fontos képzettségeket terjeszt ki.
```

2 fokú Fortélyok kezelése:
```
- MODELL-A: ne terjesszen ki, +2, +4 bónusz; legyenek magasabb célszám.
- MODELL-B: -4, -2, 0   -  kivétel... Ne tiltson le - ebben is kivétel.
- MODELL-C: ne tiltson le, nem kiterjeszt, plusz szétbontás
```

Nem baj, hogy asszimetrikus (-3; +2). A -2 lehet h kevés.

---
## MODELL-D

```
SzH nélkül: -2
Szh megvan: 0
```

Vagy ez, hogy a 2-es lépdelés maradjon, mint a fortélyoknál? Nem muszáj 3-as ugrás.

---
## MODELL-E

```
- SzH: +2-t adnak, mint a fortélyok
  (nem pedig nullázzák a levonást)
- Fortély: 1.fok: követelmény, 2. fok: +2
```

---
## MODELL-F

- Lexikum: alapból a Történelemismeret benne van;  Élettan SzH legyen..?
- Kvantikum: alapból az Építészet benne van; Mechanika SzH legyen?

---
## MODELL-G

Legyen néhány drágább SzH, ami nem 1 pontba kerül, hanem többe.

Nem jó, mert akkor arra a néhány drágára költik akkor is, így az olcsókra tuti nem fognak.

---
## Szabad Háttér átnevezés valamilyen fortéllyá

- Tercier fortély 👈
- Szabad Fortély 👈
- Specializált fortély
- Specializáció
- Szint Fortély
- Ingyenes fortély
- Nullfortély h ne legyen félrevezető. Ekkor nem is kell Szabad Pont. Csak TSz darabnyi Nullfortély.
- Nullás fortély 👈
- Alacsony fortély
- Színesítő fortély
- Képzettség kiterjesztés
- Képzettség specializáció

---
### 🔵 Lexikum - MODELL-C szerint

Általános ismeret amely a tárgyi tudásra támaszkodó tudományok alapját adja. Könyvtárazás, tárgyi ismeretek gyűjtése, rengeteg olvasás, magolás.

Igazi potenciálját a kiterjesztését megvalósító **Tudományos Fortélyokkal** és **Szabad Fortélyokkal** érhetjük el.

**Próba:** dobható

**Domináns Tulajdonságok**: Emlékezet, Intelligencia

##### Erős Követelmény
- [Írástudó](../fortelyok.altalanos/irastudo.md) fortély

##### Gyenge követelmény
- [Kultúrkör](../hatterek.kiemelt/kulturkor.md) - Az adott, kapcsolódó **Kultúrkör** ismerete sokszor (nem mindig) szükséges, hiánya esetén jár a standard levonás.

##### Erős kiterjesztés
- [Élettan](../fortelyok.altalanos/elettan.md): ⭕
- [Történelemismeret](../fortelyok.altalanos/tortenelemismeret.md): ⭕
- [Belső síkok lényeinek ismerete](../fortelyok.misztikus/belso_sikok_lenyeinek_ismerete.md) 🔁 ⭕
- [Külső síkok lényeinek ismerete](../fortelyok.misztikus/kulso_sikok_lenyeinek_ismerete.md) 🔁 ⭕

##### Gyenge kiterjesztés
- [Heraldika](../hatterek.szabad/heraldika.md) ⭕
- [Jogismeret](../hatterek.szabad/jogismeret.md) ⭕
- [Stratégia](../hatterek.szabad/strategia.md): "Kevesen tudják, hogy a legutóbbi Zászlóháború döntő csatájában a párás idő okozta a t0roni S0gron papok összhangjainak elvesztését, amely Antoh szolgáinak irányába billentette a mérleget."
- [Helyismeret](../hatterek.kiemelt/helyismeret.md): csak ha konkrétan helyi témával kapcsolatos ismeretről van szó, akkor szükséges. Ne legyünk túl szigorúak.
