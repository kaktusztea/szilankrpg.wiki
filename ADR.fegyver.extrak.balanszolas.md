## Tervezésnapló: Fegyver-extrák balanszolása
**2026-12-22**

Hogyan határozzuk meg a fegyver-extrák tápját, és hogyan osszuk ki az extrákat fegyverenként úgy, hogy a fegyverek SUM-ja (az extráik táp-összege) 0 közelébe kerüljön? Tűrés: `±2`.

**AI megjegyzés**: ez a dokumentum nagyrészt AI-val közös brainstorming eredménye. A döntések (rubrika, besorolások, kiosztás) emberek által történnek.

Kapcsolódik:
- [STUDY.fegyvergenerator_v2](STUDY.fegyvergenerator_v2)
- [Fegyver Extrák](https://github.com/kaktusztea/szilankrpg/blob/master/md/068_01_03_fegyver_extrak.md) (éles katalógus)
- Paraméterek: `data/sources/fegyverek/fegyverek.yaml`, táp: `data/sources/fegyverek/extrak.yaml`

Munkaszempontok:
- Pathfinder anyag olvasása
- Szempontok: középkori fegyverismeret + más fantasy RPG-k konvenciói, a Fegyvergenerátor modelljén belül (`code/fegyvergenerator/modell.py`)
- Fegyver extrák és a Felszerelés pont (`max(hossz-pont, súly-pont)`) figyelembevételével.
- Az értékek Erő=0 bázisértékek (előtte → utána).
- Sebzés mátrixot balanszolni, mert eléggé egyenlőtlen

> ⚠ Az alábbiak **brainstorming ötletek**, nem eldöntött tételek és nem szabályok. Plusz infó a hangoláshoz.

### Döntések

Három egymásra épülő döntés. A SUM mindegyik után az összes extra tápjának összege.

- ✅ `1.` Manőver-extrák tápja: `MODELL-D` (az éles `extrak.yaml`-ba és md-be átvezetve)
- ✅ `2.` Nem manőver-extrák tápja: a Táp-mátrix, extránként eldöntött kivételekkel (átvezetve; nyitott: a Beakad besorolása, a tápját nem érinti)
- ❔ `3.` Fegyverenkénti kiosztás: ötletek, új negatív extrák (az `1.` és `2.` döntés szerinti számokkal)

<br />

---
## Kiindulás (75 fegyver)

> Az `1.` és `2.` döntés átvezetése **előtti** állapot. Átvezetés után: átlag `+0,25`, tűrésen kívül `28`.

Forrás: a generált `fegyverek_v2.json` extrái (saját + paraméterből jövő, a fixed fegyverekkel együtt) és az `extrak.yaml` `táp` mezője. A build puha SUM-gate-je ugyanezt figyeli (`code/fegyvergenerator/parameterek.yaml` → `sum_gate`).

```
átlag SUM        +0,96
tűrésen kívül    26
```

Tűrésen kívül:

```
-8  Pika, keskeny hegyű, Pika, széles hegyű
-5  Vívóbot, Lándzsa, átlagos, Szigony, kétkezes
-4  Béltépő, Szigony, egykezes, Bot, furkós, Hárító: Köpeny
+3  Karambit, Levéltőr, Tőr, Kard, kétkezes
+4  Tőr, ököl, Kard, handzsár, Alabárd, Buzogány, egykezes, Harci kalapács,
    Közepes Pajzs, Nagy Pajzs
+5  Dzsambia
+6  Tőr, páncélszúró, Kard, jatagán, Kard, lovag, Sequor
+8  Hárító: Csatakesztyű
```

### Rendszerszintű húzóerők

Fegyverenkénti kiosztással nem javíthatók, csak a táp-értékekkel:

- `belharcos_fegyver` (`+2`): kb. 20 rövid fegyveren, felfelé tol. Inkább kapu (a belharci tiltás feloldása), mint bónusz.
- `manover_fegyvertores_ellene_konnyebb_fanyel` (`-4` volt, a `MODELL-D` óta `-1`) és `beszorithato_nagyon` (`-4`): minden szálfegyveren, lefelé húz.

<br />

---
## `1.` döntés: manőver-extrák tápja

A modellek csak a manőverre ható extrák tápját határozzák meg. A többi extra tápja a `2.` döntés.

- ❌ `MODELL-A`: korábbi kézi tápok
- ❌ `MODELL-B`: a Táp-mátrix a manőverekre is
- ❌ `MODELL-C`: manőver-erősség (erős / gyenge / díszítő) + hordozó-felezés
- ✅ `MODELL-D`: ki használja a manővert (te / ellened) + manőver-erősség, szorzás és felezés nélkül

Összevetés (75 fegyver, a nem manőver-extrák a `2.` döntés előtti tápjukkal):

```
             átlag SUM   |SUM| <= 2   szórás   max |SUM|
MODELL-A     +0,96       49 / 75      3,1       8
MODELL-B     +0,91       36 / 75      3,7      10
MODELL-C     +0,63       53 / 75      2,7       8
MODELL-D     +0,63       52 / 75      2,6       7
(mind 0)     -0,19       55 / 75      2,9       8
```

> ⚠ **A mérleg nem érv a modellek között.** Ha minden manőver-extra tápja `0` lenne ("mind 0" sor), az adná a legtöbb tűrésen belüli fegyvert: a mérleg főleg a kis számokat jutalmazza. A táp a valódi értéket mérje, a SUM-ot utána a kiosztás (`3.` döntés) hozza rendbe.

Átlag SUM kategóriánként:

```
             kardvívó  közelharci  lándzsavívó  ostorharc  pajzs  romboló
MODELL-A       +1,2       +1,8        -2,3        +1,3     +3,3    +1,5
MODELL-B       +1,2       +1,7        -3,9        +4,7     +2,7    +2,1
MODELL-C       +0,8       +1,4        -2,0        -0,7     +2,7    +1,2
MODELL-D       +0,7       +1,4        -1,6        -1,3     +2,7    +1,3
```

### Szabálytények és mérés

Az Ellenpróba `k10`-es, ezért a `±2` legtöbbször 20 százalékpont. Siker esélye azonos Manőver Alapnál, `-2 / 0 / +2` módosítóval (csak az Ellenpróba, a Végrehajtás nélkül):

| Manőver | Nehézség | 0 MP | 4 MP |
|---|---:|---:|---:|
| Távoltartás | 5 | 40 / 60 / 80% | 80 / 100 / 100% |
| Lábkirántás szálfegyverrel | 6 | 30 / 50 / 70% | 70 / 90 / 100% |
| Lefegyverzés | 10 | 0 / 10 / 30% | 30 / 50 / 70% |
| Fegyvertörés | 12 | 0 / 0 / 10% | 10 / 30 / 50% |

A siker értéke szimulált párharcban (két azonos harcos, alapesély 50%):

| Az ellenfél állapota a harc elejétől | Győzelmi esély |
|---|---:|
| Földön fekve | 91% |
| Puszta kéz | 99% |
| Tőr kard helyett | 68-99% (a felső érték: a mesterfegyverét veszti el) |

Korlátok: egyetlen 10. szintű tesztkarakter, kb. ±3 százalékpont. A sim a fegyvervesztést nem modellezi, ezért a következmény a harc elejétől van beállítva.

Következtetések:

- A Lábkirántás hatása közel akkora, mint a Lefegyverzésé, és könnyebb: erős manőver.
- A Távoltartás egy támadásodért cserébe az ellenfél egy támadását veszi el: gyenge manőver.
- Az ellened irányuló manőver ritkábban számít: az átlag NJK-nak `0` MP-je van, azonos Manőver Alapnál 0% eséllyel töri el a fegyveredet, fanyélnél 10%-kal.
- A rossz opciót nem választod: az "alkalmatlan" alig rosszabb, mint a "kevésbé alkalmas". A közelharci és romboló fegyverek a harcmodoruk miatt eleve nem fegyverezhetnek le, és ezért nem kapnak mínuszt.

Nyitott:

1. A manőver-besorolás (erős / gyenge / díszítő) a data layerbe (`manoverek.yaml`), és az extra tápja ebből levezetve, gate-elve.

Lezárva a `MODELL-D` választásával:

- Hordozó-relatív gyakoriság: nem kell.
- A Lefegyverzés és a Fegyvertörés "gyakori" besorolása csak a saját használatra értendő, az ellened irányulóra nem.

<br />

---
### ❌⚜️`MODELL-A`: korábbi kézi tápok

Az `extrak.yaml` `táp` értékei, ahogy a `MODELL-D` előtt voltak (`±2` Ellenpróba általában `±2`, a letiltás / immunitás / "ellene" extrák `±4`). Mérleg: lásd Kiindulás (`+0,96`, `49 / 75`).

#### 🌀Előny-hátrány

- \+ nincs átírás, a játékosok és a webapp már ezt ismerik
- \+ a szórás közepes (`3,1`), a kategóriák nem szakadnak szét (a lándzsavívók kivételével)
- \- érzésből jön, nincs mögötte szabály: új extránál nincs mihez igazodni
- \- belső ellentmondások:
  - az ellenfél által kihasznált "ellene nehezebb / könnyebb" és a fanyél (`±4`) kétszer annyit ér, mint a saját "alkalmas" (`+2`)
  - a Fegyvertörés-immunis (`+4`) ott is teljes értékű, ahol senki nem próbálná eltörni a fegyvert (kesztyű, alkarvédő)
- \- pozitív eltolódás: a manőver-extrák összege átlagosan `+1,15` fegyverenként; a lándzsavívók átlaga `-2,3` (fanyél `-4`)

<br />

---
### ❌⚜️`MODELL-B`: a Táp-mátrix a manőverekre is

Cél: a táp ne érzésből jöjjön, hanem két besorolásból. Előbb a manővert soroljuk be a mátrixszal, az extra tápja ebből jön.

`táp = hatás-erő × gyakoriság`

```
               ritka   néha   gyakori
kis              1       1       2
közép            1       2       4
nagy             2       4       6
```

- **Hatás-erő** (ha a hatás életbe lép):
  - kis: ±2 Ellenpróba egy kis manőverre, SP ±2
  - közép: SP ±3, felezés, -2…-5 pajzs-VÉ, a fegyver elvesztése (beakad), egy manőver feloldása
  - nagy: TÉ/VÉ 0, SFÉ ×2, a pajzs VÉ teljes kiütése, immunitás / "nem kísérelhető meg", azonnali halál
- **Gyakoriság** (a fegyver tipikus használatához mérve):
  - ritka: szűk helyzet (lovas harc, belharc + földön fekvő cél)
  - néha: pajzsos / vérttelen ellenfél, beszorítva, közrefogás
  - gyakori: páncélos ellenfél, minden támadás
- **Előjel:** a tulajdonosnak kedvez → pozitív. Aktív és passzív extra egyformán számít. A fortély-kapu (pl. Manőverfókusz) **nem** szempont.

A manővereket nem lehet egy kalap alá venni: egy +2 Ellenpróba a Lefegyverzésnél mást ér, mint a Terelésnél.

| Manőver | Hatás sikernél | Hatás-erő | Gyakoriság | Érték |
|---|---|---|---|---:|
| Lefegyverzés | az ellenfél fegyvere kiesik | nagy | gyakori | 6 |
| Fegyvertörés | az ellenfél fegyvere eltörik | nagy | gyakori | 6 |
| Távoltartás | az ellenfél elveszíti a támadását | nagy | néha | 4 |
| Precíz támadás - pontra | sebzés +5 ÉP, nincs SFÉ | nagy | néha | 4 |
| Precíz támadás - páncéltalan | nincs SFÉ | közép | gyakori | 4 |
| Lábkirántás szálfegyverrel | Földön fekve | nagy | néha | 4 |
| Csonkolás (kéz / láb) | végleges végtagvesztés | nagy | ritka | 2 |
| Lovas megakasztása | a lovas elveszíti a támadását + sebzés | nagy | ritka | 2 |
| Lóhátról lerántás | a lovas a földre kerül | nagy | ritka | 2 |
| Áttörés | félrelökés, eléred a mögötte állót | közép | néha | 2 |
| Rávetődés hátulról - észrevétlenül | Belharc + folyamatos Hátulról támadás | közép | ritka | 1 |
| Terelés | pozicionálás | kis | néha | 1 |
| Mesterjel | 1 ÉP, narratív | kis | ritka | 1 |

Az extra tápja a manőverből:

- **Teljes hatás** (letilt / immunis / "nem kísérelhető meg" / a manőver feloldása): az extra hatás-ereje = a manőveré.
- **±2 Ellenpróba:** egy lépcsővel kisebb hatás-erő, mint a manőveré (nagy → közép, közép → kis; kis manővernél 0).
- **Gyakoriság:** a manőveré, a hordozó fegyverekhez mérve (pl. a Pikával senki nem fegyverez le, ezért a "Lefegyverzésre alkalmatlan" rajta ritka).
- **Több manőverre ható extra** (Precíz pontosabb, Csonkolás kéz + láb): a nagyobbik érték dönt.

| Extra | `MODELL-A` | `MODELL-B` | Levezetés |
|---|---:|---:|---|
| Lefegyverzésre alkalmas | +2 | **+4** | ±2 Lefegyverzésnél: közép × gyakori |
| Fegyvertörésre alkalmas | +2 | **+4** | ±2 Fegyvertörésnél: közép × gyakori |
| Lefegyverzésre kevésbé alkalmas | -1 | **-2** | közép × néha (hordozók: lándzsák, kétkezes kard, mesterkard, bot) |
| Fegyvertörésre kevésbé alkalmas | -1 | -1 | közép × ritka (hordozók: vékony pengék, tőrök) |
| Lefegyverzésre / Fegyvertörésre alkalmatlan | -2 | -2 | nagy × ritka (hordozó-relatív) |
| Manőver Lefegyverzés ellene nehezebb / könnyebb | ±4 | ±4 | közép × gyakori |
| Manőver Fegyvertörés ellene könnyebb (fanyél) | -4 | -4 | közép × gyakori |
| Fegyvertörés-immunis | +4 | **+6** | nagy × gyakori |
| Manőver Távoltartás alkalmas | +2 | +2 | közép × néha |
| Manőver Precíz támadás pontosabb | +2 | +2 | közép × néha (pontra) / kis × gyakori (páncéltalan) |
| Manőver Precíz támadás - rések között | +4 | **+2** | a pontra-manőver feloldása, csak 100% fedés ellen: nagy × ritka |
| Manőver Lábkirántás könnyebb | +2 | +2 | közép × néha |
| Manőver Csonkolás alkalmas | +2 | **+1** | közép × ritka |
| Manőver Lovas megakasztása | +2 | **+1** | közép × ritka |
| Manőver Lóhátról lerántás alkalmas | +2 | **+1** | közép × ritka |
| Manőver Áttörés alkalmas | +2 | **+1** | kis × néha |
| Manőver Rávetődés hátulról alkalmas | +2 | **+1** | kis × ritka |
| Manőver Terelés alkalmas | +2 | **+1** | kis × néha |
| Manőver Mesterjel alkalmas | 0 | 0 | kis manőver ±2-je |

Mérleg: `+0,91`, `36 / 75`. Tűrésen kívül:

```
-10  Pika, keskeny hegyű, Pika, széles hegyű
 -7  Lándzsa, átlagos, Szigony, kétkezes
 -5  Vívóbot, Lándzsa, keskeny hegyű
 -4  Béltépő, Szigony, egykezes, Bot, furkós, Hárító: Köpeny
 -3  Tőrkard, Lándzsa, széles hegyű, Garott
 +3  Karambit, Levéltőr, Tőr, Kard, kétkezes, Kard, rapír, Buzogány, kétkezes,
     Közepes Pajzs, Nagy Pajzs
 +4  Tőr, ököl, Tőr, páncélszúró, Kard, handzsár, Kard, hosszú, Kard, predoci egyeneskard,
     Balta, Csatabárd, egykezes, Harci kalapács, Korbács, Ostorkard, Hárító: Alkarvédő
 +5  Dzsambia
 +6  Kard, jatagán, Kard, lovag, Sequor, Buzogány, egykezes, Ostor
+10  Hárító: Csatakesztyű
```

#### 🌀Előny-hátrány

- \+ egy rubrika minden extrára (manőver és nem manőver egyaránt), levezethető és data layerbe tehető
- \+ a manővereket egymáshoz méri: a Lefegyverzés `+2`-je többet ér, mint a Terelésé
- \+ a ritka manőverek (Csonkolás, Lovas megakasztása, Terelés stb.) extrái olcsóbbak (`+1`)
- \- a gyakori manőverek (Lefegyverzés, Fegyvertörés) extrái nagyra nőnek (`+4`, immunitás `+6`): a kardok, rombolók, ostorok SUM-ja felszalad
- \- a manőver-választékot összeadja: egyszerre egy manővert választasz, mégis minden manőver-bónusz teljes értékkel számít
- \- a Lefegyverzést a Lábkirántás fölé, a Távoltartást vele egy szintre teszi; a szabálytények egyiket sem támasztják alá
- \- az ellened irányuló extrákat túlértékeli (fanyél `-4`, immunitás `+6`)
- \- nagy szórás (`3,7`), a Csatakesztyű `+10`; a kategóriák szétszakadnak (ostorharc `+4,7`, lándzsavívó `-3,9`)
- \- sok besorolás kell (13 manőver × hatás-erő × gyakoriság, extránként lépcső-szabály), több vitatható ponttal

#### Nyitott

- Több manőverre ható extra: a nagyobbik érték döntsön, vagy összeadódjanak?

<br />

---
### ❌⚜️`MODELL-C`: manőver-erősség + hordozó-felezés

Két kérdés extránként, szorzás nélkül:

`1.` Mennyire erős a manőver?

```
                 ±2 Ellenpróba   letiltás / immunitás / feloldás
erős                  ±2                 ±4
gyenge                ±1                 ±2
díszítő                0                  0
```

- erős: Lefegyverzés, Fegyvertörés, Távoltartás, Precíz támadás, Lábkirántás
- gyenge: Áttörés, Terelés, Csonkolás, Lovas megakasztása, Lóhátról lerántás, Rávetődés
- díszítő: Mesterjel

`2.` Számít ez a hordozó fegyvernél? Ha ritkán: felezés (hordozó-relatív, mint a `MODELL-B` gyakorisága). Példák: Fegyvertörés-immunis (kesztyű, alkarvédő, korbács: alig próbálná valaki eltörni), Lefegyverzésre alkalmatlan (pikával úgysem fegyverez le senki), "kevésbé alkalmas" extrák, Rések között (csak teljes fedésű páncél ellen).

Változás `MODELL-A`-hoz képest:

```
Fegyvertörés-immunis                          +4 → +2
Lefegyverzés ellene nehezebb / könnyebb       ±4 → ±2
Fanyél                                        -4 → -2
Rések között                                  +4 → +2
a hat gyenge manőver "alkalmas" extrája       +2 → +1
```

Mérleg: `+0,63`, `53 / 75`. Tűrésen kívül:

```
-8  Pika, keskeny hegyű, Pika, széles hegyű
-4  Béltépő, Lándzsa, átlagos, Szigony, kétkezes, Hárító: Köpeny
-3  Vívóbot, Garott
+3  Levéltőr, Tőr, Alabárd, Közepes Pajzs, Nagy Pajzs
+4  Tőr, ököl, Tőr, páncélszúró, Kard, handzsár, Kard, lovag, Buzogány, egykezes,
    Hárító: Csatakesztyű
+5  Dzsambia
+6  Kard, jatagán, Sequor
```

#### 🌀Előny-hátrány

- \+ kis szórás (`2,7`); a kategóriák közelebb kerülnek egymáshoz (ostorharc `-0,7`, lándzsavívó `-2,0`)
- \+ egyszerű: manőverenként egy besorolás (erős / gyenge / díszítő), data layerbe könnyen tehető
- \+ kisebb manőver-tápok: az összeadódás (egyszerre egy manővert választasz) kevésbé torzít
- \+ feloldja a `MODELL-A` ellentmondásait: az "ellene" extrák és a fanyél a saját "alkalmas"-sal egy szintre kerül (`±2`), az immunitás a hordozóhoz igazodik
- \+ a Lefegyverzés és a Lábkirántás egyformán erős: a mérés ezt alátámasztja
- \- a Távoltartást erősnek veszi, pedig egy támadást cserél egy támadásra
- \- az ellened irányuló extrák (`±2`) ugyanannyit érnek, mint a saját használatúak
- \- két módszer él egymás mellett: manőverekre az erősség, a többi extrára a mátrix
- \- az erős / gyenge besorolás játéktapasztalaton múlik, egyeztetni kell
- \- a felezés mérlegelés kérdése, és ha egy extrát új (nem tipikus) fegyver kap, a tápját újra kell nézni

<br />

---
### ✅⚜️`MODELL-D`: ki használja a manővert + erősség

A `MODELL-C` egyszerűsítése a szabálytények alapján. Nincs szorzás és felezés.

| Eset | Táp |
|---|---:|
| Te használod, erős manőver ("alkalmas", "könnyebb", feloldás) | +2 |
| Te használod, gyenge manőver | +1 |
| Neked rosszul vagy sehogy sem megy ("kevésbé alkalmas", "alkalmatlan") | -1 |
| Ellened irányul (könnyebb / nehezebb / immunis) | ±1 |
| Díszítő | 0 |

- erős: Lefegyverzés, Fegyvertörés, Lábkirántás, Precíz támadás
- gyenge: Távoltartás, Áttörés, Terelés, Csonkolás, Rávetődés, Lovas megakasztása, Lóhátról lerántás
- díszítő: Mesterjel

Változás `MODELL-A`-hoz képest:

```
Fanyél                                        -4 → -1
Lefegyverzés ellene nehezebb / könnyebb       ±4 → ±1
Fegyvertörés-immunis                          +4 → +1
Rések között                                  +4 → +2
Távoltartás                                   +2 → +1
a hat másik gyenge manőver "alkalmas" extrája +2 → +1
Lefegyverzésre / Fegyvertörésre alkalmatlan   -2 → -1
```

Mérleg: `+0,63`, `52 / 75`. Tűrésen kívül:

```
-7  Pika, keskeny hegyű, Pika, széles hegyű
-4  Béltépő, Lándzsa, átlagos, Szigony, kétkezes, Hárító: Köpeny
-3  Ostorkard, Garott
+3  Levéltőr, Tőr, Alabárd, Kopja, harci, Kopja, torna, Közepes Pajzs, Nagy Pajzs
+4  Tőr, ököl, Tőr, páncélszúró, Kard, handzsár, Kard, lovag, Buzogány, egykezes
+5  Dzsambia
+6  Kard, jatagán, Sequor
```

#### 🌀Előny-hátrány

- \+ a legegyszerűbb: egy ötsoros táblázat, új extrára is azonnal alkalmazható
- \+ a manőver-szabályokból indul ki (esély, Manőver Pont, a siker értéke), nem érzésből
- \+ nincs hordozó-felezés: új fegyvernél nem kell újranézni a tápot
- \+ kis tápok: az összeadódás (egyszerre egy manővert választasz) kevésbé torzít
- \- durva: az immunitás és a `±2` egyformán `±1`, és MP-vel rendelkező ellenfél (Kalandozó, Őrszem) ellen az ellened irányuló extrák többet érnének
- \- az extra nem tud a hordozóról: a Távoltartás a Rapíron ugyanannyi, mint a Lándzsán (lásd Ötlet 5)
- \- két módszer él egymás mellett: manőverekre ez, a többi extrára a mátrix
- \- az erős / gyenge besorolás részben mérlegelés, a mérés csak a Lefegyverzést, a Fegyvertörést és a Lábkirántást fedi

<br />

---
## `2.` döntés: nem manőver-extrák tápja

A Táp-mátrix (ugyanaz, mint a `MODELL-B`-ben):

`táp = hatás-erő × gyakoriság`

```
               ritka   néha   gyakori
kis              1       1       2
közép            1       2       4
nagy             2       4       6
```

- **Hatás-erő** (ha a hatás életbe lép):
  - kis: SP ±2
  - közép: SP ±3, felezés, -2…-5 pajzs-VÉ, a fegyver elvesztése (beakad)
  - nagy: TÉ/VÉ 0, SFÉ ×2, a pajzs VÉ teljes kiütése, azonnali halál
- **Gyakoriság** (a fegyver tipikus használatához mérve):
  - ritka: szűk helyzet (lovas harc, belharc + földön fekvő cél)
  - néha: pajzsos / vérttelen ellenfél, beszorítva, közrefogás
  - gyakori: páncélos ellenfél, minden támadás
- **Előjel:** a tulajdonosnak kedvez → pozitív. Aktív és passzív extra egyformán számít.

Egyezik a mátrixszal (marad):

```
-6  Távharc SFÉ duplán számít ellene, Önsebzés-kockázat: nagy
-4  Beszorítható (nagyon), Pikás közrefogása, Beakad (40%), Hárítás csak rövid fegyver ellen,
    Távharc Újratöltés (Shad0ni)
-2  Beszorítható (enyhén), Beakad (20%), Önsebzés-kockázat: közepes, Zúzó fegyver ellen rosszabb
+2  Belharcos fegyver, Páncélszúró belharcban, Pajzsrongáló, Pajzsbénító - kisebb / szálfegyver
+4  Kopja lovas rohamban, Távharc Közeli lövés automatikus bónusz, Távharc Újratöltés (Kharei)
+6  Távharc Aquir kézben azonnali halál
```

Egyenként eldöntve:

| Extra | Előtte | Mátrix | Döntés | Besorolás | Mért hatás |
|---|---:|---:|---:|---|---|
| Páncéltalant jobban sebez (SP +3) | +4 | +2 | ✅ **+2** | közép × néha | kb. +4 |
| Láncos: pajzs VÉ felezés | +4 | +2 | ✅ **+4** (marad) | közép × néha | kb. +20 (Közepes Pajzs) |
| Pajzs megkerülése | +6 | +4 | ✅ **+6** (marad) | nagy × néha (a felezés kétszerese) | kb. +50 (Közepes Pajzs) |
| Lóhátról hatékony (SP +2) | +2 | +1 | ✅ **+1** | kis × ritka | kb. +3 |
| Pocsék védekező (páncélos ellen) | -6 | -6 | ✅ **-4** | nagy × gyakori | kb. -10 (a Béltépő VÉ-je csak 2) |
| SFÉ dupla ellene | -6 | -6 | ✅ **-6** (marad) | nagy × gyakori | kb. -10 láncing, -18 SFÉ 6 ellen |

Mért hatás: ennyi százalékponttal változik a győzelmi esély szimulált párharcban, ha a feltétel teljesül (két azonos harcos, egy 10. szintű tesztkarakter, kb. ±4 pont). Viszonyítás: +1 TÉ kb. +5.

A két pajzs elleni extra kivétel a mátrix alól: a mért hatásuk messze a legnagyobb.

Mérleg a `MODELL-D`-vel és a fenti döntésekkel: `+0,25`, `47 / 75`.

Nyitott:

- A fegyver elvesztése a Beakadnál közép, a Lefegyverzésnél nagy hatás-erő. Javaslat: mindkettő nagy; a Beakad tápja nem változik (az esély adja a gyakoriságot: 20% ritka `-2`, 40% néha `-4`).

<br />

---
## `3.` döntés: fegyverenkénti kiosztás

> ⚠ A SUM-számok a `MODELL-D` tápjaival készültek. A "`2.` döntéssel" oszlop: a Páncéltalant `+2` és a Lóhátról hatékony `+1` is beszámítva.

### Ötlet 1: nagy bónusz mellé hátrányos fegyver-extra

Leszedés helyett egy meglévő negatív extra, ami ugyanannak a felépítésnek a fonákja.

- ✅ Kész: Kard, jatagán (`+4` → `+2`): `fegyvertoresre_kevesbe_alkalmas` (-1, rövid, könnyű penge), `manover_lefegyverezes_ellene_konnyebb` (-1, nincs keresztvas).
- ✅ Kész: Sequor (`+4` → `+3`, elfogadva): csak `fegyvertoresre_kevesbe_alkalmas` (-1). A Sequor wakizashi, van kézvédője (tsuba), ezért a lefegyverzési hátrány nem jár neki.
- ✅ Kész: Dzsambia (`+3` → `+2`), Kard, handzsár (`+3` → `+2`), Kés (`+1` → `0`): `manover_lefegyverezes_ellene_konnyebb` (-1). Szabály: keresztvas nélküli pengének jár.
- ✅ Levéltőr: marad `+3`, elfogadva (nincs hozzá illő hátrány).
- ✅ Közepes Pajzs, Nagy Pajzs, Kopja, harci, Kopja, torna: maradnak `+3`-on, elfogadva. A hátrányaik szabályokban vannak: a pajzs belharcban csak Kis Pajzsnak számít, Erő követelmény, TÉ-levonás; a kopja bónusza csak lovas rohamban él.
- A Hárító: Csatakesztyű kikerült: a `MODELL-D` szerint `+2`, tűrésen belül van.
- ⚠ A `zuzo_ellen_rosszabb` csak néhány tőrre téve önkényes lenne (zúzófegyvert egyik tőr sem hárít jól): fegyverenként más, indokolt hátrányt keresünk.

### Ötlet 2: pozitív extra levétele (ahol nincs illő hátrány)

- ✅ Kész: Garott (`-3` → `+2`): `sfe_duplazodik` levéve (fojtásnál az SFÉ nem értelmezhető, a szabálya kimondja), `manover_ravetodes_hatulrol_alkalmas` levéve és a katalógusból is törölve (csak a Garott hordozta, a saját szabálya már Orvtámadásból Belharcot ad). Sebzésjelleg: `nincs`. A megkötése használati követelmény lett.
- ✅ Kész: Tőr (`+3` → `+1`) és Tőr, ököl (`+4` → `+2`): `pancelszuro_belharcban` levéve, ez a Tőr, páncélszúró szakterülete.
- ✅ Kész: Tőr, páncélszúró (`+4` → `+2`): `manover_preciz_tamadas_pontosabb` levéve (`extrak_kivétel`): vastag, merev penge, erőből nyomják a résbe, nem finom szike.
- ✅ Kész: Kard, lovag (`+4` → `+2`): `manover_preciz_tamadas_resek_kozott` levéve. Szabály: a másfélkezes kard tud félkardozni, az egykezes nem (kivétel: Tőrkard, keskeny, merev szúrópenge).
- ✅ Kész: Buzogány, egykezes (`+4` → `+2`): `fegyvertoresre_alkalmas` levéve. A többi egykezes buzogány sem kapja; a Baltánál és a Csatabárdnál az él, a kétkezeseknél a tömeg indokolja.
- ✅ Kész: Meneth (`-4` → `-2`): `belharcos_fegyver` (+2) felvéve, a többi 2-es hosszú kard is belharcos.
- ✅ Kész: Kard, szablya, Kard, dzsenn szablya, Kard, kígyó: az SFÉ dupla ellene lekerült, `-3` → `+3`, elfogadva. A páncél elleni gyengeséget a sebzésjelleg-mátrix kezeli (vágó-íves: lánc `-2`, merev `-4`), az extra ezt még egyszer számolta, és a szúrást is büntette. A Páncéltalant jobban sebez marad.

### Ötlet 3: Ostor elvágható

Az Ostor hajlékony, de elvágható (technikailag Fegyvertörés). A `hajlékony` paraméter ne adja a Fegyvertörés-immunis extrát, a Korbács és az Ostorkard egyedileg kapja meg. A Fegyvertörés manőver leírásába: "Hajlékony fegyvert csak vágó fegyverrel lehet így elvágni." Az Ostor SUM-ja: `-1` → `-2`.

### Ötlet 4: Csonkolás alkalmas - Alabárd és Csatabárd, kétkezes

- ✅ Kész: Alabárd (`+3` → `+2`): `manover_csonkolas_alkalmas` levéve (`extrak_kivétel`).
- ✅ Kész: Csatabárd, kétkezes (`0`): az extra marad, és már működik: a Csonkolás erős követelményei közül kikerült a Kardvívás harcmodor, helyette vágó aktor használata kell; a normál követelmény Harcmodor 6. szint.

### Ötlet 5: Rapír - Távoltartás levétele

A Távoltartáshoz Fegyverelőny kell (legalább 2 fegyverhossz-kategória). Ez a Rapírnak a 75 fegyverből 21 ellen van meg, a Lándzsának 66 ellen. A Rapír SUM-ja: `0` → `-1`.

### Új negatív extra ötletek

A jelenlegi eszköztárban kevés a kis negatív (`-1`: csak a két "kevésbé alkalmas"). Meglévő harci helyzetre / manőverre épülnek, gépileg kiértékelhetők.

| Extra | Feltétel / hatás | Táp | Kinek |
|---|---|---:|---|
| Törékeny penge | passzív: Fegyvertörés Ellenpróba -2 (a fanyél általános változata) | -1 | vékony pengék (Rapír, Tőrkard, Levéltőr, Tőr, kígyó) |
| Lóhátról nem forgatható | `harci_helyzet:lovas_harc` → fegyver-járulék TÉ/VÉ 0 | -2 | hosszú kétkezesek (Kard, kétkezes, Alabárd, Harci kalapács, Buzogány, kétkezes) |
| Lóhátról nehézkes | `lovas_harc` → fegyver-járulék TÉ/VÉ fele | -1 | másfélkezes / hosszú egykezesek |
| Közrefogva hátrányos | `harci_helyzet:közrefogás` → fegyver-járulék VÉ fele | -2 | lassú, nagy fegyverek |
| Rossz hárító | Fegyverhátrány helyzetben a fegyver VÉ-járuléka fele | -1 | rövid csapó fegyverek (Balta, Csatabárd, egykezes) |
| Csúszós talajon rossz | `harci_helyzet:csúszós_talaj` → TÉ fele | -1 | súlyos fegyverek |

(A "Törékeny penge" a fanyéllel azonos hatás, ezért a tápja a fanyélét követi.)

### Mérleg (számolt, nem alkalmazott)

```
                                          átlag   |SUM| <= 2
MODELL-D                                  +0,63   52 / 75
MODELL-D + Ötlet 1 + Ötlet 2              +0,35   61 / 75
MODELL-D + 2. döntés + Ötlet 1 + Ötlet 2  -0,03   57 / 75
```

A 2. döntés + Ötlet 1 + Ötlet 2 után is kilóg:

```
-7  Pika, keskeny hegyű, Pika, széles hegyű
-6  Szigony, kétkezes
-5  Ostorkard
-4  Béltépő, Meneth, Lándzsa, átlagos, Hárító: Köpeny
-3  Dzsambia, Kard, dzsenn szablya, Kard, kígyó, Kard, szablya, Szigony, egykezes
+3  Alabárd, Kopja, harci, Kopja, torna, Közepes Pajzs
+4  Buzogány, egykezes
```

- Negatív oldal: a szálfegyvereket már nem a fanyél (`-1`), hanem a Beszorítható (nagyon) (`-4`) viszi le, a Pikát ezen felül a Pikás közrefogása (`-4`).
- Pozitív oldal: a Pajzsoknál a Belharcos fegyver (`+2`), a Kopjáknál a lovas roham (`+4`), a Buzogánynál a Pajzsrongáló és a Fegyvertörésre alkalmas (`+2`, `+2`) a húzó.

<br />

---
## Távfegyverek

`1.` A 29 távfegyver extráit még nem néztük át.
