# ⚜️ Fő backlog

## Kombó-folyamatok feltérképezése

→ "Szilánk elemzés: Láncolt tápolás" doksit átnézni

Pl. egy manőver kialakít egy helyzetet, amire egy másik bónusz is hozzátesz. Keresni túlbonyolított ÉS/VAGY rejtett táp-halmozásokat lehetővé tévő mechanikákat és egyszerűsíteni őket

<br />

---
### Kisebb / adat-jellegű TODO

Láthatatlan ellenfél - taktika vs státusz döntés (tervezési kérdés).

<br />

---
## Manőverek: Helyzetfüggő módosítók

Most Nehézséget módosítanak. Legyen dobásmódosító, mint máshol?

Átgondolni. Webappon átvezetni.

<br />

---
## Méregrendszer - Agóra előkészítés

- Hatóidő: "X szegmens". Itt e helyett narratívabb időegység legyen:
  - kör ??
  - jelenet ??

<br />

---
## Fegyver Ár

Származtatott. A standard fanyelű lándzsa az 1x. Paraméterek adjanak szorzót.

<br />

---
## Szabálykönyv: fegyverek fejezet

- 068_01_11_fegyver_extrak  -- update!
- elmagyarázni a fegyver mezőket.

A meglevő Fegyverek fejezetek elég kuszák, a legtöbben csak egy "symlink" van. Újra kéne struktúrálni.

<br />

---
## [Fegyvergenerátor fejezet](https://github.com/kaktusztea/szilankrpg/blob/feat/fegyver_v2/md/068_10_fegyvergenerator.md) kitöltése

Hangsúlyozni, hogy ez nem a játék része. Path a sources/fegyverek/ alá, hogy ott lehet belepiszkálni.

<br />

---
## Manőver Helyzetfüggő módosító <> fegyver extra

Már van: Precíz támadás -- Tőrkard (pontos)

Nézzük meg, hogy van-e még több ilyen "extra", ami manőverhez ad Helyzetfüggő módosítót.

Ha nincs, akkor lehet, hogy érdemes lenne. NEM kell mindegyik Manőverhez, néhány kiemeltnek kéne adni, ami NEM a legtáposabb. Pl. Lefegyverzés/Fegyvertörést NE tápoljuk tovább.

<br /><br />

---
---
# ⚜️ Átfogóbb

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
# ⚜️ Webapp

## DEVSTATE

```
- Láthatatlan ellenfél (döntés)
- Egységes effekt-modell (§42, 3. fázis)

- TODO: Harc alakzatban (§28)
- TODO: Méreggenerátor (§39)
- TODO: Belharc rendszer (§21.4)

- hatasok.yaml - letezik, up-to-date, de nem hasznalja a webapp
```

---
## Felszerelés funkció bevezetése

Új modell van.

<br />

---
## Roham taktikák

VÉ csökkentés: dupla.

Ez nem-talált esetén is...? Ha igen, azt is ki kéne írni Sebzésnél.

<br />

---
## NJK harcértékei gyorsan láthatóak legyenek

```
KÉ: x
TÉ: y
VÉ: z
```

- Chip-en hover egérrel: floating window
- Fix box fejlécben

<br /><br />

---
---
# ⚜️ Hangolások

## Fegyver értékek hangolása

- Sebzés mátrixot balanszolni, mert eléggé egyenlőtlen.
- Fegyverek összevonása: 1 manifesztum alatt több név. Pl. "Hosszúkard" alá
  - hosszúkard
  - mesterkard

❗Összehasonlítás a régi fegyver v1 értékekkel.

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
