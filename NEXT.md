## Státuszok: "Szellemi képzettségpróbákra" (md) vs `szellemi_próba` (data)

A Próba-kategóriák ökölszabálya (`010_11`) szerint a Szellemi próba Képzettség- ÉS Tulajdonságpróba is lehet (a dobás Tulajdonsága dönt). A data `szellemi_próba` célja így működik (`statusz-proba.ts` → `hatásVonatkozik`). A `082` Hatásai viszont "Szellemi **képzettség**próbákra" szólnak.

Érintett (md szöveg → data cél: `szellemi_próba`):

- Fizikai (1) Fáradtság, Fejfájás: Hátrány-1
- Fizikai (2) Kimerültség: Hátrány-2
- Indulat (3) Őrjöngés: Automatikus kudarc
- Szellemi (2) Eltompultság: Hátrány-1
- Szellemi (3) Delírium: Hátrány-2 (nem-mágikus)
- Zavar (1) Kizökkent: Hátrány-2
- Zavar (2) Megrendült: Automatikus kudarc

Képzettségpróbán a kettő ugyanaz. A különbség a puszta Szellemi Tulajdonságpróba (Intelligencia, Emlékezet, Önuralom, Érzékenység). Ma a data szerint pl.:

- fáradt karakter (Fizikai 1): Hátrány-1 egy sima Intelligencia-próbára
- megrendült karakter (Zavar 2): automatikus kudarc minden Önuralom Tulajdonságpróbán (Késztetésnek ellenállás is)
- őrjöngő karakter (Indulat 3): automatikus kudarc minden Érzékenység-próbán

#### Nyitott döntések

- ⭕ (A) md igazodik a data-hoz: a 7 helyen "Szellemi próbákra" (Delírium: "Nem-mágikus szellemi próbákra"). Data/kód nem változik, a `030_07` kivonat maradhat. Következetes az ökölszabállyal.
- ⭕ (B) data igazodik a md-hez: új próba-cél (pl. `szellemi_képzettségpróba`: csak Képzettségpróba + Szellemi Tulajdonság) az `esemenyek.yaml`-ba és a `hatásVonatkozik`-ba, a 7 előfordulás cél-cseréje, regressziós snapshot frissítés. A Szellemi Tulajdonságpróbák kiesnek.

<br />

---
## Webapp: Véreztetés manőver módosító auto-választás fegyver jelleg alapján

Véreztetés (1) / (2) "Fegyver sebzés típus" Helyzetfüggő módosító (`-2` Szúró, `0` Vágás egyenes penge, `+2` Vágás íves penge) jelenleg kézi sor.

A fegyvermódoknak van `jelleg` mezője (`szúró` / `vágó-egyenes` / `vágó-íves` / `zúzó`, `fegyverek_v2.json`), ezzel automatikusan előválasztható.

- Új feltétel-prefix: `fegyver_sebzésjelleg:<jelleg>` (`konstansok.yaml` → `feltétel_prefixek`, az `ellenfél_fegyver_sebzésjelleg` párja)
- `szitFeltételTeljesül` (`engine/harc/manover-dobas-calc.ts`): az aktív fegyver módjának `jelleg`-ével összevetni
- `manoverek.yaml`: `véreztetés_1` / `véreztetés_2` sorai kapják meg a feltételt
- Unit teszt + `engine_spec.md` §42 prefixlista + `AGENTS.md` "Feltétel rendszer"

### Hatás követelmény

legyen bevitt seb (páncélon átment)

### Nyitott döntések

- ⭕ Melyik mód számít?
  - (a) mindig az elsődleges mód (kicsi változtatás, másodlagos módnál kézi átkattintás)
  - (b) a Manőver popup is kap módválasztót több módú fegyvernél (pl. Kés: íves vágás / szúrás), az előválasztás ahhoz igazodik. Most a választott aktor csak a Támadó dobás popupban él (lokális state), sessionben nincs.
- ⭕ Zúzófegyver: nincs rá sor. Maradjon kijelöletlen, vagy kerüljön be `99` "nem kísérelhető meg" sor `fegyver_sebzésjelleg:zúzó` feltétellel? (md-ben nincs rögzítve)

<br />

---
## Vérzés Hatások (1,2)

- közepes: `-2 ÉP / kör`
- erős: `-4 ÉP / kör`

Ezt hangolni:
- közepes: `X kör` alatt kivérzik egy átlagember (`40 ÉP`)
- erős: `Y kör` alatt kivérzik egy átlagember (`40 ÉP`)

🟡Márk:

```
(1) 75%
(2) 50%
```

"A száz százalék az, amennyi kör alatt átlagosan le lehet verni az Ép-jét (nem a Vé-jét) maxról 0-ra. Ezt a vérzés ennyi időre csökkenti (továbbra is verik le az Ép-jét). Ezt AI tudja kiszámolni, mert sokváltozós egyenlet ez, és rengeteg harc átlagát kell nézni. Érdemes lenne headlessben futtatni erre teszteket a karakteralkotóban."

<br />

---

## Vajákos-készítmény-generátor

Pilot STUDY: Vajákos-készítmény-generátor: [STUDY.vajakos.keszitmeny.generator](STUDY.vajakos.keszitmeny.generator)

❓Kérdés: Legyen ez egy közös vajákos-alkímia-készítmény generátor❓
- Vannak készítmények, amikbe mindkettő kellhet
- Talán egyszerű, mint 2 külön generátor

<br />

---
## Alkimista készítmény generátor

Kitalálni. A Vajákos-készítmény-generátor mintájára.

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
## Státusz változások webapp alatt

Adj példákat: hogy tesztelhetem a webapp felületén a Státusz változásokat?

<br />

---
## [Feature tesztek](feature.teszt)

Elvégezni.

<br />

---
## Méreglista

Létrehozni konkrét mérgeket.

---
