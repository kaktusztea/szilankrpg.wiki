# STUDY — Fegyvergenerátor: régi vs v2 fegyverkészlet összehasonlítás

Forrás: `data/tables/fegyverek.json` (régi, webapp runtime) vs
`data/fegyvergenerator/fegyverek.generated.json` (v2 generátor, elsődleges mód).

Generáló szkript: `code/balance/fegyverek_regi_uj_osszehasonlitas.py` (az éles repóban,
`szilank.code`) — futtatható, újragenerálja ezt az adatot, ha a fegyverkészlet változik.

A Δ oszlopok az **új − régi** különbséget mutatják (pozitív = az új verzióban nagyobb).

## Konklúzió

A v2 generátor nem egyszerű "mindent feljebb vett" hangolás, hanem egy **strukturális
áthelyezés a TÉ/VÉ-ről az SP-re**, különösen a lándzsás/szálfegyvereknél:

- **Lándzsavívó**: TÉ átlag **-0.8**, VÉ átlag **-1.4**, SP átlag **+5.6** — a Pika/Lándzsa
  kategóriában mindkét harcérték lejjebb ment, miközben az SP hatalmasat nőtt (pl. Pika
  SP 2-4 → 8-10). A régi verzióban a hosszú fegyverek ereje a magas TÉ/VÉ-ben ült
  (16/16 a Pikánál), az új verzióban inkább a sebzésben.
- **Kardvívó**: TÉ átlag +0.8, VÉ átlag **+1.9**, SP átlag +2.3 — a kardok összességében
  erősödtek minden dimenzióban, nagy szórással (Kard Slan-variánsok +4-5, Vívóbot +8 SP).
- **Ostorharc**: mindhárom dimenzióban jelentősen erősödött (Ostor TÉ+4/VÉ+5/SP+4).
- **Romboló**: TÉ átlag **-1.2**, VÉ +0.4, SP +1.2 — enyhén TÉ-gyengült, részben
  kompenzálva VÉ/SP-vel.
- **Közelharci**: viszonylag stabil (+0.3/+0.8/+1.2), a legkisebb elmozdulás.

**Kiugró egyedi esetek**:
- **Kard, mesterkard (1K)**: VÉ 2→8 (+6) — a legnagyobb VÉ-ugrás.
- **Vívóbot**: SP -5→3 (+8) — teljesen más karakterű fegyver lett (negatív SP-s "gyenge,
  gyors" helyett normál sebző).
- **Buzogány, shadleki**: TÉ-3, VÉ-3, SP±0 — tisztán gyengült minden fronton, nincs
  kompenzáció.
- **Csatacsákány**: Átütés -6 — a legnagyobb átütés-csökkenés.
- **Alabárd**: Átütés -5 (Z mód), miközben SP +6 — az Átütés-vesztést az SP-növekedés
  valószínűleg túlkompenzálja páncélozott célok ellen is.

Ha a v2 fegyverkészletet a harcszimulátorba is bevezetjük, a korábbi tükör-harc/túlerő
elemzést újra kell futtatni vele — a Pika/Lándzsa dominanciája várhatóan más jellegű lesz
(kevesebb tévesztés-alapú VÉ-erózió, több nyers SP-alapú kimenet).

## Kardvívó (29 db)

| Fegyver (régi név) | TÉ régi | TÉ új | TÉ Δ | VÉ régi | VÉ új | VÉ Δ | SP régi | SP új | SP Δ | Seb. régi | Seb. új | Seb. Δ | Átütés Δ |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| Kard, Pugoss | 4 | 3 | -1 | 4 | 3 | -1 | 3 | 4 | +1 | 6 | 6 | ±0 | ±0 |
| Kard, Slan 1K | 5 | 7 | +2 | 3 | 7 | +4 | 6 | 10 | +4 | 7 | 7 | ±0 | -2 |
| Kard, Slan 2K | 7 | 7 | ±0 | 4 | 7 | +3 | 6 | 10 | +4 | 7 | 7 | ±0 | -2 |
| Kard, Slan csatakard | 8 | 10 | +2 | 7 | 10 | +3 | 9 | 13 | +4 | 9 | 8 | -1 | -2 |
| Kard, Slan rövid | 3 | 4 | +1 | 2 | 4 | +2 | 4 | 6 | +2 | 6 | 6 | ±0 | ±0 |
| Kard, dzsenn szablya | 5 | 4 | -1 | 5 | 4 | -1 | 4 | 6 | +2 | 6 | 8 | +2 | ±0 |
| Kard, emrelin | 5 | 6 | +1 | 4 | 6 | +2 | 4 | 5 | +1 | 7 | 7 | ±0 | ±0 |
| Kard, handzsár | 5 | 4 | -1 | 3 | 4 | +1 | 4 | 7 | +3 | 7 | 9 | +2 | ±0 |
| Kard, hiequar | 4 | 4 | ±0 | 3 | 4 | +1 | 4 | 6 | +2 | 7 | 7 | ±0 | -1 |
| Kard, hosszú | 4 | 6 | +2 | 4 | 6 | +2 | 4 | 5 | +1 | 7 | 7 | ±0 | ±0 |
| Kard, jatagán | 3 | 3 | ±0 | 2 | 3 | +1 | 1 | 4 | +3 | 6 | 6 | ±0 | ±0 |
| Kard, khossas | 4 | 6 | +2 | 3 | 6 | +3 | 4 | 5 | +1 | 7 | 7 | ±0 | ±0 |
| Kard, kétkezes | 7 | 10 | +3 | 5 | 10 | +5 | 8 | 9 | +1 | 9 | 9 | ±0 | ±0 |
| Kard, kígyó | 3 | 4 | +1 | 4 | 4 | ±0 | 3 | 6 | +3 | 7 | 8 | +1 | ±0 |
| Kard, lovag | 6 | 6 | ±0 | 4 | 6 | +2 | 6 | 6 | ±0 | 8 | 8 | ±0 | -1 |
| Kard, mesterkard (1K) | 5 | 8 | +3 | 2 | 8 | +6 | 5 | 7 | +2 | 8 | 8 | ±0 | ±0 |
| Kard, mesterkard (2K) | 7 | 8 | +1 | 4 | 8 | +4 | 5 | 7 | +2 | 8 | 8 | ±0 | ±0 |
| Kard, másfélkezes (1K) | 4 | 8 | +4 | 3 | 8 | +5 | 5 | 6 | +1 | 8 | 7 | -1 | ±0 |
| Kard, másfélkezes (2K) | 6 | 8 | +2 | 5 | 8 | +3 | 5 | 6 | +1 | 8 | 7 | -1 | ±0 |
| Kard, rapír | 4 | 4 | ±0 | 4 | 4 | ±0 | 3 | 6 | +3 | 7 | 7 | ±0 | +1 |
| Kard, rövid | 3 | 4 | +1 | 2 | 4 | +2 | 2 | 3 | +1 | 7 | 6 | -1 | ±0 |
| Kard, szablya | 4 | 4 | ±0 | 4 | 4 | ±0 | 3 | 6 | +3 | 7 | 8 | +1 | ±0 |
| Mara-sequor 1K | 6 | 8 | +2 | 4 | 8 | +4 | 6 | 11 | +5 | 7 | 7 | ±0 | ±0 |
| Mara-sequor 2K | 7 | 8 | +1 | 5 | 8 | +3 | 6 | 11 | +5 | 7 | 7 | ±0 | -2 |
| Meneth | 3 | 3 | ±0 | 2 | 3 | +1 | 4 | 4 | ±0 | 7 | 6 | -1 | ±0 |
| Predoci egyeneskard | 5 | 6 | +1 | 4 | 6 | +2 | 4 | 5 | +1 | 7 | 7 | ±0 | ±0 |
| Sequor | 4 | 3 | -1 | 3 | 3 | ±0 | 4 | 4 | ±0 | 6 | 6 | ±0 | ±0 |
| Tőrkard | 4 | 4 | ±0 | 4 | 4 | ±0 | 2 | 6 | +4 | 6 | 7 | +1 | +1 |
| Vívóbot | 4 | 3 | -1 | 4 | 3 | -1 | -5 | 3 | +8 | 7 | 6 | -1 | ±0 |

## Közelharci (17 db)

| Fegyver (régi név) | TÉ régi | TÉ új | TÉ Δ | VÉ régi | VÉ új | VÉ Δ | SP régi | SP új | SP Δ | Seb. régi | Seb. új | Seb. Δ | Átütés Δ |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| Béltépő | 2 | 2 | ±0 | 0 | 2 | +2 | 1 | 3 | +2 | 6 | 6 | ±0 | ±0 |
| Dzsambia | 2 | 2 | ±0 | 2 | 2 | ±0 | 0 | 2 | +2 | 6 | 5 | -1 | ±0 |
| Kriszkés | 2 | 2 | ±0 | 1 | 2 | +1 | 3 | 2 | -1 | 6 | 6 | ±0 | ±0 |
| Kés | 1 | 1 | ±0 | 1 | 1 | ±0 | 0 | 1 | +1 | 6 | 5 | -1 | ±0 |
| Levéltőr | 2 | 2 | ±0 | 3 | 2 | -1 | 1 | 2 | +1 | 6 | 6 | ±0 | ±0 |
| Markolatgomb | -1 | -1 | ±0 | -2 | -2 | ±0 | 0 | 0 | ±0 | 6 | 5 | -1 | ±0 |
| Méregfog | 1 | 3 | +2 | 1 | 3 | +2 | 0 | 2 | +2 | 6 | 6 | ±0 | ±0 |
| Pugoss | 3 | 3 | ±0 | 2 | 3 | +1 | 1 | 4 | +3 | 6 | 6 | ±0 | ±0 |
| Puszta kéz | -3 | -3 | ±0 | -3 | -3 | ±0 | -5 | -5 | ±0 | 6 | 5 | -1 | ±0 |
| Puszta kéz Belharcban | 0 | 0 | ±0 | 0 | 0 | ±0 | 0 | 0 | ±0 | 6 | 5 | -1 | ±0 |
| Ramiera | 3 | 3 | ±0 | 3 | 3 | ±0 | 2 | 4 | +2 | 6 | 6 | ±0 | ±0 |
| Tőr | 2 | 3 | +1 | 1 | 3 | +2 | 1 | 2 | +1 | 6 | 6 | ±0 | ±0 |
| Tőr, Slan | 2 | 4 | +2 | 1 | 4 | +3 | 2 | 6 | +4 | 6 | 6 | ±0 | ±0 |
| Tőr, kígyó | 2 | 2 | ±0 | 2 | 2 | ±0 | 2 | 2 | ±0 | 6 | 6 | ±0 | ±0 |
| Tőr, páncélszúró | 3 | 3 | ±0 | 0 | 3 | +3 | 1 | 4 | +3 | 7 | 6 | -1 | ±0 |
| Tőr, ököl | 0 | 0 | ±0 | -3 | -3 | ±0 | 0 | 0 | ±0 | 6 | 5 | -1 | ±0 |
| Vasököl / páncélkesztyű | -1 | -1 | ±0 | -2 | -2 | ±0 | 0 | 0 | ±0 | 6 | 5 | -1 | ±0 |

## Lándzsavívó (9 db)

| Fegyver (régi név) | TÉ régi | TÉ új | TÉ Δ | VÉ régi | VÉ új | VÉ Δ | SP régi | SP új | SP Δ | Seb. régi | Seb. új | Seb. Δ | Átütés Δ |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| Alabárd S+V | 10 | 8 | -2 | 10 | 10 | ±0 | 4 | 10 | +6 | 9 | 12 | +3 | ±0 |
| Alabárd Z | 7 | 8 | +1 | 10 | 10 | ±0 | 4 | 10 | +6 | 9 | 12 | +3 | -5 |
| Bot, hosszú | 6 | 7 | +1 | 8 | 7 | -1 | 1 | 5 | +4 | 7 | 7 | ±0 | ±0 |
| Lándzsa, keskeny hegyű | 12 | 10 | -2 | 13 | 10 | -3 | 2 | 8 | +6 | 7 | 9 | +2 | ±0 |
| Lándzsa, széles hegyű | 12 | 10 | -2 | 13 | 10 | -3 | 4 | 10 | +6 | 7 | 9 | +2 | ±0 |
| Pika, keskeny hegyű | 16 | 13 | -3 | 16 | 13 | -3 | 2 | 8 | +6 | 10 | 10 | ±0 | ±0 |
| Pika, széles hegyű | 16 | 13 | -3 | 16 | 13 | -3 | 4 | 10 | +6 | 10 | 10 | ±0 | ±0 |
| Szigony, egykezes | 4 | 5 | +1 | 5 | 5 | ±0 | 2 | 8 | +6 | 8 | 7 | -1 | ±0 |
| Szigony, kétkezes | 7 | 9 | +2 | 9 | 9 | ±0 | 4 | 8 | +4 | 9 | 9 | ±0 | ±0 |

## Ostorharc (3 db)

| Fegyver (régi név) | TÉ régi | TÉ új | TÉ Δ | VÉ régi | VÉ új | VÉ Δ | SP régi | SP új | SP Δ | Seb. régi | Seb. új | Seb. Δ | Átütés Δ |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| Korbács | 3 | 3 | ±0 | 0 | 1 | +1 | -1 | 3 | +4 | 6 | 7 | +1 | ±0 |
| Ostor | 5 | 9 | +4 | 2 | 7 | +5 | 1 | 5 | +4 | 8 | 9 | +1 | ±0 |
| Ostorkard | 10 | 9 | -1 | 10 | 7 | -3 | 3 | 7 | +4 | 8 | 11 | +3 | ±0 |

## Romboló (12 db)

| Fegyver (régi név) | TÉ régi | TÉ új | TÉ Δ | VÉ régi | VÉ új | VÉ Δ | SP régi | SP új | SP Δ | Seb. régi | Seb. új | Seb. Δ | Átütés Δ |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| Balta | 2 | 2 | ±0 | 0 | 2 | +2 | 2 | 4 | +2 | 7 | 7 | ±0 | ±0 |
| Bot, furkós | 3 | 3 | ±0 | 2 | 3 | +1 | -1 | 3 | +4 | 7 | 6 | -1 | ±0 |
| Bot, rövid | 3 | 2 | -1 | 2 | 2 | ±0 | -3 | 1 | +4 | 6 | 4 | -2 | ±0 |
| Buzogány, egykezes | 4 | 3 | -1 | 2 | 1 | -1 | 4 | 6 | +2 | 7 | 8 | +1 | ±0 |
| Buzogány, kétkezes | 7 | 7 | ±0 | 2 | 5 | +3 | 8 | 9 | +1 | 9 | 10 | +1 | -5 |
| Buzogány, láncos | 6 | 3 | -3 | 2 | 1 | -1 | 4 | 6 | +2 | 7 | 8 | +1 | ±0 |
| Buzogány, shadleki | 6 | 3 | -3 | 3 | 0 | -3 | 5 | 5 | ±0 | 7 | 8 | +1 | -1 |
| Buzogány, tollas | 3 | 2 | -1 | 1 | -1 | -2 | 4 | 3 | -1 | 6 | 6 | ±0 | ±0 |
| Csatabárd, egykezes | 4 | 2 | -2 | 2 | 2 | ±0 | 4 | 4 | ±0 | 7 | 8 | +1 | -1 |
| Csatabárd, kétkezes | 6 | 5 | -1 | 3 | 5 | +2 | 8 | 7 | -1 | 9 | 10 | +1 | -2 |
| Csatacsákány | 5 | 3 | -2 | 2 | 3 | +1 | 5 | 5 | ±0 | 8 | 7 | -1 | -6 |
| Harci kalapács | 7 | 7 | ±0 | 2 | 5 | +3 | 7 | 9 | +2 | 9 | 10 | +1 | ±0 |

## Kategóriánkénti átlag delta

| Kategória | db | TÉ Δ átlag | VÉ Δ átlag | SP Δ átlag |
|---|---|---|---|---|
| kardvívó | 29 | +0.8 | +1.9 | +2.3 |
| közelharci | 17 | +0.3 | +0.8 | +1.2 |
| lándzsavívó | 9 | -0.8 | -1.4 | +5.6 |
| ostorharc | 3 | +1.0 | +1.0 | +4.0 |
| romboló | 12 | -1.2 | +0.4 | +1.2 |

## Régi rekordoknak nincs új megfelelője

- Garott
- Kard, fejvadász
- Kard, Lagoss
- Kopja, harci
- Kopja, torna
- Tőr, hárító

## Új fegyvereknek nincs régi megfelelője

- Kő
- Lándzsa, átlagos
