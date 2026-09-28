# Következő lépések a fejlesztésben

<br />

## Migrációs vonzatok

### 068_02_kozelharci_fegyverek.md

Garottos támadás, Közelharci hárítófegyverek -- a felső és alsó speciális leírásokat hozzáigazítani

### cél_páncél VÉ/SFÉ-hatású extrák

(Meneth sfe_duplazodik, Béltépő, pocsek_vedekezo_pancelos_ellen)

Koncepcionális kérdés: a statikus fegyver-VÉ/SFÉ nem függhet dobásonként változó ellenfél-páncéltól. Tervezési döntést igényel (külön "feltételezett ellenfél páncél" state, vagy reactive context). Ez a te döntésed.

### Fegyver Idea implementáció - holt mező → rules.json

A fegyverek[].idea [-5;+5] mező létezik és szerializálódik, de egyetlen kalkuláció sem használja a webappban.
A generátor Idea-mechanikája (TÉ/CÉ/VÉ/SP/Sebesség módosító) csak akkor lesz látható, ha a rules.json-ban implementálódik. A napló ezt a migráció 1. blokkoló lépésének is jelöli.

### Egységes effekt-modell (§42 - 2-3. fázis)

A reactive engine általános feltétel→hatás kiértékelése az extrak.yaml-hez.

### Pajzs pipeline kivezetése

A régi process_fegyverek.py-ról a fegyverek_v2.json-ra. Ez egy architekturális tisztítás.

A pajzs jelenleg kerülő-utas: fegyverek_fixed.json → generált 068_09 md → régi process_fegyverek.py visszaolvassa → pajzsok.json → webapp. A régi pajzs_pattern.json ág még él. A tiszta megoldás: a webapp a fegyverek_v2.json-ra álljon át a pajzsokhoz is, és a régi pajzs-ág kivezetése.

### Fegyvertáblázat szabálykönyv oldalainak tetejére

Egy link a fegyvergen yaml file-ok Github path-ra magyarázattal (itt lehet hangolni)

<br />

---
### Erő-követelmény mechanika
A súly fegyverparaméternél definiálva:
  - nehéz súly → Erő-követelmény: 2
  - súlyos súly → Erő-követelmény: +3

### Fárasztás érték

data layerbe

### Refaktor

- egész v2-re
- konstansok kimozgatása konstansok.yaml alá

<br />

---
## Fegyverek

`1.` Ár: származtatott. A standard fanyelű lándzsa az 1x. Paraméterek adjanak szorzót.

`2.` Segédlet PDF frissítése v2-re

`3.` `feat/fegyver_v2` merge

`4.` Harcszimulátor fejlesztése

`5.` Fegyvergenerátor: fegyver értékek hangolása ❗Összehasonlítás a régi értékekkel.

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
## Szabálykönyv-fejezet a Fegyvergenerátorról

Hangsúlyozni, hogy ez nem a játék része. Path, hogy hol lehet belepiszkálni.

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
## Távharc fegyverek - data layer

Még a markdown to json scriptekkel generálódnak. Ezeket kell majd migrálni?

<br />

---
## Új [Szituációk](https://github.com/kaktusztea/szilankrpg/blob/master/md/150_szituaciok.md) meghatározása

- Történelemismeret
- Humán ismeret próbák

<br />

---
## Webapp: Fegyvergenerátor egyedi fegyverre

Rejtett screen, ami a Szilánk menüből érhető el.

<br />

---
## [Feature tesztek](feature.teszt)

Elvégezni.

<br />

---
## [Karakteralkotás manual step-by-step](TODO.karakteralkotas.manual)

Elkészíteni.

---
