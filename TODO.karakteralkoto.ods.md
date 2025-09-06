## Karakteralkotó ODS file TODO 

## Csinálható

- `KÉ` egységesítése
  - fegyver választóból, Teljes harcérték táblázatból KÉ oszlop eltűntetése
  - fegyver táblázatokból KÉ oszlop eltűntetése
  - `KÉ` érték kiemelt helyre
- `CÉ` Módosítók: Karakteralkotóba tegyük be ezeket is választható menübe
- A `0` szinten levő fix képzettségek neve is szürke legyen
- Vértviselet fortély: Erő követelmény ellenőrzése
- **Akt MGT** hatása (`E76`)
  - "MGT full" érték automatikus számítása
  - "Akt MGT" alapján (`3 MGT → -1 TÉ`) ("Vért Viselve" boolean mező check)
- Íves bónusz helye jobb vagy bal oldalon
  - `V/S` és `S/V` van a fegyvereknél. Mutatja az elsődleges/másodlagos támadási típust.
  - a bónusz helye most a második helyen van fixen
- Hárítófegyverek beszámítása

### Várakozik külső függőségre

- [Mágikus célzás](STUDY.magikus.celzas)
  - Távharc fegyverek közé: Mágikus lövedék I, II, III ?? Vagy Villám? - mint fegyverek
  - Tudni kéne a CÉ meghatározást, Osztót.
  - Belekalkulálni: Mágikus lövedék gyorsítása
  - Belekalkulálni: Mágikus lövész
- Új fegyver: Sárkány ököl (Slan puszta keze) - Várakozás erre: Slan Agóra
- Mágikus összhang

<br />

---
### Good to Have

- [import pandas](https://pandas.pydata.org/docs/reference/api/pandas.read_json.html)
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
