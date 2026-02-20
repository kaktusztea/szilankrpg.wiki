# Tervezésnapló: Varázslatok száma / kör
**2025-12-22**

Hogy számoljuk a varázslások számát körönként?

---
## Megoldási modellek

- ✅MODELL-A: `1` varázslás / kör
  - Jó, mert nagyon egyszerű.
  - Egységes a harcrendszerrel
- ❌MODELL-B:  Varázskeret,  Formula Sebesség
- ❌MODELL-C: Sebesség-teher Varázskerettel
- ❌MODELL-D:  1 db Harckeret legyen, ami a Varázskeretet is "intézi"

<br />

---
## ⚜️✅ MODELL-A: `1` varázslás / kör

```
1 varázslás / kör

Általános KÉ dobás
  dönt, mikor jössz
```

## "Plusz célpont" Aurahangolás-arkánum formula

Ha a mágiatudó szellemkézzel próbálja elérni

```
Azonos varázslatra

+3 Komplexitás / + célpont
  minden használt Arkánumra
```

```
Rekesz igény
  Minden célpont 1 db
  választott Rekeszt elhasznál
```

Ugyan egy körben csak egyszer varázsolhatsz, de dönthetsz úgy, hogy **az adott konkrét varázslatnak** több célpontja legyen. Ekkor varázslatodban használt Arkánumok komplexitása (Célszáma) fixen `+3 / célpont` értékkel nő.

Fontos, hogy minden újabb célpont elhasznál egy rekeszt Varázskeretedből, ezért sokszor érdemes az "ingyenes", alacsonyabb Erősségű keretből varázsolni.

A számolás szempontjából mindegy, hogy Szellemkézzel kinyúlt Aurával, vagy kinyúlás nélkül varázsolsz. Zónában kiterjesztett Aura esetén nyilván nincs értelme a formulának, mivel akkor az `1 db` mindenkire hat a zónán belül.

Szellemkéz kinyúlás esetén az esetleges Aura csökkenésnél a legtávolabbi célpont a mérvadó.

Ne feledd: ha célzást fgénylő mágiát használsz, mindegyik lövedéknél Célzó dobást kell tenned - Mágikus lövészet képzettség segítségével.

Zónában kiterjesztett Aura esetén **nincs** lehetőség Plusz célpont formula használatára.

<br />

---
## ⚜️❌ MODELL-D: Varázskeret, Formula Sebesség

```
 Varázskeret =
      Tapasztalati Szint
    + Mágia Tradíció szint
    + Összpontosítás szint

    + Gyors varázsló fortély bónusza
```

![](images/varazskeret_formula_sebesseg.png)


Varázslásnál nagyjából ez felel meg a **Harckeretnek**.

### Formula Sebesség

```
Formula-Sebesség =
     Max Erősség
   + Max Komplexitás
   + Formula Extra
```

A varázslatban használt összes formula közül a legmagasabb **Komplexitás** értéket és a legmagasabb **Erősség** értéket kell összeadnunk, opcionálisan adott Formulák hozzáadhatnak Extra értéket.

Varázslásnál ez felel meg a **Fegyver Sebességnek**, értéke minél magasabb, annál lassabban jön létre a varázslat.

Látható, hogy az apró, egyszerű, kis változtató erejű mágiákból többet jóval könnyebben el lehet varázsolni, mint a nagyobb hatalmú varázslatokból.

### Varázskeret csökkentése varázsláskor

```
Varázskeret =
   Varázskeret - "Formula Sebesség"

Következő körbe átcsúszó varázslatot
csak a kör elején lehet megkezdeni!
```

A **Varázskeret** minden kör elején eredeti értékére "töltődik vissza".

Kör elején azt kell megvizsgálni, hogy a **"Formula-Sebesség"** eléri-e a **Varázskeretet**.

`1.` Ha egyenlő, vagy alatta van, akkor az aktuális **"Formula-Sebesség"** értékét levonjuk a **Varázskeretből**. A karakter a maradék keretből gazdálkodhat még a kör hátralevő részében.

`2.` Ha felette van, akkor a kört teljes egészében varázslással tölti a mágiatudó, a varázslat "átcsúszik" a következő körre és rögtön annyival csökkenti a következő kör **Varázskeretét**, amennyivel alatta volt.

Egy nagy, hosszú varázslat akár sok körön át is "csúszhat", ez idő alatt a varázstudó mozdulatlanul állhat, vagy legfeljebb lassú, egyenletes sétát végezhet.

<br />

---
## ⚜️❌ MODELL-C: Sebesség-teher Varázskerettel

[Támadások száma varázsláskor](https://github.com/kaktusztea/szilankrpg/blob/master/md/063_05_tamadasok_szama_varazslaskor.md)

## ⚜️ Kiegészítő ötlet: Sebesség-teher

Egyes formuláknak lehetne extra Sebesség költsége, ahova ez van írva:
- "Sebesség-bünti": +X   VAGY
- "Non-combat / ceremoniális": harcban nem is lehet
- valami rendes nevet kitalálni a fenti kettőre (Sebesseg-teher?, Plusz Sebesség?)
- ez statikusan hozzáadódna a formula-sebességhez

### 🟡 Márk: MODELL-B (Varázskeret) baromi hosszadalmas

Legyen simán `1-1` támadást felemésztő...


## ⚜️ [Varázskeret](https://github.com/kaktusztea/szilankrpg/blob/master/md/063_05_tamadasok_szama_varazslaskor.md)

### 🔆 1. megbeszélés

Kör elején megkérdezni h "akar valaki" varázsolni?
- ha igen, akkor
- amíg sorra nem kerül, addig mások láthatják a varázslat mellékhatását
- ha pl. utolsó a varázsló, addig el tudnak mozogni (5+gyorsaság) m távolságnyit
  - 🔺 ez jó
  - Pl. Kitörés így könnyebben elkerülhető. Könnyebb kitérés/elfutás

At-Will
- az 1. a körben hiába lóg át, akkor is rögtön létrejön
- a 2. varázslat nem mehet át a köv körbe, nem lehet 2-nak naggyal trükközni
- ha átlóg akkor is resetelődik a Varázskeret

### 🔆 2. megbeszélésre   ⭕⭕TODO⭕⭕

- Mi lenne, ha max akkora varázslatot lehetne harcban ellőni, ami belefér a Varázskeretbe
- Át lehetne pakolni Aurahangolás képzettség pontokból Varázskeretbe. 1:1 ? 🔺B: ezt ne🔺

Most a max Varázskeret: 51 (21 + 15 + 15)

<br />

### Erős varázslat ellövésének módjai

- `1.` nagyobb erősség
- `2.` bevállalok +1 varázslási időt: +X Erősség

Ne legyen bonyolult és sok számolás.

<br />

---
## ⚜️❌ MODELL-D: 1 db Harckeret legyen?

(Gyorsaság-on kívül Intelligencia is számítson be?)
- így nem lenne Varázskeret
- Formulák Sebessége. Komplexitás és Erősség valamilyen matematikai kutyulékából jöjjön ki. Ami Erős és/vagy Komplex, annak legyen magasabb a Sebessége.
 - Formula-1: 6
 - Formula-2: 7
 - Formula-3: 8
 - Formula-4: 9
