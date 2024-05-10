## Karakteralkotó ODS file

- Aura alap: `Tsz + Önuralom`
- AuraErő táblázat
- Hátterek fok és SzP tördelése nagyon félreérthető
- Hátterek táblázat átalakít
  - A Típus tartalmától függő source lista
- Kalligrafia (ékezet hiány)
- Pszí alkalmazás foka: dropdown (1-4)
- Kétkezes Harcnál: "HM Sebesség" --átnevez-- "Harckeret"
- Kidolgozottság: 0,5 -5 (nem 1 - 5), dropdown
- Hátterek Fok oszlop allign center
- Primer fortélyok neve: "Harci fortélyok"
- Vértviselet MGT értékek (3) automatizálása, "Vért Viselve" mező alapján harcértékek módosítása
  - MGT Erő követelmény ellenőrzése
  - A KÉ/TÉ/VÉ levonást is számolja MGT alapján
- Nyelvismeret listába
  - Harci/Klán nyelvek
  - Speciális nyelvek, például ide tartozik a Kendőnyelv ismerete is

- Manőverek legördülőből
  - Képlet: RANGE függvény használata (max fok listához)
- Sok beágyazott IF helyett `ISBLANK()` használata
- Fegyverek SP mezőjében a képlet egyszerűsítése
- Manőverek bónusza: automatikusan (fok x 2)? Vagy van, amelyik nem ad?
- Belharc
  - általános lett! Nem fegyverfüggő már!
  - Belharc fortély Közelharc követelménye check
  - Belharc puszta kézzel - új sor a fegyverekhez
  - Belharc páncélkesztyűvel - új sor a fegyverekhez?
- TÉ levonások beleszámítsanak a harcértékekbe
  - Nem tudom megállapítani, hogy melyik S kategóriában van a karakter..
- Pajzs KÉ?
- Varázslás KÉ külön
- Duplikátumok ellenőrzése (képzettség, fortély)
https://www.sbzsystems.com/general-help-issues-cat/eyresi-diplotypon-eggrafon-se-excel-me-libre-office/
- Sans betű kiirtása
