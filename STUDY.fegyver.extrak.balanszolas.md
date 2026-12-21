# Fegyver-extrák balanszolása

**AI megjegyzés**: ez a dokumentum nagyrészt AI-val közös brainstorming eredménye. A döntések (rubrika, besorolások, kiosztás) emberek által történnek.

Kapcsolódik:
- [STUDY.fegyvergenerator_v2](STUDY.fegyvergenerator_v2)
- [Fegyver Extrák](https://github.com/kaktusztea/szilankrpg/blob/master/md/068_01_03_fegyver_extrak.md) (éles katalógus)
- Pathfinder anyag olvasása
- Paraméterek: `data/sources/fegyverek/fegyverek.yaml`
- Szempontok: középkori fegyverismeret + más fantasy RPG-k konvenciói, a Fegyvergenerátor modelljén belül (`code/fegyvergenerator/modell.py`)
- Fegyver extrák és a Felszerelés pont (`max(hossz-pont, súly-pont)`) figyelembevételével.
- Az értékek Erő=0 bázisértékek (előtte → utána).
- Sebzés mátrixot balanszolni, mert eléggé egyenlőtlen

Kiosztásaikat hangolni fegyverenként. Cél: SUM (a fegyver extráinak táp-összege) 0 közeli, tűrés `±2`.

> ⚠ Az alábbiak **brainstorming ötletek**, nem eldöntött tételek és nem szabályok. Plusz infó a hangoláshoz.

## Mostani állapot (75 fegyver)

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

## Rendszerszintű húzóerők

Fegyverenkénti kiosztással nem javíthatók, csak a táp-értékekkel:

- `belharcos_fegyver` (`+2`): kb. 20 rövid fegyveren, felfelé tol. Inkább kapu (a belharci tiltás feloldása), mint bónusz.
- `manover_fegyvertores_ellene_konnyebb_fanyel` (`-4`) és `beszorithato_nagyon` (`-4`): minden szálfegyveren, lefelé húz.

## Táp-rubrika (munkaváltozat)

Cél: a táp ne érzésből jöjjön, hanem két besorolásból, hogy stabilan lehessen rá építeni.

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

### Manőver-extrák: előbb a manőver értékelése

A manővereket nem lehet egy kalap alá venni: egy +2 Ellenpróba a Lefegyverzésnél mást ér, mint a Terelésnél. Ezért előbb a manővert értékeljük a mátrixszal, az extra tápja ebből jön.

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

| Extra | Most | Rubrika | Levezetés |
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

### Nem manőver-extrák

Egyezik a rubrikával (marad):

```
-6  Pocsék védekező (páncélos ellen), SFÉ dupla ellene, Távharc SFÉ duplán számít ellene,
    Önsebzés-kockázat: nagy
-4  Beszorítható (nagyon), Pikás közrefogása, Beakad (40%), Hárítás csak rövid fegyver ellen,
    Távharc Újratöltés (Shad0ni)
-2  Beszorítható (enyhén), Beakad (20%), Önsebzés-kockázat: közepes, Zúzó fegyver ellen rosszabb
+2  Belharcos fegyver, Páncélszúró belharcban, Pajzsrongáló, Pajzsbénító - kisebb / szálfegyver
+4  Kopja lovas rohamban, Távharc Közeli lövés automatikus bónusz, Távharc Újratöltés (Kharei)
+6  Távharc Aquir kézben azonnali halál
```

Eltér a rubrikától (még nem véleményezett):

| Extra | Most | Rubrika | Besorolás |
|---|---:|---:|---|
| Páncéltalant jobban sebez (SP +3) | +4 | **+2** | közép × néha |
| Láncos: pajzs VÉ felezés | +4 | **+2** | közép × néha |
| Pajzs megkerülése | +6 | **+4** | nagy × néha (a felezés kétszerese) |
| Lóhátról hatékony (SP +2) | +2 | **+1** | kis × ritka |

### Új negatív extra ötletek (a kiosztáshoz)

A jelenlegi eszköztárban kevés a kis negatív (`-1`: csak a két "kevésbé alkalmas"). Meglévő harci helyzetre / manőverre épülnek, gépileg kiértékelhetők.

| Extra | Feltétel / hatás | Rubrika | Kinek |
|---|---|---:|---|
| Törékeny penge | passzív: Fegyvertörés Ellenpróba -2 (a fanyél általános változata) | -4 | vékony pengék (Rapír, Tőrkard, Levéltőr, Tőr, kígyó) |
| Lóhátról nem forgatható | `harci_helyzet:lovas_harc` → fegyver-járulék TÉ/VÉ 0 | -2 | hosszú kétkezesek (Kard, kétkezes, Alabárd, Harci kalapács, Buzogány, kétkezes) |
| Lóhátról nehézkes | `lovas_harc` → fegyver-járulék TÉ/VÉ fele | -1 | másfélkezes / hosszú egykezesek |
| Közrefogva hátrányos | `harci_helyzet:közrefogás` → fegyver-járulék VÉ fele | -2 | lassú, nagy fegyverek |
| Rossz hárító | Fegyverhátrány helyzetben a fegyver VÉ-járuléka fele | -1 | rövid csapó fegyverek (Balta, Csatabárd, egykezes) |
| Csúszós talajon rossz | `harci_helyzet:csúszós_talaj` → TÉ fele | -1 | súlyos fegyverek |

(A "Törékeny penge" a fanyéllel azonos hatás, ezért a manőver-rubrika szerint `-4`.)

### Nyitott a módszerben

1. Hordozó-relatív gyakoriság: maradjon? (Nélküle a Pika "Lefegyverzésre alkalmatlan" extrája `-6`.)
2. Több manőverre ható extra: a nagyobbik érték döntsön, vagy összeadódjanak?
3. A manőver-besorolás a data layerbe (`manoverek.yaml`: `hatás_erő`, `gyakoriság`), és az extra tápja ebből levezetve, gate-elve.

## Kiosztási ötletek

Alap: a rubrika szerinti manőver-extra tápok (a négy, még nem véleményezett nem manőver-eltérés nélkül), a generált `fegyverek_v2.json` extrái.

### Ötlet 1: nagy bónusz mellé hátrányos fegyver-extra

Leszedés helyett egy meglévő negatív extra, ami ugyanannak a felépítésnek a fonákja.

| Fegyver | SUM | + negatív extra (táp) | SUM utána |
|---|---:|---|---:|
| Hárító: Csatakesztyű | +10 | `zuzo_ellen_rosszabb` (-2), `harito_csak_rovid_fegyver_ellen` (-4) | +4 |
| Kard, jatagán | +6 | `zuzo_ellen_rosszabb` (-2), `manover_lefegyverezes_ellene_konnyebb` (-4) | 0 |
| Sequor | +6 | `zuzo_ellen_rosszabb` (-2), `manover_lefegyverezes_ellene_konnyebb` (-4) | 0 |
| Dzsambia | +5 | `sfe_duplazodik` (-6) | -1 |
| Kard, handzsár | +4 | `beakadas_kockazat_kicsi` (-2) | +2 |
| Tőr, páncélszúró | +4 | `zuzo_ellen_rosszabb` (-2) | +2 |
| Tőr, ököl | +4 | `zuzo_ellen_rosszabb` (-2) | +2 |
| Levéltőr | +3 | `zuzo_ellen_rosszabb` (-2) | +1 |
| Nagy Pajzs | +3 | `beszorithato_enyhen` (-2) | +1 |

- A `harito_csak_rovid_fegyver_ellen` feltétele `narratív` (KM-döntés), és a Csatakesztyűnél szabályváltozás (a megjegyzése szerint ma bármi ellen hárít).
- A `manover_lefegyverezes_ellene_konnyebb` feltétele `forgatás: egykezes`: a Jatagán és a Sequor egykezes, rájuk él.
- A `zuzo_ellen_rosszabb` így 7 fegyveren lenne: egységes "vékony / könnyű penge" szabály.

### Ötlet 2: pozitív extra levétele (ahol nincs illő hátrány)

| Fegyver | SUM | - extra (táp) | SUM utána | Megjegyzés |
|---|---:|---|---:|---|
| Kard, lovag | +6 | `manover_preciz_tamadas_resek_kozott` (+2) | +4 | A félkardozás technika: vagy mind a négy hosszú kard kapja (a Kard, hosszú ma nem), vagy egyik sem. |
| Tőr | +3 | `pancelszuro_belharcban` (+2) | +1 | Ez a Tőr, páncélszúró szakterülete. |
| Garott | -3 | `manover_ravetodes_hatulrol_alkalmas` (+1), `sfe_duplazodik` (-6) | +2 | A Garott saját szabálya már Orvtámadásból Belharcot ad (a rávetődés redundáns); fojtásnál az SFÉ fogalmilag nem értelmezhető. |

## Mérleg (számolt, nem alkalmazott)

```
                                          átlag   |SUM| <= 2
most                                      +0,96   49 / 75
manőver-extrák a rubrika szerint          +0,91   36 / 75
+ nem manőver-extrák a rubrika szerint    +0,40   35 / 75
manőver-rubrika + Ötlet 1 + Ötlet 2       +0,47   46 / 75
```

A manőver-rubrika + Ötlet 1 + 2 után is kilóg:

```
-10  Pika, keskeny hegyű, Pika, széles hegyű
 -7  Lándzsa, átlagos, Szigony, kétkezes
 -5  Lándzsa, keskeny hegyű, Vívóbot
 -4  Bot, furkós, Béltépő, Hárító: Köpeny, Szigony, egykezes
 -3  Lándzsa, széles hegyű, Tőrkard
 +3  Buzogány, kétkezes, Karambit, Kard, kétkezes, Kard, rapír, Közepes Pajzs
 +4  Balta, Csatabárd, egykezes, Harci kalapács, Hárító: Alkarvédő, Hárító: Csatakesztyű,
     Kard, hosszú, Kard, lovag, Kard, predoci egyeneskard, Korbács, Ostorkard
 +6  Buzogány, egykezes, Ostor
```

- Negatív oldal: a szálfegyvereket a fanyél (`-4`) és a Beszorítható (nagyon) (`-4`) viszi le; hátrányos extra itt nem segít, bónusz vagy táp-döntés kell.
- Pozitív oldal: a rubrika után a `lefegyverzesre_alkalmas` (+4, kardok, ostorok), a `fegyvertoresre_alkalmas` (+4, rombolók) és a `fegyvertores_immunis` (+6, ostorok, hárítók) a fő húzók. Ellensúlyuk az új negatív extrákból jöhet (pl. Törékeny penge, Lóhátról nem forgatható).

<br />

---

## Távfegyverek

1. A 29 távfegyver extráit még nem néztük át.
