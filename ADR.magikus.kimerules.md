## Tervezésnapló: Mágikus kimerülés
**2025-10-05**

Hogy modellezzük harcban a mágikus fáradást, hogy ne varázsolhasson folyamatosan max erővel a mágiatudó?

---
## Megoldási modellek

- `MODELL-A`: Erősség pool
- `MODELL-B`: Márk, Védő Értékhez hasonló, csökkenő érték
- `MODELL-C`: Bálint, képzettség Nehézség, ami nő
- `MODELL-D`: Mágia Erősség kumulatív érték vs threshold
- `MODELL-E`: `FP` begyűjtése
- `MODELL-F`: űKimerülés Rizikó varázslatnál

Választás után: ✅ ❌
  - Ezt választottuk, mert {érvek felsorolása}
  - Jó, mert {pozitív következmények felsorolása}
  - Rossz, mert {negatív következmények felsorolása}

<br />

## ⚜️`MODELL-A`: Erősség pool

Lásd [ADR: Varázslás Erőssége, kimerülés - "MODELL-A"](https://github.com/kaktusztea/szilankrpg/wiki/ADR.varazslas.erossege.kimerules#%EF%B8%8F-modell-a-trad%C3%ADci%C3%B3-szint--er%C5%91ss%C3%A9g)

<br />

---
## ⚜️`MODELL-B`: Márk, Védő Értékhez hasonló, csökkenő érték

- Érték Aurából számítva
- X érték harcon belül, ami folyamatosan fogy, mint a `VÉ`. Harc végén, ahogy a `VÉ` is - visszatér.

### 🌀Előny-hátrány

- Jó, mert {érv-1}
- Semleges, mert {érv-1}
- Rossz, mert {érv-1}

<br />

---
## ⚜️`MODELL-B`: Márk, Védő Értékhez hasonló, csökkenő érték

- Érték Aurából számítva
- X érték harcon belül, ami folyamatosan fogy, mint a `VÉ`. Harc végén, ahogy a `VÉ` is - visszatér.

### 🌀Előny-hátrány

- Jó, mert {érv-1}
- Semleges, mert {érv-1}
- Rossz, mert {érv-1}

<br />

---
## ⚜️`MODELL-C`: Bálint, képzettség Nehézség, ami nő

- Alap Nehézség: 6
- Minden varázslás növeli ezt a Nehézséget harc közben.
- Lehet skálázni is: ami erős, az jobban növeli (`[1;2;3]` ?)
- Képzettség: Összpontosítás? Mágia Tradíció? Aurafejlesztés? Valamilyen származtatott érték? Képzettségek átlaga?

### 🌀Előny-hátrány

- Jó, mert {érv-1}
- Semleges, mert {érv-1}
- Rossz, mert egy idő után - főleg alacsony szinten - minden varázslás előtt +1 próbadobás

<br />

---
## ⚜️`MODELL-D`: Mágia Erősség kumulatív érték vs threshold

Írogatjuk minden varázslásnál, hogy mekkora **Erősséget** lőttem el. Összeadjuk egy jelenet alatt. Ha elér egy thresholdot, valami fáradás hatás.

### 🌀Előny-hátrány

- Jó, mert {érv-1}
- Semleges, mert {érv-1}
- Rossz, mert {érv-1}

<br />

---
## ⚜️`MODELL-E`: `FP` begyűjtése

A mágikus fáradás megjelenhetne `FP` (Fáradság Pont) „begyűjtésével”.

Varázslatra jellemző testi tünetek (pl. tűzvihartól nagy fáradás, test kiszáradás, stb) (ez nem biztos, hogy kell...)

### 🌀Előny-hátrány

- Jó, mert {érv-1}
- Semleges, mert {érv-1}
- Rossz, mert {érv-1}

---
## ⚜️ MODELL-F: Varázslás utáni kimerülés - Rizikó varázslatnál

Amennyiben a varázsló olyan mágiát használ, aminél nem biztos tudásból varázsol (Rizikó), mind az Erősség, mind a Komplexitás esetén csökken a használt Arkánum szintje - ideiglenesen.

A Támadások (Varázslások) száma is bejátszik. A nagyobb Erejű varázslatoknak nagyobb a Varázslás-Sebessége, így ritkábban lehet ellőni ilyen varázslatokat. ezt magyarázhatjuk a Kimerüléssel is.

#### 🚧Rizikó modell-1

Itt nem csak a Rizikót írjuk le.

- At will varázslatok: ezekre nincs kimerülés (mert biztos tudásból megy)
- Rizikó: `Hátrány-1` X időre. Ha ezen belül varázsol, utána `Hátrány-2` és a cooldown számláló is újraindul

Varázslás hossztól függő kimerülés:
- Harci
- Nyugalmi
- Ceremoniális: minden tipusúra `Hátrány-1` vagy `Hátrány-2` Y ideig

#### 🚧Rizikó modell-2

Varázsláskor minden felhasznált Arkánum (mágiaiskola) képzettség értéke ideiglenesen csökken. Ez által az Erősség és Komplexitás próba is nehezedik.🚧

- 🚧alverzió-a: használt Arkánum szint: 1-5→ 0 csökkenés;&nbsp; 6-10→ 1 csökkenés;&nbsp; 11-15→ 2 csökkenés
- 🚧alverzió-b: 1:1 csökken annyival, amelyik szinten használva volt (ez elég kemény)
- 🚧alverzió-c: 1/3 annyival csökken, amelyik szinten használva volt (ez jobb, de számolgatós....)
- 🚧alverzió-d: ha biztos tudásból megy, akkor 0 csökkenés, felette 1 (2, 3?) csökkenés

#### 🚧Rizikó modell-3

A túlcsúszás mértékével csökkenjen ideiglenesen a **Tradíció képzettég** szintje. Legyen pluszban ugyanennyi FP "sebzés" is?

A Támadások (Varázslások) száma is bejátszik. A nagyobb Erejű varázslatoknak nagyobb a Varázslás-Sebessége, így ritkábban lehet ellőni ilyen varázslatokat. ezt magyarázhatjuk a Kimerüléssel is.

---
