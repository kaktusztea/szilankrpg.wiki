## Tervezésnapló: Harci helyzetek
**2025-05-23**

Hogyan modellezzük a Harci helyzeteket, amelyek ideiglenes módosítókat adnak harc során.

---
## Megoldási modellek

- ✅ `MODELL-A`: A Harci helyzetek speciális [Státuszok](ADR.hatasok.statuszok.md) 
  - Ezt választottuk, mert passzol a [Hatások, Státuszok](https://github.com/kaktusztea/szilankrpg/blob/master/md/080_hatasok_es_statuszok.md) modellbe
  - Jó, mert illik az egységes rendszerbe
  - Jó, mert egyszerűbb, talán gyorsabb is
  - Rossz, mert kicsit nehezebb a skálázás az `Előny+1,2` és `Hátrány-1,2` alkalmazásával
  - Rossz, mert a `VÉ` büntetés nem modellezhető az `Előny+1,2` és `Hátrány-1,2` alkalmazásával
- ❌ `MODELL-B`: Konkrét harcérték hangolások
  - Rugalmasabb, de mindenre egyedi érték van, nem egységes

<br />

---
### ✅ `MODELL-A`: A Harci helyzetek speciális [Státuszok](ADR.hatasok.statuszok.md)

A [Hatások, Státuszok](https://github.com/kaktusztea/szilankrpg/blob/master/md/080_hatasok_es_statuszok.md) modell szerint építjük fel. Az ottani **Hatásokat** használjuk.

Ez most az [éles rendszer](https://github.com/kaktusztea/szilankrpg/blob/master/md/065_01_harci_helyzetek.md). Az aktuális táblázatot lásd ott.


<br />

---
### `MODELL-B`: Konkrét harcérték hangolások

Itt minden helyzetnek egyedi hatása van a harcértékekre.

| Szituáció                                                                                       |                                Módosító                                | Megjegyzés                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        |
| :---------------------------------------------------------------------------------------------- | :--------------------------------------------------------------------: | :---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| [Belharci szituáció](#belharci-szituáció)                                                       |                            Lásd a leírást!                             | • Bekerülni: [Belharcba kerülés](066_05_altalanos_manoverek.md#belharcba-kerülés) manőverrel<br/>• Kijönni: [Belharcból kibontakozás](066_05_altalanos_manoverek.md#belharcból-kibontakozás) manőverrel<br/>• Mindenki a saját Harcmodorának módosítóival küzd<br/>• [Belharc fortély](fortelyok.harci/belharc.md) bónuszai: `KÉ:+2`, `TÉ/VÉ:+3` fokonként. Csak **Közelharc** harcmodorban jár.<br/>• A `rövid (0)` pengénél nagyobb fegyverek értékei: `0`-ra esnek, sebzésük max: `+1 SP`,  „**Harckeret**” csökken `5`-el. **Erőbónusz** és **MF** fortély bónuszai maradnak.<br/>• Puszta kéz értékei `0`-ra emelkednek<br />• Erőbónusz: `TÉ/VÉ: +10 x Erő` |
| [Beszorított helyzet](#beszorított-helyzet)                                                     |              Lásd a [leírást](#beszor%C3%ADtott-helyzet)!              | -                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                 |
| [Észrevétlen támadás](#észrevétlen-támadás)                                                     |            Áldozat Védő Értéke: mozgás jellegétől függő VÉ             | **Célpont mozgás jellegétől függő VÉ**<br/>A támadó más helyzeti/taktika TÉ bónuszt nem kaphat. <br/><br/>Lásd a bővebb leírást.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  |
| [Fegyverrántás](#fegyverrántás)                                                                 | Puszta kezes KÉ  <br/>fegyver-függő levonással:<br/><br/>`[0 ;-10] KÉ` | Pusztakezes KÉ, módosítóval. A sikeres fegyverrántás után (is) az ellenfél támad.<br />Viszont `10`-el túldobott `KÉ` esetén már maga a fegyverrántó támadhat elsőnek azonnal – teljes harcértékével. További szituációk a részletes leírásnál.<br/><br/>Fegyverrántás fortély bónusza:<br/>`1. fok: +5 KÉ`<br/>`2. fok: +10 KÉ`                                                                                                                                                                                                                                                                                                                                  |
| [Félhátulról támadás](#félhátulról-támadás)                                                     |                                `TÉ:+10`                                | Pajzs VÉ csak akkor számít, ha a pajzsot tartó kéz felőli oldalról jön a csapás.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  |
| [Félhomályban](#félhomályban)                                                                   |                               `VÉ: -20`                                | Félhomályban kockázatosabb védekezni, a fegyverek mozgása nehezebben látható.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                     |
| [Földön fekve](#földön-fekve)                                                                   |                        `KÉ:-10, TÉ:-10, VÉ:-10`                        | -                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                 |
| [Hátulról támadás](#hátulról-támadás)                                                           |                                `TÉ:+20`                                | A támadó kapja a módosítót.<br/>Pajzs VÉ nem számít.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                              |
| [Helyhez kötve](#helyhez-kötve)                                                                 |                        `KÉ:-10, TÉ:-20, VÉ:-20`                        |                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                   |
| [Képzetlen fegyverhasználat](#képzetlen-fegyverhasználat)                                       |                `KÉ:-20, TÉ:-30` <br/>`VÉ:-30, CÉ: -30`                 |                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                   |
| [Készületlenség](#készületlenség)                                                               |                      Lásd a Meglepetés helyzetet!                      | Ha egy karakter készületlen, akkor támadója a Meglepetés szituációnak megfelelő módosítókkal támadhat rá.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                         |
| [Magasabbról](#magasabbról)                                                                     |                                `TÉ:+10`                                | A támadó kapja a módosítót.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                       |
| [Meglepetés](#meglepetés)                                                                       |                                `TÉ:+20`                                | A támadó kapja a módosítót.<br/>Pajzs VÉ csak akkor számít, ha a csapás nem hátulról jön.<br/>A `VÉ` csökkentés mindig legalább Nagykocka.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        |
| [Pusztakezes harc](#pusztakezes-harc)                                                           |                        `KÉ:-10, TÉ:-10, VÉ:-10`                        |                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                   |
| [Rosszabbik kézben tartott fegyver](#rosszabbik-kézben-tartott-fegyver)                         |                        `KÉ:-10, TÉ:-20, VÉ:-20`                        | Kivétel:<br/>• **Kétkezesség** fortély. Csak annyit ad, hogy rosszabbik kézzel is levonás nélkül tudsz harcolni, de csak 1 fegyverrel!!<br/>• **Kétkezes Harc** fortély                                                                                                                                                                                                                                                                                                                                                                                                                                                                                           |
| [Vadállatok ellen](#vadállatok-ellen)                                                           |                            Lásd a leírást!                             |                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                   |
| [Védekező takarásban](#védekező-takarásban)                                                     |                `Támadó TÉ: -20`<br/>`Védekező TÉ: -10`                 |                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                   |
| [Védő Érték kiterjesztése másra](#v%C3%A9d%C5%91-%C3%A9rt%C3%A9k-kiterjeszt%C3%A9se-m%C3%A1sra) |                                                                        | `VÉ:-25 VÉ` módosítóval.<br />Levonás csökkenthető a [Testőr](fortelyok.harci/testor.md) fortély tanulásával.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                     |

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
- [Összpontosítás](../kepzettsegek.primer.misztikus/osszpontositas.md) - `3.szint`
- [Harcmodor](../kepzettsegek.primer.harci/harcmodor.md) - `4.szint`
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
