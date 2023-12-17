# Következő lépések a fejlesztésben

## odt → md

Jelenleg épp az odt-ből markdownba konvertálás történik. Az "md" alkönyvtárban gyűlik az új, már konvertált struktúra.

- [Magasmágia doksi odt](https://github.com/kaktusztea/km100/blob/master/archive/odt.dok/07_km100_magia/magasmagia/km100_magasmagia_v0.0.3.odt?raw=true) migrálása a [STUDY oldala](./STUDY.magiatradicio.magasmagia) alá.
  - A "Metamágia" fejezetet annak a külön [STUDY oldalára](./STUDY.magia.metamagia) migrálni
  - Elemi mágia odt migrálása
- [Pszi doksi odt](https://github.com/kaktusztea/km100/blob/master/archive/odt.dok/06_km100_pszi/km100_pszi_v0.3.6.odt?raw=true)
<br />

- Minden főfejezet legelejére link az ISSUE/TODO oldalra és a nyitó (start.md) oldalra.
- [Képzettséglista](https://github.com/kaktusztea/km100/blob/master/md/021_kepzettseglista.md) oldalon "x %" formában utánuk írni egyenként az elkészültségi állapotukat, illetve annyi ⭕ jelet, amennyi nyitott kérdés van bennük.
- [Harcrendszer](https://github.com/kaktusztea/km100/blob/master/archive/odt.dok/05_km100_harcrendszer/km100_harc_1.5.4.odt?raw=true) doksi migrálás folytatása. Itt tartok: 1.3 Fegyverek (Harcrendszer doksiból). Hátra van még:
  - Fegyverek
  - Pajzsok, Hárítófegyverek
  - Vértek, Páncéolok

- [Távolsági harci fegyverek a távharc odt](https://github.com/kaktusztea/km100/blob/master/archive/odt.dok/05_km100_harcrendszer/tavolsagi_harc/km100_tavolsagi_harc_v0.4.5.odt?raw=true) doksiból

---
## Karakter max szint meghatározása

Csinálni 12, 15. szintű karaktereket.
- Varázshasználó
- Harcos (mekkora a TÉ/VÉ-je)

Gondolatok:
- 12 előnye: mindennel osztható
- 15 előnye: a képzettség-skála is 15 fokú

---
## Szándékos kitérés lövés elől

→ [táblázat hangolása](https://github.com/kaktusztea/km100/blob/master/md/060_tavolsagi_harc.md#sz%C3%A1nd%C3%A9kos-kit%C3%A9r%C3%A9s-l%C3%B6v%C3%A9s-el%C5%91l)


---
## Progress

Feltölteni a [Fortély progress](./PROGRESS.fortely) oldalt
- % jelet a az adott fortéky végére egy számmal (hol tart kidolgozottságban)
- annyi ⭕(TODO) jelet, amennyi nyitott kérdés van benne:

---
## odt doksikon végigmenni, a TODO-val jelölt részekből ISSUE/TODO-t csinálni

Végigmenni az összes doksin, megnézni a pirossal jelölt részeket és ha nincs rá ISSUE, akkor csinálni egyet.

Ha már migrálva van a doksi, akkor nem kell számot adni neki, elég egy link az ISSUE oldalon az anchor linkkel.

---
## Merre tovább a képzettségrendszer struktúrálással?

- ❗Az egyes képzettségek md oldalát kidolgozni egyenként.❗

- Az egyes képzettség-kategóriákhoz (harci, világi, stb.) külön intro oldalt írni. Van ennek értelme egyáltalán?\
Példa: 022_01_harci_kepzettsegek_intro.md

---

## Fortélyok
- Kevesebb kategória (vagy több kategória egy doksiban)?
  - Karmák, Háttér fortélyok
  - Általános, Alvilági, Fizikai fortélyok (legyen csak mint "Általános"?)
  - Harci fortélyok, Íjász/hajítás fortélyok, Lovas fortélyok
  - Mágikus fortélyok
  - Titkos fortélyok
- migrálni a fortély doksit md formátumba (folyamatban)
- [fortély tápkategóriák (Bálint, Márk)](https://github.com/kaktusztea/km100/tree/master/archive/odt.dok/03_km100_fortelyok/tap_kategorizalas) befejezése, a két doksi kimenetétből egy táp-listát csinálni a fejlesztői wiki alá. ([STUDY: Táp kategóriák](./STUDY.Fortelyok.Tap.kategoriai))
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