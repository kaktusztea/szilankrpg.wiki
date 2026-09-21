> ⚠️ **AUTOMATIKUSAN GENERÁLT OLDAL — kézzel NE szerkeszd.**
>
> Generálva: `2026-09-21` · Forrás: `data/fegyvergenerator/*.yaml`
>
> Előállító parancs (a `szilank.code` repóból, a kimenetet ebbe a fájlba irányítva): `python3 code/balance/fegyvergenerator_fegyverlista.py > STUDY.fegyvergenerator_v2_fegyverlista.md`

# Fegyvergenerátor → v2 mainstream fegyverlista

Az éles `068_0x` közelharci fegyvertáblák **mainstream** fegyverei a jelenlegi (v2) generátorral
leszármaztatva, **harcmodoronként külön táblázatban** (mint az éles doksiban).
Forrás/terv: [STUDY.fegyvergenerator_v2](STUDY.fegyvergenerator_v2).

- **Generátor:** `szilank.code/code/balance/fegyvergenerator_fegyverlista.py` (a `fegyvergenerator_balansz.py` modellt használja) → a táblák **reprodukálhatók**.
- **Értékek:** Erő=0 bázis (a játékban az Erőbónusz hozzáadódik az SP-hez). A sebzésjelleg×páncél módosító NEM ezekben van, hanem harc közben a páncél fajtájától függ.
- **Nem cél a régi éles fegyvertábla reprodukálása** → a generátor a mérvadó.

## Hogyan olvasd

- **Harcmodoronként külön tábla:** Közelharci, Kardvívó, Lándzsavívó, Romboló, Ostorharc.
- **Több mód:** a többféle sebzésű fegyverek (pl. kard `V/S`) több sorban szerepelnek, Aktoronként.
- **Jelleg / Sebzéstípus:** a `Jelleg` a sebzés jellege (szúró / vágó / zúzó); a `Sebzéstípus` a rang: `elsődleges` = alap sebzésmód (nincs büntetés), `másodlagos` = bejelentés után `Hátrány-1 Sebzésdobásra` (lehet több is). Az `alkalmatlan` nincs a táblában (KM: `Hátrány-2`). Éles: `064_02_05`.
- **Fh** = Fegyverhossz kategória. **Seb.** = Sebesség (magasabb = lassabb).
- **Erőlimit** = Erőbónusz limit: a sebzésbe (SP) fordítható Erő felső plafonja; `99` = nincs plafon (egyedi per-fegyver érték, `064_02_06`).
- **⚠️Beszorítható** = Beszorított(2) tag (kat. 7 és 9, hosszú fegyver): ha az ellenfél bejut, `TÉ:0` ÉS `VÉ:0` (szituációs harci helyzet, nem a bázisérték). Kat. 12 NEM.
- **Extrák** (a Megj oszlopban, `extrak.yaml`): a bázisra jövő, feltételhez kötött hatások. `⚠️` = harci-helyzet (pl. Beszorított, Páncéltalan szúrás); a **Különleges felkészítés (KF)** kiképzés-függő bónusz. A tábla a **felkészítetlen** bázist mutatja; ezek szituációsan jönnek rá.
- **(spec)** = egyedi mechanika, amit a generátor nem modellez (szöveges szabály az éles anyagban).

## Scope

Tartalmazza: közelharci (tőr-osztály), kardvívó, lándzsavívó, romboló, ostorharc mainstream fegyverek.
Kihagyva (más alrendszer / egyedi mechanika): hárítófegyverek, Puszta kéz, Garott, Méregfog, Béltépő, Kopja (lovas), pajzsok, hajító- és lőfegyverek.

---

### Közelharci

| Fegyver          | Mód (Aktor)          | Jelleg       | Sebzéstípus | TÉ | VÉ | SP | Erőlimit | Átütés | Seb. | Forgatás | Fh | Megj.                          |
| ---------------- | -------------------- | ------------ | ----------- | -: | -: | -: | -------: | -----: | ---: | -------- | -: | ------------------------------ |
| Kés              | vágóél-íves-rövid    | vágó-íves    | elsődleges  |  1 |  1 | +1 |        2 |      0 |    5 | egykezes |  0 |                                |
|                  | pengehegy-apró       | szúró        | másodlagos  |  1 |  1 | +1 |        2 |      0 |    5 | egykezes |  0 |                                |
| Tőr              | vágóél-egyenes-rövid | vágó-egyenes | elsődleges  |  3 |  3 | +2 |       99 |      0 |    6 | egykezes |  1 |                                |
|                  | pengehegy-tőr        | szúró        | másodlagos  |  2 |  2 | +3 |       99 |      0 |    6 | egykezes |  1 |                                |
| Dzsambia         | vágóél-íves-rövid    | vágó-íves    | elsődleges  |  2 |  2 | +2 |        0 |      0 |    5 | egykezes |  1 |                                |
|                  | pengehegy-apró       | szúró        | másodlagos  |  2 |  2 | +2 |        0 |      0 |    5 | egykezes |  1 |                                |
| Kriszkés         | pengehegy-apró       | szúró        | elsődleges  |  2 |  2 | +2 |        2 |      0 |    6 | egykezes |  1 | ⚠️Páncéltalant jobban roncsol  |
|                  | vágóél-egyenes-rövid | vágó-egyenes | másodlagos  |  3 |  3 | +2 |        2 |      0 |    6 | egykezes |  1 |                                |
| Levéltőr         | pengehegy-apró       | szúró        | elsődleges  |  2 |  2 | +2 |        2 |      0 |    6 | egykezes |  1 |                                |
|                  | vágóél-egyenes-rövid | vágó-egyenes | másodlagos  |  3 |  3 | +2 |        2 |      0 |    6 | egykezes |  1 |                                |
| Pugoss           | pengehegy-tőr        | szúró        | elsődleges  |  3 |  3 | +4 |        3 |      0 |    6 | egykezes |  2 | Különleges felkészítés (KF)    |
|                  | vágóél-egyenes-rövid | vágó-egyenes | másodlagos  |  4 |  4 | +3 |        3 |      0 |    6 | egykezes |  2 |                                |
| Ramiera          | pengehegy-tőr        | szúró        | elsődleges  |  3 |  3 | +4 |        3 |      0 |    6 | egykezes |  2 | Különleges felkészítés (KF)    |
|                  | vágóél-egyenes-rövid | vágó-egyenes | másodlagos  |  4 |  4 | +3 |        3 |      0 |    6 | egykezes |  2 |                                |
| Tőr, kígyó       | pengehegy-apró       | szúró        | elsődleges  |  2 |  2 | +2 |        1 |      0 |    6 | egykezes |  1 |                                |
|                  | vágóél-egyenes-rövid | vágó-egyenes | másodlagos  |  3 |  3 | +2 |        1 |      0 |    6 | egykezes |  1 |                                |
| Tőr, páncélszúró | pengehegy-tőr        | szúró        | elsődleges  |  3 |  3 | +4 |        5 |      0 |    6 | egykezes |  2 | ⚠️Belharcban rések közt beszúr |
| Tőr, Slan        | pengehegy-tőr        | szúró        | elsődleges  |  4 |  4 | +6 |        2 |      0 |    6 | egykezes |  2 | Különleges felkészítés (KF)    |
|                  | vágóél-egyenes-rövid | vágó-egyenes | másodlagos  |  5 |  5 | +5 |        2 |      0 |    6 | egykezes |  2 |                                |

### Kardvívó

| Fegyver                   | Mód (Aktor)            | Jelleg       | Sebzéstípus | TÉ | VÉ |  SP | Erőlimit | Átütés | Seb. | Forgatás               | Fh | Megj.                                                  |
| ------------------------- | ---------------------- | ------------ | ----------- | -: | -: | --: | -------: | -----: | ---: | ---------------------- | -: | ------------------------------------------------------ |
| Kard, rövid               | vágóél-egyenes-rövid   | vágó-egyenes | elsődleges  |  4 |  4 |  +3 |        2 |      0 |    6 | egykezes               |  2 |                                                        |
|                           | pengehegy-tőr          | szúró        | másodlagos  |  3 |  3 |  +4 |        2 |      0 |    6 | egykezes               |  2 |                                                        |
| Kard, hosszú              | vágóél-egyenes-átlagos | vágó-egyenes | elsődleges  |  6 |  6 |  +5 |       99 |      0 |    7 | egykezes               |  3 |                                                        |
|                           | pengehegy-kard         | szúró        | másodlagos  |  4 |  4 |  +6 |       99 |      1 |    7 | egykezes               |  3 |                                                        |
| Kard, szablya             | vágóél-íves-átlagos    | vágó-íves    | elsődleges  |  4 |  4 |  +6 |        4 |      0 |    8 | egykezes               |  3 |                                                        |
|                           | pengehegy-kard         | szúró        | másodlagos  |  4 |  4 |  +6 |        4 |      1 |    7 | egykezes               |  3 |                                                        |
| Kard, dzsenn szablya      | vágóél-íves-átlagos    | vágó-íves    | elsődleges  |  4 |  4 |  +6 |       99 |      0 |    8 | egykezes               |  3 |                                                        |
|                           | pengehegy-kard         | szúró        | másodlagos  |  4 |  4 |  +6 |       99 |      1 |    7 | egykezes               |  3 |                                                        |
| Kard, handzsár            | vágóél-íves-átlagos    | vágó-íves    | elsődleges  |  4 |  4 |  +7 |       99 |      0 |    9 | egykezes               |  3 |                                                        |
| Kard, jatagán             | vágóél-íves-rövid      | vágó-íves    | elsődleges  |  3 |  3 |  +4 |        3 |      0 |    6 | egykezes               |  2 |                                                        |
|                           | pengehegy-tőr          | szúró        | másodlagos  |  3 |  3 |  +4 |        3 |      0 |    6 | egykezes               |  2 |                                                        |
| Kard, kígyó               | vágóél-íves-átlagos    | vágó-íves    | elsődleges  |  4 |  4 |  +6 |        1 |      0 |    8 | egykezes               |  3 |                                                        |
|                           | pengehegy-kard         | szúró        | másodlagos  |  4 |  4 |  +6 |        1 |      1 |    7 | egykezes               |  3 |                                                        |
| Kard, emrelin             | vágóél-egyenes-átlagos | vágó-egyenes | elsődleges  |  6 |  6 |  +5 |       99 |      0 |    7 | egykezes               |  3 | elf                                                    |
|                           | pengehegy-kard         | szúró        | másodlagos  |  4 |  4 |  +6 |       99 |      1 |    7 | egykezes               |  3 |                                                        |
| Kard, khossas             | vágóél-egyenes-átlagos | vágó-egyenes | elsődleges  |  6 |  6 |  +5 |        3 |      0 |    7 | egykezes               |  3 | elf                                                    |
|                           | pengehegy-kard         | szúró        | másodlagos  |  4 |  4 |  +6 |        3 |      1 |    7 | egykezes               |  3 |                                                        |
| Kard, hiequar             | pengehegy-kard         | szúró        | elsődleges  |  4 |  4 |  +6 |        3 |      1 |    7 | egykezes               |  3 | elf                                                    |
|                           | vágóél-egyenes-átlagos | vágó-egyenes | másodlagos  |  6 |  6 |  +5 |        3 |      0 |    7 | egykezes               |  3 |                                                        |
| Kard, predoci egyeneskard | vágóél-egyenes-átlagos | vágó-egyenes | elsődleges  |  6 |  6 |  +5 |       99 |      0 |    7 | egykezes               |  3 |                                                        |
|                           | pengehegy-kard         | szúró        | másodlagos  |  4 |  4 |  +6 |       99 |      1 |    7 | egykezes               |  3 |                                                        |
| Kard, lovag               | vágóél-egyenes-átlagos | vágó-egyenes | elsődleges  |  6 |  6 |  +6 |       99 |      0 |    8 | egykezes               |  3 |                                                        |
|                           | pengehegy-kard         | szúró        | másodlagos  |  4 |  4 |  +6 |       99 |      1 |    8 | egykezes               |  3 |                                                        |
| Kard, rapír               | pengehegy-kard         | szúró        | elsődleges  |  4 |  4 |  +6 |        3 |      1 |    7 | egykezes               |  3 |                                                        |
|                           | vágóél-egyenes-átlagos | vágó-egyenes | másodlagos  |  6 |  6 |  +5 |        3 |      0 |    7 | egykezes               |  3 |                                                        |
| Tőrkard                   | pengehegy-kard         | szúró        | elsődleges  |  4 |  4 |  +6 |        1 |      1 |    7 | egykezes               |  3 | Pontos; Lefegyverezhetőbb; Zúzó fegyver ellen rosszabb |
|                           | vágóél-egyenes-átlagos | vágó-egyenes | másodlagos  |  6 |  6 |  +5 |        1 |      0 |    7 | egykezes               |  3 |                                                        |
| Kard, másfélkezes (2K)    | vágóél-egyenes-átlagos | vágó-egyenes | elsődleges  |  8 |  8 |  +6 |       99 |      0 |    7 | másfélkezes            |  5 |                                                        |
|                           | pengehegy-kard         | szúró        | másodlagos  |  6 |  6 |  +7 |       99 |      1 |    7 | másfélkezes            |  5 |                                                        |
| Kard, másfélkezes (1K)    | vágóél-egyenes-átlagos | vágó-egyenes | elsődleges  |  8 |  8 |  +4 |        2 |      0 |    7 | másfélkezes (1 kézzel) |  5 |                                                        |
|                           | pengehegy-kard         | szúró        | másodlagos  |  6 |  6 |  +5 |        2 |      1 |    7 | másfélkezes (1 kézzel) |  5 |                                                        |
| Kard, mesterkard (2K)     | vágóél-egyenes-átlagos | vágó-egyenes | elsődleges  |  8 |  8 |  +7 |       99 |      0 |    8 | másfélkezes            |  5 |                                                        |
|                           | pengehegy-kard         | szúró        | másodlagos  |  6 |  6 |  +7 |       99 |      1 |    8 | másfélkezes            |  5 |                                                        |
| Kard, mesterkard (1K)     | vágóél-egyenes-átlagos | vágó-egyenes | elsődleges  |  8 |  8 |  +5 |        2 |      0 |    8 | másfélkezes (1 kézzel) |  5 |                                                        |
|                           | pengehegy-kard         | szúró        | másodlagos  |  6 |  6 |  +5 |        2 |      1 |    8 | másfélkezes (1 kézzel) |  5 |                                                        |
| Kard, kétkezes            | vágóél-egyenes-nagy    | vágó-egyenes | elsődleges  | 10 | 10 |  +9 |       99 |      0 |    9 | kétkezes               |  7 | ⚠️Beszorított                                          |
|                           | pengehegy-kard         | szúró        | másodlagos  |  8 |  8 |  +8 |       99 |      1 |    9 | kétkezes               |  7 |                                                        |
| Meneth                    | vágóél-íves-rövid      | vágó-íves    | elsődleges  |  3 |  3 |  +4 |       99 |      0 |    6 | egykezes               |  2 | ⚠️SFÉ dupla ellene                                     |
| Sequor                    | vágóél-íves-rövid      | vágó-íves    | elsődleges  |  3 |  3 |  +4 |        3 |      0 |    6 | egykezes               |  2 |                                                        |
|                           | pengehegy-tőr          | szúró        | másodlagos  |  3 |  3 |  +4 |        3 |      0 |    6 | egykezes               |  2 |                                                        |
| Vívóbot                   | botvég                 | zúzó         | elsődleges  |  3 |  3 |  -1 |        1 |      0 |    6 | egykezes               |  3 |                                                        |
| Kard, Slan rövid          | vágóél-íves-rövid      | vágó-íves    | elsődleges  |  4 |  4 |  +6 |        3 |      0 |    6 | egykezes               |  2 | Különleges felkészítés (KF)                            |
|                           | pengehegy-tőr          | szúró        | másodlagos  |  4 |  4 |  +6 |        3 |      0 |    6 | egykezes               |  2 |                                                        |
| Kard, Slan (1K)           | vágóél-íves-átlagos    | vágó-íves    | elsődleges  |  7 |  7 |  +8 |        3 |      0 |    7 | másfélkezes (1 kézzel) |  5 | Különleges felkészítés (KF)                            |
|                           | pengehegy-kard         | szúró        | másodlagos  |  7 |  7 |  +8 |        3 |      1 |    6 | másfélkezes (1 kézzel) |  5 |                                                        |
| Kard, Slan (2K)           | vágóél-íves-átlagos    | vágó-íves    | elsődleges  |  7 |  7 | +10 |       99 |      0 |    7 | másfélkezes            |  5 | Különleges felkészítés (KF)                            |
|                           | pengehegy-kard         | szúró        | másodlagos  |  7 |  7 | +10 |       99 |      1 |    6 | másfélkezes            |  5 |                                                        |
| Kard, Slan csatakard      | vágóél-íves-nagy       | vágó-íves    | elsődleges  | 10 | 10 | +13 |       99 |      0 |    8 | kétkezes               |  7 | Különleges felkészítés (KF); ⚠️Beszorított             |
|                           | pengehegy-kard         | szúró        | másodlagos  | 10 | 10 | +12 |       99 |      1 |    7 | kétkezes               |  7 |                                                        |
| Mara-sequor (1K)          | vágóél-íves-átlagos    | vágó-íves    | elsődleges  |  8 |  8 |  +9 |        3 |      0 |    7 | másfélkezes (1 kézzel) |  5 | Különleges felkészítés (KF)                            |
| Mara-sequor (2K)          | vágóél-íves-átlagos    | vágó-íves    | elsődleges  |  8 |  8 | +11 |       99 |      0 |    7 | másfélkezes            |  5 | Különleges felkészítés (KF)                            |

### Lándzsavívó

| Fegyver                | Mód (Aktor)               | Jelleg    | Sebzéstípus | TÉ | VÉ |  SP | Erőlimit | Átütés | Seb. | Forgatás    | Fh | Megj.         |
| ---------------------- | ------------------------- | --------- | ----------- | -: | -: | --: | -------: | -----: | ---: | ----------- | -: | ------------- |
| Lándzsa, átlagos       | lándzsahegy-rövid-átlagos | szúró     | elsődleges  | 10 | 10 |  +9 |       99 |      2 |    9 | kétkezes    |  9 | ⚠️Beszorított |
| Lándzsa, keskeny hegyű | lándzsahegy-rövid-keskeny | szúró     | elsődleges  | 10 | 10 |  +8 |       99 |      4 |    9 | kétkezes    |  9 | ⚠️Beszorított |
| Lándzsa, széles hegyű  | lándzsahegy-rövid-széles  | szúró     | elsődleges  | 10 | 10 | +10 |       99 |      0 |    9 | kétkezes    |  9 | ⚠️Beszorított |
| Pika, keskeny hegyű    | lándzsahegy-rövid-keskeny | szúró     | elsődleges  | 13 | 13 |  +8 |        3 |      4 |   10 | kétkezes    | 12 |               |
| Pika, széles hegyű     | lándzsahegy-rövid-széles  | szúró     | elsődleges  | 13 | 13 | +10 |        3 |      0 |   10 | kétkezes    | 12 |               |
| Szigony, egykezes      | lándzsahegy-tőrhossz      | szúró     | elsődleges  |  5 |  5 |  +8 |        3 |      0 |    6 | másfélkezes |  5 |               |
| Szigony, kétkezes      | lándzsahegy-rövid-átlagos | szúró     | elsődleges  |  9 |  9 |  +8 |       99 |      2 |    8 | kétkezes    |  9 | ⚠️Beszorított |
| Alabárd                | vágóél-íves-nagy          | vágó-íves | elsődleges  |  6 | 10 | +10 |       99 |      0 |   13 | kétkezes    |  9 | ⚠️Beszorított |
|                        | lándzsahegy-rövid-átlagos | szúró     | másodlagos  |  6 | 10 |  +9 |       99 |      2 |   12 | kétkezes    |  9 |               |
|                        | buzogányfej-tompa         | zúzó      | másodlagos  |  6 |  8 |  +9 |       99 |      0 |   12 | kétkezes    |  9 |               |
| Bot, hosszú            | botvég                    | zúzó      | elsődleges  |  7 |  7 |  +5 |        2 |      0 |    7 | kétkezes    |  7 | ⚠️Beszorított |

### Romboló

| Fegyver             | Mód (Aktor)               | Jelleg    | Sebzéstípus | TÉ | VÉ | SP | Erőlimit | Átütés | Seb. | Forgatás    | Fh | Megj.                      |
| ------------------- | ------------------------- | --------- | ----------- | -: | -: | -: | -------: | -----: | ---: | ----------- | -: | -------------------------- |
| Balta               | vágóél-íves-rövid         | vágó-íves | elsődleges  |  2 |  2 | +4 |       99 |      0 |    7 | egykezes    |  2 |                            |
| Bot, rövid          | botvég                    | zúzó      | elsődleges  |  2 |  2 | +1 |        0 |      0 |    4 | egykezes    |  2 |                            |
| Bot, furkós         | botvég                    | zúzó      | elsődleges  |  3 |  3 | +3 |        2 |      0 |    6 | egykezes    |  3 |                            |
| Buzogány, egykezes  | buzogányfej-tompa         | zúzó      | elsődleges  |  3 |  1 | +6 |        4 |      0 |    7 | egykezes    |  3 |                            |
| Buzogány, kétkezes  | buzogányfej-tompa         | zúzó      | elsődleges  |  7 |  5 | +9 |       99 |      0 |    9 | kétkezes    |  7 | ⚠️Beszorított              |
| Buzogány, láncos    | buzogányfej-tompa         | zúzó      | elsődleges  |  3 |  1 | +6 |       99 |      0 |    7 | egykezes    |  3 | ⚠️Láncos: pajzs VÉ felezés |
| Buzogány, shadleki  | buzogányfej-szöges        | zúzó      | elsődleges  |  3 |  0 | +5 |       99 |      2 |    7 | egykezes    |  3 |                            |
| Buzogány, tollas    | buzogányfej-szöges        | zúzó      | elsődleges  |  2 | -1 | +3 |        4 |      2 |    5 | egykezes    |  2 |                            |
| Csatabárd, egykezes | vágóél-íves-átlagos       | vágó-íves | elsődleges  |  2 |  2 | +4 |        4 |      1 |    8 | egykezes    |  2 |                            |
| Csatabárd, kétkezes | vágóél-íves-nagy          | vágó-íves | elsődleges  |  5 |  5 | +7 |       99 |      2 |   10 | másfélkezes |  5 |                            |
| Csatacsákány        | lándzsahegy-rövid-keskeny | szúró     | elsődleges  |  3 |  3 | +5 |       99 |      4 |    6 | egykezes    |  3 | ⚠️Beakad (~50%)            |
| Harci kalapács      | buzogányfej-tompa         | zúzó      | elsődleges  |  7 |  5 | +9 |       99 |      0 |    9 | kétkezes    |  7 | ⚠️Beszorított              |

### Ostorharc

| Fegyver           | Mód (Aktor)         | Jelleg    | Sebzéstípus | TÉ | VÉ | SP | Erőlimit | Átütés | Seb. | Forgatás | Fh | Megj.                              |
| ----------------- | ------------------- | --------- | ----------- | -: | -: | -: | -------: | -----: | ---: | -------- | -: | ---------------------------------- |
| Korbács           | botvég              | zúzó      | elsődleges  |  3 |  1 | +3 |        2 |      0 |    7 | egykezes |  3 |                                    |
| Ostor             | botvég              | zúzó      | elsődleges  |  9 |  7 | +5 |        3 |      0 |    9 | kétkezes |  9 | ⚠️Beszorított                      |
| Ostorkard (Urumi) | vágóél-íves-átlagos | vágó-íves | elsődleges  |  9 |  7 | +7 |       99 |      0 |   10 | kétkezes |  9 | ⚠️Önsebzés-kockázat; ⚠️Beszorított |
