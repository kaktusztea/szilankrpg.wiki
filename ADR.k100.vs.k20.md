## Tervezésnapló: Támadódobás k100 vs k20

**2025-08-28**

{Két-három mondatban bemutatni a problémát. Kérdések formájában is lehet.}

---
## Megoldási modellek

- ✅{első modell}
  - Ezt választottuk, mert {érvek felsorolása}
  - Jó, mert {pozitív következmények felsorolása}
  - Rossz, mert {negatív következmények felsorolása}
- ❌{második modell}

<br />

---
## ⚜️`MODELL-A`: `k100` támadó dobás

A jelenlegi megoldás.

### 🌀Előny-hátrány

- Jó, mertnagyobb felbontást ad 
- Rossz, mert túl nagy a randomitás talán

<br />

---
## ⚜️`MODELL-B`: `k20` támadó dobás

`k100 → k20`: ez ugye `5`-tel való osztás, de nem mindenhol tudunk ennyivel osztani, szóval felértékelődnek tudások.

### 0. `HM/CM`

- **k20** eset:  `6 KP`
- (k100 eset: `2 KP`)

### 1. Mesterfegyver fok bónuszai

- **k20** eset: `KÉ/TÉ/VÉ: +1 / fok`
- (k100 eset: `+1; +3; +3`)



### 2. Fegyverek harcértékei


- **k20** eset: `KÉ:1, TÉ: 1, VÉ: 1`
→ itt is picit felértékelődnek a random dobáshoz képest
- (k100 eset: fél pengénként `KÉ:2, TÉ: 4, VÉ: 4`)


### 3. Harcmodor szintek bónuszai

- **k20** eset: `KÉ: 1/2 szint; TÉ:+1; VÉ:+1; CÉ:+1`
→ itt is 3-as osztás
- (k100 eset: `KÉ:+1; TÉ:+3; VÉ:+3; CÉ:+3`)

### 4. Manőver Végrehajtás TÉ dobás

- **k20** eset: `TÉ:+4`
- (k100 eset: `TÉ:+20`)

### 5. Pajzshasználat TÉ bünti

 **k20** eset:
 
| **Pajzs**     | **0.fok** | **1.fok** | **2.fok** | **3.fok** |
| ------------- |:---------:|:---------:|:---------:|:---------:|
| nincs         |    `0`    |    `0`    |    `0`    |    `0`    |
| Kis pajzs     |   `-3`    |    `0`    |    `0`    |    `0`    |
| Közepes pajzs |   `-6`    |   `-3`    |     0     |    `0`    |
| Nagy pajzs    |   `-9`    |   `-6`    |   `-3`    |    `0`    |

### 6. Vértviselet 3.fok `VÉ` bónusz

- **k20** eset: `VÉ bónusz: +1`
- (k100 eset: VÉ bónusz: +5)


### 7. Lovasharc fortély Alapeset büntetései

**k20** eset

| **Fok** | **Szorzó** | **Köv** | **KÉ** | TÉ  | VÉ  |
|:-------:|:----------:|:-------:|:------:|:---:|:---:|
|    0    |     0      |    0    |   -2   | -3  | -3  |
|    1    |    0.25    |    3    |   0    |  0  |  0  |
|    2    |    0.5     |    6    |   0    |  0  |  0  |
|    3    |     1      |    9    |   0    |  0  |  0  |


### 8. Másfélkezes fegyverek 1 kézzel forgatva

**k20** eset

|    Elem    | Módosító |
|:----------:|:--------:|
| KÉ levonás |    -1    |
| TÉ levonás |    -2    |
| VÉ levonás |    -2    |
|   Átütés   |    0     |
| Erőbónusz  |    -1    |

### 9. Egészség kategóriák alap TÉ-levonásai

**k20** eset

| **S1** | **S2** | **S3** | **S4** |
| ------ | ------ | ------ | ------ |
| 0      | -3     | -6     | -9     |

(k100: 0; -10; -20; -30)


### 10. Íves fegyver bónusz

**k20** eset: `+1 SP`

(k100 eset: +2)

### 11. Belharc fortély

**k20** eset

| **Fok** | **Közelharc köv.** | **KÉ** | TÉ  | VÉ  |
|:-------:|:------------------:|:------:|:---:|:---:|
|    0    |         0          |   0    |  0  |  0  |
|    1    |         6          |   1    |  2  |  2  |
|    2    |         9          |   2    |  4  |  4  |


(k100 eset)

| **KÉ** | TÉ  | VÉ  |
|:------:|:---:|:---:|
|   0    |  0  |  0  |
|   2    |  4  |  4  |
|   4    |  8  |  8  |

---

### 12. Távharc

TODO

---

### 🌀Előny-hátrány

- Jó, mert {érv-1}
- Jó, mert {érv-2}
- Semleges, mert {érv-1}
- Rossz, mert {érv-1}
- Rossz, mert {érv-2}

<br />

---
## Megjegyzések