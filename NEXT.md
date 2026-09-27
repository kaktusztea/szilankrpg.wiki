# Következő lépések a fejlesztésben

<br />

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

A Sebzés popup „Ellenfél páncél" választója kiértékeli az **SP-hatású** `cél_páncél` extrát: `panceltalant_jobban_sebez` (+3 SP `vérttelen`=csupasz célon), `célPáncélSpDelta` pure fn, `csupasz`→`vérttelen` / többi 4→`páncélos` leképezés.

**NYITVA (TODO, l. DEVSTATE):** a VÉ/SFÉ-hatású `cél_páncél` extrák (`sfe_duplazodik`=Meneth, `pocsek_vedekezo_pancelos_ellen`=Béltépő) — ezek statikus fegyver-VÉ/SFÉ-t módosítanának, ami koncepcionálisan nem illik a dobásonként változó, popup-szintű ellenfél-páncél adathoz; külön tervezési döntést igényel.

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
