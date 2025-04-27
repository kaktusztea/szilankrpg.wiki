# Agóra - átbeszélendők személyesen

### Komment jelölők

🟡 Márk\
🟣 Freevo\
🔵 Miki\
🔴 Attila\
⚫ Dávid\
🟢 Bálint

<br />

---
## ADR: FP (Fáradtság Pont) dokumentálása

🟣Freevo bevállalta 🙂

- Ide kell beírni: [ADR: FP](https://github.com/kaktusztea/szilankrpg/wiki/ADR.FP)
- [Éles doksi anyag itt](https://github.com/kaktusztea/szilankrpg/blob/master/md/061_02_faradsag_pont.md) - inputnak

<br />

---
## Manőver Pont "counter" jellegű felhasználása

A pontok "védekezésre" is használhatóak, azaz ha az ellenfél indít egy Manővert, akkor - még a dobás előtt - mi is beletehetünk Manőver Pontokat, amelyek emelik a Manőver Nehézségét.

- Maximum `1` MP használtó fel "counter" módon (?)
- Esetleg csak akkor, ha már láttuk az illetőt ilyen manőver végezni?
- Óvatosan ezzel, mert
  - ezzel szinte mindig kivédhető az első Manőver
  - második próbálkozásra már +2 nehézség van, mert számít rá a megtámadott
  - ha már látta az ellenfél ezt a karaktert ezt a manővert alkalmazni, akkor is jár a +2

🔆 Agóra eredmény: tesztelni kell élesben

<br />

---
## Harc alakzatban 

- [Személyek száma utáni VÉ bónusz](https://github.com/kaktusztea/szilankrpg/blob/master/md/065_03_harc_alakzatban.md#szem%C3%A9lyek-sz%C3%A1ma-ut%C3%A1ni-v%C3%A9-b%C3%B3nusz): jó ez a mérték?
- [Alakzat vs alakzat](https://github.com/kaktusztea/szilankrpg/blob/master/md/065_03_harc_alakzatban.md#alakzat-vs-alakzat): max alakzat létszám, amit még kezelünk mennyi legyen? Most 20.
- Meg lehessen lepni az alakzatot? Legyen Csoportos szellemi Észlelés próba?

<br />

---
## Hatások, Státuszok

- [Hatások, Státuszok](https://github.com/kaktusztea/szilankrpg/blob/master/md/080_hatasok_es_statuszok.md): hiányos Státuszokat kidolgozni
- [Harci helyzeteket](https://github.com/kaktusztea/szilankrpg/blob/master/md/065_01_harci_helyzetek.md) az Előny/Hátrány rendszerhez igazítani
- [TODO.hatasok.statuszok](TODO.hatasok.statuszok)

<br />

---
## Esés/zuhanás, megégés, zúzódásból adódó sebesülések

Bővebben: [link](TODO.harcrendszer.md#nem-harci-sebződések)

<br />

---
## Slan

[Bővebben](https://github.com/kaktusztea/szilankrpg/wiki/ADR.slan)

<br />

---
## Táp-kategóriákba sorolni minden ismeretet

- [Fortélyok táp-kategóriái - rendszer](ADR.fortelyok.tap.kategoriai)
- [Fortélyok táp-kategóriái - táblázat](ADR.fortelyok.tap.kategoriai.tablazat)
- [Fortélyok táp-kategóriái - Google Spreadsheet](https://docs.google.com/spreadsheets/d/1Yv-NnFcuTU4933wdzn2Wx2dTmmm0yPlqu-S6R89na84/edit?usp=sharing
)

### Legyen inkább csak `4` fokú a táposság-skála? Adaptálni a táblázatot?

- "Harcos elme" az egyetlen `4 fokú`! Bár az lehet, hogy pont maradhatna ahogy van. Kilóg a 4-es skáláról, de nem baj.
- `1.` táposság szint a Szabad Fortélyok jellemzője legyen
- `2.` táposság szint a normál fortélyok `1.foka`
- `3.` táposság szint a normál fortélyok `2.foka`
- `4.` táposság szint a normál fortélyok `3.foka`
- Képzettségekkel is össze kéne tudni vetni a fortély fokokat?

### Hangolás
- **Mozgó cél mestere**: 3 fokúvá tenni. Minden fok 1x-et csökkent. A 3.fok 2-t (-4x össz)

<br />

---
## Képzettségek felülvizsgálata

Egyenként a meglevő képzettségeket közösen átnézni, hogy jó -e így. A következő:

### Lopakodás/rejtőzés
- [képzettség](https://github.com/kaktusztea/szilankrpg/blob/master/md/kepzettsegek.primer.altalanos/lopakodas_rejtozes.md)
- [TODO](TODO.kepzettsegek.md#lopakodásrejtőzés)

### Akrobatika
- [képzettség](https://github.com/kaktusztea/szilankrpg/blob/master/md/kepzettsegek.primer.altalanos/akrobatika.md)

<br />

---
## [Lovasharc](https://github.com/kaktusztea/szilankrpg/wiki/STUDY.lovasharc)

Maradék hiányzó részeket kidolgozni.

<br />

---
## [Képzettségpróba](https://github.com/kaktusztea/szilankrpg/blob/master/md/036_kepzettsegproba.md) skála probléma

21 fölé is tenni próbát??

Általában legyen 21 felett próba?

Ez az AuraErő számításnál bejátszik (Aurafejlesztés képzettségpróba).

Méregkeverésnél is van 30-ig.

FONTOS: EZT NAGYON fontoljuk meg. Az elv a Nehézségek belövésénél ez volt: 15(max képzettség) +5 (alap max Tulajdonság) értékekkel rendelkező karakter 1-es k10 dobással, tehát BIZTOS TUDÁSBÓL pont meg tudja csinálni a legdurvább próbát. ha e fölé megyünk, az boríthatja ezt a belőtt skálát.

Ha fölé megyünk hogy tekintsünk azokra a Nehézségekre ha a 21 a legendás, szinte lehetetlen szint. Nincs hova fokozni.

<br />

---
## [Képzettségek halmazolása: Gyógyítás, Vajákosság, Alkímia, Méregkeverés](https://github.com/kaktusztea/szilankrpg/wiki/ADR.kepzettsegek.halmazolasa_gyogyitas.vajakossag.alkimia.meregkeveres)

Aktualizálni. Hogyan építsük ezt be a doksiba?

<br />

---
## [Lándzsa, Lovas kopják harcértékei](https://github.com/kaktusztea/szilankrpg/blob/master/md/060_16_fegyverek.md#lovas-fegyverek-harc%C3%A9rt%C3%A9kei)

→ [Lovas fegyverek](https://github.com/kaktusztea/szilankrpg/blob/master/md/068_08_lovas_fegyverek.md)\
→ [Lovas harc éles anyag](https://github.com/kaktusztea/szilankrpg/blob/master/md/067_00_harc_hatasrol.md)\
→ [Lovas harc kidolgozandók](STUDY.lovasharc)

- Lándzsa (spear)
- Lovas kopják (lance)
  - 2 fajta kopja legyen: sima, nehézlovas
  - általában eltört/beletört találatkor

<br />

---
## [ADR: Harckeret](ADR.harckeret)

[Varázskeretben](https://github.com/kaktusztea/szilankrpg/blob/master/md/063_08_tamadasok_szama_abra.md) is legyen `-3`? Eléggé eltér a képlet mondjuk, de a `-3 = nullpont` lehet, hogy ott is kéne.

<br />

---
## Max HM

[ADR: HM](https://github.com/kaktusztea/szilankrpg/wiki/ADR.HM)

A `MODELL-E` verziót talán tesztelni.

Viszont amíg a Slant nem találjuk ki, addig jegeljük.

<br />

---
## [Méregrendszer](https://github.com/kaktusztea/szilankrpg/blob/master/md/140_meregrendszer.md)

[Nyitott problémák - TODO/ISSUE](TODO.meregrendszer)

<br />

---
## Ősi nyelv ismerete képzettség

→ [STUDY oldal](STUDY.osi.nyelv.ismerete) (**M**)

Eléggé összefolyik most a "Tradíció - ősi faj" (pl. [Dzsenn](https://github.com/kaktusztea/szilankrpg/blob/master/md/053_02_dzsenn_tradicio.md)) és az "Ősi nyelv ismerete". Ezt tisztázni.

A "Faj - Dzsenn" Tradíció automatice ad varázslás Tradíciót...?? Miért?

→ [Elemi sík nyelve fortély](https://github.com/kaktusztea/szilankrpg/blob/master/md/fortelyok.misztikus/elemi_sik_nyelve.md) vs Ősi nyelv ismerete??