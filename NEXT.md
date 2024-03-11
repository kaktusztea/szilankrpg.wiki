# Következő lépések a fejlesztésben

## Hosszútávú terv
- `1.` [Képzettségek](https://github.com/kaktusztea/km100/blob/master/md/021_kepzettseglista.md) kidolgozása egyenként
  - Követelmények (legyenek Tulajdonságok és enyhék)
  - Biztos tudás
  - Próbák
  - Bónusz hátterek
- `2.`[Fortélyok](https://github.com/kaktusztea/km100/blob/master/md/030_fortelyok.md)
  - hiányos fortélyok befejezése (🔺 jelölővel)
  - [Fortély táp-kategóriák](#fort%C3%A9ly-t%C3%A1pkateg%C3%B3ri%C3%A1k) meghatározása
- `3.` Harcrendszer
  - [maradék problémák](TODO.ISSUE.harcrendszer) kivasalása (nincs sok)
  - [Manőverek](https://github.com/kaktusztea/km100/blob/master/md/065_05_manoverek.md) befejezése (nincs sok)
  - [Fegyverek](https://github.com/kaktusztea/km100/blob/master/md/067_fegyverek.md) hiányzó értékeinek kidolgozása
  - [Vértek](TODO.ISSUE.vertek.pancelok) MGT, SFÉ véglegesítése, [Pajzsok](STUDY.pajzsok.pajzshasznalat) értékeinek véglegesítése
- `4` Mágia
  - [Mágiarendszer szférák, iskolák (arkánumok)](STUDY.magia.szferak.iskolak) véglegesítése
  - Mágia célzás, kezdeményezés, Rizikó-dobás véglegesítése
  - Legalább 1 arkánum kidolgozása tesztelés céljából

<br />

---
---
## Képzettségekhez jelölő

Unicode karaktert találni annak jelölésére, hogy az adott képzettséget többször is fel lehet venni.

❎ 🔷

---
## Lovaglás képzettség 

A [Lovaglás](https://github.com/kaktusztea/km100/blob/master/md/kepzettsegek/lovaglas.md) képzettség "próbák" szekciója alatt még Léglovaglás részek vannak!

---
## Mágia todos, raw rendszerezni ezek alá

- Mágiaelmélet
- Mágia alapszabályai
- Aura
- Mágia fortélyok
- Mágia Tradíciók dolgai
- Mágiaiskolák dolgai
- Általános mágia ötletek

---
## Mágia célzása

→ [befejezni, beírni](STUDY.magia.celzasa)

---
## Halmazos képzettségek megszüntetése

→ [Link](TODO.ISSUE.kepzettsegek#halmazos-k%C3%A9pzetts%C3%A9gek-list%C3%A1ja)

---
## Manőverek

Átnézni őket, ami hiányos befejezni. Nyitott problémák:

→ [Link](https://github.com/kaktusztea/km100/wiki/TODO.ISSUE.manoverek)

---
## Karakteralkotás manual step-by-step.

Honnan válassz képzettségeket, fortélyt, stb. Vagy elég a "karakteralkotás" fejezet?

---
## Képzettségeken végigmenni és kidolgozni

- [Fájdalomtűrés](https://github.com/kaktusztea/km100/blob/master/md/kepzettsegek/fajdalomtures.md)
- [Mászás](https://github.com/kaktusztea/km100/blob/master/md/kepzettsegek/maszas.md)

---
## Metamágia formuláinak kidolgozása

→ [link](STUDY.magia.metamagia)

---
## Fortély tápkategóriák

- [fortély tápkategóriák (Bálint, Márk)](https://github.com/kaktusztea/km100/tree/master/archive/odt.dok/03_km100_fortelyok/tap_kategorizalas) befejezése, a két doksi kimenetétből egy táp-listát csinálni a fejlesztői wiki alá. ([STUDY: Táp kategóriák](./STUDY.Fortelyok.Tap.kategoriai))
- Az odt doksiban egy csomó már meg van jelölve színkóddal (sorok, oszlopok). Zöld, ami OK (asszem). Ezt használni, folytatni!
- [STUDY: Fortélyok táp-kategóriái](./STUDY.Fortelyok.Tap.kategoriai)

---
## nem encode-olt anchor linkek (in-document)

- python script: [ekezet_encode.py](https://github.com/kaktusztea/km100/blob/master/code/ekezet_encode.py)
- regexp még nem jó
```
grep -RE '(\#[a-z].+á[a-z].+\))'         á/é/ö/ü/ó/ő/ú/ű

(\#[a-z].+\))
```

---
# Jövőbeli (eltolt) feature

A másik vonal a yaml és json formátumban való tárolás: képzettségek, fortélyok, fegyverek, karaktersablon (csak nem kalkulált értékek).
Felhasználásuk:
1. Dinamikus markdown generálás a yaml sablonokból (képzettségek, fortélyok) commit hook-ként localban, vagy manuálisan futtatva.
2. Flask+Jinja alapú karakteralkotó felület, kalkulált értékekkel együtt exportálható karakterlap formátum.

- Itt tartok: Megvan a fortely.yaml skeleton és a template is, valamint a Jinja konvertáló python script is.\
Működik a Fortélyok yaml-be konvertálása és generálása, csak nagyon lassú az egyes yaml alapú fortély file-ok elkészítése, folyton sémát is kell módosítani.\
Jelenleg ennél a fortélynál tartok: `Forgószél támadás`.

## Manifestos - elolvasni

### OSR gaming
https://drive.google.com/file/d/1NSchdyNRE-7L-ujmJ-r7JuDkqsgNQIJP/view?usp=sharing

### Principia Apocrypha
https://drive.google.com/file/d/1aMYKImjTJYW9fgu_xzeuagBDxsI59eFM/view?usp=sharing