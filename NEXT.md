## Új Szituációk

- [Dávid szituációinak feldolgozása](TODO.szituaciok.david)
- Új Szituációk létrehozása
  - Pajzs ártalmatlanítása: leírni, hivatkozni
    - beledobálás (dárda, dobófejsze)
    - leverni a VÉ-jét (Pajzsrongálás fegyver-extra fegyverrel)
  - Történelemismeret
  - Humán ismeret próbák
  - Mérgezés: méregkeverés, méregállenállás -- ezekre linkek csak
- data layer: képzettségek kapcsolódó Szituációk -- link lista update

<br />

---
## Vajákos-készítmény-generátor

[STUDY.vajakos.keszitmeny.generator](STUDY.vajakos.keszitmeny.generator.md)

<br />

---
## Alkimista készítmény generátor

Kitalálni. A Vajákos

<br />

---
## Fortély kiterjesztés: statikus bónusz vagy E/H

Most E/H, de a statikus bónuszt beszéltük meg. Viszont: lehet, hogy mégis maradjunk az E/H metódusnál.

- `revert 17d7a1fe`
- webapp alatt is
- Még 1x átgondolni
- Hány 2 fokú fortély terjeszt ki most? `7 db`.

```
1. statikus bónusz:
   letilt; -3;+2
      --- ezt beszéltük meg, de billegősen
2. E/H
   letilt, Hátrány-2; semmi; Előny+1
      --- most ezen vagyunk, webapp is
```

<br />

---
## Review: Freevo ADR

[ADR.bonusz.maximalizalas](ADR.bonusz.maximalizalas)

 Mi legyen a negatív buffokkal? Ott is legyen "cap"? `-6` esetleg.

<br />

---
## Hangolás: [Státuszok, Hatások](https://github.com/kaktusztea/szilankrpg/blob/master/md/080_hatasok_es_statuszok.md) tesztelése

- webapp
  - tartalmi konzisztencia check md vs data-layer vs code
  - webapp működés stressz teszt -- edge case hibák felfedezése
  - Playwright végignyomogatás
- Kellően gyors harcban?
- Mennyire molyolós?
- Mi van ha több Státusz egyszerre súlyt valakit?

<br />

---
## Hangolás: Fegyver értékek

DEVSTATE elem: "Fegyverek: hangolás és utómunka"

### Fegyver extrákat kiosztani több fegyverre - ha indokolt

- Manőver Áttörés alkalmas
  - Megkapják fegyverek
    - közepes pajzs
    - nagy pajzs
    - ⭕ És még?
- Manőver Csonkolás alkalmas
  - Megkapják fegyverek:
    - ⭕ ???
- - név: Manőver Lovas megakasztása
  - Megkapják fegyverek:
    - Pika
    - ⭕ ???
- Manőver Mesterjel alkalmas
  - Megkapják fegyverek:
    - Tőrkard
    - ⭕ ???
- Manőver Távoltartás alkalmas
  - Megkapják fegyverek:
    - Pika
    - ⭕ ???

### Sebzés mátrixot balanszolni

Mert eléggé egyenlőtlen

### Fegyverek összevonása

`1` manifesztum alatt több név. Pl. "Hosszúkard" alá
  - hosszúkard
  - mesterkard

### ❗Összehasonlítás

 A régi fegyver v1 értékekkel.

<br />

---
## [Feature tesztek](feature.teszt)

Elvégezni.

<br />

---
## Példamérgek

Létrehozni őket.

---
