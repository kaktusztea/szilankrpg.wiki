# Fegyver hangolás: jelenlegi helyzet

A régi rendszerben az SP→ÉP táblázat "tompította" a sebzést (pl. 15 SP = 5 ÉP). Most SP=ÉP, tehát
minden SP közvetlenül ÉP. Az ÉP-t kompenzáltuk (28+Edz×4), de nézzük meg, hogy a fegyverek SP értékei
arányosak-e.

## Elemzés

Egy átlagos karakter `(Edz:0) = 28 ÉP, 4 kategória × 7 ÉP`.

Tipikus sebzés egy hosszú karddal (`SP:+4`, `Erő:+3`):

- Minimum: k20(1) + 7 = 8 SP → 8 ÉP (egy csapásból S2!)
- Átlag: k20(10) + 7 = 17 SP → 17 ÉP (egy csapásból S3!)
- Maximum: k20(20) + 7 = 27 SP → 27 ÉP (majdnem instant kill)

#### Páncéllal (láncing `SFÉ:10`)

- Minimum: 8 - 10 = 0 ÉP (felfogja)
- Átlag: 17 - 10 = 7 ÉP (S1 → S2 határ)
- Maximum: 27 - 10 = 17 ÉP (S3!)

A páncélos szituáció jól néz ki. A páncél nélküli viszont brutális – egy átlagos csapás majdnem megöl.
Ez lehet szándékos (realisztikus), de ha nem:

## Javaslatok

Ha a jelenlegi halálosság szándékos (páncél nélkül harcolni = halál): nem kell hangolni, a fegyver SP-k jók. Ha tompítani szeretnéd, két opció:

### A) Fegyver SP-k csökkentése ~2-3 ponttal

|   |   |   |   |
|---|---|---|---|
|Fegyver|Jelenlegi SP|Javasolt SP|Indoklás|
|Tőr|+1|+1|OK|
|Rövidkard|+2|+1|kicsit túl erős|
|Hosszú kard|+4|+3|a leggyakoribb fegyver, ez a kulcs|
|Kétkezes kard|+8|+6|túl brutális|
|Buzogány, egykezes|+4|+3||
|Buzogány, kétkezes|+8|+6||
|Csatabárd, kétkezes|+8|+6||
|Harci kalapács|+7|+5||
|Lovagkard|+6|+5||
|Másfélkezes|+5|+4||
|Lándzsa, széles|+4|+3||
|Kopja, harci|+10|+8||

### B) Nem hangolni, hanem az ÉP alapot emelni

Ha az `ÉP` alapot `28`-ról pl. `32`-re emeled (és `Edzettség ×4` marad), akkor az átlagos karakter `32 ÉP`-s (`8/8/8/8`),
és a fegyver `SP`-ket nem kell piszkálni.

Véleményem: az `SP` értékek a régi rendszerben is ezek voltak, és ott a táblázat tompított. Most a tompítás az `ÉP`-ben van. A páncélos harc jól működik. A páncél nélküli harc halálos – ami realisztikus. Ha ez a szándék, ne hangolj. Ha kicsit kevésbé halálosat akarsz, az A) opciót javaslom a kétkezes fegyverekre (`SP:-2`) és a hosszú kardra (`SP:-1`).