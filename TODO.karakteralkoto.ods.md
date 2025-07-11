## Karakteralkotó ODS file TODO 

### Sürgős

🚧work🚧

- Új harcmodor: Ostorharc
- többször felvehető fortélyokat hogy kezeljük, hova írjuk be az egyedi infót?
- probléma: Több sorba szedett fegyverek közös MF!!!
   - a.) `count("1K")`. Ezt levonni a `sum(mf)`-ből
   - b.) új oszlop: beszámít az MF mező? (0,1)
   - c.) legyen olyan érték a [0,1,2] fok mellett, hogy [91, 92, 93]?
- [Pajzshasznalat](https://github.com/kaktusztea/szilankrpg/blob/master/md/fortelyok.harci/pajzshasznalat.md) fortély
  - lett egy 3. fok (adattábla frissít)
  - Pajzshasználat 3. fok: VÉ:+5
  - TÉ levonások hozzaigazitása
- [Fegyvertáblázat](https://github.com/kaktusztea/szilankrpg/blob/master/md/068_00_fegyverek.md) módositasok hozzaigazitása
 - Alabárdot 2 sorba szedni (S/V és Z)
- [Pajzs fegyvertáblázat](https://github.com/kaktusztea/szilankrpg/blob/master/md/068_09_pajzs_fegyverek.md) értékek hozzaigazitása
- Slan csillag átnevezve → Dobócsillag
- Íves: nem csak boolean. `+2SP/fok`. Van `2`-es érték is.

### Fontos
- Teljes harcértékek: `KÉ, TÉ/CÉ, VÉ/Osztó` mezők work cellákra bontása
- `4` új sort a Fegyverek fülre: alap harcértékek / Harcmodor - fegyver nélkül
- Státuszok mezők: dropdown lista, free text oszlop mellé, honnan jött, mit okoz
- Új sor: lovas harcértékek
- Felszerelés keret túllépés MGT számítás
- **Vértviselet MGT értékek (3) automatizálása**
  - "Vért Viselve" mező alapján harcértékek módosítása
  - MGT Erő követelmény ellenőrzése
  - A KÉ/TÉ levonást is számolja MGT alapján
- Új fegyver: Sárkány ököl (Slan puszta keze)
- Varázslás KÉ mező Harcértékek fülre
- Belharc
  - Belharc fortély Közelharc követelménye check
  - Belharc puszta kézzel - új sor a fegyverekhez
  - Belharc páncélkesztyűvel - új sor a fegyverekhez?

<br />

---
### Várakozik külső függőségre

- Slan bónusz sor Harci Akrobatika bónusz alá (majd ha végleges lesz)
- Mágikus összhang

<br />

---
### Good to Have

- TÉ levonások sebesülésből beleszámítsanak a harcértékekbe
  - Nem tudom megállapítani, hogy melyik S kategóriában van a karakter..
- Duplikátumok ellenőrzése (képzettség, fortély) automatikusan
https://www.sbzsystems.com/general-help-issues-cat/eyresi-diplotypon-eggrafon-se-excel-me-libre-office/
- Sans betű kiirtása

<br />

---
### Google Spreadsheet kompatibilitási hibák

- SP képlet: Távolsági fegyver, Teljes harcértékek
-  Conditional formatting: Google Spreadsheet has problems with it
  - J59 Conditional formatting (kétkezes harc max pengehossz). Nem = jel kéne.

```
  ($Harcértékek.$I$59=$Data.$S$32)
  ($Harcértékek.$I$59=$Data.$S$32)  AND ($Alapértékek.C18<$Data.S33)
```
---
### DEBUG

- Harckeret hangoló külső adatcella (fejlesztéshez)

---
### Interaktív
- szakítunk a statikus, "nyomtatható" modellel
- Legyen interaktív, lehessen ki/bekapcsolni status-okat
- Sebesüles TÉ büntiket beleszámolni a harcértékekebe
- Előny/Hátrány legördülőből
  - condtitional formatting a harcértékeken: más szín ha előny/hátrány be van számolva
- kockadobás mechanizmust beépíteni
