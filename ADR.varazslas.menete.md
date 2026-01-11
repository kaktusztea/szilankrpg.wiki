# Tervezésnapló: Varázslás menete
**2025-12-22**


1. [Auraérintés, mágikus akaratok összemérése](https://github.com/kaktusztea/szilankrpg/blob/master/md/103_aura_magia_akarata_magiaellenallas.md) (`Aura+k10  vs  Aura +k10`). Ha a támadóé az erősebb, tovább a lentiekkel. Csak ha a varázsló direkt a célpont(ok)ra varázsol.
2. **Komplexitás-próba**: [ADR: Varázslás komplexitás](ADR.formulak.komplexitasa)
3. **Erősség**, **Kimerülés**.  [ADR: Mágia Erőssége és Kimerülés](ADR.magia.erossege.es.kimerules).
    - Ezen Erősség ellen lehet majd Fürkészni, Destruálni más mágiatudók által.
    - Az **Időtartam** kitolás is ezt az értéket tolja fel.


---
## ⚜️ MODELL-A: Bálint fullos modellje

Egy teljes modell - az egyes ADR doksikban levő sok modell-darabból 1-1 (legjobbat) kiválasztva és azokból összeállítva.

A Mágia tradíció képzettség szintje határozza meg a mágia Erősséget, a komplexitást pedig az arkánum.

<br />

## 1. Mágia Tradíció (képzettség)

Magasmágia, Vulgármágia, stb.

<br />

## 2. Mágia Arkánumok (képzettségek)

Asztrálmágia, Elemi mágia, stb.

<br />

## 3. Formák (korábban "módszerek")

**Ezek 3 fokú mágikus fortélyok.**

Áldás, Átok, Bábúmágia, Bájitalok, Ceremoniális mágiák, Dalmágia, Fókuszok, emitterek, Formázás, Gyertyamágia, Jelmágia, Rúnamágia, Litánia, Rituálé, Maszkmágia, Megkötés, Rituális/Tánc mágia, Szexuálmágia, Szimpatikus mágia, Hívás/Idézés, Űzés, Írányítás, Hang, Fény

```
Előny-Hátrány skálán eltolás
Komplexitás képzettségpróbánál

1.fok: -1 
2.fok: +0
3.fok: +1
```

<br />

## 4. Mágia Erőssége

A Mágia tradíció képzettség szintje határozza meg a mágia Erősséget, a komplexitást pedig az arkánum.

A változtatás "energiaigényét", nagyságát határozza meg.

```
Max varázslat Erősség
 = Mágia Tradíció képzettség
```

```
Varázslat szükséges Erőssége
- vagy te számolod ki / mondod meg
- vagy a KM mond egy 1-15 közötti értéket
  a leírt kívánt hatás alapján,
  amit leírsz neki
```

### Keret, Kimerülés

Egy keretet kapsz, amely megadja, hogy a **jelenetben** (egy teljes harc) hány darab, mekkora erősségű varázslatot lőhetsz el.

```
Max E:   1 db
Max E-1: 2 db
Max E-2: 3 db
Max E-3: 4 db
Ez alatt bármennyit.
```

Példa: Vulgármágia Tradíció: `7.szint`

```
7 E: 1 db
6 E: 2 db
5 E: 3 db
4 E: 4 db
Ez alatt bármennyit.
```

Ha mondjuk ellőttél már `3`db `5`-ös Erősségűt, akkor ellőhetsz további `5`-ösöket is, - ha épp úgy akarod - a magasabb (`6,7`) "pool"-ok kárára is.

### 🔆Összeszett próba varázslás Erősségnél

Nagyobb, hosszabb varázslatoknál a KM előírhat összetett próbát. Példa:

```
1 db 7E
2 db 6E
+ tovàbb tart a varázslás
```

### Összhangok hatása Erősségre

```
A.) [-3;+3] módosító
B.) arányosító szorzó
    [ x 0.5  ...  x2 ]
```

**Pluszos**
- vulkán mellett tüzet varázsolni
- frissen összetört szívű fiatal ficsúrt asztrálmágiával elbájolni.

**Mínuszos**
- tóvidéken tüzet varázsolni
- Elátkozott vidéken gyógyítani
- Friss szerelmes érzelmét elorozni

<br />

---
## 5. Mágia Komplexitása

Mennyire bonyolult, összetett a mágikus változtatás.\
A KM határozza meg, mint a Képzettségpróba Nehézséget.

```
## Képzettségpróba

Mágikus Arkánum szint + k10
         vs
Komplexitás (Célszám)
```

### Módosítók Komplexitás `k10` képzettségdobásra

```
k10 dobás Előny-Hátrány skáláján eltolás
 (min, max: [-2;+2])

-1: Spontán mágia (Harci)
    Nem létezik formula rá, rögtönzés.
+0: Formulából varázsolt. Ez az alap módszer.
+1: Varázskönyvből/tekercsből felolvasott

+0: Harci
+1: Nyugalmi
+2: Ceremoniális

Forma fortély foka
-1: 1.fok
+0: 2.fok
+1: 3.fok

+1: minden további Arkánum (db)
    (Magasmágia esetén minél több az
     arkánum db, annál veszélyesebb -
     intelligens démonná válik)
```

<br />

---
## ⚡ Példa Erősség és Kompexitás értékekre és viszonyára

```
## Óriást átalakítani lepkévé

Magas Erősség  (E=12)
  Sok anyag

Magas Komplexitás (K=18) → erre próba
  Nagyon más a felépítésük

Komplexitás képzettségpróba rontásnál
  → széthullik a mágia. Minél nagyobb rontás,
    annál nagyobb a baj.
```

<br />

---
## ⚡ Példa Arkánum és Forma viszonyára

```
Arkánum
  Asztrálmágia: 7.szint

Forma
  Bájitalok:    1.fok
  Szexuálmágia: 3.fok
```

**Varázslat**: elbájolni a gazdag kereskedőt úgy, hogy azt gondolja ő akarta eleve felszedni a táncosnőt.

```
Komplexitás: 12
```

Ekkor ha bájitalt itatunk a kereskedővel a dobás:

```
7 + k10 (Hátrány-1 dobással)
```

Ha viszont csábos tánccal próbálkozunk:

```
7 + k10 (Előny+1 dobással)
```

---
