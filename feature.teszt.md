# Feature teszt

Itt listázzuk, mit kéne tesztelni játékban.

<br />

---
## Hangolás: Fegyver értékek

- [STUDY.fegyvergenerator_v2](STUDY.fegyvergenerator_v2)
- Pathfinder anyag olvasása
- Paraméterek: `data/sources/fegyverek/fegyverek.yaml`
- Szempontok: középkori fegyverismeret + más fantasy RPG-k konvenciói, a Fegyvergenerátor modelljén belül (`code/fegyvergenerator/modell.py`)
- Fegyver extrák és a Felszerelés pont (`max(hossz-pont, súly-pont)`) figyelembevételével.
- Az értékek Erő=0 bázisértékek (előtte → utána).

### Fegyver extrák balanszolása

Külön dokumentumban: [STUDY.fegyver.extrak.balanszolas](STUDY.fegyver.extrak.balanszolas) (közelharci fegyverek SUM-balansza, táp-rubrika, kiosztási ötletek, távfegyverek).

Kiosztásaikat hangolni fegyverenként.

1. **SUM-balansz** cél: 0 közeli.

**Javaslat v2 (jóváhagyásra vár).** Alap: a Belharcos fegyver +2 utáni állapot, a generált `fegyverek_v2.json` extrái (saját + paraméterből jövő, a fixed fegyverekkel együtt). Elv: csak indokolt változás; ahol nincs jó indok, a fegyver tűrésen kívül marad (lásd "Tűrésen kívül marad").

#### Eredmény (75 fegyver, tűrés ±2)

```
                 most     javaslat
átlag SUM        +0,96    +0,51
|SUM| <= 2       49       66
tűrésen kívül    26       9
```

#### 1. Táp-szabályok (extrák szintjén)

| # | Extra | Most | Javaslat | Indok |
|---|---|---|---|---|
| R1 | Fegyvertörésre alkalmas, Lefegyverzésre alkalmas, Manőver Áttörés alkalmas, Manőver Precíz támadás pontosabb | +2 | **+1** | Csak a Manőverfókusz fortéllyal él. A párja, a "kevésbé alkalmas", fortély nélkül is hat, mégis csak -1. A kapuzott bónusz ne érjen többet a kapu nélküli büntetésnél. |
| R2 | Manőver Lefegyverzés ellene nehezebb / könnyebb, Manőver Fegyvertörés ellene könnyebb (fanyél) | ±4 | **±2** | ±2 az Ellenpróbára, egy ritkán választott manővernél: kis hatás. A teljes immunitás (Fegyvertörés-immunis, +4) marad. |
| R3 | Manőver Precíz támadás - rések között | +4 | **+2** | Csak teljes fedésű páncélos ellen, csak választott manővernél számít. |
| R4 | Pikás közrefogása | -4 | **-2** | Közrefogás és egy választott támadó: ritka helyzet. |

#### 2. Fegyverenkénti változások

| Fegyver | Most | Javaslat | Változás | Indok |
|---|---:|---:|---|---|
| Kard, jatagán | +6 | 0 | + SFÉ dupla ellene | Könnyű, előre ívelt vágópenge: a "páncéltalan ellen erős, páncél ellen gyenge" csomag (mint a Karambitnál). |
| Sequor | +6 | 0 | + SFÉ dupla ellene | Ugyanaz a felépítés (íves rövid penge + tőrhegy). |
| Dzsambia | +5 | +1 | - Páncéltalant jobban sebez | Rövid ívelt tőr, nem ejt nagyobb sebet, mint egy Kés. |
| Tőr | +3 | +1 | - Páncélszúró belharcban | Ez a Tőr, páncélszúró szakterülete. Ha a sima tőr is tudja, a páncélszúró tőrnek nincs miben különböznie. |
| Tőr, ököl | +4 | +2 | - Páncélszúró belharcban | A tolótőr rövid, széles pengéje nem páncéltörő. |
| Kard, lovag | +3 | +2 | - Lefegyverzésre alkalmas | Egyszerű keresztvas, nincs kosár vagy horog. |
| Vívóbot | -3 | -2 | + Lefegyverzésre alkalmas | A botvívásban gyakori a lefegyverzés (a bot végével kiütni, kifordítani). |
| Buzogány, egykezes | +3 | +1 | - Pajzsrongáló | Tompa fej, nem súlyos: a paraméter-szabály sem adná meg (súlyos, vagy nehéz + nagy / íves vágóél). |
| Lándzsa, átlagos | -3 | -1 | + Terelés alkalmas | A Pikánál adott indok ("hosszú, tömör, irányítható vele az ellenfél") a 9-es hosszú lándzsára is áll. |
| Hárító: Csatakesztyű | +6 | +2 | + Hárítás csak rövid ellen | Kesztyűvel pengét lehet fogni, alabárdot hárítani nem. |
| Hárító: Köpeny | -4 | +1 | + Fegyvertörés-immunis, + Lefegyverzésre alkalmas | Posztót nem lehet eltörni; a köpennyel a pengét be lehet csavarni (kard és köpeny vívás). |

#### 3. Tűrésen kívül marad (indokolt kilógás)

| Fegyver | SUM | Miért marad |
|---|---:|---|
| Alabárd | +6 | Sokoldalú fegyver: minden extrája a felépítéséből jön (horog, fejsze, hossz). Az ára a hossza (Beszorítható nagyon). |
| Kard, handzsár | +4 | Mindkét extrája paraméterből jön (Lóhátról hatékony, Pajzsrongáló), mindkettő jogos. |
| Béltépő | -4 | Szándékos profil: vérttelen ellen nagyot sebez, páncélos ellen rossz védekező, beakad. |
| Pika (2 db) | -4 | Az alakzatban betöltött szerepét nem extra fejezi ki. A Lefegyverzésre alkalmatlan valódi korlát, nem törlöm. |
| Tőr, páncélszúró | +3 | Szakosított páncélszúró: a két páncél-extrája a lényege. |
| Szigony, kétkezes | -3 | Beakad, fanyél: a szigony természete. |
| Közepes / Nagy Pajzs | +3 | A Belharcos extra nem törölhető: a webapp ezzel oldja fel a belharci tiltást (a pajzs belharcban Kis Pajzsnak számít). |

#### 4. Mit érint a végrehajtás

- `md/068_01_03_fegyver_extrak.md` + `extrak.yaml`: R1-R4 táp-értékek
- `fegyverek.yaml`: a 2. pont generált fegyverei (`extrak` lista)
- `fegyverek_fixed.json`: a Csatakesztyű és a Köpeny (`extrák`)#### 1. Táp-szabályok (extrák szintjén)

| # | Extra | Most | Javaslat | Indok |
|---|---|---|---|---|
| R1 | Fegyvertörésre alkalmas, Lefegyverzésre alkalmas, Manőver Áttörés alkalmas, Manőver Precíz támadás pontosabb | +2 | **+1** | Csak a Manőverfókusz fortéllyal él. A párja, a "kevésbé alkalmas", fortély nélkül is hat, mégis csak -1. A kapuzott bónusz ne érjen többet a kapu nélküli büntetésnél. |
| R2 | Manőver Lefegyverzés ellene nehezebb / könnyebb, Manőver Fegyvertörés ellene könnyebb (fanyél) | ±4 | **±2** | ±2 az Ellenpróbára, egy ritkán választott manővernél: kis hatás. A teljes immunitás (Fegyvertörés-immunis, +4) marad. |
| R3 | Manőver Precíz támadás - rések között | +4 | **+2** | Csak teljes fedésű páncélos ellen, csak választott manővernél számít. |
| R4 | Pikás közrefogása | -4 | **-2** | Közrefogás és egy választott támadó: ritka helyzet. |

#### 2. Fegyverenkénti változások

| Fegyver | Most | Javaslat | Változás | Indok |
|---|---:|---:|---|---|
| Kard, jatagán | +6 | 0 | + SFÉ dupla ellene | Könnyű, előre ívelt vágópenge: a "páncéltalan ellen erős, páncél ellen gyenge" csomag (mint a Karambitnál). |
| Sequor | +6 | 0 | + SFÉ dupla ellene | Ugyanaz a felépítés (íves rövid penge + tőrhegy). |
| Dzsambia | +5 | +1 | - Páncéltalant jobban sebez | Rövid ívelt tőr, nem ejt nagyobb sebet, mint egy Kés. |
| Tőr | +3 | +1 | - Páncélszúró belharcban | Ez a Tőr, páncélszúró szakterülete. Ha a sima tőr is tudja, a páncélszúró tőrnek nincs miben különböznie. |
| Tőr, ököl | +4 | +2 | - Páncélszúró belharcban | A tolótőr rövid, széles pengéje nem páncéltörő. |
| Kard, lovag | +3 | +2 | - Lefegyverzésre alkalmas | Egyszerű keresztvas, nincs kosár vagy horog. |
| Vívóbot | -3 | -2 | + Lefegyverzésre alkalmas | A botvívásban gyakori a lefegyverzés (a bot végével kiütni, kifordítani). |
| Buzogány, egykezes | +3 | +1 | - Pajzsrongáló | Tompa fej, nem súlyos: a paraméter-szabály sem adná meg (súlyos, vagy nehéz + nagy / íves vágóél). |
| Lándzsa, átlagos | -3 | -1 | + Terelés alkalmas | A Pikánál adott indok ("hosszú, tömör, irányítható vele az ellenfél") a 9-es hosszú lándzsára is áll. |
| Hárító: Csatakesztyű | +6 | +2 | + Hárítás csak rövid ellen | Kesztyűvel pengét lehet fogni, alabárdot hárítani nem. A megjegyzése is ezzel bővülne. |
| Hárító: Köpeny | -4 | +1 | + Fegyvertörés-immunis, + Lefegyverzésre alkalmas | Posztót nem lehet eltörni; a köpennyel a pengét be lehet csavarni (kard és köpeny vívás). |

#### 3. Tűrésen kívül marad (indokolt kilógás)

| Fegyver | SUM | Miért marad |
|---|---:|---|
| Alabárd | +6 | Sokoldalú fegyver: minden extrája a felépítéséből jön (horog, fejsze, hossz). Az ára a hossza (Beszorítható nagyon). |
| Kard, handzsár | +4 | Mindkét extrája paraméterből jön (Lóhátról hatékony, Pajzsrongáló), mindkettő jogos. |
| Béltépő | -4 | Szándékos profil: vérttelen ellen nagyot sebez, páncélos ellen rossz védekező, beakad. |
| Pika (2 db) | -4 | Az alakzatban betöltött szerepét nem extra fejezi ki. A Lefegyverzésre alkalmatlan valódi korlát, nem törlöm. |
| Tőr, páncélszúró | +3 | Szakosított páncélszúró: a két páncél-extrája a lényege. |
| Szigony, kétkezes | -3 | Beakad, fanyél: a szigony természete. |
| Közepes / Nagy Pajzs | +3 | A Belharcos extra nem törölhető: a webapp ezzel oldja fel a belharci tiltást (a pajzs belharcban Kis Pajzsnak számít). |

#### 4. Mit érint a végrehajtás

- `md/068_01_03_fegyver_extrak.md` + `extrak.yaml`: R1-R4 táp-értékek
- `fegyverek.yaml`: a 2. pont generált fegyverei (`extrak` lista)
- `fegyverek_fixed.json`: a Csatakesztyű és a Köpeny (`extrák`)
- Utána: lint, `modell.py`, fegyverlista regenerálás, `md_fegyvertablak_sync`, build

<br />

### B) Távfegyverek

1. A 29 távfegyver extráit még nem néztük át.
>>>>>>> Stashed changes

<br />

---
### Fegyverek összehasonlítása

A régi fegyver v1 értékekkel.

<br />

---
## Sebzés mátrixot balanszolni

Mert eléggé egyenlőtlen

<br />

----
## Szimulátor taskok

- Manőver Ellenpróba Nehézség értékeinek hangolása
- Harci taktikák "ereje"

<br />

---
## Átlagemberek, városőrök harcértékei

Létrehozni néhányat.

- gladiátor
- tudós
- váorsőr
- kirurgus


<br />

---
## Harcművész karakterek

Sok féle harcművész létrehozása.

<br />

---
## Alakzatharc teszt

Támadó és Védő alkazat fortélyok használatával.

- `1.` Egyén vs alakzat
- `2.` Alakzat vs Alakzat

<br />

---
## Lovas harc

- gyalogos vs lovas
- lovas vs lovas
- lóhátról
- léglovasként
- lovas/léglovas manőverek használata
- taktikák használata
- lovas helyzet aktiválás → fortély TÉ/VÉ módosítók érvényesülnek; fortély nélkül a `0.fok` büntetés (`-9/-9`)
- kizárás mátrix (2-nél több helyzet) működik
- Lovas taktikák csak lovas helyzetnél elérhetőek
- Fegyverfogás disabled + auto-reset

<br />

---
## Harc teszt vezetővel

Milyen ha a csapatnak van egy vezetője és a többiek engedelmesked a döntéseinek?

Kéne egy ilyen harc. A M* jelenleg erősen individualista harc tekintetében. A Szilánk viszont nagyon jól alkalmazható kooperációban.

<br />

---
## Kooperáció tesztek

- Képzettségekre
- Alakzatharcra

---
