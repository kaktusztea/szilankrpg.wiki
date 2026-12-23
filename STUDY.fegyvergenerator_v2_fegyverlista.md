> ⚠️ **AUTOMATIKUSAN GENERÁLT OLDAL - kézzel NE szerkeszd.**
>
> Generálva: `2026-12-23` · Forrás: `data/sources/fegyverek/*.yaml`, `fegyverek_fixed.json`

Előállító parancs (`szilank.code` repóból):

```
python3 code/fegyvergenerator/wiki_fegyverlista.py > STUDY.fegyvergenerator_v2_fegyverlista.md
```

# Fegyvergenerátor → v2 mainstream fegyverlista

Az éles `068_0x` fegyver-fejezetek és a pajzsok statisztikái egy helyen, fegyverenként egy `Táp SUM` sorral kiegészítve.
Az értékek ugyanabból a forrásból és ugyanazzal a kóddal készülnek, mint az élesben.
Forrás/terv: [STUDY.fegyvergenerator_v2](STUDY.fegyvergenerator_v2).

## Hogyan olvasd

- **Táp SUM** = a fegyver extráinak összesített tápja (`extrak.yaml` → `táp`, minden extra: saját + örökölt + paraméterből). Balansz-mutató, a cél 0 közeli; a Különleges felkészítés nem számít bele. Csak ebben a listában szerepel, az éles fejezetekben nem.
- **Értékek:** Erő=0 bázis (a játékban az Erőbónusz hozzáadódik az SP-hez). A sebzésjelleg×páncél módosító NEM ezekben van, hanem harc közben a páncél fajtájától függ.
- **Több aktor:** a harcértékek az aktor alatt szerepelnek; az `(1 kézzel)` a másfélkezes fegyver egykezes fogása.
- **Sebzéstípus:** `elsődleges` = alap sebzésmód (nincs büntetés), `másodlagos` = bejelentés után `Hátrány-1 Sebzésdobásra` (lehet több is). Az `alkalmatlan` nincs a listában (KM: `Hátrány-2`). Éles: `064_02_05`.
- **· FP** (a `Sebzésjelleg` mellett): puha ütőfelület (pl. ököl) - FP-sebzést okoz ÉP helyett. SFÉ az FP-t is csökkenti; a sebzésből minden 5. pont ÉP, a többi FP.
- **Hossz** = Fegyverhossz kategória. **Sebesség** = magasabb = lassabb.
- **Felszerelés pont** = `MAX(forgatás pont, súly pont)`, l. [md/010_03_06](https://github.com/kaktusztea/szilankrpg/blob/master/md/010_03_06_felszereles.md).
- **Erőlimit** = Erőbónusz limit: a sebzésbe (SP) fordítható Erő felső plafonja; `99` = nincs plafon (`064_02_06`).
- **Súly** = a tényleges súlykategória (Idea, anyag és nyél eltolása után); ebből jön a **Min Erő** (`064_02_06`: ha nincs meg, `Hátrány-1` a Támadó dobásra).
- **Extrák** (`extrak.yaml`): a bázisra jövő, feltételhez kötött hatások neve. A lista a **felkészítetlen** bázist mutatja; ezek szituációsan jönnek rá.

A hajító- és lőfegyverek nincsenek benne.

---

### Közelharci

```
Béltépő
  TÉ: 2;  VÉ: 2;  SP: +3
  Sebesség: 6
  Hossz: 1
  Átütés: 0
  Erőlimit: 0
  Aktorok:
    vágóél-íves-rövid
  Sebzésjelleg: vágó-íves
  Sebzéstípus: elsődleges
  Forgatás: egykezes
  Felszerelés pont: 0
  Extrák:
    Belharcos fegyver
    Páncéltalant jobban sebez
    Pocsék védekező (páncélos ellen)
    Beakad (40%)
    Övön hordható
  Táp SUM: -4
  Súly: átlagos;  Min Erő: -
  Megjegyzés: -
```

```
Bot, rövid
  TÉ: 2;  VÉ: 2;  SP: +1
  Sebesség: 4
  Hossz: 2
  Átütés: 0
  Erőlimit: 2
  Aktorok:
    botvég
  Sebzésjelleg: zúzó
  Sebzéstípus: elsődleges
  Forgatás: egykezes
  Felszerelés pont: 0
  Extrák:
    Belharcos fegyver
    Manőver Fegyvertörés ellene könnyebb (fanyél)
    Övön hordható
  Táp SUM: +1
  Súly: könnyű;  Min Erő: -
  Megjegyzés: -
```

```
Dzsambia
  Hossz: 1
  Forgatás: egykezes
  Aktorok:
    vágóél-íves-rövid
      Sebzésjelleg: vágó-íves
      Sebzéstípus: elsődleges
      TÉ: 2;  VÉ: 2;  SP: +2
      Sebesség: 5
      Átütés: 0
      Erőlimit: 2
    pengehegy-apró
      Sebzésjelleg: szúró
      Sebzéstípus: másodlagos
      TÉ: 2;  VÉ: 2;  SP: +2
      Sebesség: 5
      Átütés: 0
      Erőlimit: 2
  Felszerelés pont: 0
  Extrák:
    Belharcos fegyver
    Fegyvertörésre kevésbé alkalmas
    Páncéltalant jobban sebez
    Manőver Lefegyverezés ellene könnyebb
    Övön hordható
  Táp SUM: +2
  Súly: könnyű;  Min Erő: -
  Megjegyzés: -
```

```
Karambit
  TÉ: 1;  VÉ: 1;  SP: +1
  Sebesség: 5
  Hossz: 0
  Átütés: 0
  Erőlimit: 1
  Aktorok:
    vágóél-íves-rövid
  Sebzésjelleg: vágó-íves
  Sebzéstípus: elsődleges
  Forgatás: egykezes
  Felszerelés pont: 0
  Extrák:
    Belharcos fegyver
    Manőver Lefegyverzés ellene nehezebb
    Páncéltalant jobban sebez
    Fegyvertörésre kevésbé alkalmas
    SFÉ dupla ellene
    Övön hordható
  Táp SUM: -2
  Súly: könnyű;  Min Erő: -
  Megjegyzés: Gyűrűs markolatú, görbe tépőpenge. Vágásra jó, szúrásra nem.
```

```
Kés
  Hossz: 0
  Forgatás: egykezes
  Aktorok:
    vágóél-íves-rövid
      Sebzésjelleg: vágó-íves
      Sebzéstípus: elsődleges
      TÉ: 1;  VÉ: 1;  SP: +1
      Sebesség: 5
      Átütés: 0
      Erőlimit: 2
    pengehegy-apró
      Sebzésjelleg: szúró
      Sebzéstípus: másodlagos
      TÉ: 1;  VÉ: 1;  SP: +1
      Sebesség: 5
      Átütés: 0
      Erőlimit: 2
  Felszerelés pont: 0
  Extrák:
    Belharcos fegyver
    Fegyvertörésre kevésbé alkalmas
    Manőver Lefegyverezés ellene könnyebb
    Övön hordható
  Táp SUM: +0
  Súly: könnyű;  Min Erő: -
  Megjegyzés: -
```

```
Kő
  TÉ: 0;  VÉ: -2;  SP: -2
  Sebesség: 5
  Hossz: 0
  Átütés: 0
  Erőlimit: 99
  Aktorok:
    buzogányfej-tompa
  Sebzésjelleg: zúzó
  Sebzéstípus: elsődleges
  Forgatás: egykezes
  Felszerelés pont: 0
  Extrák:
    Belharcos fegyver
    Övön hordható
  Táp SUM: +2
  Súly: könnyű;  Min Erő: -
  Megjegyzés: -
```

```
Levéltőr
  Hossz: 1
  Forgatás: egykezes
  Aktorok:
    pengehegy-apró
      Sebzésjelleg: szúró
      Sebzéstípus: elsődleges
      TÉ: 2;  VÉ: 2;  SP: +2
      Sebesség: 6
      Átütés: 0
      Erőlimit: 2
    vágóél-egyenes-rövid
      Sebzésjelleg: vágó-egyenes
      Sebzéstípus: másodlagos
      TÉ: 3;  VÉ: 3;  SP: +2
      Sebesség: 6
      Átütés: 0
      Erőlimit: 2
  Felszerelés pont: 0
  Extrák:
    Belharcos fegyver
    Fegyvertörésre kevésbé alkalmas
    Manőver Precíz támadás pontosabb
    Övön hordható
  Táp SUM: +3
  Súly: átlagos;  Min Erő: -
  Megjegyzés: -
```

```
Markolatgomb
  TÉ: -1;  VÉ: -2;  SP: +0
  Sebesség: 5
  Hossz: 0
  Átütés: 0
  Erőlimit: 5
  Aktorok:
    vasököl
  Sebzésjelleg: zúzó
  Sebzéstípus: elsődleges
  Forgatás: egykezes
  Felszerelés pont: 0
  Extrák:
    Belharcos fegyver
    Övön hordható
  Táp SUM: +2
  Súly: átlagos;  Min Erő: -
  Megjegyzés: A kard markolatgombjával ütés. Ugyanazok az értékei, mint a
    Vasökölnek.
```

```
Méregfog
  Hossz: 1
  Forgatás: egykezes
  Aktorok:
    vágóél-egyenes-rövid
      Sebzésjelleg: vágó-egyenes
      Sebzéstípus: elsődleges
      TÉ: 3;  VÉ: 3;  SP: +2
      Sebesség: 6
      Átütés: 0
      Erőlimit: 99
    pengehegy-tőr
      Sebzésjelleg: szúró
      Sebzéstípus: másodlagos
      TÉ: 2;  VÉ: 2;  SP: +3
      Sebesség: 6
      Átütés: 0
      Erőlimit: 99
  Felszerelés pont: 0
  Extrák:
    Belharcos fegyver
    Övön hordható
  Táp SUM: +2
  Súly: átlagos;  Min Erő: -
  Megjegyzés: Sebzéskor a tárolt mérget befecskendezi. Ár: 5x szorzó
    (méreg-tartó mechanizmus).
```

```
Pugoss
  Hossz: 2
  Forgatás: egykezes
  Aktorok:
    pengehegy-tőr
      Sebzésjelleg: szúró
      Sebzéstípus: elsődleges
      TÉ: 3;  VÉ: 3;  SP: +4
      Sebesség: 6
      Átütés: 0
      Erőlimit: 3
    vágóél-egyenes-rövid
      Sebzésjelleg: vágó-egyenes
      Sebzéstípus: másodlagos
      TÉ: 4;  VÉ: 4;  SP: +3
      Sebesség: 6
      Átütés: 0
      Erőlimit: 3
  Felszerelés pont: 0
  Extrák:
    Különleges felkészítés
    Manőver Precíz támadás pontosabb
    Övön hordható
  Táp SUM: +2
  Súly: átlagos;  Min Erő: -
  Megjegyzés: -
```

```
Puszta kéz
  TÉ: -3;  VÉ: -3;  SP: -5
  Sebesség: 5
  Hossz: 0
  Átütés: 0
  Erőlimit: 99
  Aktorok:
    ököl
  Sebzésjelleg: zúzó · FP
  Sebzéstípus: elsődleges
  Forgatás: egykezes
  Felszerelés pont: 0
  Extrák:
    Belharcos fegyver
    Puszta kéz belharcban
    Fegyvertörésre alkalmatlan
    Övön hordható
  Táp SUM: +1
  Súly: átlagos;  Min Erő: -
  Megjegyzés: -
```

```
Ramiera
  Hossz: 2
  Forgatás: egykezes
  Aktorok:
    pengehegy-tőr
      Sebzésjelleg: szúró
      Sebzéstípus: elsődleges
      TÉ: 3;  VÉ: 3;  SP: +4
      Sebesség: 6
      Átütés: 0
      Erőlimit: 3
    vágóél-egyenes-rövid
      Sebzésjelleg: vágó-egyenes
      Sebzéstípus: másodlagos
      TÉ: 4;  VÉ: 4;  SP: +3
      Sebesség: 6
      Átütés: 0
      Erőlimit: 3
  Felszerelés pont: 0
  Extrák:
    Különleges felkészítés
    Manőver Precíz támadás pontosabb
    Övön hordható
  Táp SUM: +2
  Súly: átlagos;  Min Erő: -
  Megjegyzés: -
```

```
Tőr
  Hossz: 1
  Forgatás: egykezes
  Aktorok:
    vágóél-egyenes-rövid
      Sebzésjelleg: vágó-egyenes
      Sebzéstípus: elsődleges
      TÉ: 3;  VÉ: 3;  SP: +2
      Sebesség: 6
      Átütés: 0
      Erőlimit: 99
    pengehegy-tőr
      Sebzésjelleg: szúró
      Sebzéstípus: másodlagos
      TÉ: 2;  VÉ: 2;  SP: +3
      Sebesség: 6
      Átütés: 0
      Erőlimit: 99
  Felszerelés pont: 0
  Extrák:
    Belharcos fegyver
    Fegyvertörésre kevésbé alkalmas
    Övön hordható
  Táp SUM: +1
  Súly: átlagos;  Min Erő: -
  Megjegyzés: -
```

```
Tőr, kígyó
  Hossz: 1
  Forgatás: egykezes
  Aktorok:
    pengehegy-apró
      Sebzésjelleg: szúró
      Sebzéstípus: elsődleges
      TÉ: 2;  VÉ: 2;  SP: +2
      Sebesség: 6
      Átütés: 0
      Erőlimit: 1
    vágóél-egyenes-rövid
      Sebzésjelleg: vágó-egyenes
      Sebzéstípus: másodlagos
      TÉ: 3;  VÉ: 3;  SP: +2
      Sebesség: 6
      Átütés: 0
      Erőlimit: 1
  Felszerelés pont: 0
  Extrák:
    Belharcos fegyver
    Övön hordható
  Táp SUM: +2
  Súly: átlagos;  Min Erő: -
  Megjegyzés: -
```

```
Tőr, ököl
  TÉ: 0;  VÉ: -3;  SP: +0
  Sebesség: 5
  Hossz: 0
  Átütés: 0
  Erőlimit: 2
  Aktorok:
    pengehegy-rejtett
  Sebzésjelleg: szúró
  Sebzéstípus: elsődleges
  Forgatás: egykezes
  Felszerelés pont: 0
  Extrák:
    Belharcos fegyver
    Övön hordható
  Táp SUM: +2
  Súly: átlagos;  Min Erő: -
  Megjegyzés: Tenyérbe rejtett ököltőr.
```

```
Tőr, páncélszúró
  TÉ: 3;  VÉ: 3;  SP: +4
  Sebesség: 6
  Hossz: 2
  Átütés: 0
  Erőlimit: 5
  Aktorok:
    pengehegy-tőr
  Sebzésjelleg: szúró
  Sebzéstípus: elsődleges
  Forgatás: egykezes
  Felszerelés pont: 0
  Extrák:
    Belharcos fegyver
    Páncélszúró belharcban
    Manőver Precíz támadás - rések között
    Beakad (40%)
    Övön hordható
  Táp SUM: +2
  Súly: átlagos;  Min Erő: -
  Megjegyzés: -
```

```
Tőr, Slan
  Hossz: 2
  Forgatás: egykezes
  Aktorok:
    pengehegy-tőr
      Sebzésjelleg: szúró
      Sebzéstípus: elsődleges
      TÉ: 4;  VÉ: 4;  SP: +6
      Sebesség: 6
      Átütés: 0
      Erőlimit: 2
    vágóél-egyenes-rövid
      Sebzésjelleg: vágó-egyenes
      Sebzéstípus: másodlagos
      TÉ: 5;  VÉ: 5;  SP: +5
      Sebesség: 6
      Átütés: 0
      Erőlimit: 2
  Felszerelés pont: 0
  Extrák:
    Különleges felkészítés
    Manőver Precíz támadás pontosabb
    Övön hordható
  Táp SUM: +2
  Súly: átlagos;  Min Erő: -
  Megjegyzés: -
```

```
Vasököl / páncélkesztyű
  TÉ: -1;  VÉ: -2;  SP: +0
  Sebesség: 5
  Hossz: 0
  Átütés: 0
  Erőlimit: 5
  Aktorok:
    vasököl
  Sebzésjelleg: zúzó
  Sebzéstípus: elsődleges
  Forgatás: egykezes
  Felszerelés pont: 0
  Extrák:
    Belharcos fegyver
    Övön hordható
  Táp SUM: +2
  Súly: átlagos;  Min Erő: -
  Megjegyzés: -
```

### Kardvívó

```
Kard, dzsenn szablya
  Hossz: 3
  Forgatás: egykezes
  Aktorok:
    vágóél-íves-átlagos
      Sebzésjelleg: vágó-íves
      Sebzéstípus: elsődleges
      TÉ: 4;  VÉ: 4;  SP: +6
      Sebesség: 8
      Átütés: 0
      Erőlimit: 99
    pengehegy-kard
      Sebzésjelleg: szúró
      Sebzéstípus: másodlagos
      TÉ: 4;  VÉ: 4;  SP: +6
      Sebesség: 7
      Átütés: 1
      Erőlimit: 99
  Felszerelés pont: 0
  Extrák:
    Páncéltalant jobban sebez
    SFÉ dupla ellene
    Lóhátról hatékony
  Táp SUM: -3
  Súly: átlagos;  Min Erő: -
  Megjegyzés: -
```

```
Kard, emrelin
  Hossz: 3
  Forgatás: egykezes
  Aktorok:
    vágóél-egyenes-átlagos
      Sebzésjelleg: vágó-egyenes
      Sebzéstípus: elsődleges
      TÉ: 6;  VÉ: 6;  SP: +5
      Sebesség: 7
      Átütés: 0
      Erőlimit: 99
    pengehegy-kard
      Sebzésjelleg: szúró
      Sebzéstípus: másodlagos
      TÉ: 4;  VÉ: 4;  SP: +6
      Sebesség: 7
      Átütés: 1
      Erőlimit: 99
  Felszerelés pont: 0
  Extrák: -
  Táp SUM: +0
  Súly: átlagos;  Min Erő: -
  Megjegyzés: -
```

```
Kard, handzsár
  TÉ: 4;  VÉ: 4;  SP: +7
  Sebesség: 9
  Hossz: 3
  Átütés: 0
  Erőlimit: 99
  Aktorok:
    vágóél-íves-átlagos
  Sebzésjelleg: vágó-íves
  Sebzéstípus: elsődleges
  Forgatás: egykezes
  Felszerelés pont: 1
  Extrák:
    Manőver Lefegyverezés ellene könnyebb
    Lóhátról hatékony
    Pajzsrongáló
  Táp SUM: +2
  Súly: nehéz;  Min Erő: 2
  Megjegyzés: -
```

```
Kard, hiequar
  Hossz: 3
  Forgatás: egykezes
  Aktorok:
    pengehegy-kard
      Sebzésjelleg: szúró
      Sebzéstípus: elsődleges
      TÉ: 4;  VÉ: 4;  SP: +6
      Sebesség: 7
      Átütés: 1
      Erőlimit: 3
    vágóél-egyenes-átlagos
      Sebzésjelleg: vágó-egyenes
      Sebzéstípus: másodlagos
      TÉ: 6;  VÉ: 6;  SP: +5
      Sebesség: 7
      Átütés: 0
      Erőlimit: 3
  Felszerelés pont: 0
  Extrák:
    Manőver Precíz támadás pontosabb
    Manőver Mesterjel alkalmas
  Táp SUM: +2
  Súly: átlagos;  Min Erő: -
  Megjegyzés: elf
```

```
Kard, hosszú
  Hossz: 3
  Forgatás: egykezes
  Aktorok:
    vágóél-egyenes-átlagos
      Sebzésjelleg: vágó-egyenes
      Sebzéstípus: elsődleges
      TÉ: 6;  VÉ: 6;  SP: +5
      Sebesség: 7
      Átütés: 0
      Erőlimit: 99
    pengehegy-kard
      Sebzésjelleg: szúró
      Sebzéstípus: másodlagos
      TÉ: 4;  VÉ: 4;  SP: +6
      Sebesség: 7
      Átütés: 1
      Erőlimit: 99
  Felszerelés pont: 0
  Extrák:
    Lefegyverzésre alkalmas
  Táp SUM: +2
  Súly: átlagos;  Min Erő: -
  Megjegyzés: -
```

```
Kard, jatagán
  Hossz: 2
  Forgatás: egykezes
  Aktorok:
    vágóél-íves-rövid
      Sebzésjelleg: vágó-íves
      Sebzéstípus: elsődleges
      TÉ: 3;  VÉ: 3;  SP: +4
      Sebesség: 6
      Átütés: 0
      Erőlimit: 3
    pengehegy-tőr
      Sebzésjelleg: szúró
      Sebzéstípus: másodlagos
      TÉ: 3;  VÉ: 3;  SP: +4
      Sebesség: 6
      Átütés: 0
      Erőlimit: 3
  Felszerelés pont: 0
  Extrák:
    Belharcos fegyver
    Páncéltalant jobban sebez
    Fegyvertörésre kevésbé alkalmas
    Manőver Lefegyverezés ellene könnyebb
    Övön hordható
  Táp SUM: +2
  Súly: átlagos;  Min Erő: -
  Megjegyzés: -
```

```
Kard, kétkezes
  Hossz: 7
  Forgatás: kétkezes
  Aktorok:
    vágóél-egyenes-nagy
      Sebzésjelleg: vágó-egyenes
      Sebzéstípus: elsődleges
      TÉ: 10;  VÉ: 10;  SP: +9
      Sebesség: 9
      Átütés: 0
      Erőlimit: 99
    pengehegy-kard
      Sebzésjelleg: szúró
      Sebzéstípus: másodlagos
      TÉ: 8;  VÉ: 8;  SP: +8
      Sebesség: 9
      Átütés: 1
      Erőlimit: 99
  Felszerelés pont: 2;  Akadály: 1
  Extrák:
    Lefegyverzésre kevésbé alkalmas
    Fegyvertörésre alkalmas
    Manőver Távoltartás alkalmas
    Beszorítható (nagyon)
    Manőver Csonkolás alkalmas
    Pajzsrongáló
  Táp SUM: +1
  Súly: nehéz;  Min Erő: 2
  Megjegyzés: -
```

```
Kard, khossas
  Hossz: 3
  Forgatás: egykezes
  Aktorok:
    vágóél-egyenes-átlagos
      Sebzésjelleg: vágó-egyenes
      Sebzéstípus: elsődleges
      TÉ: 6;  VÉ: 6;  SP: +5
      Sebesség: 7
      Átütés: 0
      Erőlimit: 3
    pengehegy-kard
      Sebzésjelleg: szúró
      Sebzéstípus: másodlagos
      TÉ: 4;  VÉ: 4;  SP: +6
      Sebesség: 7
      Átütés: 1
      Erőlimit: 3
  Felszerelés pont: 0
  Extrák: -
  Táp SUM: +0
  Súly: átlagos;  Min Erő: -
  Megjegyzés: elf
```

```
Kard, kígyó
  Hossz: 3
  Forgatás: egykezes
  Aktorok:
    vágóél-íves-átlagos
      Sebzésjelleg: vágó-íves
      Sebzéstípus: elsődleges
      TÉ: 4;  VÉ: 4;  SP: +6
      Sebesség: 8
      Átütés: 0
      Erőlimit: 3
    pengehegy-kard
      Sebzésjelleg: szúró
      Sebzéstípus: másodlagos
      TÉ: 4;  VÉ: 4;  SP: +6
      Sebesség: 7
      Átütés: 1
      Erőlimit: 3
  Felszerelés pont: 0
  Extrák:
    Páncéltalant jobban sebez
    SFÉ dupla ellene
    Lóhátról hatékony
  Táp SUM: -3
  Súly: átlagos;  Min Erő: -
  Megjegyzés: -
```

```
Kard, lovag
  Hossz: 3
  Forgatás: egykezes
  Aktorok:
    vágóél-egyenes-átlagos
      Sebzésjelleg: vágó-egyenes
      Sebzéstípus: elsődleges
      TÉ: 6;  VÉ: 6;  SP: +6
      Sebesség: 8
      Átütés: 0
      Erőlimit: 99
    pengehegy-kard
      Sebzésjelleg: szúró
      Sebzéstípus: másodlagos
      TÉ: 4;  VÉ: 4;  SP: +6
      Sebesség: 8
      Átütés: 1
      Erőlimit: 99
  Felszerelés pont: 1
  Extrák:
    Lefegyverzésre alkalmas
  Táp SUM: +2
  Súly: nehéz;  Min Erő: 2
  Megjegyzés: -
```

```
Kard, másfélkezes
  Hossz: 5
  Forgatás: másfélkezes
  Aktorok:
    vágóél-egyenes-átlagos
      Sebzésjelleg: vágó-egyenes
      Sebzéstípus: elsődleges
      TÉ: 8;  VÉ: 8;  SP: +6
      Sebesség: 7
      Átütés: 0
      Erőlimit: 99
    pengehegy-kard
      Sebzésjelleg: szúró
      Sebzéstípus: másodlagos
      TÉ: 6;  VÉ: 6;  SP: +7
      Sebesség: 7
      Átütés: 1
      Erőlimit: 99
    vágóél-egyenes-átlagos (1 kézzel)
      Sebzésjelleg: vágó-egyenes
      Sebzéstípus: elsődleges
      TÉ: 6;  VÉ: 6;  SP: +6
      Sebesség: 7
      Átütés: 0
      Erőlimit: 2
    pengehegy-kard (1 kézzel)
      Sebzésjelleg: szúró
      Sebzéstípus: másodlagos
      TÉ: 4;  VÉ: 4;  SP: +7
      Sebesség: 7
      Átütés: 0
      Erőlimit: 2
  Felszerelés pont: 1
  Extrák:
    Manőver Precíz támadás - rések között
    Beszorítható (enyhén)
  Táp SUM: +0
  Súly: átlagos;  Min Erő: -
  Megjegyzés: -
```

```
Kard, mesterkard
  Hossz: 5
  Forgatás: másfélkezes
  Aktorok:
    vágóél-egyenes-átlagos
      Sebzésjelleg: vágó-egyenes
      Sebzéstípus: elsődleges
      TÉ: 8;  VÉ: 8;  SP: +7
      Sebesség: 8
      Átütés: 0
      Erőlimit: 99
    pengehegy-kard
      Sebzésjelleg: szúró
      Sebzéstípus: másodlagos
      TÉ: 6;  VÉ: 6;  SP: +7
      Sebesség: 8
      Átütés: 1
      Erőlimit: 99
    vágóél-egyenes-átlagos (1 kézzel)
      Sebzésjelleg: vágó-egyenes
      Sebzéstípus: elsődleges
      TÉ: 6;  VÉ: 6;  SP: +7
      Sebesség: 8
      Átütés: 0
      Erőlimit: 2
    pengehegy-kard (1 kézzel)
      Sebzésjelleg: szúró
      Sebzéstípus: másodlagos
      TÉ: 4;  VÉ: 4;  SP: +7
      Sebesség: 8
      Átütés: 0
      Erőlimit: 2
  Felszerelés pont: 1
  Extrák:
    Lefegyverzésre kevésbé alkalmas
    Manőver Precíz támadás - rések között
    Beszorítható (enyhén)
  Táp SUM: -1
  Súly: nehéz;  Min Erő: 2
  Megjegyzés: -
```

```
Kard, predoci egyeneskard
  Hossz: 3
  Forgatás: egykezes
  Aktorok:
    vágóél-egyenes-átlagos
      Sebzésjelleg: vágó-egyenes
      Sebzéstípus: elsődleges
      TÉ: 6;  VÉ: 6;  SP: +5
      Sebesség: 7
      Átütés: 0
      Erőlimit: 99
    pengehegy-kard
      Sebzésjelleg: szúró
      Sebzéstípus: másodlagos
      TÉ: 4;  VÉ: 4;  SP: +6
      Sebesség: 7
      Átütés: 1
      Erőlimit: 99
  Felszerelés pont: 0
  Extrák:
    Lefegyverzésre alkalmas
  Táp SUM: +2
  Súly: átlagos;  Min Erő: -
  Megjegyzés: -
```

```
Kard, rapír
  Hossz: 3
  Forgatás: egykezes
  Aktorok:
    pengehegy-kard
      Sebzésjelleg: szúró
      Sebzéstípus: elsődleges
      TÉ: 4;  VÉ: 4;  SP: +6
      Sebesség: 7
      Átütés: 1
      Erőlimit: 3
    vágóél-egyenes-rövid
      Sebzésjelleg: vágó-egyenes
      Sebzéstípus: másodlagos
      TÉ: 5;  VÉ: 5;  SP: +4
      Sebesség: 7
      Átütés: 0
      Erőlimit: 3
  Felszerelés pont: 0
  Extrák:
    Lefegyverzésre alkalmas
    Fegyvertörésre kevésbé alkalmas
    Zúzó fegyver ellen rosszabb
    Manőver Távoltartás alkalmas
    Manőver Mesterjel alkalmas
  Táp SUM: +0
  Súly: átlagos;  Min Erő: -
  Megjegyzés: -
```

```
Kard, rövid
  Hossz: 2
  Forgatás: egykezes
  Aktorok:
    vágóél-egyenes-rövid
      Sebzésjelleg: vágó-egyenes
      Sebzéstípus: elsődleges
      TÉ: 4;  VÉ: 4;  SP: +3
      Sebesség: 6
      Átütés: 0
      Erőlimit: 2
    pengehegy-tőr
      Sebzésjelleg: szúró
      Sebzéstípus: másodlagos
      TÉ: 3;  VÉ: 3;  SP: +4
      Sebesség: 6
      Átütés: 0
      Erőlimit: 2
  Felszerelés pont: 0
  Extrák:
    Fegyvertörésre kevésbé alkalmas
    Belharcos fegyver
    Övön hordható
  Táp SUM: +1
  Súly: átlagos;  Min Erő: -
  Megjegyzés: -
```

```
Kard, Slan
  Hossz: 5
  Forgatás: másfélkezes
  Aktorok:
    vágóél-íves-átlagos
      Sebzésjelleg: vágó-íves
      Sebzéstípus: elsődleges
      TÉ: 7;  VÉ: 7;  SP: +10
      Sebesség: 7
      Átütés: 0
      Erőlimit: 99
    pengehegy-kard
      Sebzésjelleg: szúró
      Sebzéstípus: másodlagos
      TÉ: 7;  VÉ: 7;  SP: +10
      Sebesség: 6
      Átütés: 1
      Erőlimit: 99
    vágóél-íves-átlagos (1 kézzel)
      Sebzésjelleg: vágó-íves
      Sebzéstípus: elsődleges
      TÉ: 5;  VÉ: 5;  SP: +10
      Sebesség: 7
      Átütés: 0
      Erőlimit: 2
    pengehegy-kard (1 kézzel)
      Sebzésjelleg: szúró
      Sebzéstípus: másodlagos
      TÉ: 5;  VÉ: 5;  SP: +10
      Sebesség: 6
      Átütés: 0
      Erőlimit: 2
  Felszerelés pont: 1
  Extrák:
    Különleges felkészítés
    Beszorítható (enyhén)
  Táp SUM: -2
  Súly: átlagos;  Min Erő: -
  Megjegyzés: -
```

```
Kard, Slan csatakard
  Hossz: 7
  Forgatás: kétkezes
  Aktorok:
    vágóél-íves-nagy
      Sebzésjelleg: vágó-íves
      Sebzéstípus: elsődleges
      TÉ: 10;  VÉ: 10;  SP: +13
      Sebesség: 8
      Átütés: 0
      Erőlimit: 99
    pengehegy-kard
      Sebzésjelleg: szúró
      Sebzéstípus: másodlagos
      TÉ: 10;  VÉ: 10;  SP: +12
      Sebesség: 7
      Átütés: 1
      Erőlimit: 99
  Felszerelés pont: 2;  Akadály: 1
  Extrák:
    Különleges felkészítés
    Beszorítható (nagyon)
    Manőver Csonkolás alkalmas
    Pajzsrongáló
  Táp SUM: -1
  Súly: átlagos;  Min Erő: -
  Megjegyzés: -
```

```
Kard, Slan rövid
  Hossz: 2
  Forgatás: egykezes
  Aktorok:
    vágóél-íves-rövid
      Sebzésjelleg: vágó-íves
      Sebzéstípus: elsődleges
      TÉ: 4;  VÉ: 4;  SP: +6
      Sebesség: 6
      Átütés: 0
      Erőlimit: 3
    pengehegy-tőr
      Sebzésjelleg: szúró
      Sebzéstípus: másodlagos
      TÉ: 4;  VÉ: 4;  SP: +6
      Sebesség: 6
      Átütés: 0
      Erőlimit: 3
  Felszerelés pont: 0
  Extrák:
    Különleges felkészítés
    Belharcos fegyver
    Övön hordható
  Táp SUM: +2
  Súly: átlagos;  Min Erő: -
  Megjegyzés: -
```

```
Kard, szablya
  Hossz: 3
  Forgatás: egykezes
  Aktorok:
    vágóél-íves-átlagos
      Sebzésjelleg: vágó-íves
      Sebzéstípus: elsődleges
      TÉ: 4;  VÉ: 4;  SP: +6
      Sebesség: 8
      Átütés: 0
      Erőlimit: 3
    pengehegy-kard
      Sebzésjelleg: szúró
      Sebzéstípus: másodlagos
      TÉ: 4;  VÉ: 4;  SP: +6
      Sebesség: 7
      Átütés: 1
      Erőlimit: 3
  Felszerelés pont: 0
  Extrák:
    Páncéltalant jobban sebez
    SFÉ dupla ellene
    Lóhátról hatékony
  Táp SUM: -3
  Súly: átlagos;  Min Erő: -
  Megjegyzés: -
```

```
Mara-sequor
  Hossz: 5
  Forgatás: másfélkezes
  Aktorok:
    vágóél-íves-átlagos
      Sebzésjelleg: vágó-íves
      Sebzéstípus: elsődleges
      TÉ: 8;  VÉ: 8;  SP: +11
      Sebesség: 7
      Átütés: 0
      Erőlimit: 99
    vágóél-íves-átlagos (1 kézzel)
      Sebzésjelleg: vágó-íves
      Sebzéstípus: elsődleges
      TÉ: 6;  VÉ: 6;  SP: +11
      Sebesség: 7
      Átütés: 0
      Erőlimit: 2
  Felszerelés pont: 1
  Extrák:
    Különleges felkészítés
    Beszorítható (enyhén)
  Táp SUM: -2
  Súly: átlagos;  Min Erő: -
  Megjegyzés: -
```

```
Meneth
  TÉ: 3;  VÉ: 3;  SP: +4
  Sebesség: 6
  Hossz: 2
  Átütés: 0
  Erőlimit: 99
  Aktorok:
    vágóél-íves-rövid
  Sebzésjelleg: vágó-íves
  Sebzéstípus: elsődleges
  Forgatás: egykezes
  Felszerelés pont: 0
  Extrák:
    Belharcos fegyver
    Páncéltalant jobban sebez
    SFÉ dupla ellene
    Övön hordható
  Táp SUM: -2
  Súly: átlagos;  Min Erő: -
  Megjegyzés: -
```

```
Sequor
  Hossz: 2
  Forgatás: egykezes
  Aktorok:
    vágóél-íves-rövid
      Sebzésjelleg: vágó-íves
      Sebzéstípus: elsődleges
      TÉ: 3;  VÉ: 3;  SP: +4
      Sebesség: 6
      Átütés: 0
      Erőlimit: 3
    pengehegy-tőr
      Sebzésjelleg: szúró
      Sebzéstípus: másodlagos
      TÉ: 3;  VÉ: 3;  SP: +4
      Sebesség: 6
      Átütés: 0
      Erőlimit: 3
  Felszerelés pont: 0
  Extrák:
    Belharcos fegyver
    Páncéltalant jobban sebez
    Fegyvertörésre kevésbé alkalmas
    Övön hordható
  Táp SUM: +3
  Súly: átlagos;  Min Erő: -
  Megjegyzés: -
```

```
Tőrkard
  Hossz: 3
  Forgatás: egykezes
  Aktorok:
    pengehegy-kard
      Sebzésjelleg: szúró
      Sebzéstípus: elsődleges
      TÉ: 4;  VÉ: 4;  SP: +6
      Sebesség: 7
      Átütés: 1
      Erőlimit: 1
    vágóél-egyenes-átlagos
      Sebzésjelleg: vágó-egyenes
      Sebzéstípus: másodlagos
      TÉ: 6;  VÉ: 6;  SP: +5
      Sebesség: 7
      Átütés: 0
      Erőlimit: 1
  Felszerelés pont: 0
  Extrák:
    Manőver Lefegyverezés ellene könnyebb
    Zúzó fegyver ellen rosszabb
    Fegyvertörésre kevésbé alkalmas
    Manőver Precíz támadás - rések között
    Manőver Precíz támadás pontosabb
    Manőver Mesterjel alkalmas
  Táp SUM: +0
  Súly: átlagos;  Min Erő: -
  Megjegyzés: -
```

```
Vívóbot
  TÉ: 3;  VÉ: 3;  SP: +3
  Sebesség: 6
  Hossz: 3
  Átütés: 0
  Erőlimit: 1
  Aktorok:
    botvég
  Sebzésjelleg: zúzó
  Sebzéstípus: elsődleges
  Forgatás: egykezes
  Felszerelés pont: 0
  Extrák:
    Fegyvertörésre kevésbé alkalmas
    Manőver Fegyvertörés ellene könnyebb (fanyél)
  Táp SUM: -2
  Súly: átlagos;  Min Erő: -
  Megjegyzés: -
```

### Lándzsavívó

```
Alabárd
  Hossz: 9
  Forgatás: kétkezes
  Aktorok:
    vágóél-íves-nagy
      Sebzésjelleg: vágó-íves
      Sebzéstípus: elsődleges
      TÉ: 8;  VÉ: 10;  SP: +10
      Sebesség: 12
      Átütés: 0
      Erőlimit: 99
    lándzsahegy-rövid-átlagos
      Sebzésjelleg: szúró
      Sebzéstípus: másodlagos
      TÉ: 8;  VÉ: 10;  SP: +9
      Sebesség: 11
      Átütés: 2
      Erőlimit: 99
    buzogányfej-tompa
      Sebzésjelleg: zúzó
      Sebzéstípus: másodlagos
      TÉ: 8;  VÉ: 8;  SP: +9
      Sebesség: 11
      Átütés: 0
      Erőlimit: 99
  Felszerelés pont: 2;  Akadály: 2
  Extrák:
    Manőver Lábkirántás könnyebb
    Manőver Lóhátról lerántás alkalmas
    Beszorítható (nagyon)
    Manőver Fegyvertörés ellene könnyebb (fanyél)
    Manőver Távoltartás alkalmas
    Manőver Lovas megakasztása
    Pajzsrongáló
  Táp SUM: +2
  Súly: nehéz;  Min Erő: 2
  Megjegyzés: -
```

```
Bot, hosszú
  TÉ: 7;  VÉ: 7;  SP: +5
  Sebesség: 7
  Hossz: 7
  Átütés: 0
  Erőlimit: 2
  Aktorok:
    botvég
  Sebzésjelleg: zúzó
  Sebzéstípus: elsődleges
  Forgatás: kétkezes
  Felszerelés pont: 2;  Akadály: 1
  Extrák:
    Lefegyverzésre kevésbé alkalmas
    Manőver Lábkirántás könnyebb
    Manőver Lefegyverzés ellene nehezebb
    Beszorítható (nagyon)
    Manőver Fegyvertörés ellene könnyebb (fanyél)
    Manőver Távoltartás alkalmas
  Táp SUM: -2
  Súly: átlagos;  Min Erő: -
  Megjegyzés: -
```

```
Lándzsa, átlagos
  TÉ: 10;  VÉ: 10;  SP: +9
  Sebesség: 9
  Hossz: 9
  Átütés: 2
  Erőlimit: 99
  Aktorok:
    lándzsahegy-rövid-átlagos
  Sebzésjelleg: szúró
  Sebzéstípus: elsődleges
  Forgatás: kétkezes
  Felszerelés pont: 2;  Akadály: 1
  Extrák:
    Lefegyverzésre kevésbé alkalmas
    Beszorítható (nagyon)
    Manőver Fegyvertörés ellene könnyebb (fanyél)
    Manőver Távoltartás alkalmas
    Manőver Lovas megakasztása
  Táp SUM: -4
  Súly: átlagos;  Min Erő: -
  Megjegyzés: -
```

```
Lándzsa, keskeny hegyű
  TÉ: 10;  VÉ: 10;  SP: +8
  Sebesség: 9
  Hossz: 9
  Átütés: 4
  Erőlimit: 99
  Aktorok:
    lándzsahegy-rövid-keskeny
  Sebzésjelleg: szúró
  Sebzéstípus: elsődleges
  Forgatás: kétkezes
  Felszerelés pont: 2;  Akadály: 1
  Extrák:
    Lefegyverzésre kevésbé alkalmas
    Manőver Precíz támadás - rések között
    Beszorítható (nagyon)
    Manőver Fegyvertörés ellene könnyebb (fanyél)
    Manőver Távoltartás alkalmas
    Manőver Lovas megakasztása
  Táp SUM: -2
  Súly: átlagos;  Min Erő: -
  Megjegyzés: -
```

```
Lándzsa, széles hegyű
  TÉ: 10;  VÉ: 10;  SP: +10
  Sebesség: 9
  Hossz: 9
  Átütés: 0
  Erőlimit: 99
  Aktorok:
    lándzsahegy-rövid-széles
  Sebzésjelleg: szúró
  Sebzéstípus: elsődleges
  Forgatás: kétkezes
  Felszerelés pont: 2;  Akadály: 1
  Extrák:
    Lefegyverzésre kevésbé alkalmas
    Páncéltalant jobban sebez
    Beszorítható (nagyon)
    Manőver Fegyvertörés ellene könnyebb (fanyél)
    Manőver Távoltartás alkalmas
    Manőver Lovas megakasztása
  Táp SUM: -2
  Súly: átlagos;  Min Erő: -
  Megjegyzés: -
```

```
Pika, keskeny hegyű
  TÉ: 13;  VÉ: 13;  SP: +8
  Sebesség: 10
  Hossz: 12
  Átütés: 4
  Erőlimit: 3
  Aktorok:
    lándzsahegy-rövid-keskeny
  Sebzésjelleg: szúró
  Sebzéstípus: elsődleges
  Forgatás: kétkezes
  Felszerelés pont: 2;  Akadály: 2
  Extrák:
    Lefegyverzésre alkalmatlan
    Manőver Terelés alkalmas
    Beszorítható (nagyon)
    Manőver Fegyvertörés ellene könnyebb (fanyél)
    Manőver Távoltartás alkalmas
    Manőver Lovas megakasztása
    Pikás közrefogása
  Táp SUM: -7
  Súly: átlagos;  Min Erő: -
  Megjegyzés: -
```

```
Pika, széles hegyű
  TÉ: 13;  VÉ: 13;  SP: +10
  Sebesség: 10
  Hossz: 12
  Átütés: 0
  Erőlimit: 3
  Aktorok:
    lándzsahegy-rövid-széles
  Sebzésjelleg: szúró
  Sebzéstípus: elsődleges
  Forgatás: kétkezes
  Felszerelés pont: 2;  Akadály: 2
  Extrák:
    Lefegyverzésre alkalmatlan
    Manőver Terelés alkalmas
    Beszorítható (nagyon)
    Manőver Fegyvertörés ellene könnyebb (fanyél)
    Manőver Távoltartás alkalmas
    Manőver Lovas megakasztása
    Pikás közrefogása
  Táp SUM: -7
  Súly: átlagos;  Min Erő: -
  Megjegyzés: -
```

```
Szigony, egykezes
  TÉ: 3;  VÉ: 3;  SP: +7
  Sebesség: 7
  Hossz: 3
  Átütés: 0
  Erőlimit: 3
  Aktorok:
    lándzsahegy-tőrhossz
  Sebzésjelleg: szúró
  Sebzéstípus: elsődleges
  Forgatás: egykezes
  Felszerelés pont: 0
  Extrák:
    Páncéltalant jobban sebez
    Beakad (40%)
    Manőver Fegyvertörés ellene könnyebb (fanyél)
  Táp SUM: -3
  Súly: átlagos;  Min Erő: -
  Megjegyzés: -
```

```
Szigony, kétkezes
  TÉ: 9;  VÉ: 9;  SP: +8
  Sebesség: 9
  Hossz: 9
  Átütés: 2
  Erőlimit: 99
  Aktorok:
    lándzsahegy-rövid-átlagos
  Sebzésjelleg: szúró
  Sebzéstípus: elsődleges
  Forgatás: kétkezes
  Felszerelés pont: 2;  Akadály: 1
  Extrák:
    Lefegyverzésre kevésbé alkalmas
    Páncéltalant jobban sebez
    Beakad (40%)
    Beszorítható (nagyon)
    Manőver Fegyvertörés ellene könnyebb (fanyél)
    Manőver Távoltartás alkalmas
    Manőver Lovas megakasztása
  Táp SUM: -6
  Súly: átlagos;  Min Erő: -
  Megjegyzés: -
```

### Romboló

```
Balta
  TÉ: 2;  VÉ: 2;  SP: +4
  Sebesség: 7
  Hossz: 2
  Átütés: 0
  Erőlimit: 99
  Aktorok:
    vágóél-íves-rövid
  Sebzésjelleg: vágó-íves
  Sebzéstípus: elsődleges
  Forgatás: egykezes
  Felszerelés pont: 1
  Extrák:
    Fegyvertörésre alkalmas
    Beakad (20%)
    Pajzsrongáló
    Övön hordható
  Táp SUM: +2
  Súly: nehéz;  Min Erő: 2
  Megjegyzés: -
```

```
Bot, furkós
  TÉ: 3;  VÉ: 3;  SP: +3
  Sebesség: 6
  Hossz: 3
  Átütés: 0
  Erőlimit: 2
  Aktorok:
    botvég
  Sebzésjelleg: zúzó
  Sebzéstípus: elsődleges
  Forgatás: egykezes
  Felszerelés pont: 0
  Extrák:
    Manőver Fegyvertörés ellene könnyebb (fanyél)
  Táp SUM: -1
  Súly: átlagos;  Min Erő: -
  Megjegyzés: -
```

```
Buzogány, egykezes
  TÉ: 3;  VÉ: 1;  SP: +6
  Sebesség: 8
  Hossz: 3
  Átütés: 0
  Erőlimit: 99
  Aktorok:
    buzogányfej-tompa
  Sebzésjelleg: zúzó
  Sebzéstípus: elsődleges
  Forgatás: egykezes
  Felszerelés pont: 1
  Extrák:
    Pajzsrongáló
  Táp SUM: +2
  Súly: nehéz;  Min Erő: 2
  Megjegyzés: -
```

```
Buzogány, kétkezes
  TÉ: 7;  VÉ: 5;  SP: +9
  Sebesség: 10
  Hossz: 7
  Átütés: 0
  Erőlimit: 99
  Aktorok:
    buzogányfej-tompa
  Sebzésjelleg: zúzó
  Sebzéstípus: elsődleges
  Forgatás: kétkezes
  Felszerelés pont: 2;  Akadály: 1
  Extrák:
    Fegyvertörésre alkalmas
    Beszorítható (nagyon)
    Manőver Áttörés alkalmas
    Pajzsrongáló
  Táp SUM: +1
  Súly: súlyos;  Min Erő: 3
  Megjegyzés: -
```

```
Buzogány, láncos
  TÉ: 3;  VÉ: 1;  SP: +7
  Sebesség: 9
  Hossz: 3
  Átütés: 0
  Erőlimit: 99
  Aktorok:
    buzogányfej-tompa
  Sebzésjelleg: zúzó
  Sebzéstípus: elsődleges
  Forgatás: egykezes
  Felszerelés pont: 1
  Extrák:
    Önsebzés-kockázat: közepes
    Láncos: pajzs VÉ felezés
  Táp SUM: +2
  Súly: nehéz;  Min Erő: 2
  Megjegyzés: -
```

```
Buzogány, shadleki
  TÉ: 3;  VÉ: 0;  SP: +5
  Sebesség: 8
  Hossz: 3
  Átütés: 2
  Erőlimit: 99
  Aktorok:
    buzogányfej-szöges
  Sebzésjelleg: zúzó
  Sebzéstípus: elsődleges
  Forgatás: egykezes
  Felszerelés pont: 1
  Extrák:
    Pajzsrongáló
  Táp SUM: +2
  Súly: nehéz;  Min Erő: 2
  Megjegyzés: -
```

```
Buzogány, tollas
  TÉ: 2;  VÉ: -1;  SP: +3
  Sebesség: 6
  Hossz: 2
  Átütés: 2
  Erőlimit: 99
  Aktorok:
    buzogányfej-szöges
  Sebzésjelleg: zúzó
  Sebzéstípus: elsődleges
  Forgatás: egykezes
  Felszerelés pont: 0
  Extrák:
    Belharcos fegyver
    Övön hordható
  Táp SUM: +2
  Súly: átlagos;  Min Erő: -
  Megjegyzés: -
```

```
Csatabárd, egykezes
  TÉ: 2;  VÉ: 2;  SP: +4
  Sebesség: 8
  Hossz: 2
  Átütés: 1
  Erőlimit: 4
  Aktorok:
    vágóél-íves-átlagos
  Sebzésjelleg: vágó-íves
  Sebzéstípus: elsődleges
  Forgatás: egykezes
  Felszerelés pont: 1
  Extrák:
    Fegyvertörésre alkalmas
    Beakad (20%)
    Pajzsrongáló
    Övön hordható
  Táp SUM: +2
  Súly: nehéz;  Min Erő: 2
  Megjegyzés: -
```

```
Csatabárd, kétkezes
  TÉ: 7;  VÉ: 7;  SP: +8
  Sebesség: 11
  Hossz: 7
  Átütés: 2
  Erőlimit: 99
  Aktorok:
    vágóél-íves-nagy
  Sebzésjelleg: vágó-íves
  Sebzéstípus: elsődleges
  Forgatás: kétkezes
  Felszerelés pont: 2;  Akadály: 1
  Extrák:
    Fegyvertörésre alkalmas
    Beakad (20%)
    Beszorítható (nagyon)
    Manőver Csonkolás alkalmas
    Manőver Áttörés alkalmas
    Pajzsrongáló
  Táp SUM: +0
  Súly: súlyos;  Min Erő: 3
  Megjegyzés: -
```

```
Csatacsákány
  Hossz: 3
  Forgatás: egykezes
  Aktorok:
    lándzsahegy-rövid-keskeny
      Sebzésjelleg: szúró
      Sebzéstípus: elsődleges
      TÉ: 3;  VÉ: 3;  SP: +5
      Sebesség: 8
      Átütés: 4
      Erőlimit: 99
    buzogányfej-tompa
      Sebzésjelleg: zúzó
      Sebzéstípus: másodlagos
      TÉ: 3;  VÉ: 1;  SP: +6
      Sebesség: 8
      Átütés: 0
      Erőlimit: 99
  Felszerelés pont: 1
  Extrák:
    Beakad (40%)
    Pajzsrongáló
  Táp SUM: -2
  Súly: nehéz;  Min Erő: 2
  Megjegyzés: -
```

```
Harci kalapács
  Hossz: 7
  Forgatás: kétkezes
  Aktorok:
    buzogányfej-tompa
      Sebzésjelleg: zúzó
      Sebzéstípus: elsődleges
      TÉ: 7;  VÉ: 5;  SP: +9
      Sebesség: 10
      Átütés: 0
      Erőlimit: 99
    lándzsahegy-rövid-keskeny
      Sebzésjelleg: szúró
      Sebzéstípus: másodlagos
      TÉ: 7;  VÉ: 7;  SP: +7
      Sebesség: 10
      Átütés: 4
      Erőlimit: 99
  Felszerelés pont: 2;  Akadály: 1
  Extrák:
    Fegyvertörésre alkalmas
    Manőver Lovas megakasztása
    Beszorítható (nagyon)
    Manőver Áttörés alkalmas
    Pajzsrongáló
  Táp SUM: +2
  Súly: súlyos;  Min Erő: 3
  Megjegyzés: -
```

### Ostorharc

```
Korbács
  TÉ: 3;  VÉ: 1;  SP: +3
  Sebesség: 7
  Hossz: 3
  Átütés: 0
  Erőlimit: 2
  Aktorok:
    botvég
  Sebzésjelleg: zúzó
  Sebzéstípus: elsődleges
  Forgatás: egykezes
  Felszerelés pont: 0
  Extrák:
    Fegyvertörésre alkalmatlan
    SFÉ dupla ellene
    Pajzs megkerülése
    Fegyvertörés-immunis
  Táp SUM: +0
  Súly: átlagos;  Min Erő: -
  Megjegyzés: -
```

```
Ostor
  TÉ: 9;  VÉ: 7;  SP: +5
  Sebesség: 9
  Hossz: 9
  Átütés: 0
  Erőlimit: 3
  Aktorok:
    botvég
  Sebzésjelleg: zúzó
  Sebzéstípus: elsődleges
  Forgatás: egykezes
  Felszerelés pont: 0
  Extrák:
    Lefegyverzésre alkalmas
    Fegyvertörésre alkalmatlan
    SFÉ dupla ellene
    Beszorítható (nagyon)
    Pajzs megkerülése
    Fegyvertörés-immunis
    Manőver Távoltartás alkalmas
  Táp SUM: -1
  Súly: átlagos;  Min Erő: -
  Megjegyzés: -
```

```
Ostorkard
  TÉ: 9;  VÉ: 7;  SP: +7
  Sebesség: 11
  Hossz: 9
  Átütés: 0
  Erőlimit: 99
  Aktorok:
    vágóél-íves-átlagos
  Sebzésjelleg: vágó-íves
  Sebzéstípus: elsődleges
  Forgatás: egykezes
  Felszerelés pont: 0
  Extrák:
    Önsebzés-kockázat: nagy
    Lefegyverzésre alkalmas
    Fegyvertörésre alkalmatlan
    Páncéltalant jobban sebez
    SFÉ dupla ellene
    Beszorítható (nagyon)
    Pajzs megkerülése
    Fegyvertörés-immunis
    Manőver Távoltartás alkalmas
  Táp SUM: -5
  Súly: átlagos;  Min Erő: -
  Megjegyzés: Urumi néven is ismert.
```

---

A lenti fegyverek értékei kézzel írtak (`data/sources/fegyverek/fegyverek_fixed.json`), nem a generátor modelljéből jönnek. Nincs öröklés: csak a felsorolt extrák hatnak, a Táp SUM is csak ezekből számol.

### Fix fegyverek

```
Garott
  TÉ: 0;  VÉ: 0;  SP: +8
  Sebesség: -
  Hossz: -1
  Átütés: 0
  Erőlimit: 5
  Aktorok: -
  Sebzésjelleg: vágó-íves
  Sebzéstípus: elsődleges
  Forgatás: kétkezes
  Felszerelés pont: 0
  Extrák:
    Belharcos fegyver
    SFÉ dupla ellene
    Manőver Rávetődés hátulról alkalmas
    Övön hordható
  Táp SUM: -3
  Súly: könnyű;  Min Erő: -
  Megjegyzés: Sebzés: SP:+8 az 1. körben, +4 SP a további körökben (a fenti SP
    mező az 1. kör értékét adja). Siker esetén (Orvtámadás Harci helyzet
    követelmény) azonnal Belharci helyzet alakul ki, a hurok az áldozat nyakára
    feszül. Áldozat Leforgatás/Irányítás manőverrel terelhető. Szabadulás:
    Belharcból kibontakozás manőver, Nehézség:9 (magasabb, mint az alap). A
    Garott használója is kiszolgáltatott: Helyhez kötve módosítókat szenved el.
```

```
Hárító: Csatakesztyű
  TÉ: 0;  VÉ: 2;  SP: +0
  Sebesség: 99
  Hossz: 0
  Átütés: 0
  Erőlimit: 99
  Aktorok: -
  Sebzésjelleg: zúzó
  Sebzéstípus: elsődleges
  Forgatás: egykezes
  Felszerelés pont: 0
  Extrák:
    Manőver Lefegyverzés ellene nehezebb
    Fegyvertörés-immunis
    Övön hordható
  Táp SUM: +2
  Súly: átlagos;  Min Erő: -
  Megjegyzés: Hárítófegyver: csak a gyengébb kézben forgatható, a Hárítófegyver
    használat fortéllyal. Nem támadhat vele - a fenti mód csak a passzív
    VÉ-bónuszt jelzi. Ha mindkét kéz hárítófegyvert forgat, akkor is csak ennyi
    VÉ jár, további bónusz nem.
```

```
Hárító: Alkarvédő
  TÉ: 0;  VÉ: 2;  SP: -10
  Sebesség: 99
  Hossz: 0
  Átütés: 0
  Erőlimit: 0
  Aktorok: -
  Sebzésjelleg: zúzó
  Sebzéstípus: elsődleges
  Forgatás: egykezes
  Felszerelés pont: 0
  Extrák:
    Belharcos fegyver
    Fegyvertörés-immunis
    Hárítás csak rövid fegyver ellen
    Övön hordható
  Táp SUM: -1
  Súly: átlagos;  Min Erő: -
  Megjegyzés: Hárítófegyver: csak a gyengébb kézben forgatható, a Hárítófegyver
    használat fortéllyal. Az SP:-10 arra a (nem rendeltetésszerű) esetre
    vonatkozik, ha támadásra próbálják használni.
```

```
Hárító: Tonfa
  TÉ: 0;  VÉ: 2;  SP: -3
  Sebesség: 6
  Hossz: 0
  Átütés: 0
  Erőlimit: 0
  Aktorok: -
  Sebzésjelleg: zúzó
  Sebzéstípus: elsődleges
  Forgatás: egykezes
  Felszerelés pont: 0
  Extrák:
    Belharcos fegyver
    Manőver Lefegyverzés ellene nehezebb
    Hárítás csak rövid fegyver ellen
    Övön hordható
  Táp SUM: -1
  Súly: könnyű;  Min Erő: -
  Megjegyzés: Hárítófegyver: csak a gyengébb kézben forgatható, a Hárítófegyver
    használat fortéllyal. Az SP:-3 arra a (nem rendeltetésszerű) esetre
    vonatkozik, ha támadásra próbálják használni.
```

```
Hárító: Köpeny
  TÉ: 0;  VÉ: 3;  SP: -20
  Sebesség: 99
  Hossz: 0
  Átütés: 0
  Erőlimit: 0
  Aktorok: -
  Sebzésjelleg: zúzó
  Sebzéstípus: elsődleges
  Forgatás: egykezes
  Felszerelés pont: 0
  Extrák:
    Hárítás csak rövid fegyver ellen
    Övön hordható
  Táp SUM: -4
  Súly: könnyű;  Min Erő: -
  Megjegyzés: Hárítófegyver: csak a gyengébb kézben forgatható, a Hárítófegyver
    használat fortéllyal. Az SP:-20 arra a (nem rendeltetésszerű) esetre
    vonatkozik, ha támadásra próbálják használni.
```

```
Kopja, harci
  TÉ: 13;  VÉ: 13;  SP: +10
  Sebesség: 99
  Hossz: 4
  Átütés: 5
  Erőlimit: 0
  Aktorok: -
  Sebzésjelleg: szúró
  Sebzéstípus: elsődleges
  Forgatás: kétkezes
  Felszerelés pont: 2;  Akadály: 2
  Extrák:
    Kopja lovas rohamban
    Lefegyverzésre alkalmatlan
  Táp SUM: +3
  Súly: átlagos;  Min Erő: -
  Megjegyzés: Csak lovon használható, Lándzsavívás harcmodorban forgatandó. A
    fegyver rögzített volta miatt a személyes Erőbónusz nem számít (Erőlimit:0)
    - a ló lendülete már beszámításra került a Sebzés értékbe. Lovas roham
    taktika esetén a Sebzéshez +10 SP bónusz jár (a fenti SP mező ezt NEM
    tartalmazza).
```

```
Kopja, torna
  TÉ: 13;  VÉ: 13;  SP: -3
  Sebesség: 99
  Hossz: 4
  Átütés: 0
  Erőlimit: 0
  Aktorok: -
  Sebzésjelleg: szúró
  Sebzéstípus: elsődleges
  Forgatás: kétkezes
  Felszerelés pont: 2;  Akadály: 2
  Extrák:
    Kopja lovas rohamban
    Lefegyverzésre alkalmatlan
  Táp SUM: +3
  Súly: átlagos;  Min Erő: -
  Megjegyzés: Puhafa, lovagi tornákra való. A fegyver rögzített volta miatt a
    személyes Erőbónusz nem számít (Erőlimit:0) - a ló lendülete már
    beszámításra került a Sebzés értékbe. Lovas roham taktika esetén a Sebzéshez
    +10 SP bónusz jár (a fenti SP mező ezt NEM tartalmazza).
```

```
Kis Pajzs
  TÉ: 1;  VÉ: 3;  SP: +0
  Sebesség: 6
  Hossz: 0
  Átütés: 0
  Erőlimit: 0
  Aktorok: -
  Sebzésjelleg: zúzó
  Sebzéstípus: elsődleges
  Forgatás: egykezes
  Felszerelés pont: 0
  Extrák:
    Belharcos fegyver
  Táp SUM: +2
  Súly: könnyű;  Min Erő: -
  Megjegyzés: -
```

```
Közepes Pajzs
  TÉ: 1;  VÉ: 10;  SP: +0
  Sebesség: 7
  Hossz: 0
  Átütés: 0
  Erőlimit: 2
  Aktorok: -
  Sebzésjelleg: zúzó
  Sebzéstípus: elsődleges
  Forgatás: egykezes
  Felszerelés pont: 1
  Extrák:
    Belharcos fegyver
    Manőver Áttörés alkalmas
  Táp SUM: +3
  Súly: átlagos;  Min Erő: 1
  Megjegyzés: -
```

```
Nagy Pajzs
  TÉ: 1;  VÉ: 16;  SP: +0
  Sebesség: 9
  Hossz: 0
  Átütés: 0
  Erőlimit: 4
  Aktorok: -
  Sebzésjelleg: zúzó
  Sebzéstípus: elsődleges
  Forgatás: egykezes
  Felszerelés pont: 2
  Extrák:
    Belharcos fegyver
    Manőver Áttörés alkalmas
  Táp SUM: +3
  Súly: nehéz;  Min Erő: 2
  Megjegyzés: Legfeljebb 2 fegyverhossz-kategóriájú fegyver lehet a másik
    kézben. Minden plusz 1 fegyverhossz-kategória TÉ:-3 büntetést ad.
```
