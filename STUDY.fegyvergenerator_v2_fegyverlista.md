# Fegyvergenerátor → v2 mainstream fegyverlista

Az éles `068_0x` közelharci fegyvertáblák **mainstream** fegyverei a jelenlegi (v2, balanszolt)
generátorral leszármaztatva, **harcmodoronként külön táblázatban** (mint az éles doksiban).
Forrás: [STUDY.fegyvergenerator_v2_balanced](STUDY.fegyvergenerator_v2_balanced).

- **Generátor:** `szilank.code/code/balance/fegyvergenerator_fegyverlista.py` (a `szilank.code/code/balance/fegyvergenerator_balansz.py`
  modelljét használja) → a táblák **reprodukálhatók**, újrafuttathatók.
- **Értékek:** Erő=0 bázis (a játékban az Erőbónusz hozzáadódik az SP-hez). A sebzésjelleg×páncél módosító
  NEM ezekben van, hanem harc közben a páncél fajtájától függ (lásd a v2 mátrixot).
- **Nem cél a régi éles fegyvertábla reprodukálása** → a generátor a mérvadó, az értékek eltérhetnek.

## Hogyan olvasd

- **Harcmodoronként külön tábla:** Közelharci, Kardvívó, Lándzsavívó, Romboló, Ostorharc.
- **Több mód:** a többféle sebzésű fegyverek (pl. kard `V/S`) több sorban szerepelnek, Aktoronként.
- **Jelleg / Sebzéstípus:** a `Jelleg` a sebzés jellege (szúró / vágó / zúzó); a `Sebzéstípus` a rang:
  `elsődleges` = a fegyver alap sebzésmódja (nincs büntetés, ez az alapértelmezett);
  `másodlagos` = bejelentés után használható, `Hátrány-1 Sebzésdobásra` (egy fegyvernek több is lehet).
  Az `alkalmatlan` (a fegyverre nem jellemző jelleg) nincs a táblában: KM-engedéllyel `Hátrány-2`. Éles: `064_02_05`.
- **Fh** = Fegyverhossz kategória. **Seb.** = Sebesség (magasabb = lassabb).
- **⚠️párbaj:VÉ0** = Beszorított(2) tag (kat. 7 és 9) + pengés csatafegyver → párbajban (1v1, fürge ellen) a VÉ szituációsan 0. (Kat. 12 NEM: nincs Beszorított(2).)
- **(spec)** = egyedi mechanika, amit a generátor nem modellez (szöveges szabály az éles anyagban).

## Scope

Tartalmazza: közelharci (tőr-osztály), kardvívó, lándzsavívó, romboló, ostorharc mainstream fegyverek.
Kihagyva (más alrendszer vagy egyedi mechanika): hárítófegyverek, Puszta kéz, Garott, Méregfog,
Béltépő, Kopja (lovas), pajzsok, hajító- és lőfegyverek.

---

### Közelharci

| Fegyver          | Mód (Aktor)          | Jelleg       | Sebzéstípus | TÉ | VÉ | SP | Átütés | Seb. | Forgatás | Fh | Megj.                         |
| ---------------- | -------------------- | ------------ | ----------- | -: | -: | -: | -----: | ---: | -------- | -: | ----------------------------- |
| Kés              | vágóél-íves-rövid    | vágó-íves    | elsődleges  |  1 |  1 | +1 |      0 |    5 | egykezes |  0 |                               |
|                  | pengehegy-apró       | szúró        | másodlagos  |  1 |  1 | +1 |      0 |    5 | egykezes |  0 |                               |
| Tőr              | vágóél-egyenes-rövid | vágó-egyenes | elsődleges  |  3 |  3 | +2 |      0 |    6 | egykezes |  1 |                               |
|                  | pengehegy-tőr        | szúró        | másodlagos  |  2 |  2 | +3 |      0 |    6 | egykezes |  1 |                               |
| Dzsambia         | vágóél-íves-rövid    | vágó-íves    | elsődleges  |  2 |  2 | +2 |      0 |    5 | egykezes |  1 |                               |
|                  | pengehegy-apró       | szúró        | másodlagos  |  2 |  2 | +2 |      0 |    5 | egykezes |  1 |                               |
| Kriszkés         | pengehegy-apró       | szúró        | elsődleges  |  2 |  2 | +2 |      0 |    6 | egykezes |  1 | páncéltalan szúrás +3 (spec)  |
|                  | vágóél-egyenes-rövid | vágó-egyenes | másodlagos  |  3 |  3 | +2 |      0 |    6 | egykezes |  1 |                               |
| Levéltőr         | pengehegy-apró       | szúró        | elsődleges  |  2 |  2 | +2 |      0 |    6 | egykezes |  1 |                               |
|                  | vágóél-egyenes-rövid | vágó-egyenes | másodlagos  |  3 |  3 | +2 |      0 |    6 | egykezes |  1 |                               |
| Pugoss           | pengehegy-tőr        | szúró        | elsődleges  |  3 |  3 | +4 |      0 |    6 | egykezes |  2 | Köv.: Mesterfegyver fortély 2 |
|                  | vágóél-egyenes-rövid | vágó-egyenes | másodlagos  |  4 |  4 | +3 |      0 |    6 | egykezes |  2 |                               |
| Ramiera          | pengehegy-tőr        | szúró        | elsődleges  |  3 |  3 | +4 |      0 |    6 | egykezes |  2 | Köv.: Mesterfegyver fortély 2 |
|                  | vágóél-egyenes-rövid | vágó-egyenes | másodlagos  |  4 |  4 | +3 |      0 |    6 | egykezes |  2 |                               |
| Tőr, kígyó       | pengehegy-apró       | szúró        | elsődleges  |  2 |  2 | +2 |      0 |    6 | egykezes |  1 |                               |
|                  | vágóél-egyenes-rövid | vágó-egyenes | másodlagos  |  3 |  3 | +2 |      0 |    6 | egykezes |  1 |                               |
| Tőr, páncélszúró | pengehegy-tőr        | szúró        | elsődleges  |  3 |  3 | +4 |      0 |    6 | egykezes |  2 | belharcban SFÉ:0 (spec)       |
| Tőr, Slan        | pengehegy-tőr        | szúró        | elsődleges  |  4 |  4 | +6 |      0 |    6 | egykezes |  2 |                               |
|                  | vágóél-egyenes-rövid | vágó-egyenes | másodlagos  |  5 |  5 | +5 |      0 |    6 | egykezes |  2 |                               |

### Kardvívó

| Fegyver                   | Mód (Aktor)            | Jelleg       | Sebzéstípus | TÉ | VÉ |  SP | Átütés | Seb. | Forgatás               | Fh | Megj.             |
| ------------------------- | ---------------------- | ------------ | ----------- | -: | -: | --: | -----: | ---: | ---------------------- | -: | ----------------- |
| Kard, rövid               | vágóél-egyenes-rövid   | vágó-egyenes | elsődleges  |  4 |  4 |  +3 |      0 |    6 | egykezes               |  2 |                   |
|                           | pengehegy-tőr          | szúró        | másodlagos  |  3 |  3 |  +4 |      0 |    6 | egykezes               |  2 |                   |
| Kard, hosszú              | vágóél-egyenes-átlagos | vágó-egyenes | elsődleges  |  6 |  6 |  +5 |      0 |    7 | egykezes               |  3 |                   |
|                           | pengehegy-kard         | szúró        | másodlagos  |  4 |  4 |  +6 |      1 |    7 | egykezes               |  3 |                   |
| Kard, szablya             | vágóél-íves-átlagos    | vágó-íves    | elsődleges  |  4 |  4 |  +6 |      0 |    8 | egykezes               |  3 |                   |
|                           | pengehegy-kard         | szúró        | másodlagos  |  4 |  4 |  +6 |      1 |    7 | egykezes               |  3 |                   |
| Kard, dzsenn szablya      | vágóél-íves-átlagos    | vágó-íves    | elsődleges  |  4 |  4 |  +6 |      0 |    8 | egykezes               |  3 |                   |
|                           | pengehegy-kard         | szúró        | másodlagos  |  4 |  4 |  +6 |      1 |    7 | egykezes               |  3 |                   |
| Kard, handzsár            | vágóél-íves-átlagos    | vágó-íves    | elsődleges  |  4 |  4 |  +7 |      0 |    9 | egykezes               |  3 |                   |
| Kard, jatagán             | vágóél-íves-rövid      | vágó-íves    | elsődleges  |  3 |  3 |  +4 |      0 |    6 | egykezes               |  2 |                   |
|                           | pengehegy-tőr          | szúró        | másodlagos  |  3 |  3 |  +4 |      0 |    6 | egykezes               |  2 |                   |
| Kard, kígyó               | vágóél-íves-átlagos    | vágó-íves    | elsődleges  |  4 |  4 |  +6 |      0 |    8 | egykezes               |  3 |                   |
|                           | pengehegy-kard         | szúró        | másodlagos  |  4 |  4 |  +6 |      1 |    7 | egykezes               |  3 |                   |
| Kard, emrelin             | vágóél-egyenes-átlagos | vágó-egyenes | elsődleges  |  6 |  6 |  +5 |      0 |    7 | egykezes               |  3 | elf               |
|                           | pengehegy-kard         | szúró        | másodlagos  |  4 |  4 |  +6 |      1 |    7 | egykezes               |  3 |                   |
| Kard, khossas             | vágóél-egyenes-átlagos | vágó-egyenes | elsődleges  |  6 |  6 |  +5 |      0 |    7 | egykezes               |  3 | elf               |
|                           | pengehegy-kard         | szúró        | másodlagos  |  4 |  4 |  +6 |      1 |    7 | egykezes               |  3 |                   |
| Kard, hiequar             | pengehegy-kard         | szúró        | elsődleges  |  4 |  4 |  +6 |      1 |    7 | egykezes               |  3 | elf               |
|                           | vágóél-egyenes-átlagos | vágó-egyenes | másodlagos  |  6 |  6 |  +5 |      0 |    7 | egykezes               |  3 |                   |
| Kard, predoci egyeneskard | vágóél-egyenes-átlagos | vágó-egyenes | elsődleges  |  6 |  6 |  +5 |      0 |    7 | egykezes               |  3 |                   |
|                           | pengehegy-kard         | szúró        | másodlagos  |  4 |  4 |  +6 |      1 |    7 | egykezes               |  3 |                   |
| Kard, lovag               | vágóél-egyenes-átlagos | vágó-egyenes | elsődleges  |  6 |  6 |  +6 |      0 |    8 | egykezes               |  3 |                   |
|                           | pengehegy-kard         | szúró        | másodlagos  |  4 |  4 |  +6 |      1 |    8 | egykezes               |  3 |                   |
| Kard, rapír               | pengehegy-kard         | szúró        | elsődleges  |  4 |  4 |  +6 |      1 |    7 | egykezes               |  3 |                   |
|                           | vágóél-egyenes-átlagos | vágó-egyenes | másodlagos  |  6 |  6 |  +5 |      0 |    7 | egykezes               |  3 |                   |
| Tőrkard                   | pengehegy-kard         | szúró        | elsődleges  |  4 |  4 |  +6 |      1 |    7 | egykezes               |  3 |                   |
|                           | vágóél-egyenes-átlagos | vágó-egyenes | másodlagos  |  6 |  6 |  +5 |      0 |    7 | egykezes               |  3 |                   |
| Kard, másfélkezes (2K)    | vágóél-egyenes-átlagos | vágó-egyenes | elsődleges  |  8 |  8 |  +6 |      0 |    7 | másfélkezes            |  5 |                   |
|                           | pengehegy-kard         | szúró        | másodlagos  |  6 |  6 |  +7 |      1 |    7 | másfélkezes            |  5 |                   |
| Kard, másfélkezes (1K)    | vágóél-egyenes-átlagos | vágó-egyenes | elsődleges  |  8 |  8 |  +4 |      0 |    7 | másfélkezes (1 kézzel) |  5 |                   |
|                           | pengehegy-kard         | szúró        | másodlagos  |  6 |  6 |  +5 |      1 |    7 | másfélkezes (1 kézzel) |  5 |                   |
| Kard, mesterkard (2K)     | vágóél-egyenes-átlagos | vágó-egyenes | elsődleges  |  8 |  8 |  +7 |      0 |    8 | másfélkezes            |  5 |                   |
|                           | pengehegy-kard         | szúró        | másodlagos  |  6 |  6 |  +7 |      1 |    8 | másfélkezes            |  5 |                   |
| Kard, mesterkard (1K)     | vágóél-egyenes-átlagos | vágó-egyenes | elsődleges  |  8 |  8 |  +5 |      0 |    8 | másfélkezes (1 kézzel) |  5 |                   |
|                           | pengehegy-kard         | szúró        | másodlagos  |  6 |  6 |  +5 |      1 |    8 | másfélkezes (1 kézzel) |  5 |                   |
| Kard, kétkezes            | vágóél-egyenes-nagy    | vágó-egyenes | elsődleges  | 10 | 10 |  +9 |      0 |    9 | kétkezes               |  7 | ⚠️párbaj:VÉ0      |
|                           | pengehegy-kard         | szúró        | másodlagos  |  8 |  8 |  +8 |      1 |    9 | kétkezes               |  7 | ⚠️párbaj:VÉ0      |
| Meneth                    | vágóél-íves-rövid      | vágó-íves    | elsődleges  |  3 |  3 |  +4 |      0 |    6 | egykezes               |  2 | SFÉ duplán (spec) |
| Sequor                    | vágóél-íves-rövid      | vágó-íves    | elsődleges  |  3 |  3 |  +4 |      0 |    6 | egykezes               |  2 |                   |
|                           | pengehegy-tőr          | szúró        | másodlagos  |  3 |  3 |  +4 |      0 |    6 | egykezes               |  2 |                   |
| Vívóbot (fa gyakorló)     | botvég                 | zúzó         | elsődleges  |  3 |  3 |  -1 |      0 |    6 | egykezes               |  3 |                   |
| Kard, Slan rövid          | vágóél-íves-rövid      | vágó-íves    | elsődleges  |  4 |  4 |  +6 |      0 |    6 | egykezes               |  2 |                   |
|                           | pengehegy-tőr          | szúró        | másodlagos  |  4 |  4 |  +6 |      0 |    6 | egykezes               |  2 |                   |
| Kard, Slan (1K)           | vágóél-íves-átlagos    | vágó-íves    | elsődleges  |  7 |  7 |  +8 |      0 |    7 | másfélkezes (1 kézzel) |  5 |                   |
|                           | pengehegy-kard         | szúró        | másodlagos  |  7 |  7 |  +8 |      1 |    6 | másfélkezes (1 kézzel) |  5 |                   |
| Kard, Slan (2K)           | vágóél-íves-átlagos    | vágó-íves    | elsődleges  |  7 |  7 | +10 |      0 |    7 | másfélkezes            |  5 |                   |
|                           | pengehegy-kard         | szúró        | másodlagos  |  7 |  7 | +10 |      1 |    6 | másfélkezes            |  5 |                   |
| Kard, Slan csatakard      | vágóél-íves-nagy       | vágó-íves    | elsődleges  | 10 | 10 | +13 |      0 |    8 | kétkezes               |  7 | ⚠️párbaj:VÉ0      |
|                           | pengehegy-kard         | szúró        | másodlagos  | 10 | 10 | +12 |      1 |    7 | kétkezes               |  7 | ⚠️párbaj:VÉ0      |
| Mara-sequor (1K)          | vágóél-íves-átlagos    | vágó-íves    | elsődleges  |  8 |  8 |  +9 |      0 |    7 | másfélkezes (1 kézzel) |  5 |                   |
| Mara-sequor (2K)          | vágóél-íves-átlagos    | vágó-íves    | elsődleges  |  8 |  8 | +11 |      0 |    7 | másfélkezes            |  5 |                   |

### Lándzsavívó

| Fegyver                | Mód (Aktor)               | Jelleg    | Sebzéstípus | TÉ | VÉ |  SP | Átütés | Seb. | Forgatás    | Fh | Megj.        |
| ---------------------- | ------------------------- | --------- | ----------- | -: | -: | --: | -----: | ---: | ----------- | -: | ------------ |
| Lándzsa, átlagos       | lándzsahegy-rövid-átlagos | szúró     | elsődleges  | 10 | 10 |  +9 |      2 |    9 | kétkezes    |  9 | ⚠️párbaj:VÉ0 |
| Lándzsa, keskeny hegyű | lándzsahegy-rövid-keskeny | szúró     | elsődleges  | 10 | 10 |  +8 |      4 |    9 | kétkezes    |  9 | ⚠️párbaj:VÉ0 |
| Lándzsa, széles hegyű  | lándzsahegy-rövid-széles  | szúró     | elsődleges  | 10 | 10 | +10 |      0 |    9 | kétkezes    |  9 | ⚠️párbaj:VÉ0 |
| Pika, keskeny hegyű    | lándzsahegy-rövid-keskeny | szúró     | elsődleges  | 13 | 13 |  +8 |      4 |   10 | kétkezes    | 12 |              |
| Pika, széles hegyű     | lándzsahegy-rövid-széles  | szúró     | elsődleges  | 13 | 13 | +10 |      0 |   10 | kétkezes    | 12 |              |
| Szigony, egykezes      | lándzsahegy-tőrhossz      | szúró     | elsődleges  |  5 |  5 |  +8 |      0 |    6 | másfélkezes |  5 |              |
| Szigony, kétkezes      | lándzsahegy-rövid-átlagos | szúró     | elsődleges  |  9 |  9 |  +8 |      2 |    8 | kétkezes    |  9 |              |
| Alabárd                | vágóél-íves-nagy          | vágó-íves | elsődleges  |  6 | 10 | +10 |      0 |   13 | kétkezes    |  9 | ⚠️párbaj:VÉ0 |
|                        | lándzsahegy-rövid-átlagos | szúró     | másodlagos  |  6 | 10 |  +9 |      2 |   12 | kétkezes    |  9 | ⚠️párbaj:VÉ0 |
|                        | buzogányfej-tompa         | zúzó      | másodlagos  |  6 |  8 |  +9 |      0 |   12 | kétkezes    |  9 | ⚠️párbaj:VÉ0 |
| Bot, hosszú            | botvég                    | zúzó      | elsődleges  |  7 |  7 |  +5 |      0 |    7 | kétkezes    |  7 |              |

### Romboló

| Fegyver             | Mód (Aktor)               | Jelleg    | Sebzéstípus | TÉ | VÉ | SP | Átütés | Seb. | Forgatás    | Fh | Megj.              |
| ------------------- | ------------------------- | --------- | ----------- | -: | -: | -: | -----: | ---: | ----------- | -: | ------------------ |
| Balta               | vágóél-íves-rövid         | vágó-íves | elsődleges  |  2 |  2 | +4 |      0 |    7 | egykezes    |  2 |                    |
| Bot, rövid          | botvég                    | zúzó      | elsődleges  |  2 |  2 | +1 |      0 |    4 | egykezes    |  2 |                    |
| Bot, furkós         | botvég                    | zúzó      | elsődleges  |  3 |  3 | +3 |      0 |    6 | egykezes    |  3 |                    |
| Buzogány, egykezes  | buzogányfej-tompa         | zúzó      | elsődleges  |  3 |  1 | +6 |      0 |    7 | egykezes    |  3 |                    |
| Buzogány, kétkezes  | buzogányfej-tompa         | zúzó      | elsődleges  |  7 |  5 | +9 |      0 |    9 | kétkezes    |  7 |                    |
| Buzogány, láncos    | buzogányfej-tompa         | zúzó      | elsődleges  |  3 |  1 | +6 |      0 |    7 | egykezes    |  3 | pajzs VÉ feleződik |
| Buzogány, shadleki  | buzogányfej-szöges        | zúzó      | elsődleges  |  3 |  0 | +5 |      2 |    7 | egykezes    |  3 |                    |
| Buzogány, tollas    | buzogányfej-szöges        | zúzó      | elsődleges  |  2 | -1 | +3 |      2 |    5 | egykezes    |  2 |                    |
| Csatabárd, egykezes | vágóél-íves-átlagos       | vágó-íves | elsődleges  |  2 |  2 | +4 |      1 |    8 | egykezes    |  2 |                    |
| Csatabárd, kétkezes | vágóél-íves-nagy          | vágó-íves | elsődleges  |  5 |  5 | +7 |      2 |   10 | másfélkezes |  5 |                    |
| Csatacsákány        | lándzsahegy-rövid-keskeny | szúró     | elsődleges  |  3 |  3 | +5 |      4 |    6 | egykezes    |  3 | 50% beakad (spec)  |
| Harci kalapács      | buzogányfej-tompa         | zúzó      | elsődleges  |  7 |  5 | +9 |      0 |    9 | kétkezes    |  7 |                    |

### Ostorharc

| Fegyver           | Mód (Aktor)         | Jelleg    | Sebzéstípus | TÉ | VÉ | SP | Átütés | Seb. | Forgatás | Fh | Megj.                    |
| ----------------- | ------------------- | --------- | ----------- | -: | -: | -: | -----: | ---: | -------- | -: | ------------------------ |
| Korbács           | botvég              | zúzó      | elsődleges  |  3 |  1 | +3 |      0 |    7 | egykezes |  3 |                          |
| Ostor             | botvég              | zúzó      | elsődleges  |  9 |  7 | +5 |      0 |    9 | kétkezes |  9 |                          |
| Ostorkard (Urumi) | vágóél-íves-átlagos | vágó-íves | elsődleges  |  9 |  7 | +7 |      0 |   10 | kétkezes |  9 | önsebzés kockázat (spec) |
