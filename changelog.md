v26.51 - "[changelog](changelog)"

![](https://raw.githubusercontent.com/kaktusztea/szilankrpg/master/md/images/github.logo.small.png) [Commit diff](https://github.com/kaktusztea/szilankrpg/compare/26.49..26.51)

---
## [Szabályrendszer](https://github.com/kaktusztea/szilankrpg/blob/master/md/szabalyrendszer.md)

### [Fegyverek, fegyver-extrák](https://github.com/kaktusztea/szilankrpg/blob/master/md/068_00_fegyverek.md)

- A [Fegyver-extrák](https://github.com/kaktusztea/szilankrpg/blob/master/md/068_01_03_fegyver_extrak.md) **pozitív, negatív és semleges** csoportokba rendezve (a tulajdonos szempontjából).
- Minden extra **súlyértéket (táp)** kapott: a fegyverek erőssége így átlátható és összevethető, a fegyverlistában látszik az extrák összege is.
- Új extrák: **Belharcos fegyver**, **Hárítás csak rövid fegyver ellen**, **Fegyvertörésre alkalmas / alkalmatlan**, **Lefegyverzésre alkalmas / alkalmatlan**, **Precíz támadás - rések között** (100% fedésben is megpróbálható).
- **Pajzsbénító** kettébontva: kisebb fegyver / szálfegyver. Pajzsbénítás, Pajzsrongálás és Kihúzás működése pontosítva.
- **Önsebzés kockázat** 2 fokú lett; **Lóhátról hatékony**: TÉ +2 helyett SP +2; több extra átnevezve.
- Fegyverek nagy hangolása ([fegyverstatisztikák](https://github.com/kaktusztea/szilankrpg/blob/master/md/068_01_01_fegyverstatisztikak.md), [Fegyvergenerátor](https://github.com/kaktusztea/szilankrpg/blob/master/md/068_10_fegyvergenerator.md)) (TÉ / VÉ / SP, extrák): pl. Rövid bot közelharci fegyver lett, Ostor és Ostorkard egykezes.
- [Lovas harc](https://github.com/kaktusztea/szilankrpg/blob/master/md/067_01_lovas_harc_szabalyai.md): hátasról harcolva úgy számít a fegyver mérete, mintha eggyel nagyobb fegyverhosszal harcolnál.
- [Területlövés](https://github.com/kaktusztea/szilankrpg/blob/master/md/077_teruletloves.md) sebzése meghatározva.

### [Taktikák, Manőverek](https://github.com/kaktusztea/szilankrpg/blob/master/md/066_00_manoverek.md)

- **Precíz támadás** két [manőverre](https://github.com/kaktusztea/szilankrpg/blob/master/md/066_05_altalanos_manoverek.md) bontva: páncéltalan területre / pontra.
- Új manőver-követelmény kapcsolatok a harci helyzetekkel; a [Belharcos manőverek](https://github.com/kaktusztea/szilankrpg/blob/master/md/066_06_belharcos_manoverek.md) fejezetben is szerepel a kötelező harcmodor (közelharc) és a max. fegyverhossz (1).
- **Orvtámadás** és a Manőverek viszonya tisztázva: csak az első manőverre hat, Ellenpróbánál érvényesül.
- **Forgószél támadás**: sikertelen támadásnál (kivételként) nincs VÉ csökkentés.
- Sikertelen manőver VÉ csökkentése: 1, ha van Végrehajtás fázis, egyébként 0.
- [Taktikák](https://github.com/kaktusztea/szilankrpg/blob/master/md/065_02_harci_taktikak.md): a Támadó és Védő taktikák új módjai: csak `+3` vagy `MAX`. A **Tettetés** nem kér képzettségpróbát. **Roham / Öngyilkos roham** csak nekifutással (közelharc előtt) használható.
- **Meglepetés** az első támadás után lekerül; Precíz támadás pontosítva.
- [Példaharc](https://github.com/kaktusztea/szilankrpg/blob/master/md/064_03_peldaharc.md) aktualizálva.

### [Harci helyzetek](https://github.com/kaktusztea/szilankrpg/blob/master/md/065_03_00_harci_helyzetek.md), [Sebesülés](https://github.com/kaktusztea/szilankrpg/blob/master/md/061_03_sebesules.md)

- Új [harci helyzetek](https://github.com/kaktusztea/szilankrpg/blob/master/md/065_03_03_negativ_helyzetek.md): **Fegyver lánccsapdában**, **Kéz (1) Használhatatlan**, **Láb (1) Használhatatlan**.
- **Beszorítva**: a Fegyverviszony működése meghatározva.
- **Leszorítva - tehetetlen**: Fájdalomtűrés próba Nehézsége `15` → `18`.
- **Leforgatás / Irányítás** Helyzetfüggő módosítói a Leszorítva helyzetekhez igazítva.
- Tisztázva: mi okozza a Földön fekve helyzetet; Leütés hátulról hibák javítva.
- **Haldoklás** ([Sebesülés](https://github.com/kaktusztea/szilankrpg/blob/master/md/061_03_sebesules.md)): a helyes Nehézség Átlagos (`4`); csak az ÉP seb öl meg azonnal.
- A sebesülésből eredő VÉ csökkenés ([VÉ regenerálódás](https://github.com/kaktusztea/szilankrpg/blob/master/md/064_02_09_ve_regeneralodas.md)) ugyanúgy regenerálódik, mint a többi (pihenéskor visszanyered); nincs külön seb-VÉ és fáradás-VÉ.
- Élőholtak, lények harc közbeni regenerálódása egyértelműsítve.
- **k20P** ([VÉ csökkentés](https://github.com/kaktusztea/szilankrpg/blob/master/md/064_02_03_vedo_ertek_csokkentese.md)), Másodlagos [sebzésdobás](https://github.com/kaktusztea/szilankrpg/blob/master/md/064_02_07_sebzes.md) és [Fájdalomtűrés](https://github.com/kaktusztea/szilankrpg/blob/master/md/061_04_fajdalomtures_sebesuleskor.md) példa pontosítva.

### [Képzettségek](https://github.com/kaktusztea/szilankrpg/blob/master/md/030_00_kepzettsegrendszer.md), [szituációk](https://github.com/kaktusztea/szilankrpg/blob/master/md/150_szituaciok.md)

- Helyzetfüggő módosítók egyszerűsítve, összevonva: **[Lopakodás / rejtőzés](https://github.com/kaktusztea/szilankrpg/blob/master/md/kepzettsegek.primer/altalanos/lopakodas_rejtozes.md)** (2 kategória egybe), **[Természetjárás](https://github.com/kaktusztea/szilankrpg/blob/master/md/kepzettsegek.szekunder/termeszetjaras.md)**, **[Akrobatika](https://github.com/kaktusztea/szilankrpg/blob/master/md/kepzettsegek.primer/altalanos/akrobatika.md)** (+ Ugrás magasba, távolba szituáció), **[Hajózás](https://github.com/kaktusztea/szilankrpg/blob/master/md/kepzettsegek.szekunder/hajozas.md)**; új **Gyógyszer** módosító a [Kirurgiánál](https://github.com/kaktusztea/szilankrpg/blob/master/md/kepzettsegek.primer/altalanos/kirurgia.md).
- [Képzettségpróba](https://github.com/kaktusztea/szilankrpg/blob/master/md/030_06_01_kepzettsegproba.md): az Ellenpróba döntetlen esete leírva.
- Szituációk receptjei és konstansai a szabályrendszerrel egyeztetve.
- Új [tanács](https://github.com/kaktusztea/szilankrpg/blob/master/md/005_tanacsok.md): **Időnyomás és követése**.

### [Karakteralkotás](https://github.com/kaktusztea/szilankrpg/blob/master/md/010_00_karakteralkotas.md), [KP](https://github.com/kaktusztea/szilankrpg/blob/master/md/010_07_kp.md), [Fortélyok](https://github.com/kaktusztea/szilankrpg/blob/master/md/040_fortelyok.md)

- [KP igény táblázat](https://github.com/kaktusztea/szilankrpg/blob/master/md/030_05_kepzettsegszintek_kp_igenye.md) hibás volt a 9. szinttől - javítva.
- **Nagy méretű lény** a [KP](https://github.com/kaktusztea/szilankrpg/blob/master/md/010_07_kp.md)-be számít.
- [Kiemelt fortélyok](https://github.com/kaktusztea/szilankrpg/blob/master/md/041_kiemelt_fortelyok.md) szövege pontosítva (KP-bónusz, kezdő szint); a Kiérdemelt opció csak ott érhető el, ahol a fortély kiérdemelhető.
- A [karakteralkotási](https://github.com/kaktusztea/szilankrpg/blob/master/md/010_00_karakteralkotas.md) időpont egyszerűsítve.
- Fortélyok, képzettségek KP-átnézése: max. HM / CM, kvóta-figyelmeztetések.

<br />

---
## [Szilánk webapp](https://kaktusztea.github.io/szilankrpg/)

### Harc, Aktív fül

- Új **Regeneráció** box az ÉP táblánál (élőholtak, lények): a „Kör eleje” gomb alkalmazza.
- **Manőverek**: az MP költést előre kell megtenni; sikeres manőver végén bekapcsolhatod a következmény harci helyzetet; a manőver követelmények és a harci helyzetek kapcsolata kész; Orvtámadás - Manőver kapcsolat működik.
- Akció után a Harci helyzetek / Státuszok automatikusan lekerülnek.
- **Taktikák** csoportosítva: aktív / inaktív; az új Támadó / Védő módok (`+3` vagy `MAX`) és a Tettetés is működik.
- **Extrák** ablak: a bal kéz (hárító) és a pajzs extrái is látszanak, forrással.
- Fegyverviszony színezése, VÉ csökkentés fegyverviszony választó formázása, Beszorítva helyzetben a Fegyverviszony automatikus.
- Meglepetés az első támadás után lekerül.
- **Távharc**: új Kitérés felület; Hajítás alkalmatlan fegyverrel / tárggyal a távharc alá került.

### Karakteralkotás

- **KP számítás** javítva (szabad és kiemelt fortélyok, max HM).
- Kiemelt ingyenes fortélyok keret túllépésének kezelése.
- Új / módosult harci helyzetek, fegyver-extrák és Helyzetfüggő módosítók átvezetve (Lopakodás, Természetjárás, Akrobatika, Hajózás, Kirurgia).

### Egyéb

- A webapp manuálja frissítve.
- **[Headless szimuláció / AI tesztelés](https://github.com/kaktusztea/szilankrpg/blob/master/data/docs/sim_user_manual.md)**: új MCP szerver, kézikönyvek és belépő doksi, harci és szituáció tesztek (Láthatatlan + Valharc, Orvtámadás elleni védekezés, Öngyilkos roham stb.); a szimulátor a taktika-változásokkal frissítve.

### Hibajavítások

- Sebesüléskor kapott -3 VÉ csökkenés kezelése egységesítve.
- Kockadobás a popupokban javítva; számos számítási és szabály-szinkron hiba javítva (sérült státusz küszöbök, kétkezes harc, extrák).
- Szabályrendszer és webapp közötti eltérések (out-of-sync) javítva.
