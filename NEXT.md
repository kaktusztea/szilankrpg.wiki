# Következő lépések a fejlesztésben

→ [Hosszútávú tervek](#hossz%C3%BAt%C3%A1v%C3%BA-terv) • [Karakteralkotó ods tennivalók](TODO.ISSUE.karakteralkoto.ods)

→ [MÁGIA NEXT](NEXT.magia)

<br />

---
## Táp-kategóriákba rangsorolás

[Fortélyok táp-kategóriái - szabályok](ADR.fortelyok.tap.kategoriai)

[Fortélyok táp-kategóriái - táblázat](ADR.fortelyok.tap.kategoriai.tablazat)

<br />

- Legyen inkább csak `4` fokú a táposság-skála. Adaptálni a táblázatot.
- A 4 fokú fortélyokat 3 fokúvá alakítani. A `4.fokot` spéci bónuszba lehetne áttenni.
  - "Harcos elme" az egyetlen ilyen
- Az `1.` táposság szint a Szabad Fortélyok jellemzője legyen.
- Képzettségekkel is össze kéne tudni vetni a fortély fokokat?


---
## Páros harc fortély

- 3 ellenfélig nincs túlerőből adódó VÉ csökkenés
  - ez miért van? Ilyen nincs már.
- 3 ellenfél felett VÉ:-5 plusz ellenfelenként mindkét alkalmazóra
  - ez miért van? Ilyen nincs már?


Alapeset: TODO


---
## Faith point bevezetése

- Narratív erőforrás
- Esetleg Manőver Pont is ebbe olvadna bele? De ez nullázná a jól belőtt '0-4' skálát!


---
## Összpontosítás képzettség

Mire használjuk, hol?
Generalizálás.


---
## [Lovasharc](https://github.com/kaktusztea/km100/wiki/STUDY.lovasharc)

Maradék hiányzó részeket kidolgozni.

<br />

---
---
## Hosszútávú terv

- `1.` Szöveggondozás
  - Átolvasni a kész fejezeteket
- `2.` Karakteralkotás manual step-by-step
  - Honnan válassz képzettségeket, fortélyt, stb. Vagy elég a "karakteralkotás" fejezet?
- `3.` [Képzettségek](https://github.com/kaktusztea/km100/blob/master/md/031_kepzettseglista.md) kidolgozása egyenként
  - Követelmények (legyenek Tulajdonságok és enyhék)
  - Biztos tudás
  - Próbák
  - Bónuszok
  - Fortélyok (mint kiterjesztés és mint bónusz)
- `4.`[Fortélyok](https://github.com/kaktusztea/km100/blob/master/md/040_fortelyok.md)
  - hiányos fortélyok befejezése (🔺 jelölővel)
  - [ADR: Fortélyok táp-kategóriáinak](ADR.fortelyok.tap.kategoriai) meghatározása
  - [fortély tápkategóriák doksik (Bálint, Márk)](https://github.com/kaktusztea/km100/tree/master/work/fortelyok_tap_kategorizalas/) befejezése, a két doksi kimenetétből egy táp-listát csinálni a fejlesztői wiki alá. Az odt doksiban egy csomó már meg van jelölve színkóddal (sorok, oszlopok). Zöld, ami OK (asszem). Ezt használni, folytatni!
- `5.` Harcrendszer
  - [maradék problémák](TODO.ISSUE.harcrendszer) kivasalása (nincs sok)
  - ✅ [Manőverek](https://github.com/kaktusztea/km100/blob/master/md/066_00_manoverek.md) befejezése
  - [Fegyverek](https://github.com/kaktusztea/km100/blob/master/md/068_00_fegyverek.md) hiányzó értékeinek kidolgozása: már csak a lovas fegyverek vannak hátra
  - [Vértek](TODO.ISSUE.vertek.pancelok) MGT, SFÉ véglegesítése, [Pajzsok](STUDY.pajzsok.pajzshasznalat) értékeinek véglegesítése
- `6` Mágia
  - [Mágia célzás](https://github.com/kaktusztea/km100/wiki/STUDY.magikus.celzas)
  - Mágia kezdeményezés, Rizikó-dobás véglegesítése
  - Legalább 1 arkánum kidolgozása tesztelés céljából
