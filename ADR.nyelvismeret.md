## Tervezésnapló: Nyelvismeret megvalósítása
**2025-01-07**

A Nyelvismeret eléggé kakkuktojás. Sok nyelv van, nagyon függ a kaland jellegétől, a KM-től, hogy mennyire fontos. Lehet egészen jelentéktelen, vagy nyűg is, de indokolható az ellenkezője is.

Nem biztos, hogy jó "versenyeztetni" más ismeretekkel, viszont külön szabályt hozni rá sem biztos, hogy jó.

🟢 Bálint: a `MODELL-F` verziót favorizálom.

<br />

---
## Megoldási modellek

- ❌`MODELL-A`: korlátlanul ingyenes
- ❌ `MODELL-B`: Szabad Fortély
- ❌ `MODELL-C`: Nyelvismeret képzettség + SzF
- ❌ `MODELL-D`: Nyelvtanulás képzettség minden szint pont 1 fortély fok
- ❌ `MODELL-E`: Nyelvtanulás képzettség ad Nyelvismeret fortély fokokat (exponenciális)
- ✅ `MODELL-F`: Nyelvtanulás képzettség ad Nyelvismeret fortély fokokat (fix `3/szint`). Ezt választottuk, mert jó az eloszlása.

<br />

---
## ⚜️`MODELL-A`: korlátlanul ingyenes

Ingyen lehet bármennyi nyelvet bármilyen fokon felvenni (`Alap`, `Udvari`). KM-mel kell egyeztetni előtörténet szempontjából.

### 🌀Előny-hátrány

- Jó, mert egyszerű
- Jó, mert nem versenyeztetjük más ismeretekkel
- Rossz, mert külön szabály
- Rossz, mert ha nincs erőskezű KM, akkor a játékossal elszaladhat a ló.
- Rossz, mert ha erős is a KM, konfliktusforrás lehet

<br />

---
## ⚜️`MODELL-B`: Szabad Fortély

Legyen minden nyelv Szabad Fortély: "Nyelvismeret - toroni - Alap"; Nyelvismeret - toroni - Udvari"

### 🌀Előny-hátrány

- Jó, mert nem lesz kivétel szabály
- Jó, mert határt szabunk a korlátlan nyelvanulásnak ingyen.
- Rossz, mert a nyelv fortély nem terjeszt ki semmit (képzettséget)! Kivétel lenne.
- Rossz, mert a Szabad Fortélyok `1` fokúak mind. Itt `2` fokról beszélünk (`Alap`, `Udvari`). Hogy legyen? Még egy kivétel..
- Rossz, mert a nyelvek egy alrendszerben "versenyeznek" a színesítő Szabad Fortélyokkal.

<br />

---

## ⚜️`MODELL-C`: Nyelvismeret képzettség + SzF

Legyen egy "**Nyelvismeret**" képzettség, amit Normál kiterjesztéssel terjesztenek ki a "Nyelv-XY" Szabad Fortélyok.

Tehát **Nyelvismeret** - `6.szint`, de nincs meg a toroni, akkor a toronit `3.szinten` beszéli (`-3` a Normál kiterjesztésnél a hiány bünti).

### 🌀Előny-hátrány

- Jó, mert illeszkedik a rendszerbe (képzettségek, Szabad Fortélyok)
- Jó, mert nem nincs/van elvágólagos van/nincs ismeret. Megengedőbb.
- Semleges: narratív jelleget ad
- Rossz, mert az Alap/Udvari probléma továbbra sem megoldott: ez `2 fok`, míg a Szabad Fortélyok mind `1 fokúak`.
- Rossz, mert a nyelvek egy alrendszerben "versenyeznek" a színesítő Szabad Fortélyokkal.

<br />

---
## ⚜️`MODELL-D`: Nyelvtanulás képzettség minden szint pont 1 fortély fok

Nyelvtanulás minden szintje elosztható tetszőlegesen. Mindegyik szint pont `1 fokot` ad "Nyelvismeret-xy" fortélyra.

Példa:
- "Nyelvismeret: Ereni" - Alap (`1 pont`)
- "Nyelvismeret: Ereni" - Udvari (`2 pont`)

### 🌀Előny-hátrány

- Jó, mert az elosztható pont nagyságrendje jól passzol egy életúthoz: max `15` pont lesz elosztható, ami `15` nyelv Alap szinten, `7` Udvari szinten.
- Jó, mert egyszerű.
- Jó, mert a nyelvek nem "versenyeznek" egy alrendszerben a színesítő Szabad Fortélyokkal.
- Semleges: nem akkora dráma ez a kivétel szabály. A képzettségrendszerbe jól passzol, onnan származik le a kivétel szabály.
- Rossz, mert azért mégiscsak kivétel szabály.

<br />

---
## ⚜️`MODELL-E`: Nyelvtanulás képzettség ad Nyelvismeret fortély fokokat (exponenciális)

Nyelvismeret minden szintje összeadódik: `1+2+3+4+5...`

Ennyi osztható el tetszőlegesen. Mindegyik szint pont `1 fokot` ad "Nyelv-xy" fortélyra.

Példa:
- "Nyelv: Ereni" - Alap (`1 pont`)
- "Nyelv: Ereni" - Udvari (`2 pont`)

### 🌀Előny-hátrány

- Jó, mert a nyelvek nem "versenyeznek" egy alrendszerben a színesítő Szabad Fortélyokkal.
- Semleges: nem akkora dráma ez a kivétel szabály. A képzettségrendszerbe jól passzol, onnan származik le a kivétel szabály.
- Rossz, mert brutál sok pontot ad❗❗
- Rossz, mert azért mégiscsak kivétel szabály.

---
## ⚜️`MODELL-F`: Nyelvtanulás képzettség ad Nyelvismeret fortély fokokat (fix `3/szint`)

Ez egy speciális képzettség, mert nem adott nyelvre veszed fel, hanem ez jelképezi az összes nyelv tanulását. `4.szinttől` kezdve minden szinten `3 pontot` kapsz, melyeket [Nyelvismeret](https://github.com/kaktusztea/szilankrpg/blob/master/md/fortelyok.kiemelt/nyelvismeret.md) fortély fokokra költhetsz. Az első `3 szint` az alapozást jelképezi, ahogy a `Szilánk` sok más területén. Ugyanez táblázatban:

| Szint | Pont |
|:-----:|:----:|
|  `3`  | `0`  |
|  `4`  | `3`  |
|  `5`  | `6`  |
|  `6`  | `9`  |
|  `7`  | `12` |
|  `8`  | `15` |
|  `9`  | `18` |
| `10`  | `21` |
| `11`  | `24` |
| `12`  | `27` |
| `13`  | `30` |
| `14`  | `33` |
| `15`  | `36` |

### Ingyen kap

- Saját nyelv - Alap
- Közös nyelv - Alap

### Példa ⚡

"**Nyelvtanulás -** `5.szint`" →`6 pont` jár.

Pontok szétosztása Nyelvismeret fortélyokra:
- Nyelvismeret: Közös (Udvari) (`1 pont`)  → speciális, mert az Alap ingyenes Közös nyelvre. Lásd lenn.
- Nyelvismeret: Ereni: Alap (`1 pont`)
- Nyelvismeret: Toroni (Udvari) (`2 pont`)
- Nyelvismeret: Asszisz (Udvari) (`2 pont`)

### 🌀Előny-hátrány

- Jó, mert az elosztható pont nagyságrendje jól passzol egy életúthoz: max `36` pont lesz elosztható, ami `36` nyelv Alap szinten, `18` Udvari szinten.
- Jó, mert lineáris.
- Jó, mert a nyelvek nem "versenyeznek" egy alrendszerben a színesítő Szabad Fortélyokkal.
- Semleges: nem akkora dráma ez a kivétel szabály. A képzettségrendszerbe jól passzol, onnan származik le a kivétel szabály.
- Rossz, mert azért mégiscsak kivétel szabály.
