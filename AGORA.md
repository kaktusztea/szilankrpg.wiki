# Agóra

---
## Harci helyzetek `Előny+1,2` bónusza növeli a nagyobb sebzés esélyét is

Oka:
- Harci helyzetek Támadó dobásra sokszor `Előny+1,2` bónuszt adnak
- Ezzel Támadó dobásnál nő az esély, hogy `16+` dobás jöjjön ki `k20`-on
- `16+` dobás `Előny+1` bónuszt ad Sebzésdobásra
- `20` dobás `Előny+2` bónuszt ad Sebzésdobásra

```
Támadó dobás k20 kockája

    1: Sima 1-es dobás
16-19: Előny+1 Sebzésdobásra 
   20: Előny+2 Sebzésdobásra
```

<br />

---
## Faj képességek modellezése

**[ADR: Faj képességek modellezése](ADR.faj.kepessegek.modellezese)**

<br />

---
## Harcrendszer review

Átnézni és hangolni az alábbi értékeket.

- [SFÉ, Páncél struktúrák](https://github.com/kaktusztea/szilankrpg/blob/master/md/069_02_SFE.md#1-p%C3%A1nc%C3%A9l-strukt%C3%BAr%C3%A1k)
- [Fegyverek harcértéke](https://github.com/kaktusztea/szilankrpg/blob/master/md/068_00_fegyverek.md) - [Google spreadsheet](https://docs.google.com/spreadsheets/d/1tsXju51HiA2q8JDDS3pYee2edXrUJsUTs10xJuhtaiY)
- Hárítófegyverek: VÉ értékek felülvizsgálata
  - [Közelharci hárítófegyverek VÉ](https://github.com/kaktusztea/szilankrpg/blob/master/md/068_02_kozelharci_fegyverek.md#k%C3%B6zelharci-h%C3%A1r%C3%ADt%C3%B3fegyverek)
  - [Kardvívó Hárítófegyverek VÉ](https://github.com/kaktusztea/szilankrpg/blob/master/md/068_03_kardvivo_fegyverek.md#kard%C3%ADv%C3%B3-h%C3%A1r%C3%ADt%C3%B3fegyverek)
  - [Hárítófegyver-használat](https://github.com/kaktusztea/szilankrpg/blob/25.33/md/fortelyok.harci/haritofegyver_hasznalat.md) fortély kapcsolódik ([Mf](https://github.com/kaktusztea/szilankrpg/blob/master/md/fortelyok.harci/mesterfegyver.md) felvehető)

#### Páncélkesztyű

Dávid: Páncélkesztyű legyen. Jobb harcértékekkel, mint a puszta kéz. Most ez van:

```
Puszta kéz

 TÉ: -3
 VÉ: -3
 SP: -5 SP (csak FP okozása!)
```

```
Vasököl / Páncélkesztyű

 TÉ: -1
 VÉ: -2
 SP: +0 SP
```
