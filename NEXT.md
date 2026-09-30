# Következő lépések a fejlesztésben

<br />

## Refaktor

- konstansok kimozgatása konstansok.yaml alá
- teljes, átfogó refaktor. commit range: 0c39772c..feat/fegyver_v2
    - tehát a teljes feat/fegyver_v2 branch a kiágazás óta
    - erős modularizáció, clean code, dead code eltávolítás
    - olvasd be a korábbi refaktor logokat tanulságként

<br />

---
## SP:-99

`SP:-99`  → ezt kezelje a Sebzés ablak, tudja, hogy ez azt jelenti, hogy **nincs** sebzés.

<br />

---
## webapp fegyver infók

Fegyverek táblázatban rányomok a fegyver nevére (első oszlop), akkor overlay popup infó ablak, ami részletes adatokat ad:
- harcértékek aktoronként (azt is, hogy melyik elsődleges/másodlagos aktor) - csak fegyver harcértékek
- extrák neve
- anyag
- Idea
- harcmodor: x.szint

<br />

---
## Erő-követelmény mechanika

A súly fegyverparaméternél definiálva:
- nehéz súly → Erő-követelmény: 2
- súlyos súly → Erő-követelmény: +3

<br />

---
## Fárasztás érték

data layerbe (??) -- Ha Fárasztó taktika be van kapcsolva.

<br />

---
## Segédlet PDF frissítése

- fegyver v2-re

<br />

---
## `feat/fegyver_v2` merge

- Into master
- one file txt generátor input file lista még jó? Sok átnevezés volt

<br />

---
## Manőverek helyzetfüggő módosítók

Most Nehézséget módosítanak. Legyen dobásmódosító, mint máshol?

Átgondolni.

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
## Nagyon alap bestia páncél jellegek

Elég néhány belőle. Megfeleltetni a humán páncéloknak.

<br />

---
## Fegyver Ár

Származtatott. A standard fanyelű lándzsa az 1x. Paraméterek adjanak szorzót.

<br />

---
## Kombó-folyamatok feltérképezése

- "Szilánk elemzés: Láncolt tápolás" doksit átnézni
- Pl. egy manőver kialakít egy helyzetet, amire egy másik bónusz is hozzátesz
- Keresni túlbonyolított ÉS/VAGY rejtett táp-halmozásokat lehetővé tévő mechanikákat és egyszerűsíteni őket

<br />

---
## Távharc fegyverek - data layer

Még a markdown to json scriptekkel generálódnak. Ezeket kell majd migrálni?

<br />

---
## Webapp top domain url

Változóba kitenni.

<br />

---
## Új Szabálykönyv-fejezet a Fegyvergenerátorról

Hangsúlyozni, hogy ez nem a játék része. Path a sources/fegyverek/ alá, hogy ott lehet belepiszkálni.

<br /><br />

---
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

<br /><br />

---
---
# Hangolások

## Fegyver értékek hangolása

❗Összehasonlítás a régi értékekkel.

<br />

---
## Harcszimulátor fejlesztése

Hogy minél több szituációt le tudjunk fedni. Lehet, hogy nekem kéne konkrét helyzeteket leírni.

<br />

---
## Szilánk elemzések átnézése

- Szilánk elemzés: fortély táp
- Szilánk elemzés: képzettség táp

<br />

---
## [Státuszok, Hatások](https://github.com/kaktusztea/szilankrpg/blob/master/md/080_hatasok_es_statuszok.md) tesztelése

- Kellően gyors harcban?
- Mennyire molyolós?
- Mi van ha több Státusz egyszerre súlyt valakit?
