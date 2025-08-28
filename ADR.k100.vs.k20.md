## Tervezésnapló: Támadódobás k100 vs k20

**2025-08-28**

Hogyan dobjuk a Támadó dobást? `k20` vs `k100`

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

- Jó, mert nagyobb felbontást ad 
- Rossz, mert túl nagy a randomitás talán

<br />

---
## ⚜️`MODELL-B`: `k20` támadó dobás

`k100 → k20`: ez ugye `5`-tel való osztás, de nem mindenhol tudunk ennyivel osztani, szóval felértékelődnek biztos tudások kb. 20%-kal.

### 0. `KÉ,TÉ,VÉ` alap

```
KÉ: 10 → 3
TÉ: 20 → 7
VÉ: 120 → 40
```

### 1. `HM/CM`

- **k20** eset:  `6 KP`
- (k100 eset: `2 KP`)

### 2. támadás `TÉ` levonás

- **k20** eset:  `TÉ:-4`
- - (k100 eset: `TÉ:-20`)

### 3. SP - VÉ csökkentése

- **k20** eset:   `VÉ-10, VÉ-20`
- (k100 eset: `VÉ-3, VÉ-6`

| **SP**  | **ÉP Sebzés** | **VÉ csökkentés** |
|:-------:|:-------------:|:-----------------:|
|   `0`   |    `0 ÉP`     |      `-3 VÉ`      |
|  `1-5`  |    `1 ÉP`     |      `-3 VÉ`      |
| `6-10`  |    `3 ÉP`     |      `-3 VÉ`      |
| `11-15` |    `6 ÉP`     |      `-6 VÉ`      |
| `16-20` |    `10 ÉP`    |      `-6 VÉ`      |
| `21-25` |    `15 ÉP`    |      `-6 VÉ`      |
| `26-30` |    `21 ÉP`    |      `-6 VÉ`      |
| `31-35` |    `28 ÉP`    |      `-6 VÉ`      |
| `36-40` |    `36 ÉP`    |      `-6 VÉ`      |
| `41-45` |    `45 ÉP`    |      `-6 VÉ`      |
| `46-50` |    `55 ÉP`    |      `-6 VÉ`      |
### 4. Mesterfegyver fok bónuszai

- **k20** eset: `KÉ/TÉ/VÉ: +1 / fok`
- (k100 eset: `+1; +3; +3`)

### 5. Fegyverek harcértékei

- **k20** eset: `KÉ:1, TÉ: 1, VÉ: 1`
→ itt is picit felértékelődnek a random dobáshoz képest
- (k100 eset: fél pengénként `KÉ:2, TÉ: 4, VÉ: 4`)

### 6. Harcmodor szintek bónuszai

- **k20** eset: `KÉ: 1/2 szint; TÉ:+1; VÉ:+1; CÉ:+1`
→ itt is 3-as osztás
- (k100 eset: `KÉ:+1; TÉ:+3; VÉ:+3; CÉ:+3`)

### 7. Manőver Végrehajtás TÉ dobás

- **k20** eset: `TÉ:+4`
- (k100 eset: `TÉ:+20`)

### 8. Pajzshasználat TÉ bünti

 **k20** eset:
 
| **Pajzs**     | **0.fok** | **1.fok** | **2.fok** | **3.fok** |
| ------------- |:---------:|:---------:|:---------:|:---------:|
| nincs         |    `0`    |    `0`    |    `0`    |    `0`    |
| Kis pajzs     |   `-3`    |    `0`    |    `0`    |    `0`    |
| Közepes pajzs |   `-6`    |   `-3`    |     0     |    `0`    |
| Nagy pajzs    |   `-9`    |   `-6`    |   `-3`    |    `0`    |

### 9. Vértviselet 3.fok `VÉ` bónusz

- **k20** eset: `VÉ bónusz: +1`
- (k100 eset: VÉ bónusz: +5)

### 10. Lovasharc fortély Alapeset büntetései

**k20** eset

| **Fok** | **Szorzó** | **Köv** | **KÉ** | TÉ  | VÉ  |
|:-------:|:----------:|:-------:|:------:|:---:|:---:|
|    0    |     0      |    0    |   -2   | -3  | -3  |
|    1    |    0.25    |    3    |   0    |  0  |  0  |
|    2    |    0.5     |    6    |   0    |  0  |  0  |
|    3    |     1      |    9    |   0    |  0  |  0  |

### 11. Másfélkezes fegyverek 1 kézzel forgatva

**k20** eset

|    Elem    | Módosító |
|:----------:|:--------:|
| KÉ levonás |    -1    |
| TÉ levonás |    -2    |
| VÉ levonás |    -2    |
|   Átütés   |    0     |
| Erőbónusz  |    -1    |

### 12. Egészség kategóriák alap TÉ-levonásai

**k20** eset

| **S1** | **S2** | **S3** | **S4** |
| ------ | ------ | ------ | ------ |
| 0      | -3     | -6     | -9     |

(k100: 0; -10; -20; -30)


### 13. Íves fegyver bónusz

**k20** eset: `+1 SP`

(k100 eset: +2)

### 14. Belharc fortély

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

### 15. Gyors kezdeményezés fortély

**k20** eset: `+1 KÉ / fok`

(k100 eset: `+3 KÉ / fok`)


### 16. Harci akrobatika

**k20** eset:
- `1.fok`: szintek 1/6 (⭕?) beszámít plusz `TÉ/VÉ` értékbe
- `2.fok`: szintek 1/3 (⭕?) beszámít plusz `TÉ/VÉ` értékbe

(k100 eset)
- `1.fok`: szintek fele beszámít plusz `TÉ/VÉ` értékbe
- `2.fok`: szint 1:1 plusz `TÉ/VÉ`


---

### 17. Távharc

TODO

---
---
## Harci taktikák

| **Taktika név**                                                       | **Hatás**                                                                                                                                                                                                                                                                                                                                                         |
| :-------------------------------------------------------------------- | ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| [Támadó taktika](#t%C3%A1mad%C3%B3-taktika)                           | `TÉ:+1 = VÉ:-2`; max `TÉ:+3`                                                                                                                                                                                                                                                                                                                                      |
| [Védő taktika](#v%C3%A9d%C5%91-taktika)                               | `VÉ:+1 = TÉ:-2`; max `VÉ:+4`                                                                                                                                                                                                                                                                                                                                      |
| [Teljes Védekezés taktika](#teljes-v%C3%A9dekez%C3%A9s-taktika)       | `VÉ:+6`, ellenfeled csak `kiskockával` csökkenthet rajtad `VÉ`-t. Folyamatos hátrálás, nincs támadás, nem kombinálható más taktikával.                                                                                                                                                                                                                            |
| [Kezdeményező taktika](#kezdem%C3%A9nyez%C5%91-taktika)               | `KÉ:+1 → VÉ:-2`, max `KÉ:+2`                                                                                                                                                                                                                                                                                                                                      |
| [Sűrű taktika](#s%C5%B1r%C5%B1-taktika)                               | `-1` támadásért cserébe `1 db` olyan támadásod, ami `TÉ:-4` levonással menne, alap `TÉ`-vel történik.                                                                                                                                                                                                                                                             |
| [Kiváró taktika](#kiv%C3%A1r%C3%B3-taktika)                           | Átengedett `KÉ`, cserébe első visszatámadásra `TÉ:+1`                                                                                                                                                                                                                                                                                                             |
| [Fárasztó taktika](#f%C3%A1raszt%C3%B3-taktika-) ⇄                    | • `+1 VÉ` csökkentés <br />• Sebzés helyett: [Nagykockás VÉ csökkentés](081_hatasok.md#-v%C3%A9-cs%C3%B6kkent%C3%A9s---nagykocka) + további `+3 VÉ` csökkentés<br />• `00` dobásnál: további `+2 VÉ` csökkentés<br />• [Fegyverméret - pengehátrány](065_01_harci_helyzetek.md#fegyverm%C3%A9ret---pengeh%C3%A1tr%C3%A1ny) harci helyzetből **NEM** alkalmazható. |
| [Visszafogott taktika](#visszafogott-taktika-) ⇄                      | Kisebb értékű kockával dobhatsz sebzéskor. Lásd a taktika részletes leírását!                                                                                                                                                                                                                                                                                     |
| [Plusz támadás taktika](#plusz-t%C3%A1mad%C3%A1s-taktika)             | `+1 támadás`<br />Cserébe **minden** támadásodnál a körben kiskockás VÉ csökkenést szenvedsz el. A kör elején kell eldönteni, kör közben már nem módosítható.                                                                                                                                                                                                     |
| [Roham taktika](#roham-taktika)                                       | • `TÉ:+4`, `VÉ:-8` (első oda-visszacsapáskor)<br/>• `VÉ` csökkentés:(Nagykocka + 1) első oda-visszacsapásnál , Sebzéshez: `+5 SP` (oda-vissza)                                                                                                                                                                                                                    |
| [Öngyilkos roham taktika](#%C3%B6ngyilkos-roham-taktika)              | • `TÉ:+5`,`VÉ:-10` (első oda-visszacsapáskor)<br/>• `VÉ` csökkentés: (Nagykocka + 1) első oda-visszacsapásnál, Sebzéshez: `+7 SP` (oda-vissza)<br/>• `TÉ` büntetések (sérülésből) nem érvényesek<br/>• Max `1x` használható egy küzdelemben                                                                                                                       |
| [Támadás erőből taktika](#t%C3%A1mad%C3%A1s-er%C5%91b%C5%91l-taktika) | Erre a [Támadás erőből](fortelyok.harci/tamadas_erobol.md) fortélyt használhatod (lásd a leírását).                                                                                                                                                                                                                                                               |
| [Érintő taktika](#%C3%A9rint%C5%91-taktika-) ⇄                        | `TÉ:+2`                                                                                                                                                                                                                                                                                                                                                           |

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