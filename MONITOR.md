Jele a doksikban: 👀 (erre keress)

Ide kerülnek azok a tesztelendő változtatások, amelyek működését külön figyelni kell játék során. Szempontok:

* Nem túl tápos/gyenge?
* Gördülékeny vagy túl bonyolult?
* Jól működik, vagy problémásan?
* Nem borítja az erőviszonyokat?

A fenti 👀 emoji a doksikban legyen egyben egy URL link is az itt, lejjebb kifejtett, vonatkozó szekcióra.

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
## `k20` távharc

Összehasonlító teszt a korábbi `k100` modell találati esélyeivel ([ods files](https://github.com/kaktusztea/szilankrpg.testing/tree/master/k100_vs_k20_ce_teszt))

Jók -e az Osztó és Szorzó értékek?

<br />


---
## Harci helyzet: [Fegyverrántás váratlanul](https://github.com/kaktusztea/szilankrpg/blob/master/md/065_01_harci_helyzetek.md#fegyverr%C3%A1nt%C3%A1s-v%C3%A1ratlanul)

Jó így?

<br />

---
## [Harc alakzatban](https://github.com/kaktusztea/szilankrpg/blob/master/md/065_03_harc_alakzatban.md)

Jó így?

A `+3 VÉ / fő` extra bónusz jó érték?

<br />

---
## VÉ csökkentés 

A [modellek közül](ADR.ve.csokkentes) melyik működik jól?

<br />

---
## ÉP sebzés VÉ csökkentése

A tapasztalatok szerint durva, harcot eldöntő VÉ csökkenést okoz. Figyelni. Esetleg mérsékelni? Legyen egy felső hard limit? (20)?

<br />

---
## Vértek [SFÉ](https://github.com/kaktusztea/szilankrpg/blob/master/md/069_02_SFE.md#1-p%C3%A1nc%C3%A9l-strukt%C3%BAr%C3%A1k), [MGT](https://github.com/kaktusztea/szilankrpg/blob/master/md/069_03_MGT.md) értékei

Megfelelőek, vagy hangoljunk rajtuk még?

[Különleges fémek MGT mérséklő értékei jók?](https://github.com/kaktusztea/szilankrpg/blob/master/md/069_03_MGT.md#2-f%C3%A9malapanyag---mgt)

<br />

---
## Statisztikák

### Képzettségek (77)

Primer képzettség: 54
- Harci: 11
- Misztikus: 5
- Kiemelt: 7
- Világi: 8
- Faj: 12
- Szféra: 7
- Arkánum: 14

Szekunder képzettség: 23

### Fortélyok (164)

- Általános: 52
- Harci: 44
- Szabad: 57
- Kiemelt: 3
- Misztikus: 16
- Varázslási módszerek: 16

### Hátterek (80)

- Faj: 12
- Leíró: 56
- Karma: 18

<br />

---
## TODO elemek WORK portálra

Végignézni a doksit és minden TODO bejegyzésből csinálni új elemet.

```
cd md

git --no-pager grep -E 'TODO|⭕' | grep -Ev 'magi|misztik|slan|pszi|diszciplin|template|kepzettsegek|illuzionista|tradicio|https://'
```
