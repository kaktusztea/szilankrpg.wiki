# Következő lépések a fejlesztésben

→ [Hosszútávú tervek](#hossz%C3%BAt%C3%A1v%C3%BA-terv) • [Karakteralkotó ods tennivalók](TODO.ISSUE.karakteralkoto.ods)

→ [MÁGIA NEXT](NEXT.magia)

<br />

---
## [Mászás képzettség](https://github.com/kaktusztea/km100/blob/master/md/kepzettsegek.szekunder/maszas.md) 

- kidolgozni a hiányos részeket
- **Erő** Tulajdonság bevethető, mint költhető pont Mászás képzettségpróbához bónuszként
  - CSAK rontás utáni szituban
  - a mászó szituáció végéig nem térnek vissza az elköltött Erő pontok
  - `0` pontig lehet lemenni vele. Pihiben 1 jön vissza percenként.
- megállás ÉS pihenés a falon
  - akkor kell, ha rontás van
  - 2 próba kell biztos tudásból meglegyen:
    - Edzettség tulajdonságpróba (a fenti körülményektől függ)
    - Mászás képzettségpróba
  - körülményektől függ a Nehézség. Van -e kikötés valahova, rendes biztosítás, perem, amin ülni lehet.
- rontott mászás próbánál
  - Új képzettségpróba dobás, ahol Nehézségre `+3`
  - Edzettség próba: mekkora nehézségre??
- leesés szituáció
  - Akrobatika: próba legyen, vagy konstans tolja ki a magasságot, ahonnan le lehet esni?

---
## Lopakodás/rejtőzés képzettség

- [kidolgozni](TODO.ISSUE.kepzettsegek#lopakod%C3%A1srejt%C5%91z%C3%A9s)
- [utána szituációkat rá](https://github.com/kaktusztea/km100/wiki/TODO.ISSUE.szituaciok#lopakod%C3%A1srejt%C5%91z%C3%A9s-vs-%C3%A9szlel%C3%A9s)

---
## [Lovasharc](https://github.com/kaktusztea/km100/wiki/STUDY.lovasharc)

Maradék hiányzó részeket kidolgozni.

<br />

---
## [Általános fortélyok](https://github.com/kaktusztea/km100/blob/master/md/043_altalanos_fortelyok.md)

Kidolgozni a nyitott problémás fortélyokat.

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
