v26.38 - "[changelog](changelog)"

![](https://raw.githubusercontent.com/kaktusztea/szilankrpg/master/md/images/github.logo.small.png) [Commit diff](https://github.com/kaktusztea/szilankrpg/compare/26.35..26.38)

---
## [Szabályrendszer](https://github.com/kaktusztea/szilankrpg/blob/master/md/szabalyrendszer.md)

### Taktikák

- **Fárasztás**: VÉ csökkentés `-2`-ről `-3`-ra emelve.
- **Érintő** taktika: nem kombinálható a Támadó és Kiváró taktikákkal.
- **1 támadás** és **Tettés** taktikák mostantól kombinálhatóak.
- **Távharc taktikák** nem kombinálhatóak a sima Harci és Lovas taktikákkal.
- **Teljes védekezés**: szöveg egyértelműsítve.
- Harci taktikák inkonzisztenciái feloldva, kombinálhatósági szabályok tisztázva.

### Fortélyok

- Új **Taktikafókusz** fortélyok: Visszafogott, Roham, Kitartott célzás.
- Új **Manőverfókusz** fortélyok: Kitörés, Földrevitel, Fegyvertörés, Belharcmozgás, Helyezkedések, Lefegyverzés, Nyúlcipő, Szike.
- Vezető: Testőrparancsnok követelménye javítva (2. fok).
- Kínokozás fortély frissítve.

### Manőverek

- Bevezettük itt is a **Normál** és **Erős** követelményeket. Ha a Normál követelmény sem teljesül, a manőver `Hátrány-2` Ellenpróba dobásra megy.
- Helyzetfüggő módosítók bevezetése itt is (mint a képzettségeknél)
- Új néven: **Földrevitel** (korábban Lábsöprés / Felöklelés) és **Forgószél** (korábban Forgószél támadás).
- **Lefegyverzés** és **Fegyvertörés** külön manőverekre bontva.
- Precíz támadás frissítve (a Harci anatómia átalakult/megszűnt, ezért már nem ad `+SP`-t).

### Képzettségek

- **Harci láz**: virtuális ÉP keret bevezetve; aktiválásakor csak a Roham taktika engedélyezett, harci manőver nem használható; értékek hangolva.
- Helyzetfüggő módosítók frissítve/bővítve: Akrobatika, Méregkeverés, Nyomozás, Hadászat, Orvoslás, Álcázás/álruha, Etikett, Mászás.
- **Tiltó követelmények** bevezetve (pl. Analfabéta kizárja a Kalligráfiát).
- Tánc belső stílus és Hangutánzás követelményei hangolva.

### Harci helyzetek, szituációk

- **Pajzsok** hatása kidolgozva Belharcba kerülésnél és Belharci szituációban.
- Harc alakzatban: VÉ csökkentés és Fárasztás frissítve.

### Vegyes

- **SFÉ** (Sebzésfelfogó Érték) struktúra módosítva.
- Szerepjátékos módosító egységesítve: `-3 / 0 / +3`.
- Számos link- és formázási javítás.
- Normál követelmények jelölője az eddigi 🟩 helyett: 🟨  (Képzettség-kiterjesztésnél és Manőver követelménynél is)

<br />

---
## [Szilánk webapp](https://kaktusztea.github.io/szilankrpg/)

### Manőverek

- Manőver dobás: **Normál** és **Erős** követelmények kezelése. Fázisonkénti lépegetés, Siker/Kudarc jelzés és a helyzetfüggő módosítók egy helyen látszanak.
- Manővereknél is megjelennek a Helyzetfüggő módosítók.
- Manőver picker: színes kiemelés és az „Alap" manőver megjelenítése a listában.

### NJK switcher (KM eszköz)

- Új fix sáv, amivel a KM a nem-játékos karakterek (NJK) között gyorsan válthat.

### Egyéb újdonságok

- Részletes infó panel: a Képzettség és Fortély kiválasztóban lenyitható a részletes leírás.
- Fortély kiterjesztett képzettségek színes kiemelése.
- Duplikált karakter verziózása egységesítve.
- Alapeset boxok szeparálva a jobb áttekinthetőségért.

### Hibajavítások

- Páncél fel/le undo javítva.
- ESC (bezárás) működés javítva.
- Fegyver picker egységesítve.
- Több apró hiba javítva.

---
