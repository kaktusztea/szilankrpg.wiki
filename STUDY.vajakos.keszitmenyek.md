## Vajákos-készítmény-generátor (PILOT)

⭕PILOT / Proof-of-Concept - a számok még tesztelés alatt⭕

A [Méreggenerátorhoz](https://github.com/kaktusztea/szilankrpg/blob/master/md/141_mereggenerator.md) hasonlóan a vajákos készítmények (gyógyteák, főzetek, kenőcsök, áfiumok, bódítók, afrodiziákumok) is determinisztikus, generált módon állíthatók elő. Minden alább bemutatott készítmény ezzel a mechanikával készült.

🔆 **Fontos**: vajákos készítmény **NEM** gyógyít Életerő Pontot (`ÉP`), és **NEM** mágikus. Mágikus gyógyitalt a Vajákos önállóan nem képes készíteni.

<br />

## Készítmény kikeverése → Képzettségpróba: [Vajákosság](https://github.com/kaktusztea/szilankrpg/blob/master/md/kepzettsegek.szekunder/vajakossag.md) + Intelligencia

```
Nehézség = Készítmény Komplexitása
```

A **dobás rejtett**: a fogyasztó csak a készítmény alkalmazásakor szembesül az esetleges balsikerrel (nem hat a szer).

Gyógyhatású, tudatmódosító, bódító és afrodiziákum készítményhez [Kirurgia](https://github.com/kaktusztea/szilankrpg/blob/master/md/kepzettsegek.primer/altalanos/kirurgia.md) képzettséggel rendelkező karaktertől kapott **recept** szükséges (vagy a Vajákos maga is ismeri a Kirurgiát).

### Helyzetfüggő módosítók

```
-3: Szegényes felszerelés
+0: Normál felszerelés
+3: Jól felszerelt labor

+3: Alkimista által kivont esszencia
    (lásd: Alapanyagok beszerzése)
```

<br />

---

## Készítmény komplexitása

```
Készítmény komplexitása =
    3 (Alap)
  + (1) Hatásfok
  + (2) Hatáskezdet
  + (3) Hatástartam
  + (4) Elállás
  + (5) Forma, speciális
  + (6) Hatóanyag eredete
  + (7) Árnyoldal (negatív)

Minimum: 6
```

`Vk`: Vajákosság biztos tudás követelmény. Egy készítmény Vk-ja a benne szereplő legmagasabb Vk érték.

<br />

---

### (1) Hatásfok

A készítmény fő hatásának mértéke. Egy fok az alábbiak **egyike**:

```
+3: Fok 1
    Státusz (1) kiváltása
    Státusz (1) megszüntetése, vagy
      büntetéseinek felfüggesztése
    Státusz enyhítése 1 fokkal
    Előny+1 / Hátrány-1 adott próbára
    +3 Helyzetfüggő módosító adott próbára
    FP regeneráció duplázása

+6: Fok 2
    Státusz (2) - mint fent
    Státusz enyhítése 2 fokkal
    Előny+2 / Hátrány-2 adott próbára
    +6 Helyzetfüggő módosító adott próbára
    FP regeneráció triplázása

+9: Fok 3
    Státusz (3) - mint fent

+12: Fok 4               Vk 9
    Státusz (4) - mint fent
```

Lásd: [Státuszok](https://github.com/kaktusztea/szilankrpg/blob/master/md/082_statuszok.md)

#### További hatás

Ha a készítménynek a fő hatáson kívül további hatása is van, mindegyik külön Komplexitást emel:

```
+2: további Fok 1 hatás
+3: további Fok 2 hatás
+5: további Fok 3 hatás
```

<br />

---

### (2) Hatáskezdet

```
+0: Néhány perc / 1 jelenet múlva
    (harcon kívül)
+1: Késleltetett (órák múlva, alvás után)
+2: Következő körben        Vk 6
+3: Azonnal                 Vk 9
```

<br />

---

### (3) Hatástartam

```
+0: 1 jelenet / harc végéig /
    a pihenés vagy kezelés idejére
+1: Pár óra
+3: 1 nap
+5: 1 hét                   Vk 9
```

<br />

---

### (4) Elállás

A kész készítmény eltarthatósága.

```
+0: Frissen fogyasztandó (1 nap)
+1: 1 holdforduló (kenőcs, szárított keverék)
+3: 1-2 év (alkoholba oldott tinktúra)
+5: Örökké                  Vk 12
```

<br />

---

### (5) Forma, speciális

```
+0: Tea, főzet, ital, rágcsálnivaló
+1: Kenőcs, borogatás, por
+2: Füst, belélegezhető

+2: Sűrű: néhány csepp is elég 1 adaghoz
+3: Ízetlen/szagtalan
    (észrevétlenül beadható, lásd
     Méregérzékelés)
```

<br />

---

### (6) Hatóanyag eredete

```
 +0: Közönséges gyógynövény
 +3: Ritka növény, állati szerv
 +6: Bestia testrész, csillagálláshoz
     kötött begyűjtés, gyengén mágikus
     hatóanyag                       Vk 9
 +9: Mágikus bestia testrésze,
     ritka mágikus növény            Vk 12
+12: Legendás lény szerve
     (unikornis, mantikór, sárkány)  Vk 15
```

<br />

---

### (7) Árnyoldal

A nem kívánt mellékhatás csökkenti a Komplexitást - a "nyers" szert könnyebb előállítani, mint a finomítottat.

```
-1: Enyhe: Státusz (1) mellékhatás, vagy
    lejáratkor Tulajdonságpróba (pl. +FP)
-2: Jelentős: Státusz (2) mellékhatás
-3: Súlyos: függőség veszélye
    (Késztetés Státusz)
```

<br />

---

### Alapanyagok beszerzése

A [Méreg alapanyagok beszerzése](https://github.com/kaktusztea/szilankrpg/blob/master/md/142_mereg_alapanyagok_beszerzese.md) szabálya érvényes:

```
Saját beszerzés:
  Vajákosság >= (Komplexitás / 2)
    (növényből, állatból)
  Alkímia >= (Komplexitás / 2)
    (ásványból)
```

Ha az alapanyagot alkimista (Alkímia biztos tudás `>= Komplexitás / 2`) vonja ki esszenciaként, az a kikeverés próbájára `+3` Helyzetfüggő módosítót ad (a "szupernövény" hatás).

### Adagok, elkészítés ideje, ár

Mint a [Méreggenerátornál](https://github.com/kaktusztea/szilankrpg/blob/master/md/141_mereggenerator.md#hány-adag-méreg-készíthető): ésszerű keretek közt bármennyi adag, `1` jelenet (KM dönt), az árat a KM becsli.

<br />

---

## Készítmény tulajdonságai (sablon)

```
→ Név
→ Rövid leírás
→ Biztos tudás: Vk
→ Komplexitás (= Nehézség)
→ Hatás (+ további hatások)
→ Hatáskezdet, Hatástartam
→ Elállás, Forma
→ Árnyoldal
```

<br />

---

## ⚡ Példák

| Készítmény | Hatás | Kezd | Tart | Eláll | Forma | Eredet | Árny | **Komplexitás** |
|---|---|---|---|---|---|---|---|---|
| Nyugtató gyógytea | +3 | 0 | 0 | 0 | 0 | 0 | 0 | **6** |
| Áfium 1. | +3 | 0 | 0 | 0 | 0 | 0 | -1 | **6** (min) |
| Áfium 2. | +6 +2 | 0 | 0 | 0 | 0 | 0 | -1 | **10** |
| Erősítő gyógytea | +3 | 0 | 0 | 0 | 0 | 0 | 0 | **6** |
| Élénkítő főzet 1. | +3 | 0 | +1 | 0 | 0 | 0 | -1 | **6** |
| Élénkítő főzet 2. | +6 | 0 | +1 | 0 | 0 | 0 | -1 | **9** |
| Altató | +3 | 0 | +1 | 0 | 0 | 0 | 0 | **7** |
| Bódító | +6 | 0 | 0 | 0 | 0 | 0 | 0 | **9** |
| Afrodiziákum 1. | +3 | 0 | 0 | 0 | 0 | 0 | 0 | **6** |
| Afrodiziákum 2. | +6 | 0 | 0 | 0 | 0 | 0 | 0 | **9** |
| Afrodiziákum 3. | +9 | 0 | 0 | 0 | 0 | 0 | 0 | **12** |
| Harci gomba 1. | +3 | 0 | 0 | 0 | 0 | 0 | 0 | **6** |
| Harci gomba 2. | +6 | 0 | 0 | 0 | 0 | 0 | 0 | **9** |
| Harci gomba 3. | +9 | 0 | 0 | 0 | 0 | 0 | 0 | **12** |
| Hasznos orvosi gyógyszer | +3 | 0 | 0 | +1 | +1 | 0 | 0 | **8** |
| Legjobb orvosi gyógyszer | +6 | 0 | 0 | +1 | +1 | +3 | 0 | **14** |
| Theriaca | +3 +2 | +2 | 0 | +3 | 0 | 0 | 0 | **13** (Vk 6) |
| Vadászkence | +6 | 0 | +1 | 0 | +1 | 0 | 0 | **11** |

(Minden sorhoz hozzáadandó a `3` Alap.)

### ⚡ **Áfium 2. (fájdalomcsillapító főzet)**

```
→ Alap:             3
→ (1) Hatásfok:    +6 (Előny+2 Fájdalomtűrés próbára)
                   +2 (további: 1 fokkal tompítja
                       a Sérült (S3/S4) próba-hátrányát)
→ (2) Hatáskezdet: +0 (néhány perc)
→ (3) Hatástartam: +0 (1 jelenet)
→ (4) Elállás:     +0 (frissen fogyasztandó)
→ (5) Forma:       +0 (főzet)
→ (6) Eredet:      +0 (közönséges gyógynövény)
→ (7) Árnyoldal:   -1 (Eszmélet (1) Bódultság)
```

```
Komplexitás: 10 → Átlagos próba
 → Biztos tudás: -
```

### ⚡ **Theriaca (általános tisztító főzet)**

```
→ Alap:             3
→ (1) Hatásfok:    +3 (+3 Helyzetfüggő módosító
                       Méregellenállás próbára)
                   +2 (további: 1 fokkal enyhíti
                       a Rosszullét (1,2) Státuszt)
→ (2) Hatáskezdet: +2 (következő körben - időben
                       beadva még számít)
→ (3) Hatástartam: +0 (1 jelenet)
→ (4) Elállás:     +3 (alkoholos tinktúra, 1-2 év)
→ (5) Forma:       +0 (ital)
→ (6) Eredet:      +0
→ (7) Árnyoldal:    0
```

```
Komplexitás: 13 → Nehéz próba
 → Biztos tudás: Vk 6 (Hatáskezdet miatt)
```

🔆 Halálos vagy specifikus méreg semlegesítéséhez továbbra is [Ellenméreg keverése](https://github.com/kaktusztea/szilankrpg/blob/master/md/147_ellenmereg_keverese.md) kell.

---

⚜️ [Méregrendszer](https://github.com/kaktusztea/szilankrpg/blob/master/md/140_meregrendszer.md)
