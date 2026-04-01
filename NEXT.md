# Következő lépések a fejlesztésben

<br />

## Inkonzisztenciák

### 1. Számítási hiba az FP példában (061_02_faradsag_pont.md)

A Cravignon-példában aritmetikai hiba van:
- `k20` dobás: 19
- `19-5+2 = 14 SP`   ← HIBÁS! `19-5+2 = 16`

A helyes eredmény `16 SP`, nem `14`.

Ezen felül az `SP→FP` átváltás is zavaros:
- `14 SP → 5 ÉP` (azaz 4 FP és 1 ÉP)" - de a „Minden 5. FP okoz 1 ÉP" szabály szerint 14 FP → 12 FP + 2 ÉP = 14 rubrika, nem 5.
- `9 SP → 3 FP` — ez sem egyezik semmilyen dokumentált szabállyal (9/3=3 lenne, de ilyen osztó nincs leírva).

Úgy tűnik, a példa egy nem dokumentált SP→FP konverziós szabályt használ (kb. SP/3 = FP rubrika), ami sehol sincs lefektetve a rendszerben.


A „Még 2 rubrika és S4-be kerül" is hibás: Cravignon 14 ÉP-je S1:4, S2:4, S3:3, S4:3 eloszlású.

8 rubrika után S3 üres, tehát 3 rubrika kell S4-ig, nem 2.


<br />

---
## Fegyver hangolás: jelenlegi helyzet

A régi rendszerben az SP→ÉP táblázat "tompította" a sebzést (pl. 15 SP = 5 ÉP). Most SP=ÉP, tehát
minden SP közvetlenül ÉP. Az ÉP-t kompenzáltuk (28+Edz×4), de nézzük meg, hogy a fegyverek SP értékei
arányosak-e.

### Elemzés

Egy átlagos karakter `(Edz:0) = 28 ÉP, 4 kategória × 7 ÉP`.

Tipikus sebzés egy hosszú karddal (`SP:+4`, `Erő:+3`):

```
- Minimum: k20(1) + 7 = 8 SP → 8 ÉP (egy csapásból S2!)
- Átlag: k20(10) + 7 = 17 SP → 17 ÉP (egy csapásból S3!)
- Maximum: k20(20) + 7 = 27 SP → 27 ÉP (majdnem instant kill)
```

#### Páncéllal (láncing `SFÉ:10`)

```
- Minimum: 8 - 10 = 0 ÉP (felfogja)
- Átlag: 17 - 10 = 7 ÉP (S1 → S2 határ)
- Maximum: 27 - 10 = 17 ÉP (S3!)
```

A páncélos szituáció jól néz ki. A páncél nélküli viszont brutális – egy átlagos csapás majdnem megöl.
Ez lehet szándékos (realisztikus), de ha nem:

### Javaslatok

Ha a jelenlegi halálosság szándékos (páncél nélkül harcolni = halál): nem kell hangolni, a fegyver SP-k jók. Ha tompítani szeretnéd, két opció:

#### A) Fegyver SP-k csökkentése ~2-3 ponttal

| Fegyver             | Jelenlegi SP | Javasolt SP | Indoklás                           |
| ------------------- | ------------ | ----------- | ---------------------------------- |
| Tőr                 | +1           | +1          | OK                                 |
| Rövidkard           | +2           | +1          | kicsit túl erős                    |
| Hosszú kard         | +4           | +3          | a leggyakoribb fegyver, ez a kulcs |
| Kétkezes kard       | +8           | +6          | túl brutális                       |
| Buzogány, egykezes  | +4           | +3          |                                    |
| Buzogány, kétkezes  | +8           | +6          |                                    |
| Csatabárd, kétkezes | +8           | +6          |                                    |
| Harci kalapács      | +7           | +5          |                                    |
| Lovagkard           | +6           | +5          |                                    |
| Másfélkezes         | +5           | +4          |                                    |
| Lándzsa, széles     | +4           | +3          |                                    |
| Kopja, harci        | +10          | +8          |                                    |

#### B) Nem hangolni, hanem az ÉP alapot emelni

Ha az `ÉP` alapot `28`-ról pl. `32`-re emeled (és `Edzettség ×4` marad), akkor az átlagos karakter `32 ÉP`-s (`8/8/8/8`),
és a fegyver `SP`-ket nem kell piszkálni.

Véleményem: az `SP` értékek a régi rendszerben is ezek voltak, és ott a táblázat tompított. Most a tompítás az `ÉP`-ben van. A páncélos harc jól működik. A páncél nélküli harc halálos – ami realisztikus. Ha ez a szándék, ne hangolj. Ha kicsit kevésbé halálosat akarsz, az A) opciót javaslom a kétkezes fegyverekre (`SP:-2`) és a hosszú kardra (`SP:-1`).

<br />

---
## `ÉP` reform

```
ÉP alap: 28
 + Edzettség x 4
```

Végigvezetni a doksin.

- [ÉP / FP](https://github.com/kaktusztea/szilankrpg/blob/master/md/010_10_01_ep_fp.md)
- [Életerő Pont](https://github.com/kaktusztea/szilankrpg/blob/master/md/061_01_eletero_pont.md)
- [Példaharcok adaptálása](https://github.com/kaktusztea/szilankrpg/blob/master/md/064_03_peldaharc.md)
- [Fáradtság Pont regenerálódása](https://github.com/kaktusztea/szilankrpg/blob/master/md/010_10_01_ep_fp.md#f%C3%A1radts%C3%A1g-pont-fp)
- [Sebesülés](https://github.com/kaktusztea/szilankrpg/blob/master/md/061_03_sebesules.md)
- [Példa Sebesülésre](https://github.com/kaktusztea/szilankrpg/blob/master/md/061_05_pelda_sebesulesre.md)
- [Többszörös találat](https://github.com/kaktusztea/szilankrpg/blob/master/md/064_02_04_talalat.md):
  - most `+5  →  +2 SP`
  - legyen: `+5  →  +3 SP`
- [Sebzés](https://github.com/kaktusztea/szilankrpg/blob/master/md/064_02_07_sebzes.md)
- [Alakzat ÉP](https://github.com/kaktusztea/szilankrpg/blob/master/md/065_03_harc_alakzatban.md#alakzat-%C3%A9p)
- [Csonkolás manőver](https://github.com/kaktusztea/szilankrpg/blob/master/md/066_05_altalanos_manoverek.md#csonkol%C3%A1s)
- [Elpusztíthatatlan fortély](https://github.com/kaktusztea/szilankrpg/blob/master/md/fortelyok.harci/elpusztithatatlan.md)

<br />

---
## Harci láz

- legyen sima képzettség
- képzettségpróba `3` féle lehet.
  - Kör elején MINDIG kell dobni!
  - Egyébként akkor, ha valamelyik feltétel teljesül

```
12: Ha megöltél valaki
    Ha S kategóriányi ÉP-t kapsz be
15: Ha okoztál sebzést
    Ha Sebzést kaptál
18: Minden kör elején
```

Te választod ki, hogy `Hátrány-1,2`, vagy `Előny+1,2`-vel dobod a képzettségpróbát.

```
Siker:   1 fokozattal feljebb ugrasz
Kudarc: -1 fokozat lejjebb ugrasz
```

- Ha `Előny+2`-vel dobsz, de elrontod, akkor kizökkensz és a harc során már nem is kerülhetsz be
- Ha `Hátrány-2`-vel dobsz (hogy lejjebb kerülj) és még így is siker, akkor automatikusan 4.fokozat

## Bónuszok: képzettség szintje

```
1.fokozat: fél bónusz
           +TÉ,SP: +5   virtuális ÉP X
2.fokozat: teljes harc bónusz
           +TÉ,SP: +10
3.fokozat: teljes harc bónusz, Sebzés Előny+1,
           bárki ellenfelet megtámadsz
           +TÉ,SP: +15
4.fokozat: teljes harc bónusz, Sebzés Előny+1,
           berserk, bárkit (barátot is), aki legközelebb van
           +TÉ,SP: +20
```

Rendszeres alkalmazása kizárja a harcművészetek tanulását - pl. Slan - mert teljesen szétzilálja a lelki békét.

<br />

---
## [069_03_MGT](https://github.com/kaktusztea/szilankrpg/blob/master/md/069_03_MGT.md)

Átnevezni: Vért/páncél MGT. Az összefoglaló MGT oldal legyen a toplevel - ne pedig ez.

<br />

---
## Jobban struktúrálni fegyver Megjegyzéseket 🕓

- Doksiban
- Karakteralkotóban (2 sorra formázni)
- Ha döntünk, hogy az SFÉ modellt átalakítjuk (vagy nem), akkor foglalkozzunk ezzel 🕓

<br />

---
## Fegyver megjegyzések a Harc fülre is 🕓

Fegyver sorok magasságát lehet ezért 2 sornyira emelni.

Ha döntünk, hogy az SFÉ modellt átalakítjuk (vagy nem), akkor foglalkozzunk ezzel 🕓

<br />

---
## Szöveggondozás és "Nyesegetés"

Next: [Harc alakzatban](https://github.com/kaktusztea/szilankrpg/blob/master/md/065_03_harc_alakzatban.md)

- Átolvasni a kész fejezeteket: fogalmazás, helyesírás, tördelés, formázás.
- Alaprendszer általános átnézése.
- Túlbonyolított részek összegyűjtése: mi blokkolja a gördülékenységet, a játék sebességét? Ami blokkol, azt egyszerűsítéseni.

<br />

---
## Főoldal átrendezése 🕓

Tradíciókat (5. fejezet) a Mágia alá áttenni?

Még ne, várjuk meg a Slan és Fejvadász Tradíciók sorsát.

---
## [Lopás/kirablás szituáció](https://github.com/kaktusztea/szilankrpg/blob/master/md/szituaciok/lopas_kirablas.md)

Ellenpróbássá alakítani.

A Lopás képzettség leírásánál levő "Próba" szekciót is ellenpróbássá alakítani.

Van olyan próba egyáltalán, amikor nem ellenpróbás a szitu? Szerintem nincs.

<br />

---
## [Karakteralkotó ods](TODO.karakteralkoto.ods)

Implementálni a csinálható részeket.