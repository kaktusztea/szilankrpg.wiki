# Karakteralkotó ODS file TODO

## Csinálható

-----
## Új: Összecsapás fül

Harcértékek fül:

- checkbox minden fegyver mellé: nálam van -e

Új: Összecsapás fül:

- Végső harcértékek (kék táblázat) (csak azokból, amik nálam vannak)
  - Beklikelhető az aktuálisan használt.
  - Csak a beklikkeltek legyenek kontrasztosak, hogy ne legyen zavaró a többi.
  - A többi fegyversor legyen szürke
- Kétkezes harc táblázat
- SP-ÉP táblázat
- 4 féle SFÉ értéke (csak) + Lefedettség %
- VÉ veszteség
- ÉP táblázat

---
## Vegyes

- Pajzs kézben: Legyen egy boolean 0/1 vagy checkbox, mint a "Páncél viselve".
- Unicode karakteres fortélyok vlookup-ban nem muxik (pl. Ősi kultúrák ismerete)
- [CÉ Módosítók](https://github.com/kaktusztea/szilankrpg/blob/master/md/071_tavharc_ce.md#c%C3%A9-m%C3%B3dos%C3%ADt%C3%B3k): Karakteralkotóba tegyük be ezeket is választható menübe
- BUG: Íves bónusz helye jobb vagy bal oldalon
  - `V/S` és `S/V` van a fegyvereknél. Mutatja az elsődleges/másodlagos támadási típust.
  - a bónusz helye most a második helyen van fixen
- Hárítófegyverek beszámítása
- Méreggenerátor külön fülre

<br />

---
## Várakozik külső függőségre

- Új fegyver: Sárkány ököl (Slan puszta keze) - Várakozás erre: Slan Agóra
- Mágikus összhang

<br />

---
### Good to Have

- Előny/Hátrány legördülőből: condtitional formatting a harcértékeken: más szín ha előny/hátrány be van számolva
- import pandas: `https://pandas.pydata.org/docs/reference/api/pandas.read_json.html`
- Duplikátumok ellenőrzése (képzettség, fortély) automatikusan ha kétszer is ugyanazt választottuk ki egy legördülőből
  `https://www.sbzsystems.com/general-help-issues-cat/eyresi-diplotypon-eggrafon-se-excel-me-libre-office/`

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
