# Mágikus Komponensek, Összhangok

## → [Mágikus komponensek, összhangok](https://github.com/kaktusztea/szilankrpg/blob/master/md/105_magikus_komponensek_osszhangok.md) kategóriái

## → [Mágikus Hatások, Státuszok](STUDY.magikus.komponensek.osszhangok) (kapcsolódik)

<br />

---
## [Mágiaellenállás](https://github.com/kaktusztea/szilankrpg/blob/master/md/103_03_magiaellenallas.md) és [Mágia akarata](https://github.com/kaktusztea/szilankrpg/blob/master/md/103_04_magia_akarata.md) oldalon

A "Képzettségek másodlagos hatásai" bekezdést szinkronba hozni a komponensekkel.

Védő Amulettekre hivatkozni.

<br />

---
## Bónuszok kezelése ‼️

```
Összhang:
  Erősség delta [-3;+3]
  x % esély nem működő mágiára (negatívnál)

Komponens:
  Kompexitás érték deltát ad
  Hiánya is?? ⭕

Komponens túltelítése:
  (Metamágia formula)
  Kompexitás érték deltát ad

Metódus fortély foka:
  Kompexitás dobás delta
  [Hátrány-2; Előny-2]
    1.fok: -1 delta
    2.fok: +0
    3.fok: +1 delta

Karma Háttér [-5;+5] ??
```

- Lehessen-e halmozni a bónuszokat? (Első teszt során: `max 3` bónusz összesen).
- Legyen max arány (hard limit) ? Pl. 6-ös Erősségű varázslatnak max az 50%-át (3) lehet megspórolni?
- Összeadódjanak a Komponens bónuszok és a csoportos varázslás bónuszai? - Igen, de legyen hard limit (?)
- [Komponens túltelítése](STUDY.magia.metamagia#komponens-t%C3%BAltel%C3%ADt%C3%A9se) formula

<br />

---
## Alapkomponensek

 Varázsláshoz szükséges alapkomponensek:
- mozdulatok
- beszéd
- fizikai kellék
- állandó komponensek (hiányuk lehet negatív, de pozitív is)
  - levegő
  - élőlények jelenléte (végtelen erdőben máshogy működnek egyes varázslatok, mint Erion belvárosában)

<br />

### alapkomponensek spontán elhagyása

Valamilyen Státusz hatására is akár [Bénultság (2) Paralízis - Némaság](https://github.com/kaktusztea/szilankrpg/blob/master/md/082_statuszok.md#%EF%B8%8F-b%C3%A9nults%C3%A1g-2-paral%C3%ADzis).

```
1 db alapkomponens hiánya
  a. +3 szint Komplexitás ???
  b. -Erősség
  c. nagyobb random hatás
  d. hosszabb ideig tart
```

### alapkomponensek tudatos elhagyása

Mágia Tradíció vagy Arkánum képzettség szintjeihez kötve?

- `< 6`: anyagi komponenesek kellenek
- `6-9`: már nem kell anyagi komponens sem
- `10-12`:  már tisztán gondolattal is megy, nem kellenek varázsszavak.

<br />

---
## Komponensek hatás mechanikája mi legyen?

- könnyít (bónusz)
- követelmény (e nélkül nem megy)

<br />

---
### Melyik Tradícióknál legyen komponens?

- Vulgármágia
- Sámánmágiánál
- Papi mágia
- Magasmágiánál is vajon?

<br />

---
## Adatmező Formuláknál ([Komponens/Összhang](https://github.com/kaktusztea/szilankrpg/blob/master/md/105_magikus_komponensek_osszhangok.md))

Minden varázslatnál lenne ilyen adatmező. Példa:

```
Template:
  Komponens/Összhang {bónusz/követelmény}
    - ((jelleg)): (Komponens kategória) - (alkategória)


Példa:
  (Ö)sszhang követelmény
    - Együttállás: "Lény: túlvilági - jelenléte"
```

<br />

---
## Ezeket melyik [kategóriákba](https://github.com/kaktusztea/szilankrpg/blob/master/md/105_magikus_komponensek_osszhangok.md) soroljuk be?

- "túl sok a kóbor, kárhozott lélek itt, nem tudok asztrális nyugalmat varázsolni!"
- Codex összhangok
  - varázslat célja
  - pillanatnyi hangulat
  - helyszín hangulata
  - együttállás
  - beleélés érzete

<br />

---
## [Karma Háttér összhang](https://github.com/kaktusztea/szilankrpg/blob/master/md/105_magikus_komponensek_osszhangok.md#karma-háttér-összhang)

Ezek vannak jelenleg:
- [Aura összhang](https://github.com/kaktusztea/szilankrpg/blob/master/md/023_karma_hatterek.md#-m%C3%A1gia-aura%C3%B6sszhang)
- [Profán](https://github.com/kaktusztea/szilankrpg/blob/master/md/023_karma_hatterek.md#-m%C3%A1gia-prof%C3%A1n)

⭕ Mágikus karmák: Beolvasszuk a Komponensek/Összhangok rendszerbe?

- Bónusz: `[-5;+5]`
- A nevükben egy szám is, ami a bónusz nagyságát írja le
- ingyenesek
- KM adja, vagy a játékos egyezik meg a KM-el, hogy felvehesse
- Legyen árnyoldala is, ne olyat, ami mindig érvényesül (pl. „Ébren varázsló”) 
- a karmák ne üssék egymást
- X.TSz felett kötelezően fel kell venni (?) ilyeneket és a KM mondja meg a hatást!

⚡**Példa 1**: Ármánd a varázsló évek óta éjszaka sunnyogva végzi mágiája segítségével orgyilkosságait. A KM-től megkapja a „Sötétben varázsló `+1`” karmát. Ekkor éjszaka `1E`-vel alacsonyabb Slot-ból varázsolhat minden mágiát, nappal viszont ugyanennyivel többet kell rájuk költenie.

⚡**Példa 2**: „'Füst' a rettegett árnyvarázsló, aki egyesek szerint már évszázadok óta riogatja Ifin nemességét néha – több évtizedenként talán csak egyszer-egyszer – feltűnik és nyomtalanul elragad egyet a gőgös seregletből. Állítólag sötéttel táplálkozik, azt lélegzik, az kering az ereiben.” A KM – figyelembe véve, hogy 'Füst' gyakorlatilag a sötétség része lett – megadja neki a „**Sötétben varázsló** `+5`” karmát. Valójában persze már korábban megkapta ennek a `+1/+2/+3/+4` „verzióját” is.

A fentiekkel jól lehetne modellezni, hogy a legtöbb varázsló a saját, megszokott közegében erős. Aki pedig nem specializálódik, az nem is jut előnyhöz. Valamit valamiért ugye.

<br />

---
## TODO: Példákat írni egyes komponensek használatához

- Erő megnöveléséhez medvekarom, stb.
- Fizikai átváltoztatáshoz kell az áldozat egy személyes tárgya, vagy hajszála, stb. Sőt esetleg a “cél” állatnak is egy darabkája. Pl medvekarom.
