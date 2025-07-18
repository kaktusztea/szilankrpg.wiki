## Tervezésnapló: VÉ csökkentés
**2024-10-02**

Mennyivel, milyen kockával, módosítóval csökkentsen a támadó Védő Értéket ellenfelén?

---
## Megoldási modellek

- ✅ Nagykocka / Kiskocka
  - Ezt választottuk, mert egyelőre bevált
  - Jó, mert kellően pörgőssé teszi a harcot
  - Rossz, mert több ellenfél talán túl gyorsan veri le a VÉ-t
- ❌ kiskocka+1 / kiskocka-1

<br />

---
## ⚜️`MODELL-A`: Nagykocka / Kiskocka

Az **Előnyös** helyzetű támadó k100 dobásának 2 kockájából a nagyobbik értékűvel csökkenti ellenfele Védő Értékét (`59 → 9`).

Az **Hátrányos** helyzetű támadó k100 dobásának 2 kockájából a kisebbik értékűvel csökkenti ellenfele Védő Értékét (`59 → 5`).

### 🌀Előny-hátrány

- Jó, mert kellően pörgőssé teszi a harcot
- Rossz, mert több ellenfél talán (?) túl gyorsan veri le a VÉ-t

<br />

---
## ⚜️`MODELL-B`: kiskocka+1 / kiskocka-1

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

<br />

---
## Megjegyzések

\-
