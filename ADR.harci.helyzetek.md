## Tervezésnapló: Harci helyzetek
**2025-05-23**

Hogyan modellezzük a Harci helyzeteket, amelyek ideiglenes módosítókat adnak harc során.

---
## Megoldási modellek

- ✅ `MODELL-A`: A Harci helyzetek speciális [Státuszok](ADR.hatasok.statuszok)
  - Ezt választottuk, mert passzol a [Hatások, Státuszok](https://github.com/kaktusztea/szilankrpg/blob/master/md/080_hatasok_es_statuszok.md) modellbe
  - Jó, mert illik az egységes rendszerbe
  - Jó, mert egyszerűbb, talán gyorsabb is
  - Rossz, mert kicsit nehezebb a skálázás az `Előny+1,2` és `Hátrány-1,2` alkalmazásával
  - Rossz, mert a `VÉ` büntetés nem modellezhető az `Előny+1,2` és `Hátrány-1,2` alkalmazásával
- ❌ `MODELL-B`: Konkrét harcérték hangolások
  - Rugalmasabb, de mindenre egyedi érték van, nem egységes

<br />

---
### ✅ `MODELL-A`: A Harci helyzetek speciális [Státuszok](ADR.hatasok.statuszok)

A [Hatások, Státuszok](https://github.com/kaktusztea/szilankrpg/blob/master/md/080_hatasok_es_statuszok.md) modell szerint építjük fel. Az ottani **Hatásokat** használjuk.

Ez most az [éles rendszer](https://github.com/kaktusztea/szilankrpg/blob/master/md/065_01_00_harci_helyzetek.md). Az aktuális táblázatot lásd ott.


<br />

---
### `MODELL-B`: Konkrét harcérték hangolások

Itt minden helyzetnek egyedi hatása van a harcértékekre.

| Szituáció                         |                                Módosító                                | Megjegyzés                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                              |
|:--------------------------------- |:----------------------------------------------------------------------:|:----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| Belharci szituáció                |                            Lásd a leírást!                             | • Bekerülni: Belharcba kerülés manőverrel<br/>• Kijönni: Belharcból kibontakozás manőverrel<br/>• Mindenki a saját Harcmodorának módosítóival küzd<br/>• Belharc fortély bónuszai: `KÉ:+2`, `TÉ/VÉ:+3` fokonként. Csak **Közelharc** harcmodorban jár.<br/>• A `rövid (0)` pengénél nagyobb fegyverek értékei: `0`-ra esnek, sebzésük max: `+1 SP`,  „**Harckeret**” csökken `5`-el. **Erőbónusz** és **MF** fortély bónuszai maradnak.<br/>• Puszta kéz értékei `0`-ra emelkednek<br />• Erőbónusz: `TÉ/VÉ: +10 x Erő` |
| Beszorított helyzet               |                            Lásd a leírást!                             | -                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                       |
| Észrevétlen támadás               |            Áldozat Védő Értéke: mozgás jellegétől függő VÉ             | **Célpont mozgás jellegétől függő VÉ**<br/>A támadó más helyzeti/taktika TÉ bónuszt nem kaphat. <br/><br/>Lásd a bővebb leírást.                                                                                                                                                                                                                                                                                                                                                                                        |
| Fegyverrántás                     | Puszta kezes KÉ  <br/>fegyver-függő levonással:<br/><br/>`[0 ;-10] KÉ` | Pusztakezes KÉ, módosítóval. A sikeres fegyverrántás után (is) az ellenfél támad.<br />Viszont `10`-el túldobott `KÉ` esetén már maga a fegyverrántó támadhat elsőnek azonnal – teljes harcértékével. További szituációk a részletes leírásnál.<br/><br/>Fegyverrántás fortély bónusza:<br/>`1. fok: +5 KÉ`<br/>`2. fok: +10 KÉ`                                                                                                                                                                                        |
| Félhátulról támadás               |                                `TÉ:+10`                                | Pajzs VÉ csak akkor számít, ha a pajzsot tartó kéz felőli oldalról jön a csapás.                                                                                                                                                                                                                                                                                                                                                                                                                                        |
| Félhomályban                      |                               `VÉ: -20`                                | Félhomályban kockázatosabb védekezni, a fegyverek mozgása nehezebben látható.                                                                                                                                                                                                                                                                                                                                                                                                                                           |
| Földön fekve                      |                        `KÉ:-10, TÉ:-10, VÉ:-10`                        | -                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                       |
| Hátulról támadás                  |                                `TÉ:+20`                                | A támadó kapja a módosítót.<br/>Pajzs VÉ nem számít.                                                                                                                                                                                                                                                                                                                                                                                                                                                                    |
| Helyhez kötve                     |                        `KÉ:-10, TÉ:-20, VÉ:-20`                        |                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                         |
| Képzetlen fegyverhasználat        |                `KÉ:-20, TÉ:-30` <br/>`VÉ:-30, CÉ: -30`                 |                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                         |
| Készületlenség                    |                      Lásd a Meglepetés helyzetet!                      | Ha egy karakter készületlen, akkor támadója a Meglepetés szituációnak megfelelő módosítókkal támadhat rá.                                                                                                                                                                                                                                                                                                                                                                                                               |
| Magasabbról                       |                                `TÉ:+10`                                | A támadó kapja a módosítót.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                             |
| Meglepetés                        |                                `TÉ:+20`                                | A támadó kapja a módosítót.<br/>Pajzs VÉ csak akkor számít, ha a csapás nem hátulról jön.<br/>A `VÉ` csökkentés mindig legalább Nagykocka.                                                                                                                                                                                                                                                                                                                                                                              |
| Pusztakezes harc                  |                        `KÉ:-10, TÉ:-10, VÉ:-10`                        |                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                         |
| Rosszabbik kézben tartott fegyver |                        `KÉ:-10, TÉ:-20, VÉ:-20`                        | Kivétel:<br/>• **Kétkezesség** fortély. Csak annyit ad, hogy rosszabbik kézzel is levonás nélkül tudsz harcolni, de csak 1 fegyverrel!!<br/>• **Kétkezes Harc** fortély                                                                                                                                                                                                                                                                                                                                                 |
| Vadállatok ellen                  |                            Lásd a leírást!                             |                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                         |
| Védekező takarásban               |                `Támadó TÉ: -20`<br/>`Védekező TÉ: -10`                 |                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                         |
| Védő Érték kiterjesztése másra    |                                                                        | `VÉ:-25 VÉ` módosítóval.<br />Levonás csökkenthető a "Testőr" fortély tanulásával.                                                                                                                                                                                                                                                                                                                                                                                                                                      |

### Kapcsolódó fortélyok 

#### 🟣 Testőr (2)

Hasznos fortély, ha **Védő Értékedet** egy másik személyre is ki akarod terjeszteni.

### Alapeset

🔒 **Követelmény**: -

🌟 **Hatás**: Ha társadat akarod védeni, kiterjesztheted rá **Védő Értékedet**, de csak `-25 VÉ` csökkenéssel.

---
##### 1. fok

🔒 **Követelmény**:
- Önuralom: `+1`
- Összpontosítás - `3.szint`
- Harcmodor - `4.szint`
- (**Közelharc** vagy **Kardvívás** vagy **Lándzsavívás** vagy **Zúzás**)

🌟 **Hatás**: A levonás csak `-15 VÉ`

---
##### 2. fok

🔒 **Követelmény**:
- Önuralom: `+2`
- Összpontosítás - `6.szint`
- Harcmodor - `8.szint`
- (**Közelharc** vagy **Kardvívás** vagy **Lándzsavívás** vagy **Zúzás**)

🌟 **Hatás**: Levonás nélkül védheted pártfogoltad.

<br />

##### Megjegyzések

Az oltalmazott személy nem harcolhat, a testőrnek pedig két méteren belül kell lennie.
