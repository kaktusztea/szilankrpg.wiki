## Tervezésnapló: Kooperáció, egymás segítése és csapatmunka
**2025-02-01**

- Hogyan dobjunk, ha egy karakter besegít egy másiknak?
- Hogyan működjön, ha a csapat valamit közösen csinál? Például "csoportos lopakodás".

🟣 Freevo: Itt három dolog keveredik és ez nagyon fontos. A segítés más, mint a csapatmunka, és más, mint a "csoportos próbatétel". Nem kezeljük egyben ezt a három dolgot, mert nagyon más vonzataik vannak.

---
A csoportos munka, vagy együttműködés többféle formában megjelenik a játékban. Ezek típus szerint az alábbiak:

- ⚜️ 1: Csoportos próbatétel (pl csoportos lopakodás): egymás megsegítése nélkül (vagy egymást csak korlátozottan segítve) mindannyiótoknak meg teljesíteni kell egy feladatot. "Ne csesszük el".
- ⚜️ 2: Segítés, kooperáció: egy karakter, aki ért valamihez, segít egy másik karakternek, aki szintén ért az adott dologhoz
- ⚜️ 3: Csapatmunka egy komplex feladat különböző kiosztott részfeladatokkal. Például építeni egy hatalmas csapdát, amihez kell mechanika, ácsolás, kovácsolás, tervezés, koordináció.

Mindhárom esetet egyedileg kezeljük.

<br />

---
### ⚜️ 1. Csoportos próbatétel ("Ne csesszük el")

Ebben az esetben a “leggyengébb láncszem” határozza meg a próbadobást, azaz aki a legképzetlenebb.

Példa: csoportos Lopakodás.

### ⭕ MODELL-A (Dávid)

A legalacsonyabb értékekkel (Képzettség szint + Tulajdonság) rendelkező dobjon.

### ⭕ MODELL-B (Bálint)

A legalacsonyabb értékekkel (Képzettség szint + Tulajdonság) rendelkező dobjon **összetett próbát**:

- `1.dobás`: `X` nehézség
- `2-3-4 dobás`: `X-1` Nehézség
  - hogy hányszor kell pluszban dobni 1-el alacsonyabb Nehézségre, az arányos azzal, hogy mennyire sokan vannak a csoportban.
  - NEM 1:1 növekedés, hanem 3 főnél: +1 dobás, 6 főnél: +2, ...

<br />

---
### ⚜️ 2. Segítés, kooperáció, koordinátor

"Összedugjuk a fejünket", hogy sikerüljön valaminek a megcsinálása, elkészítése. 

Karakterek segítenek a "Koordinátornak" - mindenki azonos képzettséghez ért. 

#### Dobás alap, Koordinátor

A Koordinátor dobja a próbát.

```
Képzettség-szint + Tulajdonság

Koordinátor:
  akié a legmagasabb Dobás alap
```

#### Segítők

Minden segítő `+1` bónuszt ad a dobáshoz, amennyiben megfelel a követelményeknek.

```
→ +1 bónusz / személy
→ Képzettség-szint + Tulajdonság
  értéke max 3 pont távolságra lehet
  a dobó személyétől
```

A csoport által adható bónusznak van felső határa.

```
Bónusz limit: +3
```

Példa: koordinátor dobás alapja: `9`\
Ilyenkor a `8, 7` és `6` értékkel bíró emberek beszámítanak fejenként `+1`-nek. Legfeljebb `+3` bónusz érthető így el, de ez a limit növelhető a Koordináció fortéllyal.

#### Új Fortély: "Koordináció"

```
Koordináció Bónusz limitre
1.fok: +1
2.fok: +2
3.fok: +3
```

Jól tudsz egy csoportot koordinálni, nagyobb mennyiségű ember tudását a közös cél érdekében harmonizálni. A Koordinációnál levő `+3` Bónusz limitet emelheted meg, így többen tudják már tudásukat a közös cél érdekében bevetni.

Ez akkor is működik, ha nem te dobsz a próbára, azaz nem neked van a legmagasabb dobás alap értéked, viszont legalább `3.szinten` neked is jártasnak kell lenned az adott képzettségben.


---
### ⚜️ 3. Csapatmunka egy komplex feladat különböző kiosztott részfeladatokkal.

A segítség miatt csökken a végrehajtás ideje.
Példa: Térkép készítés, ház építése.

⭕TODO⭕
