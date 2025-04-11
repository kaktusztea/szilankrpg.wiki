## Karakteralkotó ODS file

### Fontos

- Szabad Fortélyokból → Harci fortélyokba. Átnevezések!!!
  - Taktika: Fejvadászok vezetése
  - Taktika: Íjász
  - Taktika: Nehézlovas
  - Taktika: Testőrség
  - Taktika: Útonállás, rajtaütés
- Átnevezett fortély
  - Parancsnok → Taktika: Parancsnok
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
- Pajzs KÉ?
- Távharc KÉ-be Önuralom VAGY Erő számít. Most csak Önuralom fixen. [Bővebben](TODO.ISSUE.tavharc#c%C3%A9-sz%C3%A1m%C3%ADt%C3%A1sa-%C3%B6nuralom--er%C5%91-besz%C3%A1m%C3%ADt%C3%A1sa)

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
