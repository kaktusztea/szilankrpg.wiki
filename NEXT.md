# ⚜️ Fő backlog

## Kombó-folyamatok feltérképezése

→ "Szilánk elemzés: Láncolt tápolás" doksit átnézni

Pl. egy manőver kialakít egy helyzetet, amire egy másik bónusz is hozzátesz. Keresni túlbonyolított ÉS/VAGY rejtett táp-halmozásokat lehetővé tévő mechanikákat és egyszerűsíteni őket

### Szorzók halmozása hogy működjön?

Agóra bejegyzés készítése.

- Szorzók egymást szorzozzák
- Szorzók összeadódjanak
- Legnagyobb szorzó számít

Értintett:

- vé_csökkentés - helyzet + taktika + fortély flat-ben összegződik, cap nincs
- vé_veszteség - duplázás-stacking
- vé (direkt VÉ-bónusz) - a Láthatatlanság + takarás eset
- SP (sebzéspont) - a flat SP-összeg (Orgyilkos + Roham + Támadás erőből fok + fegyver) cap nélkül fut, az Előny/Hátrány
  sebzés-clamp mellett
- té_dobás (támadó dobásbónusz) - itt nincs is semmilyen cap
- támadások_száma - nincs felső korlát
- kisebb: cé_dobás, mozgás, próbák (képzettség, tulajdonság, érzék)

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
-  A meglevő Fegyverek alfejezetei elég kuszák, a legtöbben csak egy "symlink" van. Újra kéne struktúrálni.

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
- Egységes effekt-modell (§42, 3. fázis)
- hatasok.yaml - letezik, up-to-date, de nem hasznalja a webapp
  
- TODO: Harc alakzatban (§28)
- TODO: Méreggenerátor (§39)
- TODO: Belharc rendszer (§21.4)
```

## Felszerelés: méret - "nincs" helyett

Valami értelmesebb kifejezést, ami jelzi, hogy nincs a test-felszerelésben épp benne.

- ÚJ: külső tárolóban (lovon, szekéren)
- MEGVAN: nincs nála ilyen (pl. fegyver, amihez amúgy ért)

## Akadály megvalósítása

webapp alatt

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
