## Karakteralkotó ODS file TODO 

## Csinálható

- BUG: miért a pajzshasználat 3.fokánál van a VÉ bónusz a Data fülön? Ez nem a vértviselet 3.fok bónusza...?
- BUG: Data fül: Belharc fortély hint szöveg: Lovaglásos maradt rajta
- BUG: Mf hint: még mindig 15 KP van beírva a 6 KP helyett.
- TYPO: S kategóriák TÉ levonása: "Há**rt**ány-1"
- Távharc VÉ táblázat: fegyver CÉ is legyen itt
- 4 slan képzettség - távolítsuk el őket
- Pajzshasználat `3.fok` `VÉ` bónusza számítson bele
- Vértviselet `3.fok` `VÉ` bónusza számítson bele
- A `0` szinten levő fix képzettségek neve is szürke legyen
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
- **Vértviselet MGT értékek (3) automatizálása** - Várakozás erre: [MGT Agóra](AGORA#mgt-%C3%A9s-a-fizikai-tulajdons%C3%A1g--%C3%A9s-k%C3%A9pzetts%C3%A9g-pr%C3%B3badob%C3%A1sok)
  - "Vért Viselve" mező alapján harcértékek módosítása
  - MGT Erő követelmény ellenőrzése
  - A KÉ/TÉ levonást is számolja MGT alapján
- Új fegyver: Sárkány ököl (Slan puszta keze) - Várakozás erre: Slan Agóra
- Slan bónusz sor Harci Akrobatika bónusz alá - Várakozás erre: Slan Agóra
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
