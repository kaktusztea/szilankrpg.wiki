# ⚜️ Fő backlog

<br />

## Felszerelés MGT / Akadály / Páncél MGT

- Akadály: hosszútávú hatás
  - nincs harcérték változás
  - Státusz: Fizikai (1,2)
- Páncél MGT (Erő csökkenti!)
  - Hajlékonyvért: `-1` Harckeret
  - Merevvért: `-1` Harckeret, `-1 TÉ` -- Merevvértviselet fortély csökkenti (`5/10/15`)
- Felszerelés MGT: minden túlcsorduló Felszerelés pont
  - 1 Felszerelés MGT: `-1 TÉ`, `-1` Harckeret
  - Felszerelés pontokat emészt fel
    - nagy fegyver
    - súlyos fegyver ("súly" paraméter)
    - közepes, nagy pajzs
    - páncél
      - Hajlékonyvért 50%+ fedésben
      - Merevvért 50%+ fedésben
- Státusz: Páncél akadályoztatása -- Páncél MGT hatása Fizikai Tulajdonságpróbákra és Képzettségpróbákra
  - 0-7  MGT: nincs büntetés
  - 8-10 MGT: Hátrány-1 próbákra
  - 11-13 MGT: Hátrány-2 próbákra
  - 14+ MGT: Automatikus kudarc
  - Merevvértviselet fortély MGT csökkentő hatása a próbákra is hatással van!
    - ⭕ Ez nincs benne a fortély leírásában!!⭕
- Státusz: Fegyver/Pajzs akadályoztatása (1, 2) -- Méret alapján, KM döntése, nem számszerűsített
  - Hátrány-1;2 Fizikai Tulajdonságpróbákra
  - Hátrány-1;2 Fizikai Képzettségpróbákra

---
Nagyon összefolynak és az MGT is belekeveredik. Rendet vágni.

```
- 068_01_09_fegyver_mozgasgatlo_hatasa.md
- 069_03_pancel_MGT.md
    - Akadály: 0,1,2
- 082_statuszok.md -- Fegyver/Pajzs akadályoztatása (1, 2)
- 010_03_06_felszereles.md
```

#### Páncél akadályoztatása
- számítson, hogy fel van-e véve, vagy "csak" cipelve háton, darabokban?
- ne, legyen egységes (mindegy)

BUG szabálykönyvben:
- Páncél MGT -- TÉ büntetést csökkenti: Erő Tulajdonság `1:1`
- De az Erő már csökkentette magát az MGT értéket is, így 2x hatna! TÖRÖLVE.

#### Fegyver v2-ben van

```
- súly: nehéz
- akadály: 0,1,2
- Extrák: övön_hordható
```

#### webapp

Felszerelés-pont és annak MGT hatásának bekötése - funkcionális hiány. A felszerelés_terhelés context-változó három élő helyen (useHarcComputed.ts, kp-calc.ts + 2 golden teszt) hardcode-olt 0.

A fegyverhossz → felszerelés_pont leképezés (egykezes 0 / másfélkezes 1 / kétkezes 2) megvan a generátorban, de a webapp MGT-számításába nincs bekötve. Emiatt a kétkezes fegyverek felszerelés-terhelése jelenleg egyáltalán nem érvényesül a harckeretben. Ez valódi számítási hiány, nem csak kozmetika.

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
## Méregrendszer - Agóra előkészítés

- Hatóidő: "X szegmens". Itt e helyett narratívabb időegység legyen:
  - kör ??
  - jelenet ??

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
- MGT → próba-Hátrány automatizmus (§33.1)  (lásd lenn)
- Láthatatlan ellenfél (döntés)
- Egységes effekt-modell (§42, 3. fázis)

- TODO: Harc alakzatban (§28)
- TODO: Méreggenerátor (§39)
- TODO: Belharc rendszer (§21.4)

- hatasok.yaml - letezik, up-to-date, de nem hasznalja a webapp
```

---
## BUG: harcértékek -- páncél

Kiválasztok egy lemezpáncélt magas Idea értékkel (`+3`), utána váltok Lánc struktúrára, aminek `-1;+1` az Idea limitje. De az aktuális Idea maradt `+3`.

TODO: struktúra váltásnál: aktuális Idea értékét reset-eljük `0` értékre VAGY az új struktúra default Idea értékére (most még nincs ilyen, de lehetne..?)

<br />

---
## Szinkron szabálykönyvvel

- f522788b: Új kiemelt fortély: Családos fortély
- 271eecd6: Tulajdonságpróba: Helyzetfüggő módosítók bevezetése, meglevő Nehézség módosítók átalakítása erre

<br />

---
## Roham taktikák

VÉ csökkentés: dupla.

Ez nem-talált esetén is...? Ha igen, azt is ki kéne írni Sebzésnél.

<br />

---
## NJK VÉ érkéke gyorsan látható legyen

```
KÉ: x
TÉ: y
VÉ: z
```

- Chipen hover: floating window
- Fix box fejlécben

<br />

---
## Manőverek: Helyzetfüggő módosítók

Most Nehézséget módosítanak. Legyen dobásmódosító, mint máshol?

Átgondolni.

<br />

### Kisebb / adat-jellegű TODO

Láthatatlan ellenfél - taktika vs státusz döntés (tervezési kérdés).

<br />

---
## MGT → Fizikai próba Hátrány

Megvalósítsuk-e automatikusan a webapp-ban?

Szabály (md/082)

```
Páncél MGT | Hatás Fizikai próbákra
   0-7     | nincs
   8-10    | Hátrány-1
  11-13    | Hátrány-2
     14+   | automatikus kudarc
```

- A Merevvértviselet fortély MGT-csökkentése a próbákra is hat (effektív MGT-t használ).
- Fegyver/Pajzs akadályoztatás: Hátrány-1/-2 (kézben tartott fegyver/pajzs alapján).

Nyitott döntés

A fegyver/pajzs-akadályoztatás próba-hatása külön sávon, vagy a páncél-MGT-vel összevonva számoljon-e (eltérő forrás: viselt páncél vs kézben tartott fegyver/pajzs).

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
