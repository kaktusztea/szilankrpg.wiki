# Agóra - átbeszélendők személyesen

<br />


---
## [Mechanika](https://github.com/kaktusztea/km100/blob/master/md/fortelyok.altalanos/mechanika.md) fortély

Kidolgozni a hiányzó részeket.

<br />

---
## Szabad Fortélyok

Lehet, hogy túl sok a TSz x fok ingyen.

Lehet, hogy a fele is elég...? De lehet, hogy mégis jó így..

<br />

---
## Összetett képzettség ellenpróba

Az [Összetett képzettségpróba](https://github.com/kaktusztea/km100/blob/master/md/036_kepzettsegproba.md#%C3%B6sszetett-k%C3%A9pzetts%C3%A9gpr%C3%B3ba-m%C3%A1sodlagos-pr%C3%B3badob%C3%A1sok) jól meg van alkotva, de mi van, ha **ellenpróbára** kerül sor egy ilyen próba során?

Ilyenkor mindkét fél többször dobjon? Vagy csak az egyik?

Az esélyek eléggé elmásznak, ha nem egyenlő számban dobnak.

Példa: ügyész vs védőügyvéd záróbeszédei.

🟣 Freevo: Jó lenne több példa erre a fajta dologra. Pl egy lovas üldözés a sivatagon át az ilyennek számít? 

Két variációt tudok mondani, amiket más rendszerekből kölcsönözhetünk:

**1. variáció: Nyílt végű összetett próba**

Ld. GUMSHOE rendszer - Contest mechanika. Mindkét fél ugyanaz ellen a célszám ellen dob. Tehát mint a normál, komplex próbánál, a KM mond egy célszámot az első dobásra, és az azt követő dobások egy fokozattal könnyebbek. Viszont nem azt mondja a KM, hogy akkor még kettő másodlagos próbát kell dobni, hanem nyílt végű a másodlagos próbák száma. Az veszít, aki először elrontja. 

**2. variáció: Megnyert dobások száma**

Ld. FATE rendszer - Contest mechanika. Zárt végű a próbák száma, tehát a KM azt mondja, hogy akkor most `3` egymást követő próbadobásra van szüksége mindkét játékostól (de lehet `5, 7, 9` akármennyi, csak lehetőleg páratlan legyen). A játékosok egymás ellen dobnak, tehát nem fix a célszám. Minden ellendobásnál megjegyezzük (strigulázzuk), melyik játékos dobott nagyobbat, és a teljes próbatételt az nyeri, aki több ellendobást nyert meg.

<br />

---
## Képzettség vs Tulajdonság próbák, ellenpróbák

Almát a körtével. Hogy kezeljük az ilyen hibrid helyzeteket? Van egyáltalán ilyen?

🟣 Freevo: Milyen példák vannak erre? Nem lehet úgy kezelni, hogy "képzettség vs. képzetlenség" elleni próba? Azaz mindkét esetben ugyanarra a képzettségre kénytelen dobni mindkét játékos, csak az egyik játékos képzetlen, ezért az ellenfele +3-at kap? Még fizikai próbáknál is megkaphatná a +3-at, mert ha nincs meg a megfelelő technikája, akkor baszhatja. 

🟢 Bálint: szerintem ezt félreértetted - vagy én nem értem a válaszod 🙂\
Itt arról van szó, hogy lehet -e olyan ellenpróba eset, mikor az egyik félnek egy Tulajdonságra kéne dobnia (k6 + Tulajdonság), míg a másik számára inkább egy képzettségre kéne dobnia (k10 + képzettség + tulajdonság).

<br />

---
## [Összpontosítás](https://github.com/kaktusztea/km100/blob/master/md/kepzettsegek.primer.misztikus/osszpontositas.md) képzettség

Mire használjuk, hol?

Használatának generalizálása.

<br />

---
## Status alignments

[Részletek itt](TODO.ISSUE.harcrendszer#status-alignments)

<br />

---
## Harckeret képletének szerkesztése

- Tesztelni az egyes képleteket
- Kitalálni új képleteket

[ADR: Harckeret](ADR.harckeret)
- MODELL-B (KÉ/10)
- MODELL-C: fortéllyal kiváltani (új ötlet)

[Lásd még: KÉ adjon dominanciát?](TODO.ISSUE.harcrendszer#kezdem%C3%A9nyez%C3%A9s)

[TODO.ISSUE.harcrendszer rekord](TODO.ISSUE.harcrendszer#harckeret-k%C3%A9plet%C3%A9nek-szerkeszt%C3%A9se)

Kapcsolódó ötlet:

Új harci taktika: **Több támadás**

```
+ 1 Harckeret / -10 TÉ
```

<br />

---
## [Akciók](https://github.com/kaktusztea/km100/blob/master/md/063_04_akcio_fogalma.md)

Hány Akciója van egy karakternek?

Fegyveresnek a fegyvertől függő támadás adja meg.

Varázslónak mi adja meg??

<br />

---
## Gladiátor fortélyok

Több fortély, mind 1 fokúak. Előfeltétel mindegyik: "gladiátor" előtörténet Leíró háttér

- `1.` Éltető tömeg előtt HM bónusz: Gladiátor közönsége
- `2.` Bestiák ellen (nem humanoid) jobban harcol: Gladiátor bestiái

Kidolgozni konkrétumokra.

<br />

---
## Táp-kategóriákba sorolni minden ismeretet

- [Fortélyok táp-kategóriái - rendszer](ADR.fortelyok.tap.kategoriai)
- [Fortélyok táp-kategóriái - táblázat](ADR.fortelyok.tap.kategoriai.tablazat)
- [Fortélyok táp-kategóriái - Google Spreadsheet](https://docs.google.com/spreadsheets/d/1Yv-NnFcuTU4933wdzn2Wx2dTmmm0yPlqu-S6R89na84/edit?usp=sharing
)

__
- Legyen inkább csak `4` fokú a táposság-skála? Adaptálni a táblázatot.
- "Harcos elme" az egyetlen `4 fokú`! Bár az lehet, hogy pont maradhatna ahogy van. Kilóg a 4-es skáláról, de nem baj.
- `1.` táposság szint a Szabad Fortélyok jellemzője legyen
- `2.` táposság szint a normál fortélyok `1.foka`
- `3.` táposság szint a normál fortélyok `2.foka`
- `4.` táposság szint a normál fortélyok `3.foka`
- Képzettségekkel is össze kéne tudni vetni a fortély fokokat?

<br />

---
## Mi a Slan?

[Bővebben](https://github.com/kaktusztea/km100/wiki/ADR.slan).

Lépjünk hátra kettőt és először tegyük fel a kérdéseket a Slan misztériummal kapcsolatban, majd válaszoljuk meg őket.

<br />

---
## Képzettségek felülvizsgálata

Egyenként a meglevő képzettségeket közösen átnézni, hogy jó -e így. A következő:

### Lopakodás/rejtőzés
- [képzettség](https://github.com/kaktusztea/km100/blob/master/md/kepzettsegek.primer.altalanos/lopakodas_rejtozes.md)
- [TODO](TODO.ISSUE.kepzettsegek#lopakod%C3%A1srejt%C5%91z%C3%A9s)

<br />

---
##  [Helyismeret](https://github.com/kaktusztea/km100/blob/master/md/fortelyok.kiemelt/helyismeret.md) Szabad fortély miket terjeszt ki?

Jelenleg 4 képzettséget. Kell -e több?

<br />

---
## "[Titkos szervezeti kultúra](https://github.com/kaktusztea/km100/blob/master/md/fortelyok.szabad/titkos_szervezeti_kultura.md)" Szabad Fortély

- Valami rendes név kéne neki
- Ezeket a képzettségeket terjeszti ki: Etikett, és még ... ??? Egy bandatagnak lehet ilyen, de Etikettje nem valószínű.

<br />

---
## Képzettség összhangok megmaradjanak?

[Bővebben](TODO.ISSUE.kepzettsegek#k%C3%A9pzetts%C3%A9g-%C3%B6sszhangok-legyenek)

<br />

---
## [Képzettségpróba](https://github.com/kaktusztea/km100/blob/master/md/036_kepzettsegproba.md) skála probléma

21 fölé is tenni próbát??

Általában legyen 21 felett próba?

Ez az AuraErő számításnál bejátszik (Aurafejlesztés képzettségpróba).

Méregkeverésnél is van 30-ig.

FONTOS: EZT NAGYON fontoljuk meg. Az elv a Nehézségek belövésénél ez volt: 15(max képzettség) +5 (alap max Tulajdonság) értékekkel rendelkező karakter 1-es k10 dobással, tehát BIZTOS TUDÁSBÓL pont meg tudja csinálni a legdurvább próbát. ha e fölé megyünk, az boríthatja ezt a belőtt skálát.

Ha fölé megyünk hogy tekintsünk azokra a Nehézségekre ha a 21 a legendás, szinte lehetetlen szint. Nincs hova fokozni.

<br />

---
## [Kultúrkör](https://github.com/kaktusztea/km100/blob/master/md/hatterek.kiemelt/kulturkor.md)

[Kultúrkörök lehetséges listája](https://github.com/kaktusztea/km100/blob/master/md/hatterek.kiemelt/kulturkor.md#kult%C3%BArk%C3%B6r-lista-draft): Kidolgozni/befejezni

A [Történelemismeret képzettség](https://github.com/kaktusztea/km100/blob/master/md/kepzettsegek.tudomanyos/tortenelemismeret.md) alól átmásoltam a [Kultúrkör lista](https://github.com/kaktusztea/km100/blob/master/md/hatterek.kiemelt/kulturkor.md#kult%C3%BArk%C3%B6r-lista-draft) alá a régiókat. Azokat szinkronba hozni a Kultúrkörökkel⭕ Mindkét helyen átírni, ha megvan.

<br />

---
## [Lándzsa, Lovas kopják harcértékei](https://github.com/kaktusztea/km100/blob/master/md/060_16_fegyverek.md#lovas-fegyverek-harc%C3%A9rt%C3%A9kei)

→ [Fegyverek](https://github.com/kaktusztea/km100/blob/master/md/067_fegyverek.md)\
→ [Lovas harc éles anyag](https://github.com/kaktusztea/km100/blob/master/md/066_harc_lohartol.md)\
→ [Lovas harc kidolgozandók](STUDY.lovasharc)

- Lándzsa (spear)
- Lovas kopják (lance)
  - 2 fajta kopja legyen: sima, nehézlovas
  - általában eltört/beletört találatkor

<br />

---
## [Pajzsok, pajzshasználat](STUDY.pajzsok.pajzshasznalat)

Maradék hiányzó részt kidolgozni.

<br />

---
## Max HM

[ADR: HM](https://github.com/kaktusztea/km100/wiki/ADR.HM)

A `MODELL-E` verziót talán tesztelni.

Viszont amíg a Slant nem találjuk ki, addig jegeljük.

<br />

---
## [Méregrendszer](https://github.com/kaktusztea/km100/blob/master/md/140_meregrendszer.md)

[Nyitott problémák - TODO/ISSUE](TODO.ISSUE.meregrendszer)

<br />

---
## Ősi nyelv ismerete képzettség

→ [STUDY oldal](STUDY.osi.nyelv.ismerete) (**M**)

Eléggé összefolyik most a "Tradíció - ősi faj" (pl. [Dzsenn](https://github.com/kaktusztea/km100/blob/master/md/053_02_dzsenn_tradicio.md)) és az "Ősi nyelv ismerete". Ezt tisztázni.

A "Faj - Dzsenn" Tradíció automatice ad varázslás Tradíciót...?? Miért?

→ [Elemi sík nyelve fortély](https://github.com/kaktusztea/km100/blob/master/md/fortelyok.misztikus/elemi_sik_nyelve.md) vs Ősi nyelv ismerete??

<br />

---
## Zuhanás, megégés, zúzódásból adódó sebesülések

Ez is `k20+X`. Kéne pár irányelv. Bővebben: [link](TODO.ISSUE.harcrendszer#nem-harci-sebz%C5%91d%C3%A9sek)

<br />

---
## Segítés és csapatmunka - ráér megbeszélni sok idő múlva

- Hogyan dobjunk, ha egy karakter besegít egy másiknak?
- Hogyan működjön, ha a csapat valamit közösen csinál? Pl. "group stealth"
- TODO: Nézni kell rá példákat más játékokból

🟢 Bálint: legalacsonyabb Lopakodásra dobunk (a partiból).

🟣 Freevo: szerintem itt három dolog keveredik és ez nagyon fontos. A segítés más, mint a csapatmunka, és más, mint a "csoportos próbatétel". Én nem kezelném egyben ezt a három dolgot, mert nagyon más vonzataik vannak.

- segítés: egy karakter, aki ért valamihez, segít egy másik karakternek, aki szintén ért az adott dologhoz
- csapatmunka (pl. építeni egy hatalmas csapdát, amihez kell mechanika, ácsolás, kovácsolás, tervezés, koordináció): egy komplex feladatot többen egyszerre végeztek el, felosztva azt részfeladatokra
- csoportos próbatétel (pl csoportos lopakodás): egymás megsegítése nélkül (vagy egymást csak korlátozottan segítve) mindannyiótoknak meg teljesíteni kell egy feladatot

Ezt a hármat sztem három különböző módon kell modellezni.

<br />

#### ⚜️ CASE-1: Ne basszuk el

Pl. csoportos Lopakodás.

**MODELL-A** (Dávid)

A legalacsonyabb értékekkel rendelkező dobjon.

**MODELL-B (Bálint)**

A legalacsonyabb értékekkel rendelkező dobjon **összetett próbát**:

- `1.dobás`: `X` nehézség
- `2-3-4 dobás`: `X-1` Nehézség
  - hogy hányszor kell pluszban dobni 1-el alacsonyabb Nehézségre, az arányos azzal, hogy mennyire sokan vannak a csoportban.
  - NEM 1:1 növekedés, hanem 3 főnél: +1 dobás, 6 főnél: +2, ...

<br />

#### ⚜️ CASE-2: Sikerüljön valaminek a megcsinálása, elkészítése

A legmagasabb értékekkel rendelkező dobjon és a segítség miatt csökken a végrehajtás ideje.
Pl. Térkép készítés.
