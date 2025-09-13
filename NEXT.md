# Következő lépések a fejlesztésben

<br />

---
## [Új MGT](ADR.MGT#%EF%B8%8F-modell-b-mgt-harckeretet-cs%C3%B6kkent)

Hozzáigazítani:

- 064_03_peldaharc
- 069_05_vertviselet_fortely_bonuszai
- 069_07_pancel_peldak
- 069_06_pancel_ara: a kidolgozottság Ár egy sima, [rövidebb táblázat lett](https://github.com/kaktusztea/szilankrpg/blob/master/md/069_03_MGT.md#%C3%A1r-szorz%C3%B3). Ki lehet még így számolni az árat?

<br />

---
## Mennyi a max kétkezes harccal? `6`

- `21.TSz`
- Gyorsaság: `+5`
- Közelharc: `15.szint`
- Harckeret növelés: `3.fok`
- Harckeret: `30`
- `6 = 1+5 támadás/kör` tőrrel (Sebesség: `6`)

<br />

---
## Manőverek alkalmazása

A célszám számítása nem volt túl gördülékeny. Manőver Alap könnyebb megtalálása..?

<br />

---
## Szándékos kitérés lövés elől

Nehézségeket a doksiban: Átírni képzettségpróbára, plusz több nehézséget felsorolni még több távra

Mivel hely is kell hozzá, így ezt a Harci akrobatikába raknám át, és Akrobatika próbát dobatnék. Négy fegyver sebesség van, ez pont jó.
- Nem alkalmas tárgyak: nem kell hozzá fortély, dobhat képzettség próbát (ha nincs neki, akkor a szokásos levonással)
- Dobófegyverek: ha nincs minumum Harci akrobatika 1, akkor nem dobhat.
- Íjak: minimum 2-es fortély szükséges
- Nyílpuskák: kell a 3-as fortély hozzá

<br />

---
## Csatabárd

Vágó sebzést okoz, nem Zúzót.

Valami jobb kifejezést találni a "Zúzás" harcmodorra.

<br />

---
## Vértek

MGT hatása harcértékre.

Max tám/körre legyen hatása: **Harckeretet csökkentsen az MGT!!!** Ezt nem mérsékli a Vértviselet.

Csak Nehézvértviselet fortély legyen (lemez). Az adjon csak `TÉ` büntetést.

Harci akrobatikát csak vért nélkül lehessen? Ezzel kellően egyedi jellemző lesz.

## MGT


---
## Csatamágia célzás

[ADR.magikus.celzas](ADR.magikus.celzas.md)

### Mi legyen a Mágiatáv fegyver(ek) Sebessége?

Mi legyen?

### Melyik távharc fortélyok legyenek használhatóak?

- Képzett célzás: NEM
- Gyors lövés: ??
- Közeli lövés: ??
- Lövés reflexből
- Mozgó cél mestere
- Távoli lövés

### Probléma Szorzókkal

[Távolbahatás módja: Lövedék](https://github.com/kaktusztea/szilankrpg/blob/master/md/076_tavharc_csatamagia_eseten.md#ind%C3%ADt%C3%A1s-pontja)

→ `2.` Aurával kinyúlva máshonnan, vagy más szögből indítani

```
Szorzó nehezítés

...

+1x / 5 méter távolság ↓
  → varázstudótól távolabbi pontból
    indított lövedék
```

Ezzel nem lehet trükközni, hogy
- 15 méterre pont előre teszem az indítás pontját és alacsonyabb Célpont VÉ lesz, mintha simán lőnék?
- Ez Szorzó macerál, nem Osztót.

<br />

---
## Szabad Fortélyok db

#### MODELL-A

Most `1/TSz`. Ez nem jó.

#### MODELL-B

A "kiterjesztős képzettségek" szint összegéből jöjjön inkább valami képlettel.

Minden kiterjesztős képzettséghez kapsz `1 db` fortélyt ingyen.

<br />

---
## Fajok

- Faj template-ek létrehozása
- Faj Tradíciók (Szellemi) részei beolvasztása
- TODO: [ADR: Faj képességek](ADR.faj.kepessegek.modellezese)

<br />

---
## Karakteralkotó ods

[csinálható elemek kidolgozása](TODO.karakteralkoto.ods#csin%C3%A1lhat%C3%B3)

<br />

---
## tag feldolgozás probléma

Csak az első tag-párat dolgozza fel egy file-ban.

```
<!-- tag: md_table_tavfegyver_start -->

<!-- tag: md_table_tavfegyver_end -->
```

[Példa](https://github.com/kaktusztea/szilankrpg/blob/master/md/068_08_lofegyverek.md)

<br />

---
## code block automatic process to json

- https://github.com/kaktusztea/szilankrpg/blob/master/md/030_05_kepzettsegszintek_kp_igenye.md
  - Régi táblázat pattern
    - data/patterns/kepzettseg_kp_pattern.json
    - ezt törölni, vagy átnevezni és átírni a tartalmát, hogy passzoljon az újhoz
  - Új script és tag:
    - script: code/codeblock_to_json__kp_igeny.py
    - tag: md_codeblock_kepzettsegkp_start
    - tag: md_codeblock_kepzettsegkp_end
- https://github.com/kaktusztea/szilankrpg/blob/master/md/062_02_harcmodor_kepzettsegek_es_bonuszaik.md
  - Régi táblázat pattern
    - data/patterns/harcmodor_kepzettseg_bonuszok_pattern.json
    - ezt törölni, vagy átnevezni és átírni a tartalmát, hogy passzoljon az újhoz
  - Új script és tag:
    - Ezt is a codeblock_to_json__kp_igeny.py scriptre konvertálni
    - tag: md_codeblock_harcmodor_kepzettseg_bonuszok_start
    - tag: md_codeblock_harcmodor_kepzettseg_bonuszok_end
