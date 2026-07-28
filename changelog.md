**v26.31 - "[changelog](changelog)"**

**![](https://raw.githubusercontent.com/kaktusztea/szilankrpg/master/md/images/github.logo.small.png) [Commit diff](https://github.com/kaktusztea/szilankrpg/compare/26.27..26.31)**

## Karakteralkotó webapp

- **Fegyverválasztó blokk átkerült a Harc fülre** — a fegyver/fogás/páncél toggle most közvetlenül a harcértékek mellett van
- **KÉ dobás** — Game módban a KÉ-re kattintva k20-as Kezdeményezés dobás popup (utolsó 3 eredmény megjelenik)
- **Távharc fül kibővítése**
  - Távharci képzettségek szekció (Íjászat, Hajítás, Lövészet) közvetlenül a Távharc fülön szerkeszthető
  - Távharci taktikák megjelenítése (Kitartott célzás, Lövéskitérés, Páros kétkezes hajítás)
  - Távharci helyzetek kezelése (Lövés reflexből, Nyílpuska újratöltés, Hajítás alkalmatlan fegyverrel/tárggyal)
  - Taktikák harcmodor-szűrése (pl. Kitartott célzás csak Íjászat/Lövészet harcmodorral)
- **Mágia akarata popup** — Misztikus fülön új popup 4 tabbal: Aurakiterjesztés, Auraerősítés, Összhang, Képzettség+
- **KP info popup** — KP sávra kattintva részletes bontás (keret, elköltött, maradék képlettel)
- **Backup / Restore** — Karakterek mentése és visszaállítása (többszörös kijelölés, dátum, slot limit kezelés)
- **Undo rendszer optimalizálása** — Patch-alapú undo (radikálisan kisebb localStorage méret), undo stack reset gomb
- **Harci akrobatika páncél-követelmény** — session toggle automatikusan letiltódik ha a viselt páncél struktúrája vagy MGT-je nem engedi
- **Egységes szín nyelv (color language)** — CSS változók konszolidálása, egységes dark theme paletta
- **Aktív fül egyszerűsítés** — Fegyverválasztó, fogás, ügyesebbkéz/gyengébbkéz vezérlők átkerültek a Harc fülre; az Aktív fül tisztábban csak taktikákra, helyzetekre és státuszokra fókuszál

## Szabályváltozások

- Harci helyzetek átnevezések és átdolgozás
  - „Sötétben - félhomály / teljes, zajokkal / csendben" → [Vakharc - félhomályban](https://github.com/kaktusztea/szilankrpg/blob/master/md/065_01_03_negativ_helyzetek.md) / [Vakharc - sötétben](https://github.com/kaktusztea/szilankrpg/blob/master/md/065_01_03_negativ_helyzetek.md) (`2` fokozat a korábbi `3` helyett)
  - „Láthatatlanul harcolás - hallhatóan/csendesen" → [Láthatatlan - részlegesen / teljesen](https://github.com/kaktusztea/szilankrpg/blob/master/md/065_01_01_pozitiv_helyzetek.md)
  - „Rosszabbik kézben tartott fegyver" → [Gyengébb kéz](https://github.com/kaktusztea/szilankrpg/blob/master/md/065_01_03_negativ_helyzetek.md)
  - Vakharc helyzetek: csökkentik/megszűntetik a Láthatatlan harci helyzet bónuszait
- Fortélyok
  - „Vakharc" → [Vakharc fejlesztése](https://github.com/kaktusztea/szilankrpg/blob/master/md/fortelyok.harci/vakharc_fejlesztese.md) (átnevezés + átdolgozás: fokonként csökkenti a Vakharc helyzet `TÉ` Hátrányát; `3.fok` Láthatatlan ellen is hat)
  - [Harci akrobatika](https://github.com/kaktusztea/szilankrpg/blob/master/md/fortelyok.harci/harci_akrobatika.md): páncél-követelmény szigorítás (csak posztó/fegyverkabát/bőr, max `MGT:5`)
  - „Helyhez kötve" → [Helyhez kötve fejlesztése](https://github.com/kaktusztea/szilankrpg/blob/master/md/fortelyok.harci/helyhez_kotve_fejlesztese.md) (átnevezés)
  - [Lövés reflexből fejlesztése](https://github.com/kaktusztea/szilankrpg/blob/master/md/fortelyok.tavharc/loves_reflexbol_fejlesztese.md): Tulajdonság követelmény törölve; „Lövés reflexből" → „Lövés reflexből fejlesztése" átnevezés
  - „Kitartott célzás" → [Kitartott célzás fejlesztés](https://github.com/kaktusztea/szilankrpg/blob/master/md/fortelyok.tavharc/kitartott_celzas_fejlesztes.md) (átnevezés)
  - „Gyors újratöltés" → [Nyílpuska újratöltés fejlesztése](https://github.com/kaktusztea/szilankrpg/blob/master/md/fortelyok.tavharc/nyilpuska_ujratoltes_fejlesztese.md) (átnevezés)
  - „Szándékos kitérés lövés elől" → [Lövéskitérés fejlesztése](https://github.com/kaktusztea/szilankrpg/blob/master/md/fortelyok.tavharc/loveskiteres_fejlesztese.md) (átnevezés)
- Távharci rendszer átszervezés
  - Új oldal: [Távharci helyzetek](https://github.com/kaktusztea/szilankrpg/blob/master/md/074_tavharci_helyzetek.md) — „Hajítás alkalmatlan fegyverrel", „Hajítás nem dobásra készített tárgyakkal", „Lövés reflexből", „Nyílpuska újratöltés" ide kerültek
  - „Célzás" harci helyzet megszűnt → „Kitartott célzás" távharci taktika lett (+3 CÉ, csak Íjászat/Lövészet harcmodorral)
  - Új távharci taktika: [Lövéskitérés](https://github.com/kaktusztea/szilankrpg/blob/master/md/szituaciok/loveskiteres.md) (Akrobatika próba a lövedék elkerülésére)
  - Új távharci taktika: Páros kétkezes hajítás (`2 db` Célzó dobás `Hátrány-1`-gyel)
- Taktikák
  - Fárasztás: pontosítva — „Csak Pengeelőnyben lehet"
  - Visszafogott taktika: leírás pontosítva — „szándékos Hátrány-kocká(k) Sebzésdobásra"
- [Mágia akarata](https://github.com/kaktusztea/szilankrpg/blob/master/md/103_04_magia_akarata.md): Képzettség szinttől függő támadó/védő bónusz táblázat hozzáadva (+1..+5 / -1..-5, 3 szintenként)

## Szöveggondozás

- [Távharc CÉ](https://github.com/kaktusztea/szilankrpg/blob/master/md/071_tavharc_ce.md)
- [Távharci taktikák](https://github.com/kaktusztea/szilankrpg/blob/master/md/073_tavharci_taktikak.md)
- [Távharc sötétben](https://github.com/kaktusztea/szilankrpg/blob/master/md/079_02_tavharc_sotetben.md)
- [Kínokozás fortély](https://github.com/kaktusztea/szilankrpg/blob/master/md/fortelyok.harci/kinokozas.md)
- [Kétkezesség fortély](https://github.com/kaktusztea/szilankrpg/blob/master/md/fortelyok.harci/ketkezesseg.md)
