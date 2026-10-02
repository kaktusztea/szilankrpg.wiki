> ⚠️ **AUTOMATIKUSAN GENERÁLT OLDAL — kézzel NE szerkeszd.**
>
> Generálva: `2026-09-27` · Forrás: `data/sources/fegyverek/*.yaml`

Előállító parancs (`szilank.code` repóból):

```
python3 code/balance/fegyvergenerator_fegyverlista.py > STUDY.fegyvergenerator_v2_fegyverlista.md
```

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
- **· FP** (a `Jelleg` mellett): puha ütőfelület (pl. ököl) — FP-sebzést okoz ÉP helyett. SFÉ az FP-t is csökkenti; a sebzésből minden 5. pont ÉP, a többi FP.
- **Fh** = Fegyverhossz kategória. **Seb.** = Sebesség (magasabb = lassabb).
- **FSZ** = Felszerelés pont ([md/010_03_06](https://github.com/kaktusztea/szilankrpg/blob/master/md/010_03_06_felszereles.md), [md/068_01_13](https://github.com/kaktusztea/szilankrpg/blob/master/md/068_01_09_fegyver_mozgasgatlo_hatasa.md)): a fegyver forgatás-kategóriájából levezetett terhelés (`0` egykezes, `1` másfélkezes, `2` kétkezes) — a "súly" tengely NEM számít bele. A **Felszerelés keret** (`2 + Erő`) fölötti túlcsordulás pontonként `1 Felszerelés MGT` (`-1 TÉ`, `-1 Harckeret`).
- **Erőlimit** = Erőbónusz limit: a sebzésbe (SP) fordítható Erő felső plafonja; `99` = nincs plafon (egyedi per-fegyver érték, `064_02_06`).
- **Beszorítható** = Beszorított(2) tag (kat. 7 és 9, hosszú fegyver): ha az ellenfél bejut, `TÉ:0` ÉS `VÉ:0` (szituációs harci helyzet, nem a bázisérték). Kat. 12 NEM.
- **Extrák** (külön oszlop, `extrak.yaml`): a bázisra jövő, feltételhez kötött hatások NEVE, `;` jellel elválasztva (saját + a fegyverhossz-kategória örökölt); a **Különleges felkészítés** (KF) kiképzés-függő bónusz. A tábla a **felkészítetlen** bázist mutatja; ezek szituációsan jönnek rá.
- **Megj.**: szabad szöveges mechanika-jegyzet (a strukturált hatások az Extrák oszlopban vannak).
- **(spec)** = egyedi mechanika, amit a generátor nem modellez (szöveges szabály az éles anyagban).

## Scope

Tartalmazza: közelharci (tőr-osztály), kardvívó, lándzsavívó, romboló, ostorharc mainstream fegyverek.
Kihagyva (más alrendszer / egyedi mechanika): hárítófegyverek, Garott, Méregfog, Béltépő, Kopja (lovas), pajzsok, hajító- és lőfegyverek.

---

### Közelharci

| Fegyver                 | Mód (Aktor)          | Jelleg       | Sebzéstípus | TÉ | VÉ | SP | Erőlimit | Átütés | Seb. | Forgatás | Fh | FSZ | Extrák                                                                                    | Megj.                                                                             |
| ----------------------- | -------------------- | ------------ | ----------- | -: | -: | -: | -------: | -----: | ---: | -------- | -: | --: | ----------------------------------------------------------------------------------------- | --------------------------------------------------------------------------------- |
| Dzsambia                | vágóél-íves-rövid    | vágó-íves    | elsődleges  |  2 |  2 | +2 |        0 |      0 |    5 | egykezes |  1 |   0 | Övön hordható                                                                             |                                                                                   |
|                         | pengehegy-apró       | szúró        | másodlagos  |  2 |  2 | +2 |        0 |      0 |    5 | egykezes |  1 |   0 |                                                                                           |                                                                                   |
| Kés                     | vágóél-íves-rövid    | vágó-íves    | elsődleges  |  1 |  1 | +1 |        2 |      0 |    5 | egykezes |  0 |   0 | Övön hordható                                                                             |                                                                                   |
|                         | pengehegy-apró       | szúró        | másodlagos  |  1 |  1 | +1 |        2 |      0 |    5 | egykezes |  0 |   0 |                                                                                           |                                                                                   |
| Kő                      | buzogányfej-tompa    | zúzó         | elsődleges  |  0 | -2 | -2 |       99 |      0 |    5 | egykezes |  0 |   0 | Övön hordható                                                                             |                                                                                   |
| Kriszkés                | pengehegy-apró       | szúró        | elsődleges  |  2 |  2 | +2 |        2 |      0 |    6 | egykezes |  1 |   0 | Övön hordható                                                                             |                                                                                   |
|                         | vágóél-egyenes-rövid | vágó-egyenes | másodlagos  |  3 |  3 | +2 |        2 |      0 |    6 | egykezes |  1 |   0 |                                                                                           |                                                                                   |
| Béltépő                 | vágóél-íves-rövid    | vágó-íves    | elsődleges  |  2 |  2 | +3 |        0 |      0 |    6 | egykezes |  1 |   0 | Páncéltalant jobban sebez; Pocsék védekező (páncélos ellen); Beakad (~50%); Övön hordható |                                                                                   |
| Levéltőr                | pengehegy-apró       | szúró        | elsődleges  |  2 |  2 | +2 |        2 |      0 |    6 | egykezes |  1 |   0 | Övön hordható                                                                             |                                                                                   |
|                         | vágóél-egyenes-rövid | vágó-egyenes | másodlagos  |  3 |  3 | +2 |        2 |      0 |    6 | egykezes |  1 |   0 |                                                                                           |                                                                                   |
| Pugoss                  | pengehegy-tőr        | szúró        | elsődleges  |  3 |  3 | +4 |        3 |      0 |    6 | egykezes |  2 |   0 | Különleges felkészítés; Övön hordható                                                     |                                                                                   |
|                         | vágóél-egyenes-rövid | vágó-egyenes | másodlagos  |  4 |  4 | +3 |        3 |      0 |    6 | egykezes |  2 |   0 |                                                                                           |                                                                                   |
| Puszta kéz              | ököl                 | zúzó · FP    | elsődleges  | -3 | -3 | -5 |       99 |      0 |    5 | egykezes |  0 |   0 | Övön hordható                                                                             |                                                                                   |
| Puszta kéz, belharcban  | ököl-belharc         | zúzó · FP    | elsődleges  |  0 |  0 | +0 |       99 |      0 |    5 | egykezes |  0 |   0 | Övön hordható                                                                             | Belharci helyzet: a fegyvertelen büntetés nullázódik.                             |
| Vasököl / páncélkesztyű | vasököl              | zúzó         | elsődleges  | -1 | -2 | +0 |        5 |      0 |    5 | egykezes |  0 |   0 | Övön hordható                                                                             |                                                                                   |
| Markolatgomb            | vasököl              | zúzó         | elsődleges  | -1 | -2 | +0 |        5 |      0 |    5 | egykezes |  0 |   0 | Övön hordható                                                                             | A kard markolatgombjával ütés. Ugyanazok az értékei, mint a Vasökölnek.           |
| Ramiera                 | pengehegy-tőr        | szúró        | elsődleges  |  3 |  3 | +4 |        3 |      0 |    6 | egykezes |  2 |   0 | Különleges felkészítés; Övön hordható                                                     |                                                                                   |
|                         | vágóél-egyenes-rövid | vágó-egyenes | másodlagos  |  4 |  4 | +3 |        3 |      0 |    6 | egykezes |  2 |   0 |                                                                                           |                                                                                   |
| Tőr                     | vágóél-egyenes-rövid | vágó-egyenes | elsődleges  |  3 |  3 | +2 |       99 |      0 |    6 | egykezes |  1 |   0 | Övön hordható                                                                             |                                                                                   |
|                         | pengehegy-tőr        | szúró        | másodlagos  |  2 |  2 | +3 |       99 |      0 |    6 | egykezes |  1 |   0 |                                                                                           |                                                                                   |
| Méregfog                | vágóél-egyenes-rövid | vágó-egyenes | elsődleges  |  3 |  3 | +2 |       99 |      0 |    6 | egykezes |  1 |   0 | Övön hordható                                                                             | Sebzéskor a tárolt mérget befecskendezi. Ár: 5x szorzó (méreg-tartó mechanizmus). |
|                         | pengehegy-tőr        | szúró        | másodlagos  |  2 |  2 | +3 |       99 |      0 |    6 | egykezes |  1 |   0 |                                                                                           |                                                                                   |
| Tőr, ököl               | pengehegy-rejtett    | szúró        | elsődleges  |  0 | -3 | +0 |        2 |      0 |    5 | egykezes |  0 |   0 | Övön hordható                                                                             | Tenyérbe rejtett ököltőr.                                                         |
| Tőr, kígyó              | pengehegy-apró       | szúró        | elsődleges  |  2 |  2 | +2 |        1 |      0 |    6 | egykezes |  1 |   0 | Övön hordható                                                                             |                                                                                   |
|                         | vágóél-egyenes-rövid | vágó-egyenes | másodlagos  |  3 |  3 | +2 |        1 |      0 |    6 | egykezes |  1 |   0 |                                                                                           |                                                                                   |
| Tőr, páncélszúró        | pengehegy-tőr        | szúró        | elsődleges  |  3 |  3 | +4 |        5 |      0 |    6 | egykezes |  2 |   0 | Belharcban rések közt beszúr; Övön hordható                                               |                                                                                   |
| Tőr, Slan               | pengehegy-tőr        | szúró        | elsődleges  |  4 |  4 | +6 |        2 |      0 |    6 | egykezes |  2 |   0 | Különleges felkészítés; Övön hordható                                                     |                                                                                   |
|                         | vágóél-egyenes-rövid | vágó-egyenes | másodlagos  |  5 |  5 | +5 |        2 |      0 |    6 | egykezes |  2 |   0 |                                                                                           |                                                                                   |

### Kardvívó

| Fegyver                   | Mód (Aktor)            | Jelleg       | Sebzéstípus | TÉ | VÉ |  SP | Erőlimit | Átütés | Seb. | Forgatás            | Fh | FSZ | Extrák                                                           | Megj. |
| ------------------------- | ---------------------- | ------------ | ----------- | -: | -: | --: | -------: | -----: | ---: | ------------------- | -: | --: | ---------------------------------------------------------------- | ----- |
| Kard, dzsenn szablya      | vágóél-íves-átlagos    | vágó-íves    | elsődleges  |  4 |  4 |  +6 |       99 |      0 |    8 | egykezes            |  3 |   0 |                                                                  |       |
|                           | pengehegy-kard         | szúró        | másodlagos  |  4 |  4 |  +6 |       99 |      1 |    7 | egykezes            |  3 |   0 |                                                                  |       |
| Kard, emrelin             | vágóél-egyenes-átlagos | vágó-egyenes | elsődleges  |  6 |  6 |  +5 |       99 |      0 |    7 | egykezes            |  3 |   0 |                                                                  |       |
|                           | pengehegy-kard         | szúró        | másodlagos  |  4 |  4 |  +6 |       99 |      1 |    7 | egykezes            |  3 |   0 |                                                                  |       |
| Kard, handzsár            | vágóél-íves-átlagos    | vágó-íves    | elsődleges  |  4 |  4 |  +7 |       99 |      0 |    9 | egykezes            |  3 |   0 |                                                                  |       |
| Kard, hiequar             | pengehegy-kard         | szúró        | elsődleges  |  4 |  4 |  +6 |        3 |      1 |    7 | egykezes            |  3 |   0 |                                                                  | elf   |
|                           | vágóél-egyenes-átlagos | vágó-egyenes | másodlagos  |  6 |  6 |  +5 |        3 |      0 |    7 | egykezes            |  3 |   0 |                                                                  |       |
| Kard, hosszú              | vágóél-egyenes-átlagos | vágó-egyenes | elsődleges  |  6 |  6 |  +5 |       99 |      0 |    7 | egykezes            |  3 |   0 |                                                                  |       |
|                           | pengehegy-kard         | szúró        | másodlagos  |  4 |  4 |  +6 |       99 |      1 |    7 | egykezes            |  3 |   0 |                                                                  |       |
| Kard, jatagán             | vágóél-íves-rövid      | vágó-íves    | elsődleges  |  3 |  3 |  +4 |        3 |      0 |    6 | egykezes            |  2 |   0 | Övön hordható                                                    |       |
|                           | pengehegy-tőr          | szúró        | másodlagos  |  3 |  3 |  +4 |        3 |      0 |    6 | egykezes            |  2 |   0 |                                                                  |       |
| Kard, kétkezes            | vágóél-egyenes-nagy    | vágó-egyenes | elsődleges  | 10 | 10 |  +9 |       99 |      0 |    9 | kétkezes            |  7 |   2 | Beszorítható; Felszerelés: 2; Akadály: 2                         |       |
|                           | pengehegy-kard         | szúró        | másodlagos  |  8 |  8 |  +8 |       99 |      1 |    9 | kétkezes            |  7 |   2 |                                                                  |       |
| Kard, khossas             | vágóél-egyenes-átlagos | vágó-egyenes | elsődleges  |  6 |  6 |  +5 |        3 |      0 |    7 | egykezes            |  3 |   0 |                                                                  | elf   |
|                           | pengehegy-kard         | szúró        | másodlagos  |  4 |  4 |  +6 |        3 |      1 |    7 | egykezes            |  3 |   0 |                                                                  |       |
| Kard, kígyó               | vágóél-íves-átlagos    | vágó-íves    | elsődleges  |  4 |  4 |  +6 |        1 |      0 |    8 | egykezes            |  3 |   0 |                                                                  |       |
|                           | pengehegy-kard         | szúró        | másodlagos  |  4 |  4 |  +6 |        1 |      1 |    7 | egykezes            |  3 |   0 |                                                                  |       |
| Kard, lovag               | vágóél-egyenes-átlagos | vágó-egyenes | elsődleges  |  6 |  6 |  +6 |       99 |      0 |    8 | egykezes            |  3 |   0 |                                                                  |       |
|                           | pengehegy-kard         | szúró        | másodlagos  |  4 |  4 |  +6 |       99 |      1 |    8 | egykezes            |  3 |   0 |                                                                  |       |
| Kard, másfélkezes         | vágóél-egyenes-átlagos | vágó-egyenes | elsődleges  |  8 |  8 |  +6 |       99 |      0 |    7 | másfélkezes         |  5 |   1 | Felszerelés: 1                                                   |       |
|                           | pengehegy-kard         | szúró        | másodlagos  |  6 |  6 |  +7 |       99 |      1 |    7 | másfélkezes         |  5 |   1 |                                                                  |       |
|                           | vágóél-egyenes-átlagos | vágó-egyenes | elsődleges  |  6 |  6 |  +6 |        2 |      0 |    7 | másfélkezes · 1 kéz |  5 |   1 |                                                                  |       |
|                           | pengehegy-kard         | szúró        | másodlagos  |  4 |  4 |  +7 |        2 |      0 |    7 | másfélkezes · 1 kéz |  5 |   1 |                                                                  |       |
| Kard, mesterkard          | vágóél-egyenes-átlagos | vágó-egyenes | elsődleges  |  8 |  8 |  +7 |       99 |      0 |    8 | másfélkezes         |  5 |   1 | Felszerelés: 1                                                   |       |
|                           | pengehegy-kard         | szúró        | másodlagos  |  6 |  6 |  +7 |       99 |      1 |    8 | másfélkezes         |  5 |   1 |                                                                  |       |
|                           | vágóél-egyenes-átlagos | vágó-egyenes | elsődleges  |  6 |  6 |  +7 |        2 |      0 |    8 | másfélkezes · 1 kéz |  5 |   1 |                                                                  |       |
|                           | pengehegy-kard         | szúró        | másodlagos  |  4 |  4 |  +7 |        2 |      0 |    8 | másfélkezes · 1 kéz |  5 |   1 |                                                                  |       |
| Kard, predoci egyeneskard | vágóél-egyenes-átlagos | vágó-egyenes | elsődleges  |  6 |  6 |  +5 |       99 |      0 |    7 | egykezes            |  3 |   0 |                                                                  |       |
|                           | pengehegy-kard         | szúró        | másodlagos  |  4 |  4 |  +6 |       99 |      1 |    7 | egykezes            |  3 |   0 |                                                                  |       |
| Kard, rapír               | pengehegy-kard         | szúró        | elsődleges  |  4 |  4 |  +6 |        3 |      1 |    7 | egykezes            |  3 |   0 |                                                                  |       |
|                           | vágóél-egyenes-átlagos | vágó-egyenes | másodlagos  |  6 |  6 |  +5 |        3 |      0 |    7 | egykezes            |  3 |   0 |                                                                  |       |
| Kard, rövid               | vágóél-egyenes-rövid   | vágó-egyenes | elsődleges  |  4 |  4 |  +3 |        2 |      0 |    6 | egykezes            |  2 |   0 | Övön hordható                                                    |       |
|                           | pengehegy-tőr          | szúró        | másodlagos  |  3 |  3 |  +4 |        2 |      0 |    6 | egykezes            |  2 |   0 |                                                                  |       |
| Kard, Slan                | vágóél-íves-átlagos    | vágó-íves    | elsődleges  |  7 |  7 | +10 |       99 |      0 |    7 | másfélkezes         |  5 |   1 | Különleges felkészítés; Felszerelés: 1                           |       |
|                           | pengehegy-kard         | szúró        | másodlagos  |  7 |  7 | +10 |       99 |      1 |    6 | másfélkezes         |  5 |   1 |                                                                  |       |
|                           | vágóél-íves-átlagos    | vágó-íves    | elsődleges  |  5 |  5 | +10 |        2 |      0 |    7 | másfélkezes · 1 kéz |  5 |   1 |                                                                  |       |
|                           | pengehegy-kard         | szúró        | másodlagos  |  5 |  5 | +10 |        2 |      0 |    6 | másfélkezes · 1 kéz |  5 |   1 |                                                                  |       |
| Kard, Slan csatakard      | vágóél-íves-nagy       | vágó-íves    | elsődleges  | 10 | 10 | +13 |       99 |      0 |    8 | kétkezes            |  7 |   2 | Különleges felkészítés; Beszorítható; Felszerelés: 2; Akadály: 1 |       |
|                           | pengehegy-kard         | szúró        | másodlagos  | 10 | 10 | +12 |       99 |      1 |    7 | kétkezes            |  7 |   2 |                                                                  |       |
| Kard, Slan rövid          | vágóél-íves-rövid      | vágó-íves    | elsődleges  |  4 |  4 |  +6 |        3 |      0 |    6 | egykezes            |  2 |   0 | Különleges felkészítés; Övön hordható                            |       |
|                           | pengehegy-tőr          | szúró        | másodlagos  |  4 |  4 |  +6 |        3 |      0 |    6 | egykezes            |  2 |   0 |                                                                  |       |
| Kard, szablya             | vágóél-íves-átlagos    | vágó-íves    | elsődleges  |  4 |  4 |  +6 |        4 |      0 |    8 | egykezes            |  3 |   0 |                                                                  |       |
|                           | pengehegy-kard         | szúró        | másodlagos  |  4 |  4 |  +6 |        4 |      1 |    7 | egykezes            |  3 |   0 |                                                                  |       |
| Mara-sequor               | vágóél-íves-átlagos    | vágó-íves    | elsődleges  |  8 |  8 | +11 |       99 |      0 |    7 | másfélkezes         |  5 |   1 | Különleges felkészítés; Felszerelés: 1                           |       |
|                           | vágóél-íves-átlagos    | vágó-íves    | elsődleges  |  6 |  6 | +11 |        2 |      0 |    7 | másfélkezes · 1 kéz |  5 |   1 |                                                                  |       |
| Meneth                    | vágóél-íves-rövid      | vágó-íves    | elsődleges  |  3 |  3 |  +4 |       99 |      0 |    6 | egykezes            |  2 |   0 | Páncéltalant jobban sebez; SFÉ dupla ellene; Övön hordható       |       |
| Sequor                    | vágóél-íves-rövid      | vágó-íves    | elsődleges  |  3 |  3 |  +4 |        3 |      0 |    6 | egykezes            |  2 |   0 | Övön hordható                                                    |       |
|                           | pengehegy-tőr          | szúró        | másodlagos  |  3 |  3 |  +4 |        3 |      0 |    6 | egykezes            |  2 |   0 |                                                                  |       |
| Tőrkard                   | pengehegy-kard         | szúró        | elsődleges  |  4 |  4 |  +6 |        1 |      1 |    7 | egykezes            |  3 |   0 | Pontos; Lefegyverezhetőbb; Zúzó fegyver ellen rosszabb           |       |
|                           | vágóél-egyenes-átlagos | vágó-egyenes | másodlagos  |  6 |  6 |  +5 |        1 |      0 |    7 | egykezes            |  3 |   0 |                                                                  |       |
| Vívóbot                   | botvég                 | zúzó         | elsődleges  |  3 |  3 |  +3 |        1 |      0 |    6 | egykezes            |  3 |   0 | Fanyél fegyvertörése könnyebb                                    |       |

### Lándzsavívó

| Fegyver                | Mód (Aktor)               | Jelleg    | Sebzéstípus | TÉ | VÉ |  SP | Erőlimit | Átütés | Seb. | Forgatás            | Fh | FSZ | Extrák                                                                  | Megj. |
| ---------------------- | ------------------------- | --------- | ----------- | -: | -: | --: | -------: | -----: | ---: | ------------------- | -: | --: | ----------------------------------------------------------------------- | ----- |
| Alabárd                | vágóél-íves-nagy          | vágó-íves | elsődleges  |  8 | 10 | +10 |       99 |      0 |   12 | kétkezes            |  9 |   2 | Beszorítható; Fanyél fegyvertörése könnyebb; Felszerelés: 2; Akadály: 2 |       |
|                        | lándzsahegy-rövid-átlagos | szúró     | másodlagos  |  8 | 10 |  +9 |       99 |      2 |   11 | kétkezes            |  9 |   2 |                                                                         |       |
|                        | buzogányfej-tompa         | zúzó      | másodlagos  |  8 |  8 |  +9 |       99 |      0 |   11 | kétkezes            |  9 |   2 |                                                                         |       |
| Bot, hosszú            | botvég                    | zúzó      | elsődleges  |  7 |  7 |  +5 |        2 |      0 |    7 | kétkezes            |  7 |   2 | Beszorítható; Fanyél fegyvertörése könnyebb; Felszerelés: 2; Akadály: 1 |       |
| Lándzsa, átlagos       | lándzsahegy-rövid-átlagos | szúró     | elsődleges  | 10 | 10 |  +9 |       99 |      2 |    9 | kétkezes            |  9 |   2 | Beszorítható; Fanyél fegyvertörése könnyebb; Felszerelés: 2; Akadály: 1 |       |
| Lándzsa, keskeny hegyű | lándzsahegy-rövid-keskeny | szúró     | elsődleges  | 10 | 10 |  +8 |       99 |      4 |    9 | kétkezes            |  9 |   2 | Beszorítható; Fanyél fegyvertörése könnyebb; Felszerelés: 2; Akadály: 1 |       |
| Lándzsa, széles hegyű  | lándzsahegy-rövid-széles  | szúró     | elsődleges  | 10 | 10 | +10 |       99 |      0 |    9 | kétkezes            |  9 |   2 | Beszorítható; Fanyél fegyvertörése könnyebb; Felszerelés: 2; Akadály: 1 |       |
| Pika, keskeny hegyű    | lándzsahegy-rövid-keskeny | szúró     | elsődleges  | 13 | 13 |  +8 |        3 |      4 |   10 | kétkezes            | 12 |   2 | Fanyél fegyvertörése könnyebb; Felszerelés: 2; Akadály: 2               |       |
| Pika, széles hegyű     | lándzsahegy-rövid-széles  | szúró     | elsődleges  | 13 | 13 | +10 |        3 |      0 |   10 | kétkezes            | 12 |   2 | Fanyél fegyvertörése könnyebb; Felszerelés: 2; Akadály: 2               |       |
| Szigony, egykezes      | lándzsahegy-tőrhossz      | szúró     | elsődleges  |  5 |  5 |  +8 |        3 |      0 |    7 | másfélkezes         |  5 |   1 | Fanyél fegyvertörése könnyebb; Felszerelés: 1                           |       |
|                        | lándzsahegy-tőrhossz      | szúró     | elsődleges  |  3 |  3 |  +8 |        2 |      0 |    7 | másfélkezes · 1 kéz |  5 |   1 |                                                                         |       |
| Szigony, kétkezes      | lándzsahegy-rövid-átlagos | szúró     | elsődleges  |  9 |  9 |  +8 |       99 |      2 |    9 | kétkezes            |  9 |   2 | Beszorítható; Fanyél fegyvertörése könnyebb; Felszerelés: 2; Akadály: 1 |       |

### Romboló

| Fegyver             | Mód (Aktor)               | Jelleg    | Sebzéstípus | TÉ | VÉ | SP | Erőlimit | Átütés | Seb. | Forgatás            | Fh | FSZ | Extrák                                       | Megj. |
| ------------------- | ------------------------- | --------- | ----------- | -: | -: | -: | -------: | -----: | ---: | ------------------- | -: | --: | -------------------------------------------- | ----- |
| Balta               | vágóél-íves-rövid         | vágó-íves | elsődleges  |  2 |  2 | +4 |       99 |      0 |    7 | egykezes            |  2 |   0 | Övön hordható                                |       |
| Bot, furkós         | botvég                    | zúzó      | elsődleges  |  3 |  3 | +3 |        2 |      0 |    6 | egykezes            |  3 |   0 | Fanyél fegyvertörése könnyebb                |       |
| Bot, rövid          | botvég                    | zúzó      | elsődleges  |  2 |  2 | +1 |        0 |      0 |    4 | egykezes            |  2 |   0 | Fanyél fegyvertörése könnyebb; Övön hordható |       |
| Buzogány, egykezes  | buzogányfej-tompa         | zúzó      | elsődleges  |  3 |  1 | +6 |        4 |      0 |    8 | egykezes            |  3 |   0 |                                              |       |
| Buzogány, kétkezes  | buzogányfej-tompa         | zúzó      | elsődleges  |  7 |  5 | +9 |       99 |      0 |   10 | kétkezes            |  7 |   2 | Beszorítható; Felszerelés: 2; Akadály: 1     |       |
| Buzogány, láncos    | buzogányfej-tompa         | zúzó      | elsődleges  |  3 |  1 | +6 |       99 |      0 |    8 | egykezes            |  3 |   0 | Láncos: pajzs VÉ felezés                     |       |
| Buzogány, shadleki  | buzogányfej-szöges        | zúzó      | elsődleges  |  3 |  0 | +5 |       99 |      2 |    8 | egykezes            |  3 |   0 |                                              |       |
| Buzogány, tollas    | buzogányfej-szöges        | zúzó      | elsődleges  |  2 | -1 | +3 |        4 |      2 |    6 | egykezes            |  2 |   0 | Övön hordható                                |       |
| Csatabárd, egykezes | vágóél-íves-átlagos       | vágó-íves | elsődleges  |  2 |  2 | +4 |        4 |      1 |    8 | egykezes            |  2 |   0 | Övön hordható                                |       |
| Csatabárd, kétkezes | vágóél-íves-nagy          | vágó-íves | elsődleges  |  5 |  5 | +7 |       99 |      2 |   10 | másfélkezes         |  5 |   1 | Felszerelés: 1; Akadály: 2                   |       |
|                     | vágóél-íves-nagy          | vágó-íves | elsődleges  |  3 |  3 | +7 |        2 |      0 |   10 | másfélkezes · 1 kéz |  5 |   1 |                                              |       |
| Csatacsákány        | lándzsahegy-rövid-keskeny | szúró     | elsődleges  |  3 |  3 | +5 |       99 |      4 |    7 | egykezes            |  3 |   0 | Beakad (~50%); Akadály: 1                    |       |
| Harci kalapács      | buzogányfej-tompa         | zúzó      | elsődleges  |  7 |  5 | +9 |       99 |      0 |   10 | kétkezes            |  7 |   2 | Beszorítható; Felszerelés: 2; Akadály: 2     |       |

### Ostorharc

| Fegyver   | Mód (Aktor)         | Jelleg    | Sebzéstípus | TÉ | VÉ | SP | Erőlimit | Átütés | Seb. | Forgatás | Fh | FSZ | Extrák                                                                                   | Megj.                  |
| --------- | ------------------- | --------- | ----------- | -: | -: | -: | -------: | -----: | ---: | -------- | -: | --: | ---------------------------------------------------------------------------------------- | ---------------------- |
| Korbács   | botvég              | zúzó      | elsődleges  |  3 |  1 | +3 |        2 |      0 |    7 | egykezes |  3 |   0 | Pajzs megkerülése; Fegyvertörés-immunis                                                  |                        |
| Ostor     | botvég              | zúzó      | elsődleges  |  9 |  7 | +5 |        3 |      0 |    9 | kétkezes |  9 |   2 | Beszorítható; Pajzs megkerülése; Fegyvertörés-immunis; Felszerelés: 2                    |                        |
| Ostorkard | vágóél-íves-átlagos | vágó-íves | elsődleges  |  9 |  7 | +7 |       99 |      0 |   11 | kétkezes |  9 |   2 | Önsebzés-kockázat; Beszorítható; Pajzs megkerülése; Fegyvertörés-immunis; Felszerelés: 2 | Urumi néven is ismert. |
