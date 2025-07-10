# Fegyverek, Pajzsok TODO

---

### [Fegyverek főoldal](https://github.com/kaktusztea/szilankrpg/blob/master/md/068_00_fegyverek.md)

### [Elmélkedés Ynev fegyvereiről és páncéljairól](https://lfg.hu/118700/)

---

<br />

# WORK 🚧

---
## Statikus harcérték módosítók egységesítése

🚧work🚧

Összegyűjteni az elszórt statikus harcérték módosítókat és ha lehet [Harci helyzetekké](https://github.com/kaktusztea/szilankrpg/blob/master/md/065_01_harci_helyzetek.md) alakítani ezeket - [Hatások](https://github.com/kaktusztea/szilankrpg/blob/master/md/081_hatasok.md) használatával. Jellemőzen `Előny-X, Hátrány-Y` módosítókkal .

<br />

---
---
# AGÓRA📍

---
## [Másodlagos sebzési típus, alkalmatlan sebzési típus](https://github.com/kaktusztea/szilankrpg/blob/master/md/064_02_05_fegyver_sebzes_jellege.md#els%C5%91dleges-sebz%C3%A9si-t%C3%ADpus)

📍AGÓRA📍

⭕ TODO: Jó lesz a `MODELL-B`?

### `MODELL-A` (aktuális)

```
TÉ: -10  → másodlagos sebzési típussal
TÉ: -20  → alkalmatlan sebzési típussal
```

###  `MODELL-B`

Új Harci helyzetek (Státuszok):
- "Sebzés másodlagos sebzéstípussal"
  - Hatás: `Hátrány-1` Sebzésdobásra
- "Sebzés alkalmatlan sebzéstípussal"
  - `Hátrány-2` Sebzésdobásra
  - `Hátrány-1` `TÉ` dobásra

<br />

---
## Pajzshasználat és büntetései

📍AGÓRA📍

[Pajzshasználat fortély](https://github.com/kaktusztea/szilankrpg/blob/master/md/fortelyok.harci/pajzshasznalat.md#pajzs-hat%C3%A1sa-fizikai-tulajdons%C3%A1gpr%C3%B3b%C3%A1kra)
- 🚧work🚧Pajzs TÉ levonások nincsenek leírva a Harcrendszerben, csak a fortély fokoknál van. Kifejteni, vagy utalni rájuk a Harcrendszer alatt is.
- ⭕ Pajzs TÉ büntiket lehetne növelni.
  - Ez amúgy az "MGT bünti szimuláció", mert inkább rögtön átváltjuk `TÉ` (és `KÉ`?) büntetésbe.
  - Karakteralkotó ods is kövesse le!
- Jelenleg konstans módosítók vannak a Tulajdonságpróbákra és Képzettségpróbákra
  - ⭕ Előny/Hátrány Hatás modellre alakítsuk, vagy a mostani túl finom felbontású és nem lehet?
 
<br />

---
## [Hajítótőr](https://github.com/kaktusztea/szilankrpg/blob/master/md/068_06_hajitofegyverek.md)

📍AGÓRA📍

Átalakítottam
- Legyen kevésbé halálos, a történelemben se jött be igazán. Tudom, hogy ez a klasszik fantasy dobófegyver, de ne legyen ultimate.
- A hatótávot levettem 10 méterre és az erőbónuszt is korlátoztam.
- SFÉ bónusz ellene esetleg, mint a parittyánál? (ott dupla az SFÉ)

```
SP: +0
Erőbónusz limit: 1
Sebzés módja: S
Átütés: 0
KÉ: 12
CÉ: +4
Osztó: 2
Hatótáv: 10m
Megjegyzés: Automatikusan jár rá a Közeli lövés fortélynál leírt `CÉ:+10` bónusz ha a célpont Cellaszáma `1`
```

<br />

---
### Nem dobásra készített tárgyak hajítása (új harci helyzet (státusz))

📍AGÓRA📍

- Hatás:
  - `Hátrány-1` Sebzésdobásra
  - `Hátrány-1` `CÉ` dobásra

Kérdések:
- Fortély legyen hozzá: "Spontán dobó"
  - Nincs hátrány
- Erőbónusz: ??
- Maximális Hatótávjukhoz hozzáadható: ERŐ
- "Erő módosító" helyett "Erő" (a KM-segédletből bemásolni)

<br />

---
### Alkalmatlan fegyver dobása (új harci helyzet (státusz))

📍AGÓRA📍

- Hatás:
  - `Hátrány-2` Sebzésdobásra
  - `Hátrány-2` `CÉ` dobásra

Kérdések:
- Fortély legyen hozzá: "Speciális fegyver hajítása"
  -  `1.fok`
    -  `Hátrány-1` Sebzésdobásra
    - `Hátrány-1` `CÉ` dobásra
  - `2.fok`: Nincs hátrány
  - Megjegyzés: minden fegyverre külön kell felvenni. A karakter képes bármely (az ésszerűség határain belül) nem kifejezetten hajításra alkalmas fegyverek/tárgyak közül (CÉ=0) kiválasztani `1`-et (pl. egy Hosszúkardot), aminek a hajításában nagy tapasztalatra tesz szert. Kezében e fegyver
    - büntetései csökkennek 
    - ⭕CÉ-je `2`-vel⭕ emelkedik (fokonként)

<br />

---
### Slan csillag

📍AGÓRA📍

- Nevetséges sebzése van, de ha durvább lenne, akkor mindenki ezt használná. (Bár lehet, hogy tényleg nem sebez nagyot...)
- Esetleg lehetne nagyobb sebzése, de az SFÉ 2x, vagy 3x annyit védjen ellene.

<br />

---
## [Lándzsa, Lovas kopják harcértékeit meghatározni](https://github.com/kaktusztea/szilankrpg/blob/master/md/068_08_lovas_fegyverek.md)

📍AGÓRA📍

→ [Lovas fegyverek](https://github.com/kaktusztea/szilankrpg/blob/master/md/068_08_lovas_fegyverek.md)
- Lándzsa (spear)
- Lovas kopják (lance)
  - 2 fajta kopja legyen: sima, nehézlovas
  - általában eltört/beletört találatkor

<br />

---
## Nagyobb [lándzsavívó szálfegyverek](https://github.com/kaktusztea/szilankrpg/blob/master/md/068_05_landzsavivo_fegyverek.md#l%C3%A1ndzsav%C3%ADv%C3%B3-fegyverek)

📍AGÓRA📍

Legyen MGT értékük? Ne, de Tulajdonságpróba és Képzettségpróbánál levonások.
- Eltett
- Kézben

<br />

---
## Harc egyedi fegyverekkel

📍AGÓRA📍

Például: ostor, korbács

<br />

---
## [Alabárd](https://github.com/kaktusztea/szilankrpg/blob/master/md/068_05_landzsavivo_fegyverek.md) talán a legjobb páncélok ellen

📍AGÓRA📍

Nagy átütés legyen?

<br />

---
## [Mara-sequor](https://github.com/kaktusztea/szilankrpg/blob/master/md/068_03_kardvivo_fegyverek.md)

📍AGÓRA📍

Milyen speciális tulajdonságot adjon?

<br />

---
## [Meneth](https://github.com/kaktusztea/szilankrpg/blob/master/md/068_03_kardvivo_fegyverek.md)

📍AGÓRA📍

Milyen speciális tulajdonságot adjon?

<br />

---
## Hárítófegyverek

📍AGÓRA📍

Kapcsolódó fortély: [Hárítófegyver-használat](https://github.com/kaktusztea/szilankrpg/blob/master/md/fortelyok.harci/haritofegyver_hasznalat.md)

Az alábbi fegyverek nincsenek benn mégfegyver-táblázatokban.

- Alkarvédő
  - közelharci fegyverek ellen `VÉ:+10`, egykezes, pengefegyverek ellen `VÉ:+5`. Ennél nagyobb fegyverek ellen nem véd. (Ha mindkét karon van, akkor is csak a fenti harcértékek az irányadóak, további bónusz nem jár)
    
- Köpeny
  - ⭕TODO
    
- Csatakesztyű
  - ⭕TODO
    
- Tonfa
  - értékeit lásd a „Közelharci fegyverek harcértékei” fejezetben
  - spec: ⭕TODO
    
- Fejvadászkard
  - értékeit lásd a „Közelharci fegyverek harcértékei” fejezetben
  - spec: ⭕TODO

<br />

---
## Fegyverek minősége

📍AGÓRA📍

| Fegyverek minősége | Módosítók       |
| :-----: | :------------------------- |
| `+1-es` | `KÉ,TÉ,VÉ:+5, SP:+1`       |
| `-1-es` | `-5 KÉ, TÉ, VÉ, -1 sebzés`  |
| `-2-es` | `-10 KÉ,TÉ, VÉ, -3 sebzés?` |

→ Számszeríjnál `CÉ:-10` (vagy több) kategóriánként, mert ott súlyosabb a pontatlanság.

<br />
