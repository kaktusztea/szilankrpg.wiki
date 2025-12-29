# Tervezésnapló: Varázslás Erőssége, kimerülés
**2025-12-22**

## ⚜️ MODELL-A: Tradíció szint == Erősség

### Max Erősség

```
Max varázslat Erősség == Mágia Tradíció képzettség
```

### Keret, Kimerülés

Egy keretet kapsz, amely megadja, hogy a jelenetben (egy teljes harc) hány darab, mekkora erősségű varázslatot lőhetsz el.

```
Max E:   1 db
Max E-1: 2 db
Max E-2: 3 db
Max E-3: 4 db
Ez alatt bármennyit.
```

Példa: Vulgármágia: `7.szint`

```
7 E: 1 db
6 E: 2 db
5 E: 3 db
4 E: 4 db
Ez alatt bármennyit.
```


Ha mondjuk ellőttél már `3`db `5`-ös Erősségűt, akkor ellőhetsz további `5`-ösöket is, - ha épp úgy akarod - a magasabb (`6,7`) "pool"-ok kárára is.

---
### 🔆Vállalás varázslásra

Mint [Tulajdonság és Képzettségpróbáknál](https://github.com/kaktusztea/szilankrpg/blob/master/md/030_06_01_kepzettsegproba.md#v%C3%A1llal%C3%A1s-%C3%A9s-kritikus-hiba): ekkor magasabb erősségű varázslatot is megpróbálhatsz ellőni, de ez elég veszélyes: rontásnál elszabadul a mágia.

#### 🔆Vállalás-A modell

Vállaláskor mindig egy teljes "sort" ki kell húznod (bármelyiket).

```
Max:   1 db
Max-1: 2 db  ← például ezt a sort
Max-2: 3 db
```

Ha már "megkezdted" az egyiket, akkor kipótolhatod egy felsőbb sorból a hiányzó elemet.

#### 🔆Vállalás-B modell

Annyi sort kell kihúznod, amennyit vállalsz. Ez szigorúbb.


---
### 🔆Összeszett próba varázslás Erősségnél

Nagyobb, hosszabb varázslatoknál a KM előírhat összetett próbát. Példa:

```
1 db 7E
2 db 6E
+ tovàbb tart a varázslás
```

------
### Lekorlátozások (opcionális?)

⚜️ Varázslat Arkánumának szintje lekorlátozza a Max E-t ha alacsonyabb, mint a Tradíció.

---
#### 🔆Vállalás-A

Ilyenkor egy teljes "sort" ki kell húznod. Pl az alábbiak közül bármelyiket:
Max:   1 db
Max-1: 2 db
Max-2: 3 db
Ha már "megkezdted" az egyiket, akkor kipótolhatod egy felsőbb sorból a hiányzó elemet.

#### 🔆Vállalás-B

Annyi sort kell kihúzni, amennyit vállalsz. Ez szigorúbb.

<br />

<br />

---
---
## ⚜️ MODELL-B: Mágia Erőssége Erősség-próbával

```
Arkánum-1 + Tulajdonság + k10
   vs.
Formula-1 meghatározott Erőssége


Arkánum-2 + Tulajdonság + k10
   vs.
Formula-2 meghatározott Erőssége
...
```

A manafókuszba húzott mágikus energia nagyságát adja meg az Erősség értéke. A hatás nagyságát, a változtatás nagyságától függő, változtató/romboló, stb. erőt befolyásolja, valamint az **Időtartam** kitolást is ennek növelésével lehet elérni.

Az Erősségnek nincs köze a formulák komplexitásához. Lehet egy gyenge (alacsony Erősség), de szofisztikált (magas komplexitású) varázslat is. Az egyes formuláknak **nincs alap Erősségük**, amit növelnie kéne a mágiatudónak. A varázslatban minden mozaiknak/formulának saját Erőssége van és a mágia létrehozója dönti el, hogy ezek mekkora szintűek legyenek. Az **Erősség** növelésének nem csak romboló varázslatoknál van értelme, pédául ha egy mentálvarázslatot jól felerősítek, nehezebb lesz azt destruálni és a természetes lebomlása is tovább tart.

Az Erősséget a kiszámolt Erősségen felül önkényesen is tovább erősítheti a varázsló a változtató/romboló erőt nem növelve - pusztán a mágia későbbi nehezebb destruálása végett. Ezt hívjuk "**Megerősítés**nek".

Amennyiben a játékos nem adja meg az Erősséget, akkor az egyes mozaikok automatikusan
- ⭕a. 1-es Erősségüek lesznek
VAGY
- ⭕b. az adott Arkánumban való jártasság szintjével (max biztos tudás) egyeznek meg

Itt is a mozaikhoz tartozó Arkánumok szintjéhez mérjük a próbát.  Ha biztos tudással megvan, nem kell dobni.  Bármelyik próba rontása esetén a mágia széthullik, a következmények a rontás mértékétől függnek. A siker mértéke (mennyivel lett meg) nem számít.
#### ⚡Példa-1
Ailtas, a varázslótanonc ismert Arkánumai (mágiaiskola-képzettségek):
```
Elemi mágia: 5.szint
Fénymágia:   4.szint
```

**A varázslat**: "Vízes tűzgolyó", azaz tűzgolyó idézése, ami fénymágiával vízgömbnek tűnik.
Ailtas kicsit több naftát (`8.szint`) tol bele az Elemi mágiából, mint amit biztos kézzel meg tudna tenni - kockáztat.

**Formulák:**
```
Elemi mágia - Őselem idézése (8. szint)
  → Erősség: 8 (próba: 5 + Tulajdonság + k10   vs.  célszám: 8)

Fénymágia   - Mozgó Illúzió (4. szint)
  → Erősség: 4 (biztos tudásból megvan)
```

<br />

---
## Vegyes ötletek - modell független

###  Varázsláskor Mágikus akaratra (Aura)

- Hátrány-1,2 ; Előny+1,2
- összhangtól függően, vagy más körülménytől

<br />

---
