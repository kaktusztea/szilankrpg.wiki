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
## ⚜️ MODELL-B: Varázslás utáni kimerülés - Rizikó varázslatnál

Amennyiben a varázsló olyan mágiát használ, aminél nem biztos tudásból varázsol (Rizikó), mind az Erősség, mind a Komplexitás esetén csökken a használt Arkánum szintje - ideiglenesen.

#### 🚧Modell-1

Itt nem csak a Rizikót írjuk le.

- At will varázslatok: ezekre nincs kimerülés (mert biztos tudásból megy)
- Rizikó: `Hátrány-1` X időre. Ha ezen belül varázsol, utána `Hátrány-2` és a cooldown számláló is újraindul

Varázslás hossztól függő kimerülés:
- Harci
- Nyugalmi
- Ceremoniális: minden tipusúra `Hátrány-1` vagy `Hátrány-2` Y ideig

#### 🚧Modell-2

Varázsláskor minden felhasznált Arkánum (mágiaiskola) képzettség értéke ideiglenesen csökken. Ez által az Erősség és Komplexitás próba is nehezedik.🚧

- 🚧modell-a: használt Arkánum szint: 1-5→ 0 csökkenés;&nbsp; 6-10→ 1 csökkenés;&nbsp; 11-15→ 2 csökkenés
- 🚧modell-b: 1:1 csökken annyival, amelyik szinten használva volt (ez elég kemény)
- 🚧modell-c: 1/3 annyival csökken, amelyik szinten használva volt (ez jobb, de számolgatós....)
- 🚧modell-d: ha biztos tudásból megy, akkor 0 csökkenés, felette 1 (2, 3?) csökkenés

#### 🚧Modell-3

A túlcsúszás mértékével csökkenjen ideiglenesen a **Tradíció képzettég** szintje. Legyen pluszban ugyanennyi FP "sebzés" is?

A Támadások (Varázslások) száma is bejátszik. A nagyobb Erejű varázslatoknak nagyobb a Varázslás-Sebessége, így ritkábban lehet ellőni ilyen varázslatokat. ezt magyarázhatjuk a Kimerüléssel is.

---
