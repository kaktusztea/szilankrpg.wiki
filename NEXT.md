# Következő lépések a fejlesztésben

---
A harci és mágikus/misztikus képzettségeken túl még ezek tartoznak a Primer képzettségek alá:
- Észlelés
- Összpontosítás
- Fájdalomtűrés

Újak (?):
- Akrobatika
- Gyógyítás
- Lopakodás/Rejtőzés

---
## Primer képzettségekhez komment

Minden primer képzettség leírásába betenni, hogy Primer (linkkel), mint az [Összpontosításnál](https://github.com/kaktusztea/km100/blob/master/md/kepzettsegek/osszpontositas.md) (ott már megvan).


---
## Teszt Karakteralkotás
- Karakteralkotó v7.8 használatával
- 6, 9. szintű varázslókat csinálni (már van 3, 15)


---
## Varázslás Kezdeményezése

- [Éles anyag](https://github.com/kaktusztea/km100/blob/master/md/064_01_02_harc_menete_reszletes.md#var%C3%A1zsl%C3%A1s-kezdem%C3%A9nyez%C3%A9se)
- Kérdéses:
  - Mágia "harcmodor-sebesség": "Tradíció + Gyorsaság" - ez OK. ⭕Beírni új bekezdésbe.⭕
  - Mágia "fegyver" Sebesség értéke honnan jöjjön? Ha az Arkánumból, akkor több Arkánum használatánál mi lesz? Ha az adott Formulából, akkor legyen saját Sebesség értéke a formuláknak? (ne)


---
## Mágia célzása

→ [befejezni, beírni](STUDY.magia.celzasa)

---
## Harcmodor képzettség leírása

- [Harcmodorok](https://github.com/kaktusztea/km100/blob/master/md/kepzettsegek/harcmodorok.md) képzettség
- A [Harcrendszer fejezetéből](https://github.com/kaktusztea/km100/blob/master/md/062_01_harcertekek_elemei.md#harcmodor-k%C3%A9pzetts%C3%A9gek) bemásolni a képzettség alá (is?).

---
## Képzettségeken végigmenni és kidolgozni

- [Fájdalomtűrés](https://github.com/kaktusztea/km100/blob/master/md/kepzettsegek/fajdalomtures.md)
- [Mászás](https://github.com/kaktusztea/km100/blob/master/md/kepzettsegek/maszas.md)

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