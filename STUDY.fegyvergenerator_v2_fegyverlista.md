> ⚠️ **AUTOMATIKUSAN GENERÁLT OLDAL — kézzel NE szerkeszd.**
>
> Generálva: `2026-09-24` · Forrás: `data/fegyvergenerator/*.yaml`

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

| Fegyver                 | Mód (Aktor)          | Jelleg       | Sebzéstípus | TÉ | VÉ | SP | Erőlimit | Átütés | Seb. | Forgatás | Fh | Extrák                                                                                    | Megj.                                                                             |
| ----------------------- | -------------------- | ------------ | ----------- | -: | -: | -: | -------: | -----: | ---: | -------- | -: | ----------------------------------------------------------------------------------------- | --------------------------------------------------------------------------------- |
| Dzsambia                | vágóél-íves-rövid    | vágó-íves    | elsődleges  |  2 |  2 | +2 |        0 |      0 |    5 | egykezes |  1 | Övön hordható                                                                             |                                                                                   |
|                         | pengehegy-apró       | szúró        | másodlagos  |  2 |  2 | +2 |        0 |      0 |    5 | egykezes |  1 |                                                                                           |                                                                                   |
| Kés                     | vágóél-íves-rövid    | vágó-íves    | elsődleges  |  1 |  1 | +1 |        2 |      0 |    5 | egykezes |  0 | Övön hordható                                                                             |                                                                                   |
|                         | pengehegy-apró       | szúró        | másodlagos  |  1 |  1 | +1 |        2 |      0 |    5 | egykezes |  0 |                                                                                           |                                                                                   |
| Kő                      | buzogányfej-tompa    | zúzó         | elsődleges  |  0 | -2 | -2 |       99 |      0 |    5 | egykezes |  0 | Övön hordható                                                                             |                                                                                   |
| Kriszkés                | pengehegy-apró       | szúró        | elsődleges  |  2 |  2 | +2 |        2 |      0 |    6 | egykezes |  1 | Övön hordható                                                                             |                                                                                   |
|                         | vágóél-egyenes-rövid | vágó-egyenes | másodlagos  |  3 |  3 | +2 |        2 |      0 |    6 | egykezes |  1 |                                                                                           |                                                                                   |
| Béltépő                 | vágóél-íves-rövid    | vágó-íves    | elsődleges  |  2 |  2 | +3 |        0 |      0 |    6 | egykezes |  1 | Páncéltalant jobban sebez; Pocsék védekező (páncélos ellen); Beakad (~50%); Övön hordható |                                                                                   |
| Levéltőr                | pengehegy-apró       | szúró        | elsődleges  |  2 |  2 | +2 |        2 |      0 |    6 | egykezes |  1 | Övön hordható                                                                             |                                                                                   |
|                         | vágóél-egyenes-rövid | vágó-egyenes | másodlagos  |  3 |  3 | +2 |        2 |      0 |    6 | egykezes |  1 |                                                                                           |                                                                                   |
| Pugoss                  | pengehegy-tőr        | szúró        | elsődleges  |  3 |  3 | +4 |        3 |      0 |    6 | egykezes |  2 | Különleges felkészítés; Övön hordható                                                     |                                                                                   |
|                         | vágóél-egyenes-rövid | vágó-egyenes | másodlagos  |  4 |  4 | +3 |        3 |      0 |    6 | egykezes |  2 |                                                                                           |                                                                                   |
| Puszta kéz              | ököl                 | zúzó · FP    | elsődleges  | -3 | -3 | -5 |       99 |      0 |    5 | egykezes |  0 | Övön hordható                                                                             |                                                                                   |
| Puszta kéz, belharcban  | ököl-belharc         | zúzó · FP    | elsődleges  |  0 |  0 | +0 |       99 |      0 |    5 | egykezes |  0 | Övön hordható                                                                             | Belharci helyzet: a fegyvertelen büntetés nullázódik.                             |
| Vasököl / páncélkesztyű | vasököl              | zúzó         | elsődleges  | -1 | -2 | +0 |        5 |      0 |    5 | egykezes |  0 | Övön hordható                                                                             |                                                                                   |
| Markolatgomb            | vasököl              | zúzó         | elsődleges  | -1 | -2 | +0 |        5 |      0 |    5 | egykezes |  0 | Övön hordható                                                                             | A kard markolatgombjával ütés. Ugyanazok az értékei, mint a Vasökölnek.           |
| Ramiera                 | pengehegy-tőr        | szúró        | elsődleges  |  3 |  3 | +4 |        3 |      0 |    6 | egykezes |  2 | Különleges felkészítés; Övön hordható                                                     |                                                                                   |
|                         | vágóél-egyenes-rövid | vágó-egyenes | másodlagos  |  4 |  4 | +3 |        3 |      0 |    6 | egykezes |  2 |                                                                                           |                                                                                   |
| Tőr                     | vágóél-egyenes-rövid | vágó-egyenes | elsődleges  |  3 |  3 | +2 |       99 |      0 |    6 | egykezes |  1 | Övön hordható                                                                             |                                                                                   |
|                         | pengehegy-tőr        | szúró        | másodlagos  |  2 |  2 | +3 |       99 |      0 |    6 | egykezes |  1 |                                                                                           |                                                                                   |
| Méregfog                | vágóél-egyenes-rövid | vágó-egyenes | elsődleges  |  3 |  3 | +2 |       99 |      0 |    6 | egykezes |  1 | Övön hordható                                                                             | Sebzéskor a tárolt mérget befecskendezi. Ár: 5x szorzó (méreg-tartó mechanizmus). |
|                         | pengehegy-tőr        | szúró        | másodlagos  |  2 |  2 | +3 |       99 |      0 |    6 | egykezes |  1 |                                                                                           |                                                                                   |
| Tőr, ököl               | pengehegy-rejtett    | szúró        | elsődleges  |  0 | -3 | +0 |        2 |      0 |    5 | egykezes |  0 | Övön hordható                                                                             | Tenyérbe rejtett ököltőr.                                                         |
| Tőr, kígyó              | pengehegy-apró       | szúró        | elsődleges  |  2 |  2 | +2 |        1 |      0 |    6 | egykezes |  1 | Övön hordható                                                                             |                                                                                   |
|                         | vágóél-egyenes-rövid | vágó-egyenes | másodlagos  |  3 |  3 | +2 |        1 |      0 |    6 | egykezes |  1 |                                                                                           |                                                                                   |
| Tőr, páncélszúró        | pengehegy-tőr        | szúró        | elsődleges  |  3 |  3 | +4 |        5 |      0 |    6 | egykezes |  2 | Belharcban rések közt beszúr; Övön hordható                                               |                                                                                   |
| Tőr, Slan               | pengehegy-tőr        | szúró        | elsődleges  |  4 |  4 | +6 |        2 |      0 |    6 | egykezes |  2 | Különleges felkészítés; Övön hordható                                                     |                                                                                   |
|                         | vágóél-egyenes-rövid | vágó-egyenes | másodlagos  |  5 |  5 | +5 |        2 |      0 |    6 | egykezes |  2 |                                                                                           |                                                                                   |

### Kardvívó

| Fegyver                   | Mód (Aktor)            | Jelleg       | Sebzéstípus | TÉ | VÉ |  SP | Erőlimit | Átütés | Seb. | Forgatás            | Fh | Extrák                                                       | Megj. |
| ------------------------- | ---------------------- | ------------ | ----------- | -: | -: | --: | -------: | -----: | ---: | ------------------- | -: | ------------------------------------------------------------ | ----- |
| Kard, dzsenn szablya      | vágóél-íves-átlagos    | vágó-íves    | elsődleges  |  4 |  4 |  +6 |       99 |      0 |    8 | egykezes            |  3 |                                                              |       |
|                           | pengehegy-kard         | szúró        | másodlagos  |  4 |  4 |  +6 |       99 |      1 |    7 | egykezes            |  3 |                                                              |       |
| Kard, emrelin             | vágóél-egyenes-átlagos | vágó-egyenes | elsődleges  |  6 |  6 |  +5 |       99 |      0 |    7 | egykezes            |  3 |                                                              |       |
|                           | pengehegy-kard         | szúró        | másodlagos  |  4 |  4 |  +6 |       99 |      1 |    7 | egykezes            |  3 |                                                              |       |
| Kard, handzsár            | vágóél-íves-átlagos    | vágó-íves    | elsődleges  |  4 |  4 |  +7 |       99 |      0 |    9 | egykezes            |  3 |                                                              |       |
| Kard, hiequar             | pengehegy-kard         | szúró        | elsődleges  |  4 |  4 |  +6 |        3 |      1 |    7 | egykezes            |  3 |                                                              | elf   |
|                           | vágóél-egyenes-átlagos | vágó-egyenes | másodlagos  |  6 |  6 |  +5 |        3 |      0 |    7 | egykezes            |  3 |                                                              |       |
| Kard, hosszú              | vágóél-egyenes-átlagos | vágó-egyenes | elsődleges  |  6 |  6 |  +5 |       99 |      0 |    7 | egykezes            |  3 |                                                              |       |
|                           | pengehegy-kard         | szúró        | másodlagos  |  4 |  4 |  +6 |       99 |      1 |    7 | egykezes            |  3 |                                                              |       |
| Kard, jatagán             | vágóél-íves-rövid      | vágó-íves    | elsődleges  |  3 |  3 |  +4 |        3 |      0 |    6 | egykezes            |  2 | Övön hordható                                                |       |
|                           | pengehegy-tőr          | szúró        | másodlagos  |  3 |  3 |  +4 |        3 |      0 |    6 | egykezes            |  2 |                                                              |       |
| Kard, kétkezes            | vágóél-egyenes-nagy    | vágó-egyenes | elsődleges  | 10 | 10 |  +9 |       99 |      0 |    9 | kétkezes            |  7 | Beszorítható; Akadály (utazásnál): 2                         |       |
|                           | pengehegy-kard         | szúró        | másodlagos  |  8 |  8 |  +8 |       99 |      1 |    9 | kétkezes            |  7 |                                                              |       |
| Kard, khossas             | vágóél-egyenes-átlagos | vágó-egyenes | elsődleges  |  6 |  6 |  +5 |        3 |      0 |    7 | egykezes            |  3 |                                                              | elf   |
|                           | pengehegy-kard         | szúró        | másodlagos  |  4 |  4 |  +6 |        3 |      1 |    7 | egykezes            |  3 |                                                              |       |
| Kard, kígyó               | vágóél-íves-átlagos    | vágó-íves    | elsődleges  |  4 |  4 |  +6 |        1 |      0 |    8 | egykezes            |  3 |                                                              |       |
|                           | pengehegy-kard         | szúró        | másodlagos  |  4 |  4 |  +6 |        1 |      1 |    7 | egykezes            |  3 |                                                              |       |
| Kard, lovag               | vágóél-egyenes-átlagos | vágó-egyenes | elsődleges  |  6 |  6 |  +6 |       99 |      0 |    8 | egykezes            |  3 |                                                              |       |
|                           | pengehegy-kard         | szúró        | másodlagos  |  4 |  4 |  +6 |       99 |      1 |    8 | egykezes            |  3 |                                                              |       |
| Kard, másfélkezes         | vágóél-egyenes-átlagos | vágó-egyenes | elsődleges  |  8 |  8 |  +6 |       99 |      0 |    7 | másfélkezes         |  5 |                                                              |       |
|                           | pengehegy-kard         | szúró        | másodlagos  |  6 |  6 |  +7 |       99 |      1 |    7 | másfélkezes         |  5 |                                                              |       |
|                           | vágóél-egyenes-átlagos | vágó-egyenes | elsődleges  |  6 |  6 |  +6 |        2 |      0 |    7 | másfélkezes · 1 kéz |  5 |                                                              |       |
|                           | pengehegy-kard         | szúró        | másodlagos  |  4 |  4 |  +7 |        2 |      0 |    7 | másfélkezes · 1 kéz |  5 |                                                              |       |
| Kard, mesterkard          | vágóél-egyenes-átlagos | vágó-egyenes | elsődleges  |  8 |  8 |  +7 |       99 |      0 |    8 | másfélkezes         |  5 |                                                              |       |
|                           | pengehegy-kard         | szúró        | másodlagos  |  6 |  6 |  +7 |       99 |      1 |    8 | másfélkezes         |  5 |                                                              |       |
|                           | vágóél-egyenes-átlagos | vágó-egyenes | elsődleges  |  6 |  6 |  +7 |        2 |      0 |    8 | másfélkezes · 1 kéz |  5 |                                                              |       |
|                           | pengehegy-kard         | szúró        | másodlagos  |  4 |  4 |  +7 |        2 |      0 |    8 | másfélkezes · 1 kéz |  5 |                                                              |       |
| Kard, predoci egyeneskard | vágóél-egyenes-átlagos | vágó-egyenes | elsődleges  |  6 |  6 |  +5 |       99 |      0 |    7 | egykezes            |  3 |                                                              |       |
|                           | pengehegy-kard         | szúró        | másodlagos  |  4 |  4 |  +6 |       99 |      1 |    7 | egykezes            |  3 |                                                              |       |
| Kard, rapír               | pengehegy-kard         | szúró        | elsődleges  |  4 |  4 |  +6 |        3 |      1 |    7 | egykezes            |  3 |                                                              |       |
|                           | vágóél-egyenes-átlagos | vágó-egyenes | másodlagos  |  6 |  6 |  +5 |        3 |      0 |    7 | egykezes            |  3 |                                                              |       |
| Kard, rövid               | vágóél-egyenes-rövid   | vágó-egyenes | elsődleges  |  4 |  4 |  +3 |        2 |      0 |    6 | egykezes            |  2 | Övön hordható                                                |       |
|                           | pengehegy-tőr          | szúró        | másodlagos  |  3 |  3 |  +4 |        2 |      0 |    6 | egykezes            |  2 |                                                              |       |
| Kard, Slan                | vágóél-íves-átlagos    | vágó-íves    | elsődleges  |  7 |  7 | +10 |       99 |      0 |    7 | másfélkezes         |  5 | Különleges felkészítés                                       |       |
|                           | pengehegy-kard         | szúró        | másodlagos  |  7 |  7 | +10 |       99 |      1 |    6 | másfélkezes         |  5 |                                                              |       |
|                           | vágóél-íves-átlagos    | vágó-íves    | elsődleges  |  5 |  5 | +10 |        2 |      0 |    7 | másfélkezes · 1 kéz |  5 |                                                              |       |
|                           | pengehegy-kard         | szúró        | másodlagos  |  5 |  5 | +10 |        2 |      0 |    6 | másfélkezes · 1 kéz |  5 |                                                              |       |
| Kard, Slan csatakard      | vágóél-íves-nagy       | vágó-íves    | elsődleges  | 10 | 10 | +13 |       99 |      0 |    8 | kétkezes            |  7 | Különleges felkészítés; Beszorítható; Akadály (utazásnál): 1 |       |
|                           | pengehegy-kard         | szúró        | másodlagos  | 10 | 10 | +12 |       99 |      1 |    7 | kétkezes            |  7 |                                                              |       |
| Kard, Slan rövid          | vágóél-íves-rövid      | vágó-íves    | elsődleges  |  4 |  4 |  +6 |        3 |      0 |    6 | egykezes            |  2 | Különleges felkészítés; Övön hordható                        |       |
|                           | pengehegy-tőr          | szúró        | másodlagos  |  4 |  4 |  +6 |        3 |      0 |    6 | egykezes            |  2 |                                                              |       |
| Kard, szablya             | vágóél-íves-átlagos    | vágó-íves    | elsődleges  |  4 |  4 |  +6 |        4 |      0 |    8 | egykezes            |  3 |                                                              |       |
|                           | pengehegy-kard         | szúró        | másodlagos  |  4 |  4 |  +6 |        4 |      1 |    7 | egykezes            |  3 |                                                              |       |
| Mara-sequor               | vágóél-íves-átlagos    | vágó-íves    | elsődleges  |  8 |  8 | +11 |       99 |      0 |    7 | másfélkezes         |  5 | Különleges felkészítés                                       |       |
|                           | vágóél-íves-átlagos    | vágó-íves    | elsődleges  |  6 |  6 | +11 |        2 |      0 |    7 | másfélkezes · 1 kéz |  5 |                                                              |       |
| Meneth                    | vágóél-íves-rövid      | vágó-íves    | elsődleges  |  3 |  3 |  +4 |       99 |      0 |    6 | egykezes            |  2 | Páncéltalant jobban sebez; SFÉ dupla ellene; Övön hordható   |       |
| Sequor                    | vágóél-íves-rövid      | vágó-íves    | elsődleges  |  3 |  3 |  +4 |        3 |      0 |    6 | egykezes            |  2 | Övön hordható                                                |       |
|                           | pengehegy-tőr          | szúró        | másodlagos  |  3 |  3 |  +4 |        3 |      0 |    6 | egykezes            |  2 |                                                              |       |
| Tőrkard                   | pengehegy-kard         | szúró        | elsődleges  |  4 |  4 |  +6 |        1 |      1 |    7 | egykezes            |  3 | Pontos; Lefegyverezhetőbb; Zúzó fegyver ellen rosszabb       |       |
|                           | vágóél-egyenes-átlagos | vágó-egyenes | másodlagos  |  6 |  6 |  +5 |        1 |      0 |    7 | egykezes            |  3 |                                                              |       |
| Vívóbot                   | botvég                 | zúzó         | elsődleges  |  3 |  3 |  +3 |        1 |      0 |    6 | egykezes            |  3 | Fanyél fegyvertörése könnyebb                                |       |

### Lándzsavívó

| Fegyver                | Mód (Aktor)               | Jelleg    | Sebzéstípus | TÉ | VÉ |  SP | Erőlimit | Átütés | Seb. | Forgatás            | Fh | Extrák                                                              | Megj. |
| ---------------------- | ------------------------- | --------- | ----------- | -: | -: | --: | -------: | -----: | ---: | ------------------- | -: | ------------------------------------------------------------------- | ----- |
| Alabárd                | vágóél-íves-nagy          | vágó-íves | elsődleges  |  8 | 10 | +10 |       99 |      0 |   12 | kétkezes            |  9 | Beszorítható; Fanyél fegyvertörése könnyebb; Akadály (utazásnál): 2 |       |
|                        | lándzsahegy-rövid-átlagos | szúró     | másodlagos  |  8 | 10 |  +9 |       99 |      2 |   11 | kétkezes            |  9 |                                                                     |       |
|                        | buzogányfej-tompa         | zúzó      | másodlagos  |  8 |  8 |  +9 |       99 |      0 |   11 | kétkezes            |  9 |                                                                     |       |
| Bot, hosszú            | botvég                    | zúzó      | elsődleges  |  7 |  7 |  +5 |        2 |      0 |    7 | kétkezes            |  7 | Beszorítható; Fanyél fegyvertörése könnyebb; Akadály (utazásnál): 1 |       |
| Lándzsa, átlagos       | lándzsahegy-rövid-átlagos | szúró     | elsődleges  | 10 | 10 |  +9 |       99 |      2 |    9 | kétkezes            |  9 | Beszorítható; Fanyél fegyvertörése könnyebb; Akadály (utazásnál): 1 |       |
| Lándzsa, keskeny hegyű | lándzsahegy-rövid-keskeny | szúró     | elsődleges  | 10 | 10 |  +8 |       99 |      4 |    9 | kétkezes            |  9 | Beszorítható; Fanyél fegyvertörése könnyebb; Akadály (utazásnál): 1 |       |
| Lándzsa, széles hegyű  | lándzsahegy-rövid-széles  | szúró     | elsődleges  | 10 | 10 | +10 |       99 |      0 |    9 | kétkezes            |  9 | Beszorítható; Fanyél fegyvertörése könnyebb; Akadály (utazásnál): 1 |       |
| Pika, keskeny hegyű    | lándzsahegy-rövid-keskeny | szúró     | elsődleges  | 13 | 13 |  +8 |        3 |      4 |   10 | kétkezes            | 12 | Fanyél fegyvertörése könnyebb; Akadály (utazásnál): 2               |       |
| Pika, széles hegyű     | lándzsahegy-rövid-széles  | szúró     | elsődleges  | 13 | 13 | +10 |        3 |      0 |   10 | kétkezes            | 12 | Fanyél fegyvertörése könnyebb; Akadály (utazásnál): 2               |       |
| Szigony, egykezes      | lándzsahegy-tőrhossz      | szúró     | elsődleges  |  5 |  5 |  +8 |        3 |      0 |    7 | másfélkezes         |  5 | Fanyél fegyvertörése könnyebb                                       |       |
|                        | lándzsahegy-tőrhossz      | szúró     | elsődleges  |  3 |  3 |  +8 |        2 |      0 |    7 | másfélkezes · 1 kéz |  5 |                                                                     |       |
| Szigony, kétkezes      | lándzsahegy-rövid-átlagos | szúró     | elsődleges  |  9 |  9 |  +8 |       99 |      2 |    9 | kétkezes            |  9 | Beszorítható; Fanyél fegyvertörése könnyebb; Akadály (utazásnál): 1 |       |

### Romboló

| Fegyver             | Mód (Aktor)               | Jelleg    | Sebzéstípus | TÉ | VÉ | SP | Erőlimit | Átütés | Seb. | Forgatás            | Fh | Extrák                                       | Megj. |
| ------------------- | ------------------------- | --------- | ----------- | -: | -: | -: | -------: | -----: | ---: | ------------------- | -: | -------------------------------------------- | ----- |
| Balta               | vágóél-íves-rövid         | vágó-íves | elsődleges  |  2 |  2 | +4 |       99 |      0 |    7 | egykezes            |  2 | Övön hordható                                |       |
| Bot, furkós         | botvég                    | zúzó      | elsődleges  |  3 |  3 | +3 |        2 |      0 |    6 | egykezes            |  3 | Fanyél fegyvertörése könnyebb                |       |
| Bot, rövid          | botvég                    | zúzó      | elsődleges  |  2 |  2 | +1 |        0 |      0 |    4 | egykezes            |  2 | Fanyél fegyvertörése könnyebb; Övön hordható |       |
| Buzogány, egykezes  | buzogányfej-tompa         | zúzó      | elsődleges  |  3 |  1 | +6 |        4 |      0 |    8 | egykezes            |  3 |                                              |       |
| Buzogány, kétkezes  | buzogányfej-tompa         | zúzó      | elsődleges  |  7 |  5 | +9 |       99 |      0 |   10 | kétkezes            |  7 | Beszorítható; Akadály (utazásnál): 1         |       |
| Buzogány, láncos    | buzogányfej-tompa         | zúzó      | elsődleges  |  3 |  1 | +6 |       99 |      0 |    8 | egykezes            |  3 | Láncos: pajzs VÉ felezés                     |       |
| Buzogány, shadleki  | buzogányfej-szöges        | zúzó      | elsődleges  |  3 |  0 | +5 |       99 |      2 |    8 | egykezes            |  3 |                                              |       |
| Buzogány, tollas    | buzogányfej-szöges        | zúzó      | elsődleges  |  2 | -1 | +3 |        4 |      2 |    6 | egykezes            |  2 | Övön hordható                                |       |
| Csatabárd, egykezes | vágóél-íves-átlagos       | vágó-íves | elsődleges  |  2 |  2 | +4 |        4 |      1 |    8 | egykezes            |  2 | Övön hordható                                |       |
| Csatabárd, kétkezes | vágóél-íves-nagy          | vágó-íves | elsődleges  |  5 |  5 | +7 |       99 |      2 |   10 | másfélkezes         |  5 | Akadály (utazásnál): 2                       |       |
|                     | vágóél-íves-nagy          | vágó-íves | elsődleges  |  3 |  3 | +7 |        2 |      0 |   10 | másfélkezes · 1 kéz |  5 |                                              |       |
| Csatacsákány        | lándzsahegy-rövid-keskeny | szúró     | elsődleges  |  3 |  3 | +5 |       99 |      4 |    7 | egykezes            |  3 | Beakad (~50%); Akadály (utazásnál): 1        |       |
| Harci kalapács      | buzogányfej-tompa         | zúzó      | elsődleges  |  7 |  5 | +9 |       99 |      0 |   10 | kétkezes            |  7 | Beszorítható; Akadály (utazásnál): 2         |       |

### Ostorharc

| Fegyver   | Mód (Aktor)         | Jelleg    | Sebzéstípus | TÉ | VÉ | SP | Erőlimit | Átütés | Seb. | Forgatás | Fh | Extrák                                                                   | Megj.                  |
| --------- | ------------------- | --------- | ----------- | -: | -: | -: | -------: | -----: | ---: | -------- | -: | ------------------------------------------------------------------------ | ---------------------- |
| Korbács   | botvég              | zúzó      | elsődleges  |  3 |  1 | +3 |        2 |      0 |    7 | egykezes |  3 | Pajzs megkerülése; Fegyvertörés-immunis                                  |                        |
| Ostor     | botvég              | zúzó      | elsődleges  |  9 |  7 | +5 |        3 |      0 |    9 | kétkezes |  9 | Beszorítható; Pajzs megkerülése; Fegyvertörés-immunis                    |                        |
| Ostorkard | vágóél-íves-átlagos | vágó-íves | elsődleges  |  9 |  7 | +7 |       99 |      0 |   11 | kétkezes |  9 | Önsebzés-kockázat; Beszorítható; Pajzs megkerülése; Fegyvertörés-immunis | Urumi néven is ismert. |
