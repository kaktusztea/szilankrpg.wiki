# Következő lépések a fejlesztésben

---
## Lovaglás, Léglovaglás képzettség

- Létrehozni a [Bónusz Hátterek](https://github.com/kaktusztea/km100/blob/master/md/042_bonusz_hatterek.md) alatt egy új Hátteret: "Lovaglás: (__hátas faj__)"
  - Ha megvan a Lovaglás/Léglovaglás, akkor ha egy eddig nem ült fajt akar megülni a karakter, akkor ha minimális időt gyakorlásra szán (1 óra), akkor ugyanúgy képes onanntól kezdve az adott állatot ugyanolyan képezttség-szinttel megülni, mint az elsődleges fajt (ló pl). Ha hirtelen üli meg, akkor a képzetlen lovas értékeivel használhatja.
- Lovas harc mint fejezet és Lovas harc mint fortély. Zavaró lehet. Átnevezni a fejezetet??

---
## Hátterek

1.) Mindegyik al-háttér alá bevezető tanács szöveg az új kreálásához.

b.) Jelenleg már 4 alfajtája van. 5. (?) típus (Háttér)

Mehet a Bónusz Hátterek alá:\
Olyan fortélyok, amik ingyen jönnek képzettségekhez, ha minimális időt gyakorlásra szán a karakter.\
pl: Lovaglás minden szárazföldi fajra jó, de amit nem próbált ki, arra bünti van.
1 óra gyakorlás után megkapja pl. az "Elefántlovas" háttér fortélyt és már nincs bünti.

---
## Harci láz - 3.fok

Ez egy Bónusz Háttér, betenni a Bónusz Hátterekbe
https://github.com/kaktusztea/km100/blob/master/md/fortelyok.harci/harci_laz.md

---
## Bevezetés

000_bevezetes.md: szinkronizálni a README-md -vel, vagy akár ki is venni belőle az azonos szöveges részt

---
## Állat testvér (Bónusz Háttér)
→ [Link](ISSUE.TODO.fortelyok#%C3%A1llat-testv%C3%A9r-b%C3%B3nusz-h%C3%A1tt%C3%A9r)

---
## nem encode-olt anchor linkek (in-document)

- python script: [ekezet_encode.py](https://github.com/kaktusztea/km100/blob/master/code/ekezet_encode.py)
- regexp még nem jó
```
grep -RE '(\#[a-z].+á[a-z].+\))'         á/é/ö/ü/ó/ő/ú/ű

(\#[a-z].+\))
```

---
## Teszt Karakteralkotás
- v7.8 használata!
- 6, 9. szintű varázslókat csinálni (már van 3, 15)


---
## Varázslás Kezdeményezése

- [Éles anyag](https://github.com/kaktusztea/km100/blob/master/md/054_01_02_harc_menete_reszletes.md#var%C3%A1zsl%C3%A1s-kezdem%C3%A9nyez%C3%A9se)
- Kérdéses:
  - Mágia "harcmodor-sebesség": "Tradíció + Gyorsaság" - ez OK. ⭕Beírni új bekezdésbe.⭕
  - Mágia "fegyver" Sebesség értéke honnan jöjjön? Ha az Arkánumból, akkor több Arkánum használatánál mi lesz? Ha az adott Formulából, akkor legyen saját Sebesség értéke a formuláknak? (ne)


---
## Mágia célzása

→ [befejezni, beírni](STUDY.magia.celzasa)

---
## Harcmodor képzettség leírása

- [Harcmodorok](https://github.com/kaktusztea/km100/blob/master/md/kepzettsegek/harcmodorok.md) képzettség
- A [Harcrendszer fejezetéből](https://github.com/kaktusztea/km100/blob/master/md/052_01_harcertekek_elemei.md#harcmodor-k%C3%A9pzetts%C3%A9gek) bemásolni a képzettség alá (is?).

---
## Segédletek frissítése
[Karakteralkotáshoz táblázatok v6.3 (PDF)](https://github.com/kaktusztea/km100/raw/master/segedlet/km100_segedlet_karakteralkotas_v6.3.pdf?raw=true)
[Tömör szabályrendszer v6.1 (PDF)](https://github.com/kaktusztea/km100/raw/master/segedlet/km100_tomor_v6.1.pdf?raw=true)

---
## Fortély tápkategóriák

- [fortély tápkategóriák (Bálint, Márk)](https://github.com/kaktusztea/km100/tree/master/archive/odt.dok/03_km100_fortelyok/tap_kategorizalas) befejezése, a két doksi kimenetétből egy táp-listát csinálni a fejlesztői wiki alá. ([STUDY: Táp kategóriák](./STUDY.Fortelyok.Tap.kategoriai))
- Az odt doksiban egy csomó már meg van jelölve színkóddal (sorok, oszlopok). Zöld, ami OK (asszem). Ezt használni, folytatni!
- [STUDY: Fortélyok táp-kategóriái](./STUDY.Fortelyok.Tap.kategoriai)

---

# Jövőbeli (eltolt) feature

A másik vonal a yaml és json formátumban való tárolás: képzettségek, fortélyok, fegyverek, karaktersablon (csak nem kalkulált értékek).
Felhasználásuk:
1. Dinamikus markdown generálás a yaml sablonokból (képzettségek, fortélyok) commit hook-ként localban, vagy manuálisan futtatva.
2. Flask+Jinja alapú karakteralkotó felület, kalkulált értékekkel együtt exportálható karakterlap formátum.

- Itt tartok: Megvan a fortely.yaml skeleton és a template is, valamint a Jinja konvertáló python script is.\
Működik a Fortélyok yaml-be konvertálása és generálása, csak nagyon lassú az egyes yaml alapú fortély file-ok elkészítése, folyton sémát is kell módosítani.\
Jelenleg ennél a fortélynál tartok: `Forgószél támadás`.