# Következő lépések a fejlesztésben

<br />

## Migrációs vonzatok

### csekkolni, hogy a fegyver harcértékek

Jól megjelennek-e a táblázatban a migráció után

### 068_02_kozelharci_fegyverek.md

Garottos támadás, Közelharci hárítófegyverek -- a felső és alsó speciális leírásokat hozzáigazítani

### cél_páncél VÉ/SFÉ-hatású extrák

- Meneth: sfe_duplazodik extra
- Béltépő, pocsek_vedekezo_pancelos_ellen extra

Ezek statikus fegyver-VÉ/SFÉ-t módosítanának, ami koncepcionálisan nem illik a dobásonként változó, popup-szintű ellenfél-páncél adathoz; külön tervezési döntést igényel.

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

### Extrák

- 🗡️ gomb a Támadó dobás és Sebzés dobás ablakban. VAGY info körte. Rányomva mutatja a fegyver extrákat
Az `extrak.yaml` most `data/tables/fegyver_extrak.json`-ként generálódik (id → teljes feltétel/hatás def), a webapp betölti (`GameData.fegyverExtrák`).

   A Sebzés popup "Ellenfél páncél" választója kiértékeli az **SP-hatású** `cél_páncél` extrát:
   - `panceltalant_jobban_sebez` (+3 SP `vérttelen`=csupasz célon),
   - `célPáncélSpDelta` pure fn, `csupasz`→`vérttelen` / többi 4→`páncélos` leképezés.


### webapp fegyver infók

Fegyverek táblázatban rányomok a fegyver nevére, részletes adatokat ad:
- harcértékek aktoronként
- melyik elsődleges/másodlagos
- extrák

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

#### webapp

Felszerelés-pont és annak MGT hatásának bekötése - funkcionális hiány. A felszerelés_terhelés context-változó három élő helyen (useHarcComputed.ts, kp-calc.ts + 2 golden teszt) hardcode-olt 0.

A fegyverhossz → felszerelés_pont leképezés (egykezes 0 / másfélkezes 1 / kétkezes 2) megvan a generátorban, de a webapp MGT-számításába nincs bekötve. Emiatt a kétkezes fegyverek felszerelés-terhelése jelenleg egyáltalán nem érvényesül a harckeretben. Ez valódi számítási hiány, nem csak kozmetika.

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

Karakter-adatmodell (nagyobb, önálló feature):

Karakter-séma custom fegyver támogatás. A karakter.yaml fegyverek[].alap még mindig csak katalógus-lookup kulcs (# lookup kulcs → fegyverek.json - a komment is elavult, fegyverek_v2.json-ra kéne). Nincs custom mező, tehát a Fegyvergenerátorral gyártott egyedi fegyvert a karakter nem tud tárolni. Nyitott tervezési kérdés is tartozik hozzá (build-time vs runtime kiszámítás).

<br />

---
## [Feature tesztek](feature.teszt)

Elvégezni.

<br />

---
## [Karakteralkotás manual step-by-step](TODO.karakteralkotas.manual)

Elkészíteni.

---
