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

## [Másodlagos sebzési típus, alkalmatlan sebzési típus](https://github.com/kaktusztea/szilankrpg/blob/master/md/064_02_05_fegyver_sebzes_jellege.md#els%C5%91dleges-sebz%C3%A9si-t%C3%ADpus)

🚧work🚧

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

<br />

## Pajzshasználat és büntetései

🚧work🚧

[Pajzshasználat fortély](https://github.com/kaktusztea/szilankrpg/blob/master/md/fortelyok.harci/pajzshasznalat.md#pajzs-hat%C3%A1sa-fizikai-tulajdons%C3%A1gpr%C3%B3b%C3%A1kra)

Pajzs TÉ levonások nincsenek leírva a Harcrendszerben, csak a fortély fokoknál van. Kifejteni, vagy utalni rájuk a Harcrendszer alatt is.

<br />

---
---
# AGÓRA📍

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
## Hajitás képzettség

`12.szint`: minden nem dobásra készitett tárgyat a Dobótőr értékeivel tud dobni (Bullseye).

<br />

---
### Nem dobásra készített tárgyak hajítása (új harci helyzet (státusz))

📍AGÓRA📍

Tárgy CÉ: 0

- Hatás:
  - `Hátrány-1` Sebzésdobásra
  - `Hátrány-1` `CÉ` dobásra

Kérdések:
- Fortély legyen hozzá: "Spontán dobó"
  - `1`.fok: Nincs hátrány - OK
  - `2`.fok: `Osztó: 2`
- Erőbónusz limit: tárgytól függ, KM dönt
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

OK

<br />

---
### Slan csillag

📍AGÓRA📍

- Nevetséges sebzése van, de ha durvább lenne, akkor mindenki ezt használná. (Bár lehet, hogy tényleg nem sebez nagyot...)
- Esetleg lehetne nagyobb sebzése, de az SFÉ 2x, vagy 3x annyit védjen ellene.

<br />

---
## Új Harcmodor: Ostorharc

📍AGÓRA📍

Például: 
- ostor
- ostorkard (Urumi) (Mf fortély nélkül esélyesen megvágod magad, 30% eséllye. Ha TÉ dobás 30 alatti)
- korbács

<br />

---
## Fegyverek minősége (Ideája)

📍AGÓRA📍

| Fegyverek minősége | Módosítók                   |
| :----------------: | :-------------------------- |
|      `+1-es`       | `KÉ:+1; TÉ,CÉ,VÉ:+2; SP:+1` |
|      `-1-es`       | `KÉ:-1; TÉ,CÉ,VÉ:-2, SP:-1` |
|      `-2-es`       | `KÉ:-2; TÉ,CÉ,VÉ:-4, SP:-2` |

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