# Következő lépések a fejlesztésben

<br />

## Fegyvergenerátor v2 migráció lépései

`1.` Ár: származtatott. A standard fanyelű lándzsa az 1x. Paraméterek adjanak szorzót.

`2.` Harcszimulátor fejlesztése

`3.` Fegyvergenerátor: fegyver értékek hangolása ❗Összehasonlítás a régi értékekkel.

<br />

---
## Migrációs vonzatok

- fegyverek.yaml kivezetése, az összehasonlítást majd git branch-ekkel megoldjuk
- "Extrák" fejezet bevezetése a szabálykönyvben -- ide gyűjteni minden extrát
- 068_01_05_ives_fegyver.md: ez egy sima Extra lesz
- 068_02_kozelharci_fegyverek.md: Garottos támadás, Közelharci hárítófegyverek -- a felső és alsó speciális leírásokat hozzáigazítani
- Távharc fegyverek még a markdown to json scriptekkel generálódnak! Ezeket kell egyáltalán migrálni?

## Kétkezes harc konstansok

A migráció után újra kell gondolni.

```
SUM Pengeméret
  korábban: 2
  work érték: 6

Fegyverhossz levonás
  korábban:   0.5
  work érték: 2
```

<br />

---
## Felszerelés és Akadály

Nagyon összefolynak és az MGT is belekeveredik. Rendet vágni.

- 068_01_11_fegyver_mozgasgatlo_hatasa.md
- 069_03_pancel_MGT.md
    - Akadály: 0,1,2
- 082_statuszok.md -- Fegyver/Pajzs akadályoztatása (1, 2)
- 010_03_06_felszereles.md

Fegyver v2-ben van:
- súly: nehéz
- akadály: 0,1,2
- Extrák: övön_hordható

<br />

---
## Szabálykönyv-fejezet a FG leírásáról

Hangsúlyozni, hogy ez nem a játék része. Path, hogy hol lehet belepiszkálni.

<br />

---
## Webapp: Fegyvergenerátor egyedi fegyverre

Rejtett screen, ami a Szilánk menüből érhető el.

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
