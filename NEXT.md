# Következő lépések a fejlesztésben

<br />

## Penge → Fegyver(hossz)

  Két általános teendő a lentiekhez:
  - Méret-érték forrás: a konkrét fegyverhossz-kategóriák a data/tables/fegyverek_v2.json-ból, a kétkezes osztó/max a data/sources/konstansok.yaml-ból veendők → hogy az éles szöveg a valós adathoz igazodjon.
  - Generált táblázatok (068_03, 068_09): a megjegyzés-mezőket a data/sources/fegyverek/ forrásban kell módosítani, nem a generált md-ben, különben a sync_fegyvertablazatok.py felülírja.

  Ezek nem egyszerű szócserék → a régi 0–5 „penge" méret-skála konkrét értékeit (0.5, 1 penge) át kell képezni az új fegyverhossz-kategóriára (0–12), és a hangolt konstansokhoz.

  - md/065_04_04_ketkezes_harc.md → teljes szabály-újraírás (a legnagyobb tétel)
    - „SUM Pengeméretek" → fegyverhossz-összeg fogalomra
    - a levonási képlet: 0.5-ös osztó → hangolt 2 (a data/sources/konstansok.yaml kétkezes_harc_fegyverlevonás_osztó: 2 szerint)
    - a limit: „Max 2 × 1 penge" → hangolt 6 (kétkezes_harc_max_fegyverméret: 6)
    - a két teljes példaszámítás (-0 = 0 / 0.5, -3 = 1.5 / 0.5) újraszámolása az új skálán és osztóval

  - md/064_03_peldaharc.md → a példaharc fegyver-méretei
    - „Hosszú kard (1 penge)" → a Hosszú kard tényleges fegyverhossz-kategóriája
    - „Rövidkard (0.5 penge)" → a Rövidkard tényleges fegyverhossz-kategóriája
    - (a méretek a data/tables/fegyverek_v2.json-ból veendők, hogy a példa a valós adathoz igazodjon)

  - md/066_05_altalanos_manoverek.md → manőver-követelmények méret-értékei
    - „±2 (1 penge különbségenként)" → fegyverhossz-kategória különbség egységre
    - „Minimum 0.5 penge nagyságú fegyver ellen" → fegyverhossz-kategóriára
    - „legfeljebb 1 penge hosszú hegyes szúrófegyver" → fegyverhossz-kategóriára

  - md/067_01_lovas_harc_szabalyai.md → lovas fegyverméret-bónusz
    - „Fegyverméretre +1 penge bónusz" → „+1 kategória" (a data fegyverhossz +1 mod szerint)
    - „Minimum pengeméret: 1" → „Minimum fegyverméret: 1 kategória"

  - md/065_01_02_semleges_helyzetek.md → közelharci méret-korlát
    - „Max 0 penge hosszú fegyver" → „Max 0 fegyverhossz-kategória" (a 0 érték érvényes, csak az egység-megfogalmazás cserélendő)

  - md/068_03_kardvivo_fegyverek.md → fegyvertáblázat megjegyzés
    - Hárító: Köpeny sor „legfeljebb 1 penge hosszú fegyver ellen hárít" → fegyverhossz-kategóriára
    - (megjegyzés: ez generált táblázat → a forrás data/sources/fegyverek/-ben módosítandó, nem közvetlenül a md-ben, hogy a következő generálás ne írja felül)

  - md/068_09_pajzs_fegyverek.md → pajzs-fegyvertáblázat megjegyzés
    - Nagy Pajzs sor „Legfeljebb 0.5 penge... Minden plusz 0.5 penge TÉ:-3" → fegyverhossz-kategóriára
    - (szintén ellenőrizni, hogy generált-e → a forrásban módosítandó)

  - md/fortelyok.harci/harci_akrobatika.md → fortély méret-korlát
    - „össz pengehossza nem lehet nagyobb, mint 1 penge" → fegyverhossz-összeg + kategória
    - „nincs pengekorlát" → „nincs fegyverméret-korlát"
    - (a data forrás harci_akrobatika.yaml prózáját már átírtam „1 kategória"-ra → a md-t ehhez kell igazítani a konzisztenciáért)

---
## Kétkezes harc "SUM Pengeméret"

A migráció után újra kell gondolni.

```
korábban: 2
work érték: 6
```

<br />

---
## Kétkezes harc Pengelevonás osztó


```
korábban:   0.5
work érték: 2
```

<br />

---
## extrak.yaml

Az `extrak.yaml` most `data/tables/fegyver_extrak.json`-ként generálódik (id → teljes feltétel/hatás def), a webapp betölti (`GameData.fegyverExtrák`).

A Sebzés popup „Ellenfél páncél" választója kiértékeli az **SP-hatású** `cél_páncél` extrát:
- `panceltalant_jobban_sebez` (+3 SP `vérttelen`=csupasz célon),
- `célPáncélSpDelta` pure fn, `csupasz`→`vérttelen` / többi 4→`páncélos` leképezés.


**NYITVA (TODO, l. DEVSTATE):** a VÉ/SFÉ-hatású `cél_páncél` extrák

- `sfe_duplazodik`=Meneth
- `pocsek_vedekezo_pancelos_ellen`=Béltépő)

Ezek statikus fegyver-VÉ/SFÉ-t módosítanának, ami koncepcionálisan nem illik a dobásonként változó, popup-szintű ellenfél-páncél adathoz; külön tervezési döntést igényel.

<br />

---
## Fegyvergenerátor v2 bevezetése (doksi, webapp)

- [v1: auto balansz előtt](STUDY.fegyvergenerator_v1)
- [v2: auto balansz után](STUDY.fegyvergenerator_v2)

### Migrációs vonzatok

- generált fegyverek.json és fixed json mozgatása data/tables alá
- "Extrák" fejezet bevezetése a szabálykönyvben -- ide gyűjteni minden extrát
- "kétkezes_harc_max_pengeméret" konstans nevét is igazítani.
- "kétkezes_harc_pengelevonás_osztó" konstans nevét is igazítani.
- grep "penge"
- 068_01_05_ives_fegyver.md: ez egy sima Extra lesz
- 068_02_kozelharci_fegyverek.md: Garottos támadás, Közelharci hárítófegyverek -- a felső és alsó speciális leírásokat hozzáigazítani
- 068_03,4,5,6: az alsó speciális leírásokat hozzáigazítani
- Távharc és pajzs fegyverek még a markdown to json scriptekkel generálódnak!!! Ezeket is migrálni.
- Pajzsok "megjegyzés" mezőjét adaptálni, frissíteni:
    - "Legfeljebb 0.5 penge hosszú fegyver lehet a másik kézben. Minden plusz 0.5 penge TÉ:-3 büntetést ad"
- konstansok kimozgatása konstansok.yaml alá

### Migráció lépései

`1.` Fegyvergenerátor migráció végrehajtása feat/fegyver_v2 branch alatt

`2.` Ár: származtatott. A standard fanyelű lándzsa az 1x.
Paraméterek adjanak szorzót.

`3.` Harcszimulátor fejlesztése

`4.` Fegyvergenerátor: fegyver értékek hangolása ❗Összehasonlítás a régi értékekkel.

### Webapp

- Fegyverek táblázatban rányomok a fegyver nevére, részletes adatokat ad:
  - aktorok
  - melyik elsődleges/másodlagos
- Sebződobásnál
  - "másodlagos" gombnál a játékos ki tudja választani, melyik aktorral támad épp
  - választhatja az ellen páncéltípust -- auto kalkuláció
  - a teljes sebzésmód vs páncél mátrix táblázat is legyen látható valahol

<br />

---
## Kombó-folyamatok feltérképezése

- "Szilánk elemzés: Láncolt tápolás" doksit átnézni
- Pl. egy manőver kialakít egy helyzetet, amire egy másik bónusz is hozzátesz
- Keresni túlbonyolított ÉS/VAGY rejtett táp-halmozásokat lehetővé tévő mechanikákat és egyszerűsíteni őket

<br />

---
## Szilánk elemzések átnézése

- Szilánk elemzés: fortély táp
- Szilánk elemzés: képzettség táp

<br />

---
## Szöveggondozás és "Nyesegetés"

Next: [Távolsági fegyverek](https://github.com/kaktusztea/szilankrpg/blob/master/md/078_tavharc_fegyverek.md) - Hatótáv

- Átolvasni a kész fejezeteket: fogalmazás, helyesírás, tördelés, formázás.
- Túlbonyolított, gördülékenységet, sebességet blokkoló részek egyszerűsítése.

<br />

---
## Új [Szituációk](https://github.com/kaktusztea/szilankrpg/blob/master/md/150_szituaciok.md) meghatározása

- Történelemismeret
- Humán ismeret próbák

<br />

---
## [Feature tesztek](feature.teszt)

Elvégezni.

<br />

---
## [Karakteralkotás manual step-by-step](TODO.karakteralkotas.manual)

Elkészíteni.

---
