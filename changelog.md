**v26.11** - "[xyz](changelog)"

![](https://raw.githubusercontent.com/kaktusztea/szilankrpg/master/md/images/github.logo.small.png) [Commit diff](https://github.com/kaktusztea/szilankrpg/compare/26.03..26.06)  ⭕TODO⭕

### Szilánk

- Új: Csapat Szilánk, amit a csapat közösen használhat
- Sima Szilánk új felhasználási módja: `3 ÉP` visszaszerzése `1 Szilánkért`

### Harcrendszer

- Pengeméretek átszervezve: "Pengehátrány → Alappenge → Pengeelőny" kategóriák
- VÉ csökkentések hangolva a fenti kategóriákhoz
- Többszörös találat bónusza csökkent: `+2 SP / 5` túldobásnál
- Új fegyver: Torna kopja (lágy fa, lovagi tornákra)
- Sebzés példaharc aktualizálva új VÉ csökkentéshez
- Sebzés `VÉ` hatása mindig `-3 VÉ`
- Kezdeményezés átengedhető (Hátrasorolódás)
- Kezdeményező taktika `1:1` átváltás és max `+5 KÉ`
- MGT: 2 szekcióra bontva
  - Vértek
  - Felszerelés, Pajzsok
- Manőverek
  - Manőver átnevezés: Lábsöprés / Öklelés → Lábsöprés / Felöklelés
  - Új manőver: Áttörés
  - "Forgószél támadás" manőver: Hátülütője: az így végrehajtott támadások NEM okoznak `VÉ` csökkentést.
- Mágiatáv I,II,III,IV. hozzáigazítása távolsági fegyver kategóriákhoz

### Mágiarendszer

- Új tartalomjegyzék struktúra létrehozva
- Varázskeret teljesen mást jelent: a rekeszes rendszer fix `E` varázslatait
- Rekeszes rendszer: Erősség alapján limitálunk (max 3 rekesz, alatta korlátlan, "Szabad varázslatok") - hány erős varázslata van a karakternek

```
+Max E:   1 db
+Max E-1: 1 db
+Max E-2: 1 db
+1 ... (Max E-3): bármennyit
```

- `1 varázslat / kör` lesz, így megoldódott a "harcolok ÉS varázsolok" szituáció
- "Plusz célpont" formula, hogy a
- Aurafejlesztés → Aurahangolás Arkánum átnevezés
- Aurapárbaj aktualizálása
- Mágia akarata aktualizálva
- Mágiaellenállás aktualizálva
  - Amulettek, varázstárgyak, erkelyék hatása
  - Amelettek típusa
- Aurakiterjesztés módjai egyszerűsítve
- Aura képességei
  - Aurakiterjesztés
  - Aurabontás
  - Sötétben kinyúlás Aurával, másik Aura keresgélése
  - Varázsló Auraérzete varázslatban
- Varázslat Komplexitás módosítói
  - harci
  - nyugalmi
  - rituális
- Mágikus Metódus fortélyok 3 fokúak lettek
- Új "Kártyavetés" Metódus
- Mágiaellenállás számítás ⭕
- Mágikus komponensek, összhangok: sok formázás

### Fortélyok

- Harci Láz: bekerülés feltételei tisztázva
- Harcos Elme: Hatások teljes átalakítása (4 fokról 3 fokra csökkent és más követelmények lettek)
- Kaszabolás: a 2. fokon max `2x` körönként alkalmazható (korábban korlátlan volt)
- Gyors varázsló fortély megszűnt
- Kaszabolás: `2.fokon` max `2x` lehet alkalmazni

### Pszí

Radikálisan visszavágva és egyszerűsítve. Gyakorlatilag `3 db` fortélyra korlátozódik:
- Telekinézis (3 fok)
- Telepátia (3 fok)
- Mentálfonál fortély: Új fortély a távolsági telepátiához

### Képzettségek
- Álcázás/Álruha: Kiemelt archetípusok kedvezménye (`-3`)
- Befolyásolás: lehet auto siker/kudarc is

### Linkspector frissítés
Kivétel oldalak pattern-jei javítva/frissítve.

## Karakteralkotó v9.2.6 (erről: 9.2.2)

- Pszí használat képzettség megszűnt
- Új fortély: Pszí Telepátia
- Új fortély: Pszí Telekinézis
- Misztikus fül átstruktúrálása
- Aura bónusz megváltozott mechanika hozzáigazítása (Aurahangolás próba)
- Aura Alap mező számítása változott
- Slan képzettségek megszűntek egyelőre
- Betűtípus váltás: Noto Sans
- Minden más betűtípus eltávolítva (fájlméret a töredéke lett)
- Harcos elme: 3.fok (4 volt)
- Aktuális Aura rubrika bekerült
- Mentálfonál fortély bekerült
- Új fegyver: „Kopja, torna”
- Új fegyver oszlop: pengehossz
- szintellenőrzés: már csak a háttér lesz piros
- Új: "Harc" fül kimondottan csak Harcra a lehető legkevesebb zavaró elemmel
- Gyors varázsló fortély megszűnt
- Bugfix: Misztikus fortélyok KP számítása már nem duplán számít
