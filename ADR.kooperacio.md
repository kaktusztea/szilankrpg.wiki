## Tervezésnapló: Kooperáció, egymás segítése és csapatmunka
**2025-02-01**

- Hogyan dobjunk, ha egy karakter besegít egy másiknak?
- Hogyan működjön, ha a csapat valamit közösen csinál? Pl. "group stealth"
- TODO: Nézni kell rá példákat más játékokból

🟣 Freevo: szerintem itt három dolog keveredik és ez nagyon fontos. A segítés más, mint a csapatmunka, és más, mint a "csoportos próbatétel". Én nem kezelném egyben ezt a három dolgot, mert nagyon más vonzataik vannak.

- segítés: egy karakter, aki ért valamihez, segít egy másik karakternek, aki szintén ért az adott dologhoz
- csapatmunka (pl. építeni egy hatalmas csapdát, amihez kell mechanika, ácsolás, kovácsolás, tervezés, koordináció): egy komplex feladatot többen egyszerre végeztek el, felosztva azt részfeladatokra
- csoportos próbatétel (pl csoportos lopakodás): egymás megsegítése nélkül (vagy egymást csak korlátozottan segítve) mindannyiótoknak meg teljesíteni kell egy feladatot

Ezt a hármat sztem három különböző módon kell modellezni.

<br />

#### ⚜️ CASE-1: Ne basszuk el

Pl. csoportos Lopakodás.

**MODELL-A** (Dávid)

A legalacsonyabb értékekkel rendelkező dobjon.

**MODELL-B (Bálint)**

A legalacsonyabb értékekkel rendelkező dobjon **összetett próbát**:

- `1.dobás`: `X` nehézség
- `2-3-4 dobás`: `X-1` Nehézség
  - hogy hányszor kell pluszban dobni 1-el alacsonyabb Nehézségre, az arányos azzal, hogy mennyire sokan vannak a csoportban.
  - NEM 1:1 növekedés, hanem 3 főnél: +1 dobás, 6 főnél: +2, ...

<br />

#### ⚜️ CASE-2: Sikerüljön valaminek a megcsinálása, elkészítése

A legmagasabb értékekkel rendelkező dobjon és a segítség miatt csökken a végrehajtás ideje.
Pl. Térkép készítés.




---
## Megoldási modellek

- ✅{első modell}
  - Ezt választottuk, mert {érvek felsorolása}
  - Jó, mert {pozitív következmények felsorolása}
  - Rossz, mert {negatív következmények felsorolása}
- ❌{második modell}
- ❌{harmadik modell}

<br />

---
## ⚜️`MODELL-A`: {első modell címe}

{példa, leírás}

### 🌀Előny-hátrány

- Jó, mert {érv-1}
- Jó, mert {érv-2}
- Semleges, mert {érv-1}
- Rossz, mert {érv-1}
- Rossz, mert {érv-2}

<br />

---
## ⚜️`MODELL-B`: {második modell címe}

{példa, leírás}

### 🌀Előny-hátrány

- Jó, mert {érv-1}
- Jó, mert {érv-2}
- Semleges, mert {érv-1}
- Rossz, mert {érv-1}
- Rossz, mert {érv-2}

<br />

---
## Megjegyzések

{megjegyzéseket ide}