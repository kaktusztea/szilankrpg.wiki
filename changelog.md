v26.35 - "[changelog](changelog)"

![](https://raw.githubusercontent.com/kaktusztea/szilankrpg/master/md/images/github.logo.small.png) [Commit diff](https://github.com/kaktusztea/szilankrpg/compare/26.34..26.35)

## [Szilánk webapp](https://kaktusztea.github.io/szilankrpg/)

### Képzettségpróba fejlesztések

- Státuszok automatikus hatása próbadobásra
  - Ha a karaktereden aktív státusz van (pl. Kábult, Megfélemlített), annak Előny/Hátrány hatása automatikusan bekalkulálódik a Képzettségpróba dobásba.
  - A bontás megtekinthető a Dobás gomb alatt.
- Szerepjátékos módosító: a KM szubjektív `+/-` módosítót adhat a próbához (játékos előadásmódjától függően).
- Képlet megjelenítés:  a képzettségpróba ablakban a képlet már dobás előtt látható.

### Képzettség és Fortély részletek

- Részletes infó panel: Képzettség és Fortély kiválasztóban lenyitható részletes leírás (követelmények, hatások, szabályrendszer link).
- Szituációk megjelenítése: ahol egy képzettséghez tartoznak szituációk, azok linkként megjelennek.
- Dobás ikon és szabályrendszer link közvetlenül a képzettség neve mellett.

### Helyzetfüggő módosítók

- Új rendszer
- A korábbi „Célszám módosítók" új néven és bővített rendszerben működnek.
- Minden képzettségnél megjelennek a releváns helyzeti módosítók (pl. Álcázásnál „Félhomály: +2", Nyomolvasásnál „Eső után: -3").
- Fortélyok is adhatnak Helyzetfüggő módosítót.

### Egyéb újdonságok

- Karakter neve megjelenik a QR kód alatti képen (könnyebb megosztás).
- Új karakter létrehozásakor automatikus sorszámozás.
- KP keret bontása színnel kiemelt.
- Próbadobás ablakok bezáró gombja nagyobb, könnyebben kattintható.

### Hibajavítások

- iOS megosztás javítva.
- Karakter importálás gyorsabb.

<br />

---
## [Szabályrendszer](https://github.com/kaktusztea/szilankrpg/blob/master/md/szabalyrendszer.md)

### Taktikák

- Teljes védekezés: `VÉ` bónusz `+8`-ra emelve.
- Harci taktikák kategorizálva: skálázható (fokozatosan erősödő) és nem skálázható.

### Fortélyok

- Mozgó cél könnyítése ([fegyveres](https://github.com/kaktusztea/szilankrpg/blob/master/md/fortelyok.tavharc/mozgo_cel_konnyitese_fegyveres.md)/[mágia](https://github.com/kaktusztea/szilankrpg/blob/master/md/fortelyok.misztikus/mozgo_cel_konnyitese_magia.md)): átnevezve a korábbi „Mozgó cél mestere (fegyveres/mágiához)" névről.
- [Harci láz](https://github.com/kaktusztea/szilankrpg/blob/master/md/kepzettsegek.primer/harci/harci_laz.md): aktiválásakor tilos harci taktikát és manővert használni.

### Harci helyzetek, szituációk

- [Lövéskitérés](https://github.com/kaktusztea/szilankrpg/blob/master/md/073_tavharci_taktikak.md#l%C3%B6v%C3%A9skit%C3%A9r%C3%A9s): Nehézség: `6` bevezetve
- [Vakharc - sötétben, láthatatlanul](https://github.com/kaktusztea/szilankrpg/blob/master/md/szituaciok/vakharc_sotetben_lathatatlanul.md#L4):  új szituáció részletes szabályokkal.
- [Fegyverrántás](https://github.com/kaktusztea/szilankrpg/blob/master/md/szituaciok/fegyverrantas.md): új szituációi kidolgozva.
- [Menekülés](https://github.com/kaktusztea/szilankrpg/blob/master/md/szituaciok/menekules_uldozes_futas.md): üldözés szituációk hozzáadva.

### Képzettségek

- [Észlelés](https://github.com/kaktusztea/szilankrpg/blob/master/md/kepzettsegek.primer/altalanos/eszleles.md): Zavaró körülmények egyszerűsítve: már csak -3 és -6 létezik (a korábbi több fokozat helyett).
- [Lopakodás/rejtőzés](https://github.com/kaktusztea/szilankrpg/blob/master/md/kepzettsegek.primer/altalanos/lopakodas_rejtozes.md): minden módosító egyszerű levonás (ellenpróbás helyzetben nincs külön célszám módosító).
- [Vakharc](https://github.com/kaktusztea/szilankrpg/blob/master/md/fortelyok.harci/vakharc_fejlesztese.md), [Infralátás](https://github.com/kaktusztea/szilankrpg/blob/master/md/fortelyok.erzekek/infralatas.md): szövegek egyértelműsítve.

### Vegyes

- „Varázsló" háttér átnevezve: "Varázstudó"
- [Segédlet PDF](https://github.com/kaktusztea/szilankrpg/raw/master/segedlet/szilank_segedlet_ingame.pdf?raw=true) frissítve.
