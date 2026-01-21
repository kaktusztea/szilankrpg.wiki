## Következő lépések a mágia fejlesztésben

Mi a mágiarendszer fejlesztésének menete, mik a következő lépések.

<br />

## Mágia slotok (ADR kell)

### MODELL-B1 (Márk)
```
Max E   / E-1: 1 db
Max E-2 / E-3: 2 db
Max E-4-től lefele bármennyit
```

### MODELL-B2 (Márk + Bálint egyszerűsítése)

Így egyszerűsítettem Márk modelljét - hiszen hülye lenne bárki nem a lehetséges max E-vel varázsolni.

```
Max E:   1 db
Max E-2: 2 db
Max E-4 és alatta: bármennyit
```

### MODELL-C (Bálint, egyszerűbb, egyenletesebb eloszlású)

```
Max E:   1 db
Max E-1: 1 db
Max E-2: 1 db
Max E-3 és alatta: bármennyit
```

---
## Aurafejlesztés képzettség átdolgozva

Csak kis mértékű **bónuszt** ad az Aura értékére.


```
Aura == TSz + Önuralom   ???
```

| **Aura+k10 ↓**        | **AURA bónusz** |
| --------------------- | --------------- |
| **Af Próba Nehézség** |                 |
| 3 →                   | 0               |
| 6 →                   | 0               |
| 9 →                   | 1               |
| 12 →                  | 3               |
| 15 →                  | 5               |
| 18 →                  | 7               |
| 21 →                  | 9               |
| 24 →                  | 11              |
| 27 →                  | 13              |
| 30 →                  | 15              |

<br />

---
## Aurapárbaj fogalmának bevezetése

Work és Éles doksikban.

<br />

---
## ADR-be: Összhangok hatása Erősségre

Természeti/mágikus körülmény hatása okoz ilyet.

### MODELL-A

```
[-3;+3] módosító

```

### MODELL-B
```
Arányosító szorzó
 
[ x 0.5  ...  x2 ]
```

<br />

---
## ADR-be: Összhangok hatása támadó Aura dobására Aurapárbajnál

Ez a célpont Aurája által jellemzett körülmény.

```
Előny-Hátrány skálán eltolás (k10)

-2: ⭕

-1: Friss szerelmes érzelmét elorozni

+1: frissen összetört szívű fiatal
    ficsúrt asztrálmágiával elbájolni

+2: ⭕
```

<br />

---
## Kész Bálint mágia modellnél

Minden szekcióban belinkelni az egyes ADR-t, hogy abból melyik modell került felhasználásra.

<br />

---
## Aktualizálni

Ezt a backlogot.

<br />

---
## Pszí

[Codex diszciplínák](STUDY.pszi.diszciplinak#️-codex-diszciplínái) jelentéseit beírni a táblázatba.

Rendezni a diszciplínákat.

Bálint: a Pszít szűkítsük le 2 formulára:
- Telepátia
- Telekinézis

Legyenek képzettségek és kész.
Nem is kell függeniük Aurafejlesztéstől.

<br />

---
## Pszí képzettség és "Pszi kiterjesztés" fortély

Kivezetésük az éles doksiból. Archiválás.

<br />

---
## [RAW mágia ötletek](RAW.magia)

Feldolgozni, szétszórni STUDY, ADR oldalak alá.

- Szférának, Arkánumok
- Mágiaelmélet
- Mágia alapszabályai
- Aura
- Mágia fortélyok
- Mágia Tradíciók dolgai, Tradíciók varázslatai
- Mágiaiskolák dolgai
- Általános mágia ötletek

<br />

---
## [Mágikus komponensek, összhangok](STUDY.magikus.komponensek.osszhangok)

Mágikus karmák: összevonni a Komponensek/Összhangokkal??

Jelenleg csomó különböző work doksiban vannak - egységesíteni

 Mágikus Státuszok - Összehangokkal hogy kapcsolódjon?
- varázsló jellemzői
  - lelkiállapot
  - szimpatikus viszont a célponttal
- környezet

<br />

---
## Aura

- 094 oldal:
  - átfogalmazások befejezése
  - Aurafejlesztés próba: más nevet neki? Ez legyen az Aura próba esetleg??
- Karakteralkotó: Biztos Aura: feltételes formázás a táblázatban rá egy kerettel, vagy háttér színnel. Így nem kell külön cella rá
- Aura kiterjesztése: lejön az Aura értékéből
- Aura levonás: annyi levonas rontas esetén, amennyi a kockáztatás volt . a tavolsag a biztos auratol
- Aura "leengedése". Akarattal lejjebb vihető az Aura értéke tetszőlegesen, de csak nem kényszer hatására.

<br />

---
## [ADR: varázslás Formák](STUDY.varazslas.formak)

Kidolgozni őket, kapcsolatukat az arkánumokkal

<br />

---
## [Mágikus célzás](ADR.magikus.celzas)

Befejezni, beírni. A fejezet nevét megkülönböztetni a Harcmodortól!

<br />

---
## Tradíciók, Szférák/Arkánumok, Formák, Összhangok kapcsolata

Egy egyszerű gráf ábrát csinálni a Tradíciók, Szférák/Arkánumok, Formák, Összhangok kapcsolatáról.

<br />

---
## Mágia formulák nehézség szintjei

Biztos tudás helyett próba az egyes mágia-formula szint feature-ökre:

Felskálázás próbára:

```
Próba = Biztos tudás szint +3

+2 Tulajdonság (elvi átlag mágiatudónál)
+1 (legkisebb dobás k10-en))
```

---
## Mágia Arkánum képzettségek

Leírni bennük, hogy ezek mást-mást jelentenek az egyes Tradíciók esetén, de mindegyiknél ezeket kell felvenni.

Leírni, hogy mindegyik tradíció-specifikus formulánál ott vannak az arkánum követelmények. Pl. "Természeti, Asztrál"

---
## Mágia mellékhatások, kiszámíthatatlansági tényezők

Hogy jelenjen meg a játékban?

Mi legyen a matematikai modell?

Milyen jellemzők befolyásolják?

Esetleg adott mágiatípusok randomabbak legyenek másoknál?

Arkánum-szintű randomitás?

---
## Istenek jellemzői

[link](STUDY.istenek.jellemzoi)

<br />

---
## Pap varázslatok feldolgozása

A [DRAFT varázslatokat](STUDY.varazslatok.pap) feldolgozni és felvinni a doksiba.

<br />

---
## [Elemi Mágia](https://github.com/kaktusztea/szilankrpg/blob/master/md/kepzettsegek.primer.arkanumok/elemi_magia.md) adaptálása Varázskerethez

Hogy legyen egy példa Arkánum, amivel tudunk tesztelni. Félig megvan. Rendesen átformázni.

Őselem idézése - Komplexitás
- lövedék gyorsításokat enyhíteni (3-6-9... helyett 2-4-6...).
- Áttenni a mágikus célzás alá?

<br />

---
## STUDY oldal minden Szférának, Arkánumnak / Tradíció

Megcsinálni.

<br />

---
## Metamágia formuláinak kidolgozása

[link](STUDY.magia.metamagia)

<br />

---
## TODO: Varázslatok

Végigmegyünk az ETK varázslatokon, Grimoire-on, szelektálunk, összevonunk, szintekre szétszórunk.

Első: Magasmágia - anyagmágia
- Grimoire: Ideamágia, Természetes Anyagok mágiája
- Ars Magícát is átolvasni hozzá
- Input: Codex - Titkos alkímia, Természetes Anyagok mágiája
  - szétbontani, az új [szférák/arkánumok](https://github.com/kaktusztea/szilankrpg/blob/master/md/106_magikus_szferak_arkanumok.md) struktúrába illeszteni.

<br />

---
## Defensis meditáció (CX)

- Az új mágia [szférák/arkánumok](https://github.com/kaktusztea/szilankrpg/blob/master/md/106_magikus_szferak_arkanumok.md) struktúrába?
- Lehet, hogy ezeket mágikus fortélyba tenném ki.

Formulák
- defensor aura
- aurapajzsok (mágiaiskolánként)
- auravár
- auraörvény

<br />

---
## Mágikus jelenségek és az Aura

### Légiesség

- Aurapróba
- Könnyűtől nehézig: sétálni; futni;  felvenni egy tárgyat;  átmenni egy ajtón, sebezni;  lebegni;  suhanni;  átmenni falon;  repülni;  átcsúszni padlón, menyezeten
- Harc légies ellenféllel: Aura-ellenpróba
  - `Aura+k10  vs  Légiesség ereje + k10`

<br />

---
## Buff hogyan működjön

Ne direktben harcértékeket tápoljon!

Freevo:
- "Arel pap varázsol az íjásznak sasszemet (félhomályban levonás nélkül céloz)."
- Arel pap ad a harcosnak sasszárnyat (repül a karakter, vagy legalább mondjuk 2x akkora távolságra ugrál)."
- "Noir pap varázsol rád szerencsét, azaz kapsz szerencsekockát. Egyszer tudod használni, és megduplázhatod az egyik dobásodban eldobott kockák számát."

<br />

---
## At-Will varázslat, neve

At-will neve: tudásból, biztos-tudásból, tudott, ösztön

Dobálós: **rizikó**-varázslat, kockázatos, próbás

<br />

---
## Varázslás menete

- rúnák
- mozdulatok
- komponensek
- varázsigék
- beleélés
- rítus
- összpontosítás

<br />

---
## Mágiaiskolák tanulásának menete

Ez sehol nincs leírva. Kitalálni.

- rítusok, mantrák a varázslásig eljutáshoz
  - CX: Rítus, Beleélés, Összpontosítás
- a varázsláskor levegőbe írt rúnák tanulása
- a varázsszavak tanulása, hang megváltozása varázsláskor
- manafókusz megteremtése
- összhangok (pozitív/negatív)
- manaháló működése, viselkedése
- kiszámíthatatlansági tényezők

<br />

---
## Input

- Codex Grimoire elolvasása!!
- [lfg.hu - Mozaikmágia projekt](https://lfg.hu/forum/topic/8245-mozaikmagia-projekt/)

---