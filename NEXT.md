# Következő lépések a fejlesztésben

## PROB_TODO odt feldolgozása

- [odt file link](https://github.com/kaktusztea/km100/blob/master/work/NYITOTT_prob_todo.odt?raw=true)
- Folyamatban. Itt tartok: Harcrendszer - Tapasztalati szint és Mágia célzása

---
## TODO-val jelölt részekből ISSUE-kat csinálni

Végigmenni az összes doksin, megnézni a pirossal jelölt részeket és ha nincs rá ISSUE, akkor csinálni egyet.

Ha már migrálva van a doksi, akkor nem kell számot adni neki, elég egy link az ISSUE oldalon az anchor linkkel.

---
## Érzékek, érzék fortélyok

- A Háttér doksi Faj fortélyokhoz belinkelni az egyes érzék-fortélyokat.

- Ultralátás - 3 fokú ✅
- Infralátás - 2 fokú ✅
- Fejlett látás - 1 fokú ✅
- Fejlett hallás - 1 fokú ✅
- Fejlett szaglás - 1 fokú ✅
- Barlangi tájékozódás - 1 fokú (2??) 🚧
- "Fejlett tapintás" - ingyenes "háttér" fortély ✅
- "Fejlett ízlelés"  - ingyenes "háttér" fortély ✅

---
## odt → md

Jelenleg épp az odt-ből markdownba konvertálás történik. Az "md" alkönyvtárban gyűlik az új, már konvertált struktúra.

- Az 09 Érzékelés/Észlelés doksit ([odt](https://github.com/kaktusztea/km100/blob/master/archive/odt.dok/09_km100_erzekeles_eszleles/km100_erzekeles_eszleles_v0.1.2.odt?raw=true)) migrálni: [100_erzekeles_eszleles](https://github.com/kaktusztea/km100/blob/master/md/100_erzekeles_eszleles.md) alá.\
Update-elni: csak Érzékelés képzettségpróba lesz, megszűntek a származtatott Érzékek. Az már rég nem így hívott "Intuíció" Tulajdonságot is átírni "**Érzékenység**"-re.
- [Szituációk doksi odt](https://github.com/kaktusztea/km100/blob/master/archive/odt.dok/10_km100_szituaciok/km100_szituaciok_v0.1.2.odt?raw=true)
- [Lovasharc](./STUDY.lovasharc)
- Fortélyok migrálásának folytatása, befejezése. Nem yaml-ből, hanem sima szerkesztéssel.
- Képzettségek migrálása (amelyik megvan). Amelyik nem, annak x_név formátumú md-t csinálni.
<br />

- [Magasmágia doksi odt](https://github.com/kaktusztea/km100/blob/master/archive/odt.dok/07_km100_magia/magasmagia/km100_magasmagia_v0.0.3.odt?raw=true) migrálása a [STUDY oldala](./STUDY.magiatradicio.magasmagia) alá.
  - A "Metamágia" fejezetet annak a külön [STUDY oldalára](./STUDY.magia.metamagia) migrálni
- [Pszi doksi odt](https://github.com/kaktusztea/km100/blob/master/archive/odt.dok/06_km100_pszi/km100_pszi_v0.3.6.odt?raw=true)
- [Slan doksi odt](https://github.com/kaktusztea/km100/blob/master/archive/odt.dok/08_km100_slan/km100_slan_v0.2.3.odt?raw=true)
<br />

- Harcrendszer doksi migrálás folytatása. Itt tartok: 1.3 Fegyverek (Harcrendszer doksiból) (❗Ez lehet későbbre tolni❗)
- ❗pancelok_draft.odt  - csekkolni, hogy szinkronban van -e a Harcrendszer doksiban levővel. Ha igen, végleg archiválni, vagy törölni.❗

---

## Merre tovább a képzettségrendszer struktúrálással?

- ❗Az egyes képzettséget md oldalát kidolgozni egyenként.❗

Ezeket meg kéne írni, de van -e értelmük egyáltalán?

022_01_harci_kepzettsegek_intro.md
...


> 1. Maradjon, ahogy van

> 2. Szétvágni kategória-csoportok szerint (világi, harci, stb) és külön alkönyvtárba tenni őket.

A közös kepzettseglista.md file-t is szétvágni?

- Egybenhagyni előny: Azért jó egyben látni, nem kell (?) keresgélni annyit
- Szétvágva előny: könnyebben kezelhető

A 2. esetben használnánk ezeket az intró doksikat:

022_01_harci_kepzettsegek_intro.md, stb.

---

## Fortélyok
- Kevesebb kategória (vagy több kategória egy doksiban)?
  - Karmák, Háttér fortélyok
  - Általános, Alvilági, Fizikai fortélyok (legyen csak mint "Általános"?)
  - Harci fortélyok, Íjász/hajítás fortélyok, Lovas fortélyok
  - Mágikus fortélyok
  - Titkos fortélyok
- migrálni a fortély doksit md formátumba (folyamatban)
- [fortély tápkategóriák (Bálint, Márk)](https://github.com/kaktusztea/km100/tree/master/archive/odt.dok/03_km100_fortelyok/tap_kategorizalas) befejezése, a két doksi kimenetétből egy táp-listát csinálni a fejlesztői wiki alá
  - Az odt doksiban egy csomó már meg van jelölve színkóddal (sorok, oszlopok). Zöld, ami OK (asszem). Ezt használni, folytatni!
  - [STUDY: Fortélyok táp-kategóriái](./STUDY.Fortelyok.Tap.kategoriai)

---
## Konvertálás utáni fontos lépések

- A 🗡️ karakterrel jelölt elemek általában linkek lehetnek az adott harci helyzetre, taktikára, manőverre, fortélyra. Megcsinálni ezeket a linkeket.

---

# Jövőbeli (eltolt) feature

A másik vonal a yaml és json formátumban való tárolás: képzettségek, fortélyok, fegyverek, karaktersablon (csak nem kalkulált értékek).
Felhasználásuk:
1. Dinamikus markdown generálás a yaml sablonokból (képzettségek, fortélyok) commit hook-ként localban, vagy manuálisan futtatva.
2. Flask+Jinja alapú karakteralkotó felület, kalkulált értékekkel együtt exportálható karakterlap formátum.

- Itt tartok: Megvan a fortely.yaml skeleton és a template is, valamint a Jinja konvertáló python script is.\
Működik a Fortélyok yaml-be konvertálása és generálása, csak nagyon lassú az egyes yaml alapú fortély file-ok elkészítése, folyton sémát is kell módosítani.\
Jelenleg ennél a fortélynál tartok: `Forgószél támadás`.