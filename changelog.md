v26.49 - "[changelog](changelog)"

![](https://raw.githubusercontent.com/kaktusztea/szilankrpg/master/md/images/github.logo.small.png) [Commit diff](https://github.com/kaktusztea/szilankrpg/compare/26.45..26.49)

---
## [Szabályrendszer](https://github.com/kaktusztea/szilankrpg/blob/master/md/szabalyrendszer.md)

### [Manőverek](https://github.com/kaktusztea/szilankrpg/blob/master/md/066_00_manoverek.md)

- [Manőver végbevitele](https://github.com/kaktusztea/szilankrpg/blob/master/md/066_04_manover_vegbevitele.md) fejezet átfogalmazva, rövidítve, egységesítve; az Ellenpróba dobás extra módosítóinak (bónuszok) szabályai tisztázva.
- Sima és [Belharcos manőverek](https://github.com/kaktusztea/szilankrpg/blob/master/md/066_06_belharcos_manoverek.md) extrái átvezetve, a manőverszabályok egységesítve.
- Új manőver: **Véreztetés**. Csak akkor működik, ha a sebzés átment a páncélon; fegyver sebzéstípus-korlátok; többszöri alkalmazás esetei kidolgozva.
- **Rávetődés hátulról** szétválasztva (észrevétlenül / egyszerűen).
- **Erős követelmény**: a Harcmodor szint követelmény törölve.
- **Belharcba kerülés**: 4-gyel túldobott Ellenpróbánál sikeres Megakasztás esetén is belharcba kerülsz.

### [Státuszok, Harci helyzetek](https://github.com/kaktusztea/szilankrpg/blob/master/md/082_statuszok.md)

- Új státusz: **Vérző**.
- Több státusz kibővítve a Szellemi Tulajdonságpróbára gyakorolt negatív hatással.
- Egyes státuszok automatikusan előírnak egy **kötelező taktikát**.
- Státuszok kombinálhatósága és az automatikus taktikahatások tisztázva.
- Új harci helyzetek: **Leszorítva** (harcol / tehetetlen); a Feszítésből kijövetel átnevezve: **Leszorításból kijövetel**.
- **Blokkolt**: a Státuszok közül átkerült a [Harci helyzetek](https://github.com/kaktusztea/szilankrpg/blob/master/md/065_03_00_harci_helyzetek.md) közé.
- **Helyhez kötve** harci helyzet új hatással (mozgás: lecövekelt); a Helyhez kötve fejlesztése fortély leírása pontosítva.
- Új **Hatások**: "Manőver nem végezhető", "Minden támadás elvesztése".
- A VÉ csökkentés bónusz hatás maximuma `3` (korábban `2`).

### [Tulajdonságok, Képzettségek](https://github.com/kaktusztea/szilankrpg/blob/master/md/030_00_kepzettsegrendszer.md)

- A Tulajdonságok **fizikai és szellemi** kategóriákba csoportosítva.
- Új: **Asszisztencia** a [Tulajdonságpróbánál](https://github.com/kaktusztea/szilankrpg/blob/master/md/010_05_04_tulajdonsagproba.md) és a [Képzettségpróbánál](https://github.com/kaktusztea/szilankrpg/blob/master/md/030_06_01_kepzettsegproba.md) (kijelölt fizikai képzettségekre).
- Képzettség-kiterjesztést adó fortélyok: átállás a statikus `-3 / 0 / +2` modellre.
- **Orvoslás** átnevezve: **Kirurgia** (a jelentése is módosult).
- **Vajákosság** átalakítva: a gyógyítás is ide tartozik, kapcsolata az Alkímiával és a méregalapanyagok beszerzésével kidolgozva.
- Gyógyítás, gyógyulás fejezet bővítve: tipikus hivatások ismeretei, járványok, idegen fajok kezelése.
- Átnézve és behangolva: Természetjárás (és kapcsolódó fortélyai), Városi jártasság, Szerencsejáték, Alkímia.
- Új [szituációk](https://github.com/kaktusztea/szilankrpg/blob/master/md/150_szituaciok.md)
  - Humán tudományos ismeretek
  - Pajzs ártalmatlanítása
  - Állapot felmérés (állat szándékai / másik elfszabású)
  - Kötél, csáklya feldobása a fal mellett
  - Rokon nyelv értelmezése
  - Tárgy, jelkép eredetének felismerése
  - Víz alatt harcolni
- Szituációk hangolva
  -  Csapda hatástalanítása (Kvantikum)
  - Nyomok, nyomkövetés a természetben (Emberentúli szaglás)
- Képzettségpróba hátrányok és Ökölszabályok (próba-kategóriák) frissítve.

### [Fegyverek, páncélok](https://github.com/kaktusztea/szilankrpg/blob/master/md/068_00_fegyverek.md)

- Íjaknál megszűnik: az Erőbónusz csak akkor számít, ha az íj erre az Erő értékre készült.
- Új fegyver: **Elf íj - nem elf kézben**.
- Páncélnál a kidolgozottság a mellvért tagra is vonatkozik
- Páncél példák aktualizálva.
- Állatbőr/irha páncél megfeleltetés.
- Célzó sebzés is okoz `-3` VÉ büntetést.

### Fortélyok kiterjesztéslistája

- Szöveges táblázat a korábi statikus kép helyett
- [Általános](https://github.com/kaktusztea/szilankrpg/blob/master/md/030_08_02_fortelyok_kepzettsegkiterjesztes_listaja.md)
- [Harci](https://github.com/kaktusztea/szilankrpg/blob/master/md/030_08_03_harci_fortelyok_kepzettsegkiterjesztes_listaja.md)

<br />

---
## [Szilánk webapp](https://kaktusztea.github.io/szilankrpg/)

### Új kinézet

- Az egész app **újratervezett, egységesebb megjelenést** kapott: Harc fül (boxok újrapozícionálva, egyszerűbb mobilos nézet), Harcértékek fül, Aktív fül, Misztikus fül, Hátterek.
- Új **SVG ikonok**: fülválasztó, Szilánk menü (kristályokkal), kocka ikonok, animált lenyíló nyilak, új Visszavonás ikon.
- Fegyver-, Távfegyver-, Páncél- és Pajzs boxok, Fortély lista, Képzettséglista és KP sáv újratervezve; nagyobb, egységesebb betűméretek.
- Dobás ablakok (Támadó, Célzó, Sebzés, Tulajdonságpróba, Képzettségpróba, Manőver, Ellenpróba) új dizájnnal.
- Választók (Faj, Anyanyelv, Fegyver, Idea, Mf fok, színek) új, egységes lenyíló ablakkal; szöveges beviteli mezőknél nincs OK / Mégse.
- Fegyver és Távfegyver választóban megjelennek a harcértékek.
- Távharc fül: boxok mobilon 1, asztali gépen 2 oszlopban.

### Dobás ablakok

- Új **Kezdeményezés (KÉ) dobás** ablak: a Harci helyzetek hatása infóként látszik.
- **Tulajdonság- és Képzettségpróba**: Előny/Hátrány választó; **Asszisztencia** támogatás.
- A státuszok helyzetfüggő (szituációs) Előny/Hátrány sorai kapcsolhatók.
- Manőver ablakok: új Ellenpróba felület, Követelmények auto-siker, mellékattintásnál rákérdez.
- A Kocka menü elemei oszloponként rendezve; a KÉ dobás átvált a Harc fülre, a CÉ chip a Távharc fülre visz; NJK módban minden képzettség látszik.
- KÉ és TÉ előzmények sorrendje megfordítva.

### Státuszok, hatások

- Státuszok **automatikus taktikahatása** (Kötelező taktika) működik; státusz tiltások érvényesek a harci dobásokon.
- Új hatásokkal működő státuszok és harci helyzetek: Automatikus kudarc (KÉ dobás), Manőver nem végezhető, Minden támadás elvesztése, VÉ csökkentés bónusz.
- Az Aktív fülön a hatások egyenként, új sorokban; a Fortélyok és Alapesetek becsukhatók.
- Felszerelés és Státusz ütközések feloldva.

### Egyéb újdonságok

- Karakter klónozása után automatikusan megnyílik a név szerkesztő.
- Akadály: az „Úton vagy" alapértéke "igen".
- Fegyverek beceneve nem jelenik meg Egyfegyveres fogásnál.
- Teszt karakterek frissítve; mobilon alsó térköz.

### Hibajavítások

- Páncél nélkül negatív volt az SFÉ.
- VÉ csökkentés találatnál és a gombok reakcióidejének javítása.
- Több apró hiba javítva.

---
