# ⚜️ Fő backlog

## Szabálykönyv: fegyverek fejezet

- Elmagyarázni a fegyver v2 mezőket.
- A meglevő Fegyverek alfejezetei elég kuszák, a legtöbben csak egy "symlink" van. Újra kéne struktúrálni.

### Fegyverek főfejezet

- Fegyverhossz kategóriák
- Fegyverek sebzése
  - Elsődleges
  - Másodlagos
  - Alkalmatlan
- Másfélkezes és Kétkezes fegyverek egy kézzel forgatva
- Puszta kéz
- Nyílpuskák
- Érintő támadás
  - 1 sor
- Erőbónusz limit
  - link: 064_02_06_erobonusz_erolimit.md
- Átütés
- Fegyver mozgásgátló hatása (2 sor)
  - ❌ Fegyverekre **nem** a páncélokra alkalmazott [MGT](069_03_MGT) pontrendszert használjuk.
  - ✅ Egyes fegyverek a [Felszerelés keretet](010_03_06_felszereles) csökkentik.
- Fegyverek minősége (Ideája)
  - táblázat
- Fegyver extrák
  - yaml-nek megfelelő kivonat

HIÁNY:
- ⭕ Fegyverek kalkulált értékei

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
- TODO: Harc alakzatban (§28)
- TODO: Méreggenerátor (§39)
- TODO: Belharc rendszer (§21.4)
```

<br />

## Effekt modell

⭕Egységes effekt-modell (§42, 3. fázis)

⭕hatasok.yaml - letezik, up-to-date, de nem hasznalja a webapp

```
Hatás: Sebzés csökkentett
- sehol nem használt
- van még ilyen Hatás, ami sehol nem használt?
```

<br />

## Felszerelés: méret - "nincs" helyett

Valami értelmesebb kifejezést, ami jelzi, hogy nincs a test-felszerelésben épp benne.

- KÜLSŐ: ÚJ, jelentése: külső tárolóban (lovon, szekéren)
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
