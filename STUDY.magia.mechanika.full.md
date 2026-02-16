# Full mágia mechanika modell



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

### Mágia keret, rekeszek

Karaktered egy keretet kap, amely meghatározza, hogy az adott **jelenetben** (egy teljes harc) hány darab, mekkora erősségű (`E`) varázslatot lőhetsz el. A jelenet a zavartalan nyugalmi pillanatig tart (mikor a `VÉ` csökkenések hatása is elmúlik). A felső `3 db` rekesz ekkor "töltődik vissza".

```
Max E:   1 db
Max E-1: 1 db
Max E-2: 1 db
1 .. (Max E-3): bármennyit
```

Példa: Vulgármágia Tradíció: `7.szint`

```
7 E:   1 db
6 E:   1 db
5 E:   1 db
1..4 E: bármennyit
```

🔆 Magasabb `E` varázslat rekeszt is felhasználhatsz alacsonyabb **E** céljára - ha valamiért ezt akarnád. Például ha már elhasználtad `6E` varázslatodat, akkor még meglevő `7E` slotodat felhasználhatod `6E` formájában is.

### 🔆 Összetett próba varázslás Erősségnél

Nagyobb, hosszabb varázslatoknál a KM előírhat összetett próbát. Példa:

```
1 db 7E
1 db 6E
+ tovább tart a varázslás
```

## Mágikus összhangok hatása Erősségre

Rekesz Erősséget módosítanak.

```
[-3; +3]
```

Példa: Tűzvarázslat
- 4-es Slotot lövök el, de 7E-vel hat (+3) vulkán mellett.
- 7-es Slotot lövök el, de 4E-vel hat (-3) tó mellett.

<br />





---
## 5. Varázslat Komplexitása

Mennyire bonyolult, összetett a mágikus változtatás.
A KM határozza meg, mint a Képzettségpróba Nehézséget.

```
## Képzettségpróba

Mágikus Arkánum szint + k10
         vs
Komplexitás (Célszám)
```

⚡ Példa
- Tűzgolyó megalkotása: alacsony Komplexitás
- Vakondnak szemet alkotni: nagyon magas Komplexitás

### Komplexitás képzettségpróba rontásánál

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
+2: Rituális

Metódus fortély foka
-1: 1.fok
+0: 2.fok
+1: 3.fok

-1: minden további Arkánum (db)
    (Magasmágia esetén minél több az
     arkánum db, annál veszélyesebb -
     intelligens démonná válhat)
```

