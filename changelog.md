v26.52 - "[changelog](changelog)"

![](https://raw.githubusercontent.com/kaktusztea/szilankrpg/master/md/images/github.logo.small.png) [Commit diff](https://github.com/kaktusztea/szilankrpg/compare/26.51..26.52)

---
## [Szabályrendszer](https://github.com/kaktusztea/szilankrpg/blob/master/md/szabalyrendszer.md)

### [Fegyver-extrák](https://github.com/kaktusztea/szilankrpg/blob/master/md/068_01_03_fegyver_extrak.md)

- Új **manőver-extrák**
  - Fegyvertörésre kevésbé alkalmas
  - Lefegyverzésre kevésbé alkalmas
  - Lóhátról lerántás alkalmas
  - Rávetődés hátulról alkalmas
  - Terelés alkalmas
- **Beakad** kettébontva:
  - `20%` (balták, bárdok)
  - `40%` (korábban egységesen kb. 50%).
- **Manőver Lábkirántás könnyebb**: már nem csak kampós fegyvernél járhat, a Hosszú bot is megkapta.

### [Fegyverek](https://github.com/kaktusztea/szilankrpg/blob/master/md/068_00_fegyverek.md), [pajzsok](https://github.com/kaktusztea/szilankrpg/blob/master/md/064_02_10_pajzsok_pajzshasznalat.md)

- **Új megjelenés**: a széles fegyvertáblázatok helyett minden kézifegyver és pajzs saját, könnyen olvasható adatlapot kapott.
- Szinte minden fegyver extrái újragondolva, hogy mindegyiknek legyen erőssége és gyengesége is. Pl. az íves kardok (szablyák, Kígyókard) páncéltalan célon jobban sebeznek, páncél ellen viszont gyengék.
- [Romboló fegyverek](https://github.com/kaktusztea/szilankrpg/blob/master/md/068_05_rombolo_fegyverek.md):
  - **Kétkezes csatabárd**: hosszabb lett (`7`), csak két kézzel forgatható, TÉ / VÉ `+2`, SP `+1`.
  - **Láncos buzogány**: nehéz fegyver lett (Erő minimum `+2`), SP `+1`.
  - **Csatacsákány**: nehéz fegyver lett (Erő minimum `+2`), a tompa végével zúzni is tud.
  - **Harci kalapács**: a hegyes végével szúrni is tud.
  - **Egykezes és Tollas buzogány**: nincs többé Erőbónusz limit.
- **Rövid bot**: belharcban is használható.
- **Egykezes szigony**: rövidebb lett (`3`), valóban egykezes; TÉ / VÉ / SP csökkent.
- **Rapír**: a vágása gyengült (a szúrása változatlan).
- **Erőbónusz limit** változott: Dzsambia, Rövid bot, Kígyókard (nőtt), Szablya (csökkent).
- **Pajzzsal támadás**: ha csak pajzzsal harcolsz, és nincs meg hozzá az Erő minimumod (Közepes pajzs `+1`, Nagy pajzs `+2`), Hátrány-1 jár a Támadó dobásra.
- [Fegyvergenerátor](https://github.com/kaktusztea/szilankrpg/blob/master/md/068_10_fegyvergenerator.md): leírva, hogyan áll össze egy fegyver, és mely extrák következnek a felépítéséből.

### [Manőverek](https://github.com/kaktusztea/szilankrpg/blob/master/md/066_05_altalanos_manoverek.md)

- **A fegyver és a fortély együtt ad bónuszt**: Fegyvertörés, Lefegyverzés, Áttörés és Precíz támadás esetén a `+2` csak akkor jár, ha a fegyvered alkalmas rá ÉS megvan a hozzá tartozó Manőverfókusz fortélyod ([Fegyvertörés](https://github.com/kaktusztea/szilankrpg/blob/master/md/fortelyok.harci/manoverfokusz_fegyvertores.md), [Lefegyverzés](https://github.com/kaktusztea/szilankrpg/blob/master/md/fortelyok.harci/manoverfokusz_lefegyverzes.md), [Kitörés](https://github.com/kaktusztea/szilankrpg/blob/master/md/fortelyok.harci/manoverfokuszok_kitores.md), [Szike](https://github.com/kaktusztea/szilankrpg/blob/master/md/fortelyok.harci/manoverfokuszok_szike.md)). Külön-külön egyik sem ad bónuszt.
- **Fegyvertörés, Lefegyverzés**: a fegyver alkalmasságát már az extrái mutatják meg, nem a KM dönti el.
- **Csonkolás**: nem csak Kardvívással végezhető, bármelyik Harcmodor `6.szint` megfelel, ha a fegyvernek van vágó éle.
- **Precíz támadás - pontra**: Lándzsavívással is teljesíthető a követelménye.
- **Mesterjel**: már `3`-as fegyverhosszú szúrófegyverrel is végezhető (korábban legfeljebb `2`).
- **Rávetődés hátulról - észrevétlenül**, **Terelés**, **Lóhátról lerántás**: `+2` az arra alkalmas fegyverrel.
- **[Lovas megakasztása](https://github.com/kaktusztea/szilankrpg/blob/master/md/067_04_lovas_manoverek.md)**: szúró szálfegyver mellett romboló fegyverrel is végezhető.

### [Tulajdonságpróba](https://github.com/kaktusztea/szilankrpg/blob/master/md/010_05_04_tulajdonsagproba.md), [Fortélyok](https://github.com/kaktusztea/szilankrpg/blob/master/md/040_fortelyok.md)

- **Tulajdonságpróba**: tisztázva, hogy nincsenek általános módosító-listák, a KM a helyzethez igazítja a dobásmódosítót.
- **[Történelemismeret](https://github.com/kaktusztea/szilankrpg/blob/master/md/fortelyok.altalanos/tortenelemismeret.md)**: a 2. fok bónusza egyértelműsítve.

<br />

---
## [Szilánk webapp](https://kaktusztea.github.io/szilankrpg/)

### Harc

- **Manőver** ablak: a fegyver `+2` bónusza csak a szükséges fortéllyal együtt jár; a tiltott manővernél "nem kísérelhető meg" felirat látszik.
- **Lóhátról hatékony** extra: lovas harcban automatikusan beleszámít a Sebzésbe.
- **Pajzzsal támadás**: hiányzó Erő esetén a Hátrány automatikusan megjelenik a Támadó dobásnál.

### Fegyverek, manőverek

- Az új fegyverértékek, fegyver-extrák és manőver-követelmények átvezetve.
