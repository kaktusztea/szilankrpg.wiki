# Következő lépések a fejlesztésben

→ [Hosszútávú tervek](#hossz%C3%BAt%C3%A1v%C3%BA-terv) • [Karakteralkotó ods tennivalók](TODO.karakteralkoto.ods.md)

→ [MÁGIA NEXT](NEXT.magia)

<br />

# Fegyverek, harcrendszer 🚧

---
### [Hajítás nem dobásra készített tárgyakkal](https://github.com/kaktusztea/szilankrpg/blob/master/md/065_01_harci_helyzetek.md#haj%C3%ADt%C3%A1s-nem-dob%C3%A1sra-k%C3%A9sz%C3%ADtett-t%C3%A1rgyakkal)


DONE

Új fortély: Alkalmi Hajítás
- `1`.fok: Nincs hátrány - OK
- `2`.fok: `Osztó: 2`
- Erőbónusz limit: tárgytól függ, KM dönt
- Maximális Hatótávjukhoz hozzáadható: ERŐ
- Karakteralkotóba betenni

<br />

---
### Hajítás alkalmatlan fegyverrel (új harci helyzet (státusz))

🚧work🚧

DONE

 "Speciális fegyver hajítása" (kapcsolódó, új fortély)
- `1.fok`
  - `Hátrány-1` Sebzésdobásra
  - `Hátrány-1` `CÉ` dobásra
- `2.fok`: Nincs hátrány

Megjegyzés:\
minden fegyverre külön kell felvenni. A karakter képes bármely (az ésszerűség határain belül) nem kifejezetten hajításra alkalmas fegyverek/tárgyak közül (CÉ=0) kiválasztani `1`-et (pl. egy Hosszúkardot), aminek a hajításában nagy tapasztalatra tesz szert. Kezében e fegyver ... ???

Segédletbe betenni!

<br />

---
## Cellaszám fogalom kivezetése

🚧work🚧

- [Hajítófegyverek: hajítótőr](https://github.com/kaktusztea/szilankrpg/blob/master/md/068_06_hajitofegyverek.md)
- [Közeli lövés fortély](https://github.com/kaktusztea/szilankrpg/blob/master/md/fortelyok.tavharc/kozeli_loves.md)

<br />

---
## Alabárd

2 sorba szedni (`S/V` és `Z`)

<br />

---
##  ["Szorzó - Mozgás" módosító](https://github.com/kaktusztea/szilankrpg/blob/master/md/072_tavharc_ve_szorzo_oszto.md#szorz%C3%B3---mozg%C3%A1s-m%C3%B3dos%C3%ADt%C3%B3)

🚧work🚧

### Kitérés lövés elől sikertelen eset

A lövész ilyenkor milyen szorzóval lő?

### Többen harcolnak, bármelyik fél eltalálása jó

Közéjük lövés bármelyik fél eltalálása jó.
#### "Szorzó - Mozgás"

Lassú, egyenletes alá tartozzanak ezek is?

| Lassú, egyenletes | `5x` | Lassú séta, léptetés lovon.<br />⭕Többen harcolnak, bármelyik fél eltalálása jó. (Közéjük lövés)⭕<br />⭕(Vagy: 3x (álló), méret bónusz (-1/2x). Aztán k6, h kit talált el)⭕ |
| :---------------- | :--: | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |

DONE: Tömeg mint cél:
- Mozgás: "lassú, egyenletes"
- Méret: Nagy ⭕TODO⭕  (-1/2x??)
- `k6` kit talál el

<br />

---
## Elvétett lövés

🚧work🚧

DONE

**Kérdés**: Eltalálhat mást! Tömeg `%` dobás. Legyen?

**Válasz**: ez egy kiemelt helyzet, ezért 2 értéket számolunk:
- célpont VÉ
- Ha elvétetted, akkor kiszámoljuk a Tömeg VÉ-jét is. Ha azt eltaláltad, akkor a cél mellett levő társat találtad el.

<br />

---
## Új Harcmodor: Ostorharc

🚧work🚧

DONE

Például: 
- ostor
- ostorkard (Urumi) (Mf (1) fortély nélkül esélyesen megvágod magad, 30% eséllye. Ha TÉ dobás 30 alatti)
- korbács

<br />

---
## Fegyverek minősége (Ideája)

🚧work🚧

DONE

[071_tavharc_ce.md](https://github.com/kaktusztea/szilankrpg/blob/master/md/071_tavharc_ce.md): Módosítók: ide átlinkelni az alábbi értékeket (CÉ)

| Fegyverek minősége | Módosítók                   |
| :----------------: | :-------------------------- |
|      `+1-es`       | `KÉ:+1; TÉ,CÉ,VÉ:+2; SP:+1` |
|      `-1-es`       | `KÉ:-1; TÉ,CÉ,VÉ:-2, SP:-1` |
|      `-2-es`       | `KÉ:-2; TÉ,CÉ,VÉ:-4, SP:-2` |

<br />

---
## Íves fegyverek

🚧work🚧

Ha nincs bekezdés neki, csinálni.

Ne csak `[0;1]` legyen, hanem `[0;2]`. Fokonként `SP:+2`.

- Béltépő (`2`)
- Dzsambia (`1`)
- Kard, dzsenn szablya (`1`)
- Kard, handzsár (`1`)
- Kard, jatagán (`1`)
- Kard, kígyó (`1`)
- Kard, szablya (`1`)
- Meneth (`2`)
- Sequor (`1`)

<br />

---
## Fegyvereknél új oszlop: KF

- `0` (nincs KF)
- fejvadász-9 (== “Tradíció: Fejvadász” - `9.szint` a követelmény)

<br />

---
## [Karakteralkotó ods](TODO.karakteralkoto.ods)

A "Sürgős" elemek implementálása.

<br />

---
## Eloszlás függvény a plusz támadások találati arányaira

- A `2.` támadástól `TÉ:-20` az összes többi támadásra.
- Miben változik ha `-1` támadás, vagy `-2` támadás megy, de `full TÉ`-vel?

<br />

---
## Pajzshasználat és büntetései

🚧work🚧

[Pajzshasználat fortély](https://github.com/kaktusztea/szilankrpg/blob/master/md/fortelyok.harci/pajzshasznalat.md#pajzs-hat%C3%A1sa-fizikai-tulajdons%C3%A1gpr%C3%B3b%C3%A1kra)

Pajzs TÉ levonások nincsenek leírva a Harcrendszerben, csak a fortély fokoknál van. Kifejteni, vagy utalni rájuk a Harcrendszer alatt is.

<br />

---
## Statikus harcérték módosítók egységesítése

🚧work🚧

Összegyűjteni az elszórt statikus harcérték módosítókat és ha lehet [Harci helyzetekké](https://github.com/kaktusztea/szilankrpg/blob/master/md/065_01_harci_helyzetek.md) alakítani ezeket - [Hatások](https://github.com/kaktusztea/szilankrpg/blob/master/md/081_hatasok.md) használatával. Jellemőzen `Előny-X, Hátrány-Y` módosítókkal .

<br />

---
---
# Segédlet

- Szorzó - méret táblázat frissítése
- Új harci helyzetek
  - Sebzéstípus: elsődleges
  - Sebzéstípus: egyenjogú
  - Sebzéstípus: másodlagos
  - Sebzéstípus: alkalmatlan
  - Hajítás alkalmatlan fegyverrel
  - Hajítás nem dobásra készített tárgyakkal

<br />

---
---
# Státuszok 🚧

## Hátrány megszűntetése

🚧work🚧

Szituációk fejezetbe is? ("Hátrány megszűntetése")

Harci helyzetek fejezetbe
- egy általános leíró rész 
- az egyes konkrét Harci helyzeteknél legyen egy "Megszűntetése:" rész.

**Igényelt idő:**
- `[1;x]` akció
- `[1;x]` kör

Megszűntetése
- Harcban: (igényelt idő ide)
- Harcon kívül: (igényelt idő)


<br />

---
### Új Harci helyzet: Vér elvakít

Szemedbe folyik a vér, korlátoz a látásban és a harcban.

Hatás:
- Érzék (Látás) - zavart
- `Hátrány-1`: Támadó dobás

Megszűntetése
- Harcban: `1` akció felhasználásával kitörölheted a szemedből a vért, ez `1` támadás kihagyását jelenti

<br />

---
### Új Harci helyzet: Égő ruha (1,2)

Lángra kap a ruhád.

Hatás:
- `Hátrány-1;2`: Támadó dobás (mennyire ég)

Megszűntetése
- Harcban: (1): `2-3 kör`, (2) Nem lehetséges
- Harcon kívül (1): `1 kör`, (2) `1 perc`, külső segítség szükséges

<br />

---
## Alábbiakat adaptálni a Státuszokhoz

🚧work🚧

### magia.papi.varazslatok/sebgyogyitas.md

- **3.szint**: minden seb begyógyul (ms), FP mind megmarad (kt). Kábultság/Bódultság állapot S2-S3-S4 kategórában.
- **4.szint**: ms, kt,  Kábultság/Bódultság állapot állapot S3-S4 kategórában.
- **5.szint**: ms, kt, Kábultság/Bódultság állapot S4 kategórában.
- **6.szint**: ms, kt, minden seb begyógyul, **nincs** Kábultság/Bódultság.

<br />

---
---
# Képzettségek 🚧

## Végigmenni az összes képzettségen

Kidolgozni őket.

<br />

---
## Iparos képzettségek

`3.szintű` iparos
- max tud: `+1`  - Ilyen **Ideájú** tárgyat csinálni nagyon sok idő alatt
- lelkiismeretes munka: `0`
- rutinmunkája: `-1`
- gyors munka: `-2`

6.szint:
- max tud: +2
- lelkiismeretes munka: +1
- rutin: 0
- gyors munka: -1


9.szint:
- max tud: +3
- lelkiismeretes munka: +2
- rutin: 1
- gyors munka: 0


12.szint
- max tud: +4
- lelkiismeretes munka: +3
- rutin: 2
- gyors munka: 1


15.szint
- max tud: +5
- lelkiismeretes munka: +4
- rutin: 3
- gyors munka: 2

<br />

---
## Egyensúlyozás, kötéltánc

🚧work🚧

- Ügyességpróba?
- Mászás képzettségpróba?
- Akrobatika besegít?

<br />

---
---
# Méregrendszer

→ [Méregrendszer főoldal](https://github.com/kaktusztea/szilankrpg/blob/master/md/150_meregrendszer.md)

### MAGUS Kalandozók Méregkeverés Kalkulátor
https://github.com/nekdolan/meregkeveres

### Kétfokú méregkeverés
http://kalandozok.hu/cikkgyujtemeny/kieg%C3%A9sz%C3%ADt%C5%91k/m%C3%A9rgek/m%C3%A9regkever%C3%A9s-k%C3%A9tfok%C3%BA-r720/

### Ötfokú méregkeverés
http://kalandozok.hu/cikkgyujtemeny/kieg%C3%A9sz%C3%ADt%C5%91k/m%C3%A9rgek/az-ynevi-m%C3%A9regkever%C3%A9s-r714/

### Példamérgek
https://www.kalandozok.hu/magus/magusrpg/mergek/mergekgyujtemenye(urakilnakryd)magusrpg.pdf

### Méregkeverő
https://kalandozok.hu/meregkevero/

<br />

---
## Ellenméreg készítése

🚧work🚧

Ugyanazok a képzettségek mint a keverésnél. Ez mit jelent?

A célszám == a méreg szintjével és ennyi?

### Hosszabb elkészítés bónuszai

Minden ráköltött 1 hónap +1 bónuszt adna a próbához, tehát például egy 29-es (max) nehézségű méreg fél éven át tartó kísérletezéssel +6 bónusszal dobható és úgy már nagyobb az esély, hogy sikerül.
- Mennyi legyen a max?
- Mi akardályozza meg a JK-t, hogy "kalandon kívül", előtörténetbe ágyazza ezt az időtartamot?

<br />

---
## Több példaméreg készítése

🚧work🚧

Meríteni a fenti külső oldalról is.

<br />

---
---
## [Karma Hátterek](https://github.com/kaktusztea/szilankrpg/blob/master/md/025_karma_hatterek.md)

🚧work🚧

Vannak köztük hiányosak.

- Bajnok
- Alkoholista
- Gyilkos
- Összhang
- Mágikus karma

<br />

---
---
# Szituációk

## Lopakodás/Rejtőzés vs Észlelés

🚧work🚧

Kidolgozás után írni ellenpróbás szituációkat.

<br />

---
