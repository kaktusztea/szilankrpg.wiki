## Tervezésnapló: Támadódobás k100 vs k20

**2025-08-28**

Hogyan dobjuk a Támadó dobást? `k20` vs `k100`

---
## Megoldási modellek

- ✅ `k20` modell
  - Ezt választottuk
    - mert kevesebb számolás
    - némileg hangsúlyosabb lesz a biztos tudás
- Jó, mert
    - visszaskálázhatóak a harcértékek és bónuszok szerencsére
  - Rossz, mert: egyes fortélyoknál problémás a visszaskálázás - szükebb skálázás tartomány (de megoldható)
- ❌`k100` modell
    - Jó, mert nagyobb a skálázás tartomány
    - Rossz, mert
        - túl nagy randomitás
        - több számolás

<br />

---
## ⚜️`MODELL-20`: `k20` támadó dobás 

`k100 → k20`: ez ugye `5`-tel való osztás lenne, de hangsúlyosabbá tesszük a biztos tudást és azok értékeit `3`-mal, vagy `4`-gyel osztjuk.

Szóval a biztos tudások kb. 20%-kal felértékelődnek.

<br />

---
### `HM/CM` ⭕

- HM TÉ/VÉ különbség ⭕TODO: Próbáljuk ki Dávid verzióját (Karakteralkotót hozzáigazítani) (lefele kerekítve)
    - A.) Dávid: Globálisan legyen a HM TÉ/VÉ különbség ne szintenként? `szint/2` legyen a max engedélyezett különbség.
    - B.) Szintenként legfeljebb `1`-el több pontot tehetsz TÉ/VÉ-dre, mint VÉ/TÉ-dre (eddig 3 volt)
- Max felvehető `CM/Szint`: 1 vagy 2?  (k100: 4). Egyelőre `2`-t írtam be. ⭕TODO
- **k20** eset:  `6 KP` (k100 eset: `2 KP`) ✅

<br />

---
### [Sárkány Ököl](https://github.com/kaktusztea/szilankrpg/blob/k20/md/fortelyok.slan/sarkany_okol.md) fortély ⭕

Adaptálni

<br />

---
### Távharc (Célzó dobás: `k20`) ⭕

Összehasonlító teszt

- `CÉ alap: -10`   (`30` volt)
- Fegyver CÉ harmadolás
- Fegyver osztó `1`-el odébbmegy:
  - kő: `0.5`
  - dobótőr: `1`
  - nyíl: `2`
  - nyílpuska: `3`
- Szorzó: mozdulatlan ember méret: `1x`

⭕k20 konverzió megtörtént, felülvizsgálni a lenti értékeket

| **Szorzó mozgás**                      | k20   |
| -------------------------------------- | ----- |
| Álló cél                               | 1     |
| Harcoló csoport bárki jó találatnak    | 0     |
| Lassú, egyenletes mozgás               | 2     |
| Gyors, egyenletes mozgás               | 3     |
| Sikertelenül szándékosan kitérő cél    | 3     |
| Kiszámíthatatlan mozgás                | 5     |
| Harcoló célpont                        | 7     |
|                                        |       |
| **Szorzó lövész mozgás**               |       |
| Mozdulatlan/álló lövész                | **0** |
| A lövész lassan egyenletesen sétál     | 1     |
| A lövész lassan fut                    | 2     |
| A lövész rohan                         | 3     |
|                                        |       |
| **Szorzó méret**                       |       |
| Célpont fedezék mögött                 | 1     |
| Pénzérme                               | 3     |
| Alma                                   | 3     |
| Fej, Dinnye, Macska                    | 2     |
| Harcoló csoport                        | 2     |
| Hiúz                                   | 1     |
| Sas                                    | 1     |
| Törpe                                  | 1     |
| Átlagos ember/elf                      | **0** |
| Ogre                                   | -1    |
| Ló oldalról / 2 ember                  | -1    |
| Lovas                                  | -2    |
| Bölény                                 | -2    |
| Óriás                                  | -3    |
|                                        |       |
| **Szorzó Észlelhetőség**               |       |
| Jól kivehető kontúr                    | **0** |
| Homályos kontúr                        | 1     |
| Éppen kivehető kontúr – zajos          | 2     |
| Éppen kivehető kontúr – csendes        | 3     |
| Háttérrel egybeolvadó kontúr – zajos   | 3     |
| Háttérrel egybeolvadó kontúr – csendes | 99    |
|                                        |       |
| **Szorzó Szél**                        |       |
| Szélcsend                              | **0** |
| Enyhe szél                             | 1     |
| Erős szél                              | 2     |
| Viharos szél                           | 3     |
| Orkán erejű szél                       | 99    |

<br />

---
### [Elemi mágia CÉ](https://github.com/kaktusztea/szilankrpg/blob/k20/md/kepzettsegek.primer.arkanumok/elemi_magia.md) ⭕

Konverzió

<br />

---
### Távharc példák ⭕

[adaptálni](https://github.com/kaktusztea/szilankrpg/blob/k20/md/075_tavharc_peldak.md)

<br />

---
### Segédlet PDF ⭕

Átírni minden táblázatot a k20 értékekre.

<br />

---
### Harci akrobatika fortély ⭕

**k20** eset:
- `1.fok`: szintek 1/6 (⭕?) beszámít plusz `TÉ/VÉ` értékbe  (ideiglenesen most ennyi jár `k20` esetén)
- `2.fok`: szintek 1/3 (⭕?) beszámít plusz `TÉ/VÉ` értékbe

(k100 eset)
- `1.fok`: szintek fele beszámít plusz `TÉ/VÉ` értékbe
- `2.fok`: szint 1:1 plusz `TÉ/VÉ`

<br />

---
### [Harcos elme](https://github.com/kaktusztea/szilankrpg/blob/k20/md/fortelyok.harci/harcos_elme.md) fortély ⭕

Újradolgozni `k20`-hoz. Javaslat:

- `1.fok`: páratlan ellenfél TÉ esetén: `1 VÉ csökk` mérséklése
- `2.fok`: `1 VÉ csökk` mérséklése
- `3.fok`: páratlan ellenfél TÉ esetén: `2 VÉ csökk` mérséklése, egyébként `1`
- `4.fok`: mint most

<br /><br />

---
****
### [Harci alakzat taktikái](https://github.com/kaktusztea/szilankrpg/blob/k20/md/065_03_harc_alakzatban.md#alakzat-taktik%C3%A1i-man%C5%91verek) ✅

Adaptálni

<br />

---
### Gyors kezdeményezés fortély ✅

⭕k20: KÉ átalakítás után lehet, hogy megszűnik

**k20** eset: `+1 KÉ / fok` ✅

(k100 eset: `+3 KÉ / fok`)

<br />

---
### Fegyverek harcértékei ✅

- **k20** eset: egy pengénként `KÉ:2, TÉ: 3, VÉ: 3`
  - Fegyverek harcértékeit rendesen újra meghatározni (3-mal osztás, felfelé kerekítés?). A mostani csak egy gyors konverzió volt (ráadásul lefelé kerekítve)
  - Harcérték konverziónál felfelé kerekítsünk ↑ 
- (k100 eset: fél pengénként `KÉ:2, TÉ: 4, VÉ: 4`)

<br />

---
### Fegyverek minősége (Ideája) ✅

[Bővebben](https://github.com/kaktusztea/szilankrpg/blob/k20/md/068_01_fegyverek_altalanos_szabalyai.md#fegyverek-min%C5%91s%C3%A9ge-ide%C3%A1ja)

<br />

---
### Fájdalomtűrés mérsékli az `S` kategóriák TÉ büntetését ✅

[Sebesülés fejezet](https://github.com/kaktusztea/szilankrpg/blob/k20/md/061_03_sebesules.md)

[Fájdalomtűrés](https://github.com/kaktusztea/szilankrpg/blob/k20/md/kepzettsegek.primer.altalanos/fajdalomtures.md) képzettség: `4.szintjétől` kezdve csökkenti a `TÉ` büntetéseket, minden `2. szinten`,  `1`-gyel.

| szint | `S2` | `S3` | `S4` |
|:-----:|:----:|:----:|:----:|
|   0   |  -3  |  -6  |  -9  |
|   1   |  -3  |  -6  |  -9  |
|   2   |  -3  |  -6  |  -9  |
|   3   |  -3  |  -6  |  -9  |
|   4   |  -2  |  -5  |  -8  |
|   5   |  -2  |  -5  |  -8  |
|   6   |  -1  |  -4  |  -7  |
|   7   |  -1  |  -4  |  -7  |
|   8   |  0   |  -3  |  -6  |
|   9   |  0   |  -3  |  -6  |
|  10   |  0   |  -2  |  -5  |
|  11   |  0   |  -2  |  -5  |
|  12   |  0   |  -1  |  -4  |
|  13   |  0   |  -1  |  -4  |
|  14   |  0   |  0   |  -3  |
|  15   |  0   |  0   |  -2  |

<br />

---
### VÉ csökkentés (nem talált eset) ✅

**k100 eset - A** (`k20`) ✅
- pengehátrány: `+1`
- pengeelőny, vagy azonos: `+2`
- 2 pengés pengeelőny: `+3`
- `k20` dobás tizes értéke (`0;1;2`) hozzáadósik


**k100 eset - B** (`k20`)   (nem ez lett)
- kiskocka: `k6`
- nagykocka: `2k6` (jobb számít)

**k100 eset - C** (ez mégnincs leosztva semmivel!)    (nem ez lett)
- kiskocka: `k6`
- nagykocka: `k10`
- `2 penge előny: 2x k10`  és a nagyobb számít

<br />

---
### [Páros harc](https://github.com/kaktusztea/szilankrpg/blob/k20/md/fortelyok.harci/paros_harc.md) fortély ✅

Átdolgozni.

<br />

---
### Pajzs fegyverek harcértékei ✅

[Bővebben](https://github.com/kaktusztea/szilankrpg/blob/k20/md/068_09_pajzs_fegyverek.md)

<br />

---
### Lovasharc fortély Alapeset büntetései / Bónuszok ✅

Kész.

<br />

---
### Másfélkezes fegyverek 1 kézzel forgatva ✅

**k20** eset

|    Elem    | Módosító |
|:----------:|:--------:|
| KÉ levonás |   `-1`   |
| TÉ levonás |   `-2`   |
| VÉ levonás |   `-2`   |
|   Átütés   |   `0`    |
| Erőbónusz  |   `-3`   |

<br />

---
### Pajzshasználat TÉ bünti ✅

 **k20** eset:
 
| **Pajzs**     | **0.fok** | **1.fok** | **2.fok** | **3.fok** |
| ------------- |:---------:|:---------:|:---------:|:---------:|
| nincs         |    `0`    |    `0`    |    `0`    |    `0`    |
| Kis pajzs     |   `-3`    |    `0`    |    `0`    |    `0`    |
| Közepes pajzs |   `-6`    |   `-3`    |     0     |    `0`    |
| Nagy pajzs    |   `-9`    |   `-6`    |   `-3`    |    `0`    |

`VÉ bónusz `3.fokon`: +2`

<br />

---
### Vértviselet 3.fok `VÉ` bónusz ✅

- **k20** eset: `VÉ bónusz: +1; +3`
- (k100 eset: VÉ bónusz: +5)

<br />

---
### `KÉ,TÉ,VÉ` alap ✅

```
KÉ: 10 → 3
TÉ: 20 → 7
VÉ: 120 → 24  (40??)
```

<br />

---
### Manőver Alap ✅

**k20** eset: `HM / 3 ↑`

k100 eset: `HM / 10 ↑`

<br />

---
### Támadás `TÉ` levonás ✅

- **k20** eset:  `TÉ:-4`
- (k100 eset: `TÉ:-20`)

<br />

---
### Többszörös találat ✅

`+20` helyett `+4`-enként?

<br />

---
### SP - VÉ csökkentése ✅

**k20** eset:   `VÉ-3, VÉ-6`

| 🟢 **SP** | **ÉP Sebzés** | **VÉ csökkentés** | **ÉP diff** |
| :-------: | :-----------: | :---------------: | :---------: |
|    `0`    |    `0 ÉP`     |      `-3 VÉ`      |             |
|   `1-5`   |    `1 ÉP`     |      `-3 VÉ`      |    `+1`     |
|  `6-10`   |    `3 ÉP`     |      `-3 VÉ`      |    `+2`     |
|  `11-15`  |    `5 ÉP`     |      `-6 VÉ`      |    `+2`     |
|  `16-20`  |    `8 ÉP`     |      `-6 VÉ`      |    `+3`     |
|  `21-25`  |    `11 ÉP`    |      `-6 VÉ`      |    `+3`     |
|  `26-30`  |    `15 ÉP`    |      `-6 VÉ`      |    `+4`     |
|  `31-35`  |    `19 ÉP`    |      `-6 VÉ`      |    `+4`     |
|  `36-40`  |    `24 ÉP`    |      `-6 VÉ`      |    `+5`     |
|  `41-45`  |    `29 ÉP`    |      `-6 VÉ`      |    `+5`     |
|  `46-50`  |    `35 ÉP`    |      `-6 VÉ`      |    `+6`     |

<br />

---
### `S` kategóriák `TÉ` levonás enyhítése ✅

`3; 6; 9`
- Az enyhítést is osztani!!
- Fájdalomtűrés minden `3. szintje`:  `1`-et csökkent a büntin (Önuralom már nem kell)

<br />

---
### Mesterfegyver fok bónuszai ✅

- **k20** eset: `KÉ/TÉ/VÉ: +1 / fok`
- (k100 eset: `+1; +3; +3`)

<br />

---
### Harcmodor szintek bónuszai ✅

- **k20** eset: `KÉ: 1/2 szint; TÉ:+1; VÉ:+1; CÉ:+1`
→ itt is 3-as osztás
- (k100 eset: `KÉ:+1; TÉ:+3; VÉ:+3; CÉ:+3`)

<br />

---
### Manőver Végrehajtás TÉ dobás ✅

- **k20** eset: `TÉ:+4`
- (k100 eset: `TÉ:+20`)

<br />

---
### Egészség kategóriák alap TÉ-levonásai ✅

**k20** eset

| **S1** | **S2**  | **S3**  | **S4**  |
| :----: | :-----: | :-----: | :-----: |
|  `0`   | `TÉ:-3` | `TÉ:-6` | `TÉ:-9` |

(k100: `0; -10; -20; -30`)

<br />

---
### Belharc fortély ✅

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

<br />

---
### Támadás erőből fortély ✅

```
-1 TÉ == +1 SP

fortély fokok:
1.fok: max 3
2.fok: max 6 pakolható át
```

<br />

---
### Harci taktikák ✅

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

<br />

---
## ⚜️`MODELL-100`: `k100` támadó dobás

A jelenlegi megoldás.

### 🌀Előny-hátrány

- Jó, mert nagyobb felbontást ad 
- Rossz, mert túl nagy a randomitás talán
