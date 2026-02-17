## Tervezésnapló: VÉ csökkentés
**2024-10-02**

Mennyivel, milyen kockával, módosítóval csökkentsen a támadó Védő Értéket ellenfelén?

---
## Megoldási modellek

- ✅ `MODELL-A`: k20 tízes része: jó, mert gyors, egyszerű
- ❌ `MODELL-B`: Nagykocka / Kiskocka
  - Rossz, mert több ellenfél talán túl gyorsan veri le a VÉ-t
- ❌ `MODELL-C`: kiskocka+1 / kiskocka-1

<br />

## ⚜️`MODELL-A`: k20 tízes része

```
"k20T" rövidítés == k20 tízes része

Példák:
5  → 0
16 → 1
20 → 2
```

### Fegyverméret - pengehátrány

```
VÉ csökkentés
  1 + k20T
```

### Fegyverméret - Azonos

```
Mindkét fél csökkentése
  2 + k20T
```

### Fegyverméret - 1 pengés előny

```
VÉ csökkentés
  2 + k20T
```

### Fegyverméret - 2 pengés előny

```
VÉ csökkentés
  3 + k20T
```

<br />

---
## ⚜️`MODELL-B`: Nagykocka / Kiskocka

Az **Előnyös** helyzetű támadó k100 dobásának 2 kockájából a nagyobbik értékűvel csökkenti ellenfele Védő Értékét (`59 → 9`).

Az **Hátrányos** helyzetű támadó k100 dobásának 2 kockájából a kisebbik értékűvel csökkenti ellenfele Védő Értékét (`59 → 5`).

### 🌀Előny-hátrány

- Jó, mert kellően pörgőssé teszi a harcot
- Rossz, mert több ellenfél talán (?) túl gyorsan veri le a VÉ-t

<br />

---
## ⚜️`MODELL-C`: kiskocka+1 / kiskocka-1

Legalább `1` penge fegyverméret különbségnél:
  - Előnyös helyzetű támadó: (`kiskocka+1`)-el csökkent (`k100`)
  - Hátrányos helyzetű támadó: (`kiskocka-1`)-el csökkent (`k100`)

`2` penge, vagy nagyobb méretkülönbségnél:
  - Előnyös helyzetű támadó: (`kiskocka+2`)-vel csökkent (`k100`)
  - Hátrányos helyzetű támadó: (`kiskocka-1`)-el csökkent (`k100`)

### 🌀Előny-hátrány

- Jó, mert nem 2 körig tart a harc
- Jó, mert több támadó nem veri le olyan extrém gyorsan a VÉ-t
- Rossz, mert számolgatósabb
- Rossz, mert talán túlságosan lassít

---
