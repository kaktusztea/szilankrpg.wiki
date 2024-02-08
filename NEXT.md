# Következő lépések a fejlesztésben

---
## Varázslás Kezdeményezése 

Rendbetenni, egységesíteni:
- [KÉ táblázat](https://github.com/kaktusztea/km100/blob/d7c325f3e5cbc4da91a386a74d4a6255569220ff/md/062_02_ke_te_ve_ce.md#kezdem%C3%A9nyez%C5%91-%C3%A9rt%C3%A9k)
- [Varázslás KÉ számítása - szabályok](STUDY.magia.alapszabalyok#kezdem%C3%A9nyez%C3%A9s-var%C3%A1zsl%C3%A1skor)
- Varázslás KÉ bevezetése a szabályrendszerben. Ha lehet a standard KÉ táblázatba tenni, ha túl sok eltérés van, akkor külön
- [Kezdeményezés a Harc menete során](https://github.com/kaktusztea/km100/blob/master/md/064_01_02_harc_menete_reszletes.md#var%C3%A1zsl%C3%A1s-kezdem%C3%A9nyez%C3%A9se)
  - Utalás Varázslás KÉ-re

---
## Mágia célzása

→ [befejezni, beírni](STUDY.magia.celzasa)

---
## Többszintű képzettségek megszüntetése

→ [Link](https://github.com/kaktusztea/km100/wiki/ISSUE.TODO.kepzettsegek#t%C3%B6bbszint%C5%B1-k%C3%A9pzetts%C3%A9gek-list%C3%A1ja)

---
## Metamágia formuláinak kidolgozása

→ [link](STUDY.magia.metamagia)


---
## Harcmodor képzettség leírása

- [Harcmodorok](https://github.com/kaktusztea/km100/blob/master/md/kepzettsegek/harcmodorok.md) képzettség
- A [Harcrendszer fejezetéből](https://github.com/kaktusztea/km100/blob/master/md/062_01_harcertekek_elemei.md#harcmodor-k%C3%A9pzetts%C3%A9gek) bemásolni a képzettség alá (is?).


---
## Képzettségeken végigmenni és kidolgozni

- [Fájdalomtűrés](https://github.com/kaktusztea/km100/blob/master/md/kepzettsegek/fajdalomtures.md)
- [Mászás](https://github.com/kaktusztea/km100/blob/master/md/kepzettsegek/maszas.md)


---
## Varázslások száma egy körben (🚧 Megbeszélni 🚧)

- [Éles anyag](https://github.com/kaktusztea/km100/blob/master/md/063_03_tamadasok_szama.md#t%C3%A1mad%C3%A1sok-sz%C3%A1ma-var%C3%A1zsl%C3%A1skor)

---
## Primer képzettségek bővítése (🚧 Megbeszélni 🚧)
A harci és mágikus/misztikus képzettségeken túl még ezek tartoznak a Primer képzettségek alá:
- Észlelés
- Összpontosítás
- Fájdalomtűrés

Újak (?):
- Akrobatika
- Gyógyítás
- Lopakodás/Rejtőzés

Ha ezek is primerek, akkor a kommentet linkkel ezekhez is beírni az első sorba.

---
## Képzettségek összevonása (🚧 Megbeszélni 🚧)
- Zárnyitás, Csapdaállítás, Mechanika
- Akrobatika, Esés, Ugrás, Kötéltánc

→ [Link](https://github.com/kaktusztea/km100/wiki/ISSUE.TODO.kepzettsegek#k%C3%A9pzetts%C3%A9gek-%C3%B6sszevon%C3%A1sa)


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