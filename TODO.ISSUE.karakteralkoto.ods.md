## Karakteralkotó ODS file

- Vértviselet MGT értékek (3) automatizálása
  - "Vért Viselve" mező alapján harcértékek módosítása
  - MGT Erő követelmény ellenőrzése
  - A KÉ/TÉ/VÉ levonást is számolja MGT alapján
- Átrendezni a karakteralkotót:
  - Képzettségek (+Tulajdonságok) - összes képzettség hardcode-olva
  - Fortélyok - összes fortély hardcode-olva (de vannak többször felvehetőek!!), Mf statisztika itt legyen
  - Harcértékek - Manővereket át ide
- Ha a képzettség értéke 0, akkor szörkébb legyen a szám (Conditional formatting)
- Manőverek
  - Először a csoportosítást megbeszélni (belharcos, nem fejleszthető, fejleszthető)
  - legördülőből: Képlet: RANGE függvény használata (max fok listához)
  - Manőverek bónusza: automatikusan (fok x 2)? Vagy van, amelyik nem ad?
- Képletek
  - Sok beágyazott IF helyett `ISBLANK()` és `IFNA()`használata
  - Fegyverek SP mezőjében a képlet egyszerűsítése
- Belharc
  - általános lett! Nem fegyverfüggő már!
  - Belharc fortély Közelharc követelménye check
  - Belharc puszta kézzel - új sor a fegyverekhez
  - Belharc páncélkesztyűvel - új sor a fegyverekhez?
- TÉ levonások sebesülésből beleszámítsanak a harcértékekbe
  - Nem tudom megállapítani, hogy melyik S kategóriában van a karakter..
- Pajzs KÉ?
- Varázslás KÉ külön
- Duplikátumok ellenőrzése (képzettség, fortély)
https://www.sbzsystems.com/general-help-issues-cat/eyresi-diplotypon-eggrafon-se-excel-me-libre-office/
- Sans betű kiirtása
