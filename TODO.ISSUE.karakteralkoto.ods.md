## Karakteralkotó ODS file

### Sürgős

❗Slan Chi harc képzettség lista: kimozgatni a Misztikus fülön a Szférák/Arkánumok alól❗


### Fontos
- Varázslás KÉ mező Harcértékek fülre
- Slan bónusz sor Harci Akrobatika bónusz alá (majd ha végleges lesz)
- Vértviselet MGT értékek (3) automatizálása
  - "Vért Viselve" mező alapján harcértékek módosítása
  - MGT Erő követelmény ellenőrzése
  - A KÉ/TÉ/VÉ levonást is számolja MGT alapján
- Belharc
  - Belharc fortély Közelharc követelménye check
  - Belharc puszta kézzel - új sor a fegyverekhez
  - Belharc páncélkesztyűvel - új sor a fegyverekhez?
- TÉ levonások sebesülésből beleszámítsanak a harcértékekbe
  - Nem tudom megállapítani, hogy melyik S kategóriában van a karakter..
- Pajzs KÉ?
- HM/Szint kalkuláció: ha változik, frissíteni ([ADR: HM](https://github.com/kaktusztea/km100/wiki/ADR.HM))
- Mágikus összhang

### Google Spreadsheet kompatibilitási hibák

- SP képlet: Távolsági fegyver, Teljes harcértékek
-  Conditional formatting: Google Spreadsheet has problems with it
  - J59 Conditional formatting (kétkezes harc max pengehossz). Nem = jel kéne.

```
  ($Harcértékek.$I$59=$Data.$S$32)
  ($Harcértékek.$I$59=$Data.$S$32)  AND ($Alapértékek.C18<$Data.S33)
```

### Good to Have
- Duplikátumok ellenőrzése (képzettség, fortély) automatikusan
https://www.sbzsystems.com/general-help-issues-cat/eyresi-diplotypon-eggrafon-se-excel-me-libre-office/
- Sans betű kiirtása


### DEBUG

- Harckeret hangoló külső adatcella (fejlesztéshez)