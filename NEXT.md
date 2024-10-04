# Következő lépések a fejlesztésben

→ [Hosszútávú tervek](#hossz%C3%BAt%C3%A1v%C3%BA-terv) • [Karakteralkotó ods tennivalók](TODO.ISSUE.karakteralkoto.ods)

→ [MÁGIA NEXT](STUDY.magia.next)

---
## [Manőverek](https://github.com/kaktusztea/km100/blob/master/md/065_00_manoverek.md)

### 1. ADR
[ADR: Manőverek](ADR.manoverek) - Beformázni a tartalmát a template-be. Plusz a végleges modellt is beírni "MODELL-A"-ként.

### 2. Gáncsolás manőver
Gáncsolás manővert az Általános manőverek közé is betenni (linkkel). Nehézség más.

Esetleg más néven (Buktatás?)

### 3. Ez a kettőt átstruktúrálni
- https://github.com/kaktusztea/km100/blob/master/md/065_01_manover_szabalyok.md
- https://github.com/kaktusztea/km100/blob/master/md/065_02_manover_vegbevitele.md

[Pontok fejezet](https://github.com/kaktusztea/km100/blob/master/md/017_00_pontok.md)
- innen átemelni Manőverek alá a Manőver Keretet és ide csak link rájuk
- Manőver Alap - ezt is belinkelni ide

### 4. Manőver Pont

Megtartani, vagy kiiratni és inkább így hivatkozni rá: "Manőver Keret"-ből költeni.

### 5. Manővereket átnézni

Ami hiányos befejezni.

### 6. Nyitott problémák

[TODO.ISSUE.manoverek](TODO.ISSUE.manoverek)

### 7.

A Manővereket az ingame segédletbe beírni.

---
## [Kijelölt testrészre támadás taktika vs Területre/Pontra támadás manőver](https://github.com/kaktusztea/km100/wiki/TODO.ISSUE.harcrendszer#kijel%C3%B6lt-testr%C3%A9szre-t%C3%A1mad%C3%A1s-taktika-vs-ter%C3%BCletrepontra-t%C3%A1mad%C3%A1s-man%C5%91ver)

Kivasalni.

---
## Felvehető HM / szint

Van 4 modell, ezek közül választani: [HM ADR](https://github.com/kaktusztea/km100/wiki/ADR.HM)

---
## Belharci szituáció

[probléma lista](TODO.ISSUE.harcrendszer#belharci-szitu%C3%A1ci%C3%B3)

---
## Új (Slan) harci képzettségek létrehozása

Lásd: [Slan study](STUDY.slan#slan-chi-harc)
- Chi harc: Aranyharang (slan iskola/arkánum)
- Chi harc: Belső Idő (slan iskola/arkánum)
- Chi harc: Kiáltás (slan iskola/arkánum)
- Chi harc: Sárkány ébredése (slan iskola/arkánum)

---
## [Harci taktikák](https://github.com/kaktusztea/km100/blob/master/md/064_02_harci_taktikak.md)

- A táblázatban a nevek legyenek anchor linkek. Nem néz ki hülyén?
- [Kijelölt testrészra támadás taktika vs Területre/Pontra támadás manőver](https://github.com/kaktusztea/km100/wiki/TODO.ISSUE.harcrendszer#kijel%C3%B6lt-testr%C3%A9szra-t%C3%A1mad%C3%A1s-taktika-vs-ter%C3%BCletrepontra-t%C3%A1mad%C3%A1s-man%C5%91ver)

---
## Képzettség template átalakítása

A heading egyel kijjebb lesz.

---
## Harci fortélyokon végigmenni

→ [Link](https://github.com/kaktusztea/km100/blob/master/md/042_harci_fortelyok.md)\
→ Csinálni a [TODO/ISSUE](https://github.com/kaktusztea/km100/wiki/TODO.ISSUE.fortelyok) alá mindegyik nyitott fortélynak egy rekordot.

---
## [Lovasharc](https://github.com/kaktusztea/km100/wiki/STUDY.lovasharc)

Maradék hiányzó részt kidolgozni.


<br />
<br />

---
---
## Hosszútávú terv

- `00.` Szöveggondozás
  - Átolvasni a kész fejezeteket
- `01.` Karakteralkotás manual step-by-step
  - Honnan válassz képzettségeket, fortélyt, stb. Vagy elég a "karakteralkotás" fejezet?
- `1.` [Képzettségek](https://github.com/kaktusztea/km100/blob/master/md/021_kepzettseglista.md) kidolgozása egyenként
  - Követelmények (legyenek Tulajdonságok és enyhék)
  - Biztos tudás
  - Próbák
  - Szabad hátterek (mint kiterjesztés)
  - Fortélyok (mint kiterjesztés és mint bónusz)
- `2.`[Fortélyok](https://github.com/kaktusztea/km100/blob/master/md/030_fortelyok.md)
  - hiányos fortélyok befejezése (🔺 jelölővel)
  - [STUDY: Fortélyok táp-kategóriái](STUDY.Fortelyok.Tap.kategoriai) meghatározása
  - [fortély tápkategóriák (Bálint, Márk)](https://github.com/kaktusztea/km100/tree/master/work/fortelyok_tap_kategorizalas/) befejezése, a két doksi kimenetétből egy táp-listát csinálni a fejlesztői wiki alá. Az odt doksiban egy csomó már meg van jelölve színkóddal (sorok, oszlopok). Zöld, ami OK (asszem). Ezt használni, folytatni!
- `3.` Harcrendszer
  - [maradék problémák](TODO.ISSUE.harcrendszer) kivasalása (nincs sok)
  - [Manőverek](https://github.com/kaktusztea/km100/blob/master/md/065_05_manoverek.md) befejezése (nincs sok)
  - [Fegyverek](https://github.com/kaktusztea/km100/blob/master/md/067_fegyverek.md) hiányzó értékeinek kidolgozása
  - [Vértek](TODO.ISSUE.vertek.pancelok) MGT, SFÉ véglegesítése, [Pajzsok](STUDY.pajzsok.pajzshasznalat) értékeinek véglegesítése
- `4` Mágia
  - [Mágiarendszer szférák, iskolák (arkánumok)](STUDY.magia.szferak.iskolak) véglegesítése
  - Mágia célzás, kezdeményezés, Rizikó-dobás véglegesítése
  - Legalább 1 arkánum kidolgozása tesztelés céljából
