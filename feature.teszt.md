# Feature teszt

Itt listázzuk, mit kéne tesztelni játékban.

<br />

---
## Hangolás: Fegyver értékek

- DEVSTATE elem: "Fegyverek: hangolás és utómunka"
- Pathfinder anyag olvasása

### Fegyver-extrák

```
 Nettó   Fegyverek száma
  -2       6
  -1       9
   0      40
  +1      17
  +2       3
```

### Új fegyver-extrák

- "belharc képes"
- "drága"                 (vigyázz, van fegyver "Ár" paraméter!)
- "nagyon drága"


### Fegyver extrákat kiosztani több fegyverre - ha indokolt

Javaslat: a szerkezetből következő extrákat a paraméter hozza (068_10 "Paraméterből származó extrák"). Kiosztás a mai paraméterekből számolva:

- Manőver Áttörés alkalmas (súly súlyos)
  - kétkezes buzogány, kétkezes csatabárd, harci kalapács
  - kézzel: közepes pajzs, nagy pajzs
- Manőver Csonkolás alkalmas (elsődleges nagy vágóél)
  - kétkezes kard, Slan csatakard, alabárd, kétkezes csatabárd
- Manőver Lovas megakasztása (hossz 9+ és lándzsahegy)
  - pikák, lándzsák, alabárd, kétkezes szigony
- Manőver Mesterjel alkalmas (elsődleges pengehegy-kard, egykezes)
  - tőrkard, rapír, hiequar
- Manőver Távoltartás alkalmas (hossz 9+, vagy hossz 7 fanyelű nyéllel)
  - pikák, lándzsák, alabárd, kétkezes szigony, ostor, ostorkard, hosszú bot
- Manőver Lábkirántás (kampós aktor)
  - ⭕ senki: alabárdra kampós aktor (fejdarab-költség) vagy új "horgos" paraméter?
- Új: Félkard-fogás - másfélkezes kard, mesterkard
- Új: Lóhátról hatékony - szablya, dzsenn szablya, kígyó kard, handzsár

Nyitott döntések:
- ⭕ Pajzsrongáló a buzogányokról (egykezes, shadleki, tollas, láncos) és a csatacsákányról lekerül?
- Precíz támadás pontosabb (elsődleges pengehegy, nem rejtett, egykezes): ököltőr kimarad ✔
- ⭕ Tőr, páncélszúró 4 pozitív extrával - túl sok: melyik menjen?
- Hosszú bot Távoltartás ✔

### Sebzés mátrixot balanszolni

Mert eléggé egyenlőtlen

### Fegyverek összevonása

`1` manifesztum alatt több név. Pl. "Hosszúkard" alá
  - hosszúkard
  - mesterkard

### ❗Összehasonlítás

 A régi fegyver v1 értékekkel.

### Bemenő paraméterek hangolása (javaslat, jóváhagyásra vár)

Forrás: DEVSTATE. Paraméterek: `data/sources/fegyverek/fegyverek.yaml`. Szempontok: középkori fegyverismeret + más fantasy RPG-k konvenciói, a Fegyvergenerátor modelljén belül (`code/fegyvergenerator/modell.py`), a Fegyver extrák és a Felszerelés pont (`max(hossz-pont, súly-pont)`) figyelembevételével. Az értékek Erő=0 bázisértékek (előtte → utána).

#### A) Ellentmondások (javítás javasolt)

1. **Szigony, egykezes: `hossz` 5 → 3.** A neve egykezes, de a hossz 5 másfélkezes forgatást ad (+ fölösleges "1 kézzel" mód).
   - `TÉ5 VÉ5 SP+8 Seb7` másfélkezes → `TÉ3 VÉ3 SP+7 Seb7` egykezes
2. **Csatabárd, kétkezes: `hossz` 5 → 7, `akadály` 2 → 1.** Ma másfélkezes, "1 kézzel" móddal. A dán bárd / bárdis 1,5 m fölötti, kétkezes kategória (a hossz 7 a Beszorítható extrát is hozza).
   - `TÉ5 VÉ5 SP+7 Át2 Seb10` másfélkezes → `TÉ7 VÉ7 SP+8 Át2 Seb11` kétkezes
3. **Harci kalapács: ma azonos a Buzogány, kétkezes-sel.** A harci kalapácsnak (bec de corbin, lucerni kalapács) tüskés hátoldala is van: második aktor `lándzsahegy-rövid-keskeny`, `akadály` 2 → 1.
   - zúzó `TÉ7 VÉ5 SP+9 Át0 Seb10` (elsődleges, változatlan) + szúró `TÉ7 VÉ7 SP+7 Át4 Seb10` (másodlagos, páncéltörő)
4. **Akadály egységesítése.** A hossz 7 körül vegyesen 1 és 2 szerepel. A 2 ("csak szekéren szállítható") az alabárdra / pikára illik, a kétkezes kardot vállon hordták: Kard, kétkezes 2 → 1. Alabárd, Pika marad 2.

#### B) Realisztikusabbá tétel

6. **Csatacsákány: `súly` nehéz, `akadály` 1 → 0, második aktor `buzogányfej-tompa`.** Az egykezes harci csákány nehéz fejű, jellemzően kalapácshátú; az akadály 1 a lándzsa jellegűeké.
   - szúró `TÉ3 VÉ3 SP+5 Át4 Seb8` (elsődleges) + zúzó `TÉ3 VÉ1 SP+6 Át0 Seb8`; Felsz. 0 → 1, Erő-követelmény 2
7. **Buzogány, láncos: `súly` átlagos → nehéz.** Ugyanaz a buzogányfej láncon, nem lehet könnyebb az egykezes (nehéz) buzogánynál.
   - `SP+6 Seb8`, Felsz. 0 → `SP+7 Seb9`, Felsz. 1, Erő-köv. 2
8. **Kard, rapír: második aktor `vágóél-egyenes-átlagos` → `-rövid`, + `pontos`, + `zuzo_ellen_rosszabb`.** A rapír éle gyenge, ma mégis a vágómód adja a jobb `TÉ` / `VÉ`-t. Precíziós szúrófegyver (mint a Tőrkard), a vékony penge rossz nehéz ütés hárítására.
   - vágómód `TÉ6 VÉ6 SP+5` → `TÉ5 VÉ5 SP+4`
9. **Szigony (egykezes, kétkezes): + `beakadas_kockazat`.** A szakállas hegy pontosan erre való.

#### C) Döntésre vár

10. **Ostor, Ostorkard: `hossz` 9 → kétkezes forgatás, Felsz. 2.** Mindkettő egykezes fegyver. Modell-korlát: a forgatás a hosszból jön, nincs "hosszú, de egykezes" kategória. A hossz 5 `TÉ`:-4 veszteség + fölösleges "1 kézzel" mód. Lehetőségek: marad / hossz 5 / felülírható `forgatás` mező (`konstansok.yaml` + séma bővítés).
11. **Erőbónusz-limit 0: Dzsambia, Rövid bot.** Hasonló fegyvereknél 2 (Kés, Furkós bot); bunkónál, ívelt tőrnél az erőnek számítania kell → mindkettő 2. A Béltépő 0-ja marad (a Pocsék védekező extrával tudatos csomag).
12. **Gyanús limitek (csak jelezve):** Kard, kígyó: 1; Kard, szablya: 4; Buzogány, egykezes és tollas: 4. A régi táblából jönnek; ha nincs mögöttük setting-indok, inkább 99 vagy 3.

Szándékosan érintetlen: a Szilánk-specifikus fegyverek (Slan, Mara-sequor, Pugoss, Ramiera, Emrelin, Meneth), a teszt-minták (Naginata, Wakizashi), a `state` mező (marad `raw`).

Végrehajtáskor: a `fegyverek.yaml` módosítás után az `update_fegyvertablazat.yml` workflow újragenerálja a `md/068_0x` táblákat; `npm run build`, az érintett golden tesztek frissítendők.

Kapcsolódik: [Fegyverek véglegesítése, egyedi fegyver](LATER#fegyverek-véglegesítése-egyedi-fegyver) (LATER)

<br />

----
## Szimulátor taskok

- Manőver Ellenpróba Nehézség értékeinek hangolása
- Harci taktikák "ereje"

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
## Harc teszt vezetővel

Milyen ha a csapatnak van egy vezetője és a többiek engedelmesked a döntéseinek?

Kéne egy ilyen harc. A M* jelenleg erősen individualista harc tekintetében. A Szilánk viszont nagyon jól alkalmazható kooperációban.

<br />

---
## Kooperáció tesztek

- Képzettségekre
- Alakzatharcra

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

---
