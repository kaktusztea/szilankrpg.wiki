Jele a doksikban: 👀 (erre keress)

Ide kerülnek azok a tesztelendő változtatások, amelyek működését külön figyelni kell játék során. Szempontok:

* Nem túl tápos/gyenge?
* Gördülékeny vagy túl bonyolult?
* Jól működik, vagy problémásan?
* Nem borítja az erőviszonyokat?

A fenti 👀 emoji a doksikban legyen egyben egy URL link is az itt, lejjebb kifejtett, vonatkozó szekcióra.

<br />

---
## Harci helyzet: [Fegyverrántás váratlanul](https://github.com/kaktusztea/szilankrpg/blob/master/md/065_01_harci_helyzetek.md#fegyverr%C3%A1nt%C3%A1s-v%C3%A1ratlanul)

Jó így?

<br />

---
## [Harc alakzatban](https://github.com/kaktusztea/szilankrpg/blob/master/md/065_03_harc_alakzatban.md)

Jó így?

<br />

---
## KP / Szint

Lehet, hogy `50` helyett `60 KP/Szint` kell.

<br />

---
## Max HM számítása

- [ADR: HM](ADR.HM)
- A `MODELL-D` verziót használjuk jelenleg. Figyelni, hogy tényleg jó -e.
- Márk `MODELL-E` verziója is megfontolandó, de az a Slanhez lenne igazítva.
- Amíg a Slant nem találjuk ki, addig jegeljük ezt a témát. Fontos: a Slan NE legyen egy rejtett kaszt, mert borít mindent, ha ahhoz idomulunk.

<br />

---
## Csoportos képzettségpróba

[MODELL-A](ADR.csoportos.kepzettsegproba#modell-a-): `2` fokú **vezető** fortélyok: `+2/fok` bónusz.

Jó ez a modell?

<br />

---
## Harcrendszer

[VÉ csökkentés modellek közül melyik működik jól?](ADR.ve.csokkentes)

<br />

---
## Vértek SFÉ, MGT értékei

Megfelelőek, vagy hangoljunk rajtuk még?

<br />

---
## Statisztikák

⭕Elavult! Frissíteni⭕

- 50 db Primer képzettség (Harci, Misztikus, Kiemelt)
- 22 db Szekunder képzettség
- 37 Általános fortély
- 37 Harci fortély
- 31 Szabad Fortély
- 11 Faj Háttér

<br />

---
## TODO elemek WORK portálra

Végignézni a doksit és minden TODO bejegyzésből csinálni új elemet.

```
cd md

git --no-pager grep TODO | grep -Ev 'magi|misztik|slan|pszi|diszciplin|template|kepzettsegek|https://'

git --no-pager grep ⭕  | grep -Ev 'TODO|magi|misztik|slan|pszi|diszciplin|template|kepzettsegek|https://'
```
