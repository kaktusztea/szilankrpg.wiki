# Következő lépések a fejlesztésben


## Lovaglás, Léglovaglás

- kifejteni az ingyenes Háttér fortélyos dolgot más állatokra

- Léglovagláshoz: "Léglovas harc" 3 fokú fortély létrehozása. Ugyanazt adja, mint a "Lovas harc".

- Lovas harc mint fejezet és Lovas harc mint fortély. Zavaró lehet. Átnevezni a fejezetet??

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
## Képzettség szint bónuszok / Titkos fortélyok

→ [Mi legyen?](https://github.com/kaktusztea/km100/wiki/ISSUE.TODO.fortelyok#titkos-fort%C3%A9lyok)


---

## Háttér fortélyokat kicsit egyértelműsíteni

Jelenleg már 4 alfajtája van. Struktúrálni.

### 4. típus (Háttér fortélyok)

Olyan fortélyok, amik ingyen jönnek képzettségekhez, ha minimális időt gyakorlásra szán a karakter.\
pl: Lovaglás minden szárazföldi fajra jó, de amit nem próbált ki, arra bünti van.
1 óra gyakorlás után megkapja pl. az "Elefántlovas" háttér fortélyt és már nincs bünti.

---
## Harcmodor képzettség leírása

- [Harcmodorok](https://github.com/kaktusztea/km100/blob/master/md/kepzettsegek/harcmodorok.md) képzettség
- A [Harcrendszer fejezetéből](https://github.com/kaktusztea/km100/blob/master/md/052_01_harcertekek_elemei.md#harcmodor-k%C3%A9pzetts%C3%A9gek) bemásolni a képzettség alá (is?).

---
## Karakter max szint meghatározása

Csinálni 12, 15. szintű karaktereket.
- Varázshasználó
- Harcos (mekkora a TÉ/VÉ-je)

Gondolatok:
- 12 előnye: mindennel osztható
- 15 előnye: a képzettség-skála is 15 fokú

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