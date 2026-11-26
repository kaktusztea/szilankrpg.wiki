## Agóra feldolgozása

Beírni mindent.

---
## Webapp: Véreztetés módosító auto-választás fegyver jelleg alapján

Véreztetés (1) / (2) "Fegyver sebzés típus" Helyzetfüggő módosító (`-2` Szúró, `0` Vágás egyenes penge, `+2` Vágás íves penge) jelenleg kézi sor.
A fegyvermódoknak van `jelleg` mezője (`szúró` / `vágó-egyenes` / `vágó-íves` / `zúzó`, `fegyverek_v2.json`), ezzel automatikusan előválasztható.

- Új feltétel-prefix: `fegyver_sebzésjelleg:<jelleg>` (`konstansok.yaml` → `feltétel_prefixek`, az `ellenfél_fegyver_sebzésjelleg` párja)
- `szitFeltételTeljesül` (`engine/harc/manover-dobas-calc.ts`): az aktív fegyver módjának `jelleg`-ével összevetni
- `manoverek.yaml`: `véreztetés_1` / `véreztetés_2` sorai kapják meg a feltételt
- Unit teszt + `engine_spec.md` §42 prefixlista + `AGENTS.md` "Feltétel rendszer"

Nyitott döntések:

- ⭕ Melyik mód számít?
  - (a) mindig az elsődleges mód (kicsi változtatás, másodlagos módnál kézi átkattintás)
  - (b) a Manőver popup is kap módválasztót több módú fegyvernél (pl. Kés: íves vágás / szúrás), az előválasztás ahhoz igazodik. Most a választott aktor csak a Támadó dobás popupban él (lokális state), sessionben nincs.
- ⭕ Zúzófegyver: nincs rá sor. Maradjon kijelöletlen, vagy kerüljön be `99` "nem kísérelhető meg" sor `fegyver_sebzésjelleg:zúzó` feltétellel? (md-ben nincs rögzítve)

<br />

---

## Vajákos-készítmény-generátor

[STUDY.vajakos.keszitmeny.generator](STUDY.vajakos.keszitmeny.generator)

<br />

---
## Alkimista készítmény generátor

Kitalálni. A Vajákos-készítmény-generátor mintájára.

<br />

---
## Fortély kiterjesztés: statikus bónusz vagy E/H

🔵Agóra-döntés: Csináltatni statisztikákat. Játékkos feeling-et is figyelembe venni.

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
