# Fullos mágia mechanika modell - MODELL-1

Egy teljes modell - az egyes szeparált mágiát érintő ADR doksikban levő sok modell-darabból 1-1 (legjobbat) kiválasztva és azokból összeállítva.

## Alapelv

A **Mágia tradíció** képzettség szintje határozza meg a mágia max **Erősséget**.

A mágikus **Arkánum képzettséget** mérjük össze a varázslat **Komplexitásával** képzettségpróba formájában.

<br />

## 1. Mágia Tradíció (képzettség)

Magasmágia, Vulgármágia, stb.

<br />

---
## 2. Mágia Arkánumok (képzettségek)

Asztrálmágia, Elemi mágia, stb.

<br />

---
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

---
## 4. Varázslat Erőssége

A változtatás "energiaigényét", nagyságát szimbolizálja.

### Max Erősség

A **Mágia tradíció képzettség** szintje limitálja a mágia Erősséget.

```
Max varázslat Erősség
 = Mágia Tradíció képzettség
```

### Varázslat szükséges Erőssége

```
- vagy az adott varázslat leírásában szerepel
- vagy te számolod ki / mondod meg mekkorát
  akarsz (ha skálázható mint pl. egy tűznyíl)
- vagy a KM mond egy 1-15 közötti értéket
  a leírt kívánt hatás alapján, amit leírsz neki
```

### Mágia keret

Egy keretet kapsz, amely megadja, hogy a **jelenetben** (egy teljes harc) hány darab, mekkora erősségű varázslatot lőhetsz el. A jelenet a zavartalan nyugalmi pillanatig tart (mikor a `VÉ` csökkenések hatása is elmúlik).

```
Max E:   1 db
Max E-1: 1 db
Max E-2: 1 db
1 - (Max E-3): bármennyit
```

Példa: Vulgármágia Tradíció: `7.szint`

```
7 E:   1 db
6 E:   1 db
5 E:   1 db
1-4 E: bármennyit
```

Magasabb E varázslat slotot is felhasználhatsz alacsonyabb E céljára - ha valamiért ezt akarnád. Például már ellőtted 6E varázslatodat, akkor még meglevő 7E slotodat felhasználhatod 6E formájában is.

### 🔆Összetett próba varázslás Erősségnél

Nagyobb, hosszabb varázslatoknál a KM előírhat összetett próbát. Példa:

```
1 db 7E
1 db 6E
+ tovàbb tart a varázslás
```

### Összhangok hatása Erősségre

[Lásd itt](STUDY.magikus.komponensek.osszhangok#m%C3%A1gia-mechanik%C3%A1hoz-%C3%B6sszhangok-hat%C3%A1sa-er%C5%91ss%C3%A9gre)

- Pluszos: vulkán mellett tüzet varázsolni
- Mínuszos: tóvidéken tüzet varázsolni, Elátkozott vidéken gyógyítani

<br />

---
## 5. Varázslat Komplexitása

Mennyire bonyolult, összetett a mágikus változtatás.\
A KM határozza meg, mint a Képzettségpróba Nehézséget.

```
## Képzettségpróba

Mágikus Arkánum szint + k10
         vs
Komplexitás (Célszám)
```

### Komplexitás képzettségpróba rontásnál

Széthullik a mágia. Minél nagyobb rontás, annál nagyobb a baj.

### Módosítók Komplexitás `k10` képzettségdobásra

```
k10 dobás Előny-Hátrány skáláján eltolás
    Intervallum: [-2;+2]

-1: Spontán mágia
    Nem létezik a formula, rögtönzés.
+0: Formulából varázsolt. Ez az alap módszer.
+1: Varázskönyvből/tekercsből felolvasott

+0: Harci
+1: Nyugalmi
+2: Ceremoniális

Forma fortély foka
-1: 1.fok
+0: 2.fok
+1: 3.fok

-1: minden további Arkánum (db)
    (Magasmágia esetén minél több az
     arkánum db, annál veszélyesebb -
     intelligens démonná válik)
```

<br />

---
## ⚡ 6. Példa Erősség és Kompexitás értékekre és viszonyára

**Óriást átalakítani lepkévé**

```
Magas Erősség  (E=12)
  Sok anyag

Magas Komplexitás (K=18)
  Nagyon más a felépítésük
  → Képzettségpróba Nehézség: 18
  → Arkánum: Természetes anyagok mágiája
```

<br />

---
## ⚡ 7. Példa Arkánum és Forma viszonyára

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


### Bájital itatásával próbálkozunk a kereskedőnél

```
12   vs  7 + k10
Hátrány-1 dobással (Bájitalok Forma)
```

### Csábos tánccal próbálkozunk a kereskedőnél

```
12   vs   7 + k10
Előny+1 dobással (Szexuálmágia Forma)
```

<br />

---
## 8. Aurakiterjsztés varázsló részéről

[bővebben itt](ADR.aura#aurakiterjesztés-varázsló-részéről)

Az Auraérintéshez a varázsló kiterjeszti az Auráját és úgy éri el a célpontot.
Kiterjesztheti
- szellemkézzel
- zónában

Ekkor az aktuális Aurája gyengül. Ennek léptékeit itt találhatjuk:

```
Érintés / szemkontaktus
  szellemkéz: 0
  zóna: 0
Szoba
  szellemkéz: 0
  zóna: -3
Terem
  szellemkéz: -3
  zóna: -6
Mező
  szellemkéz: -6
  zóna: -9
Csatatér
  szellemkéz: -9
  zóna: -15
```

---
## 9. Auraérintés, mágikus akaratok összemérése (aurapárbaj)

Ha másik személy a mágia célpontja, akkor Auraérintés kell a varázslat bejuttatásához, majd Aurapárbaj, ami eldönti, kinek a mágikus akarata érvényesül.

```
Varázsló Aura   vs   Célpont Aura
```

[Tápolható az érték](ADR.aura.kiszamitasa#plusz-1-sikeres-aurafejleszt%C3%A9s-dob%C3%A1s-b%C3%B3nusza) ⭕VITA⭕

Ha a varázslóé az erősebb Aura, akkor hat a célpontra a varázslat.
