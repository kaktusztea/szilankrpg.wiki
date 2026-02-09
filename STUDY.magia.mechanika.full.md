# Full mágia mechanika modell

Egy teljes modell - az egyes szeparált mágiát érintő ADR doksikban levő sok modell-darabból 1-1 (legjobbat) kiválasztva és azokból összeállítva. Bármikor változhat, ez egy "bleeding-edge" munkamodell, amit folyamatosan gyúrunk.

<br />

⭕TODO: összevonni a 3 tartalomjegyzéket!!
## Tartalomjegyzék 1

- `1.` Mágia Tradíció (képzettség)
- `2.` Mágia Arkánumok (képzettségek)
- `3.` Metódusok
- `4.` Varázslat Erőssége
- `5.` Varázslat Komplexitása
- `6.` Példa Erősség és Kompexitás értékeire és viszonyára
- `7.` Példa Arkánum és Metódus viszonyára
- `8.` Aurakiterjesztés varázsló részéről
- `9.` Auraérintés, Aurapárbaj (mágikus akaratok összemérése)


## Tartalomjegyzék 2

- Mágia alapszabályok
  - Tradíciók ([STUDY: jellemzők](STUDY.magia.tradiciok.jellemzoi); [ADR: működésük](ADR.magia.tradiciok.mukodese))
  - Mágikus Szférák és Arkánumaik ([Éles](https://github.com/kaktusztea/szilankrpg/blob/master/md/106_magikus_szferak_arkanumok.md); [ADR](ADR.magia.arkanumok.mukodese))
  - Varázslások száma ([ADR](ADR.varazslatok.szama.per.kor))
  - Új: Varázslat Erőssége ([ADR: Erősség](ADR.magia.erossege); [ADR: Kimerülés](ADR.magia.erosseg.tulvallalasos.kimerules.modell))
  - Új: Varázslat Komplexitása ([ADR](ADR.formulak.komplexitasa)) (⭕dupla-1)
  - Példa Erősség és Kompexitás értékeire és viszonyára
  - Példa Arkánum és Metódus viszonyára
- Aura ([ADR](ADR.aura))
  - Aura számítása, Mágiaellenállás ([ADR](ADR.aura.szamitasa.magiaellenallas))
  - [Aurapárbaj módosítói](ADR.auraparbaj.modositoi)
  - Aura képességei ([STUDY](STUDY.magia.aura.kepessegei))
  - Aurakiterjesztés, Varázslók hatótávja ([ADR](ADR.aura.kiterjesztes))
- Mágia metódusok ([STUDY](STUDY.magia.metodusok))
- Mágikus komponensek, összhangok ([Éles](https://github.com/kaktusztea/szilankrpg/blob/master/md/105_magikus_komponensek_osszhangok.md);  [STUDY](STUDY.magikus.komponensek.osszhangok))
- Mágikus Hatások, Státuszok ([STUDY](STUDY.magikus.hatasok.statuszok))
- Varázslás menete ([ADR](ADR.varazslas.menete))
  - Auraérintés, Aurapárbaj (⭕TODO⭕dupla-1)
  - Erősség meghatározása, rekesz felhasználása
  - Komplexitás-próba (opcionális) ([ADR](ADR.formulak.komplexitasa)) (⭕dupla-2)

<br />

## Tartalomjegyzék 3
### 1. **Karakteralkotás**

        - [ADR: Mágia Tradíciók működése](ADR.magia.tradiciok.mukodese)
        - [ADR: Mágia Arkánumok működése](ADR.magia.arkanumok.mukodese)
- [STUDY: Misztikus Fortélyok](STUDY.misztikus.fortelyok)

### 2. [ADR: Varázslás menete, Komplexitás próbák](ADR.varazslas.menete)

- [ADR: Aura főoldal](ADR.aura)
  - [STUDY: Aura képessegei](STUDY.magia.aura.kepessegei) (egyedi kérdések, problémák)
  - [ADR: Aurapárbaj módosítói](ADR.auraparbaj.modositoi)
  - [ADR: Aura kiterjesztés varázsló részéről](ADR.aura.kiterjesztes)
  - [ADR: Aura értékének kiszámítási modelljei](ADR.aura.szamitasa.magiaellenallas)
- [ADR: Formulák komplexitása](ADR.formulak.komplexitasa)
- [ADR: Mágia Erőssége](ADR.magia.erossege)
- [ADR: Mágia Erősség túlvállalásos kimerülés modell](ADR.magia.erosseg.tulvallalasos.kimerules.modell)
- [ADR: Varázslatok száma / kör](ADR.varazslatok.szama.per.kor)
- [ADR: Mágia időtartam kitolása](ADR.magia.idotartam.kitolasa)
- [ADR: Mágia sebzése](ADR.magia.sebzese)

### 3. [STUDY: Mágikus Hatások, Státuszok](STUDY.magikus.hatasok.statuszok)

<br /><br />

---
---
## Alapelv

A **Mágia tradíció** képzettség szintje határozza meg a mágia max **Erősséget**.

A mágikus **Arkánum képzettséget** mérjük össze a varázslat **Komplexitásával** képzettségpróba formájában.

<br />

## 1. Mágia Tradíció (képzettség)

Magasmágia, Vulgármágia, Ordani Tűzmágia, Bárdmágia, Illuzionista, Természeti mágia, Sámánmágia, Drágakőmágia

<br />

---
## 2. Mágikus Szférák és Arkánumok

Ezek mint misztikus, primer Képzettségek.

Anyag szféra
- Elemi mágia
- Természetes anyagok mágiája

Lélek szféra
- Asztrálmágia
- Mentálmágia

Jelenségek szféra
- Illúziók
- Természeti jelenségek

Téridő szféra
- Időmágia
- Térmágia

Életerő szféra
- Életerő Manipulálása
- Nekromancia

Idézés szféra
- Belső síkok lényeinek idézése
- Külső síkok lényeinek idézése

Sors szféra
- Sors Érzékelés
- Sors Befolyásolás

Mágia Szféra
- Aura arkánum, amely azonos az - Aurahangolás képzettséggel
- Metamágia arkánum

Titkos (Teremtés) Szféra
- Élet Princípiumának a megteremtése. Élőlény megteremtése.
- Lélekcsíra megteremtése: csak az istenek rendelkeznek vele, halandó nem ismerheti. Halhatatlan.

<br />

---
## 3. Metódusok

**Ezek 3 fokú mágikus fortélyok.**

Áldás, Átok, Bábúmágia, Bájitalok, Ceremoniális mágiák, Dalmágia, Fókuszok, Emitterek, Formázás, Gyertyamágia, Jelmágia, Rúnamágia, Litánia, Rituálé, Maszkmágia, Megkötés, Rituális/Tánc mágia, Szexuálmágia, Szimpatikus mágia, Hívás/Idézés, Űzés, Írányítás, Hang, Fény

Amennyiben nem biztos tudásból varázsolsz, hanem kockázatot vállalsz Komplexitás próbát dobnál, akkor a `k10` dobásra Előny-Hátrány hatást gyakorol az éppen használt Metódus fortély foka.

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

<br />

---
## ⚡ 6. Példa Erősség és Kompexitás értékeire és viszonyára

**Óriást átalakítani lepkévé**

```
Magas Erősség  (E=12)
  Sok anyag

Magas Komplexitás (K=18)
  Nagyon más a felépítésük
  → Arkánum: Természetes anyagok mágiája
  → Képzettségpróba Nehézség: 18
```

<br />

---
## ⚡ 7. Példa Arkánum és Metódus viszonyára

```
Arkánum
  Asztrálmágia: 7.szint

Metódus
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
Hátrány-1 dobással (Bájitalok Metódus)

Itt nem lesz Aurapárbaj, hiszen nincs
  Auraérintés a varázslat során.
```

### Csábos tánccal próbálkozunk a kereskedőnél

```
12   vs   7 + k10
Előny+1 dobással (Szexuálmágia Metódus)

Auraérintés és Aurapárbaj szükséges.
```

<br />

---
## 8. Auraérintés, Aurapárbaj, Mágiaellenállás

A mágikus akaratok összemérése történik.

Ha másik személy a mágia célpontja, akkor a varázslat bejuttatásához sorban ezekre van szükség:
- Auraérintés
- Aurapárbaj: eldönti, kinek a mágikus akarata érvényesül.

```
Aura alap
  2x (TSz + Önuralom)
```

```
Varázsló         Célpont
 akarata    vs    Mágiaellenállás

Aura Alap        Aura alap
+ összhangok     + összhangok
+ extrák         + extrák
+ k20            + 10
```

Ha a varázslóé az erősebb aktuális Aura, akkor hat a célpontra a varázslat.

<br />

---
## 9. Aurakiterjesztés varázsló részéről

→ [MODELL-A](ADR.aura.kiterjesztes)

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

