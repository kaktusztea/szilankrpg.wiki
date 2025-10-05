## Tervezésnapló: Mágikus fáradás
**2025-10-05**

Hogy modellezzük harcban a mágikus fáradást, hogy ne varázsolhasson folyamatosan max erővel a mágiatudó?

---
## Megoldási modellek

- `MODELL-A`: Márk, Védő Értékhez hasonló, csökkenő érték
- `MODELL-B`: Bálint, képzettség Nehézség, ami nő
- `MODELL-C`: Mágia Erősség kumulatív érték vs threshold
- `MODELL-D`: `FP` begyűjtése

Választás után: ✅ ❌
  - Ezt választottuk, mert {érvek felsorolása}
  - Jó, mert {pozitív következmények felsorolása}
  - Rossz, mert {negatív következmények felsorolása}

<br />

---
## ⚜️`MODELL-A`: Márk, Védő Értékhez hasonló, csökkenő érték

- Érték Aurából számítva
- X érték harcon belül, ami folyamatosan fogy, mint a `VÉ`. Harc végén, ahogy a `VÉ` is - visszatér.

### 🌀Előny-hátrány

- Jó, mert {érv-1}
- Semleges, mert {érv-1}
- Rossz, mert {érv-1}

<br />

---
## ⚜️`MODELL-B`: Bálint, képzettség Nehézség, ami nő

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
## ⚜️`MODELL-C`: Mágia Erősség kumulatív érték vs threshold

Írogatjuk minden varázslásnál, hogy mekkora **Erősséget** lőttem el. Összeadjuk egy jelenet alatt. Ha elér egy thresholdot, valami fáradás hatás.

### 🌀Előny-hátrány

- Jó, mert {érv-1}
- Semleges, mert {érv-1}
- Rossz, mert {érv-1}

<br />

---
## ⚜️`MODELL-D`: `FP` begyűjtése

A mágikus fáradás megjelenhetne `FP` (Fáradság Pont) „begyűjtésével”.

Varázslatra jellemző testi tünetek (pl. tűzvihartól nagy fáradás, test kiszáradás, stb) (ez nem biztos, hogy kell...)


### 🌀Előny-hátrány

- Jó, mert {érv-1}
- Semleges, mert {érv-1}
- Rossz, mert {érv-1}

<br />

---
## Megjegyzések

{megjegyzéseket ide}