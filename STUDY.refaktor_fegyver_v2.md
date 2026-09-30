# STUDY: feat/fegyver_v2 branch átfogó refaktor (belépő-doksi)

> Státusz: **TERV** (2026-09-30). Ez egy BELÉPŐ-doksi egy FRISS session számára: olvasd be
> ELŐSZÖR, majd a `web/karakter/refactorlog/*.md` naplókat (tanulságok, csapdák), és csak utána
> kezdj. AGENTS.md: nagy refaktor / halott kód / data layer előtt a refactorlog KÖTELEZŐ olvasmány.

---

## 0. A feladat (user)

Átfogó, "clean code" refaktor a `feat/fegyver_v2` branch teljes tartományára:

- **Commit range**: `0c39772c..feat/fegyver_v2` (a kiágazás óta az egész branch). Ellenőrzött:
  **53 commit, 355 fájl, +7020/-3948** - nagy terep.
- **Fő célok**:
  1. **Konstansok kimozgatása** a `data/sources/konstansok.yaml` alá (data layer elsőbbség - AGENTS.md).
  2. **Erős modularizáció** (nagy fájlok szétbontása, felelősség-tisztítás).
  3. **Clean code** (olvashatóság, konzisztencia).
  4. **Dead code eltávolítás** (elárvult fn-ek, kivezetett ágak maradványai).

---

## 1. Miért most / kontextus

A `feat/fegyver_v2` branch a fegyver v2 migráció fő ága. A branchen sok inkrementális munka történt
(v2 adatmodell, idea_default, extrák, kétkezes, távharc v2, pajzs-kivezetés). A gyors iteráció után
most jön a konszolidáció: a felhalmozódott hardcode, duplikáció, halott kód és a túl nagy modulok
rendbetétele - MIELŐTT a branch mergelődik.

---

## 2. A terep (mérve, 2026-09-30)

- `konstansok.json` már **54 kulcsú** (sok konstans MÁR itt van) - a refaktor a MARADÉK hardcode-ot
  keresi, nem nulláról épít.
- **FONTOS megkülönböztetés** (különben zajos a keresés): a `?? 0` / `?? 1` **fallback**-ok NEM
  hardcode-konstansok (védő default-ok) - ezeket NE mozgasd. A valódi cél: beégetett BALANSZ/KÜSZÖB
  számok (pl. egy `* 2`, `> 16`, `=== 20` a logikában), amelyek a data layerbe valók.
- Két külön konstans-világ, NE keverd:
  - `data/sources/konstansok.yaml` → `konstansok.json` (webapp runtime).
  - `data/sources/fegyverek/konstansok.yaml` (fegyvergenerátor belső - a `code/balance` használja,
    NEM megy át a `generate_tables.py`-n; l. fegyvergenerátor-overview invariáns).
- Reactive engine: a kalkuláció nagy része `data/rules.json` (53 szabály) - a formula-nyelv az
  elsődleges hely a számításra, a hardcode CSAK ott indokolt, ahol a reactive nem elég (2D lookup,
  per-fegyver override) - l. AGENTS.md "Data layer elsőbbség".

---

## 3. Korábbi refaktor-logok (KÖTELEZŐ olvasmány, tanulságok)

`web/karakter/refactorlog/` - mind "AI ügynök célközönség", csapdákkal + detektáló scriptekkel:

- `2026-09-09.md` (nagy, 14 szekció) - a legátfogóbb korábbi refaktor.
- `2026-09-11.md`, `2026-09-15.md`, `2026-09-20.md` - fortély-mods, effekt-modell, egyéb.
- `2026-09-30.md` (mai) - fegyver v2 idea_default + kétkezes + távharc v2 + extra-prefix. Csapdák:
  közös teszt-fixture (`load-gamedata.ts`), 0-index falsy, dist-postbuild, SP -99 sentinel.

Ezekben KÉSZ detektáló scriptek és rögzített konvenciók vannak - használd őket újra, ne írj újat.

---

## 4. Javasolt megközelítés (a nagy terep miatt fázisokban)

> A 355 fájl miatt EGY menetben kockázatos. Javasolt: fázisokra bontva, mindegyik után `npm run build`
> (18s, teljes: test + tsc + bundle) + git-commit, hogy a regresszió lokalizálható legyen.

1. **Felmérés** (módosítás nélkül): a `0c39772c..HEAD` diff átnézése, a hardcode / duplikáció /
   halott kód / túl nagy modulok listázása. Delegálható sub-agentnek (a fő context védelme).
2. **Konstans-kimozgatás**: a valódi beégetett balansz-számok → `konstansok.yaml` (+ séma + a webapp
   olvassa). Fázisonként egy témakör (pl. harc, páncél, manőver).
3. **Dead code**: az elárvult fn-ek/ágak (pl. `process_fegyverek.py` a pajzs+távharc kivezetés után -
   l. STUDY.tavharc_v2 "Hátra"; a `code/lib` másik fogyasztója `generate.markdown.py`, óvatosan).
4. **Modularizáció**: a túl nagy fájlok szétbontása felelősség szerint (a MAP.md a jelenlegi
   felelősség-térkép - frissítsd, ahogy bontasz).
5. **Clean code**: konzisztencia (naming, komment-nyelv angol, magyar UI), a workaround-regiszter
   (gui_spec) átnézése.

Minden fázis végén: build zöld + refactorlog-bejegyzés (mit, miért, milyen csapda).

---

## 5. Veszélyek / csapdák (a mai + korábbi tanulságokból)

- **Közös teszt-fixture**: `src/__tests__/load-gamedata.ts` a VALÓS JSON-okat tölti - egy tábla
  átnevezése látszólag nem kapcsolódó teszteket bukhat (ENOENT). Refaktornál erre figyelj.
- **`?? fallback` ≠ hardcode**: ne mozgasd a védő default-okat konstansba (zaj).
- **A generátor a mérvadó** (fegyvergenerátor-overview): a `code/balance/*.py`-ban a balansz-számok a
  `data/sources/fegyverek/konstansok.yaml`-ból jönnek - ott NE tegyél a webapp `konstansok.yaml`-ba
  valót (két külön world).
- **naming-lint csak yaml-ra fut** (`data/gen/naming_lint.py`), a JSON source-okra (fixed) nem.
- **Séma strict**: új konstans-kulcs → a `konstansok.yaml` séma + minden érintett source frissítendő.
- **Backward-compat NEM kell** (localStorage invalidálható) - de a golden tesztek (TÉ/VÉ/SP/CÉ) NE
  változzanak érték szerint (a refaktor viselkedés-megőrző).

---

## 6. Gyors belépő parancsok (friss session)

```
# 1. A range áttekintése
git -C /repo/github/szilank.code log --oneline 0c39772c..feat/fegyver_v2
git -C /repo/github/szilank.code diff --stat 0c39772c..feat/fegyver_v2 | tail -30

# 2. Kötelező olvasmány
web/karakter/refactorlog/*.md   (különösen 2026-09-09 és 2026-09-30)
data/docs/AGENTS.md, MAP.md, DEVSTATE.md

# 3. Build (verifikáció, ~18s)
cd web/karakter && npm run build
```

---

## 7. Kapcsolódó, még nyitott tételek (a refaktorral érintkezhetnek)

- `process_fegyverek.py` teljes kivezetése (STUDY.tavharc_v2 "Hátra") - a dead-code fázis része lehet.
- Egységes effekt-modell §42 3. fázis (a `calcFortelyMods` + hatás-operátorok beolvasztása) - NAGY,
  külön; a modularizáció érintheti, de a big-bang effekt-motor NEM ennek a refaktornak a célja.

---

## 8. Emlékeztető a munkamódra

- Tervet SOHA ne hajts végre automatikusan - mutasd be, kérj jóváhagyást (AGENTS.md workflow).
- Nagy/kockázatos lépés előtt kérdezz. A 355 fájl miatt a fázisos, commit-onkénti haladás a biztonságos.
- A refaktor VISELKEDÉS-MEGŐRZŐ: a build (496 teszt jelenleg) végig zöld maradjon.
