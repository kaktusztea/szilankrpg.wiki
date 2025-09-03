# Agóra

---
## k100 vs k20 Támadó dobás konverzió

[ADR: Támadódobás k100 vs k20](ADR.k100.vs.k20)

<br />

### Harci akrobatika fortély (`k20`) ⭕

⚫Dávid:
- Harci Akrobatika most nem éri meg.
- Jobban megéri a kimaxolt HM-et felvenni.
- Legyen vagy ne legyen?

**k20 MODELL-A**
- célszámokhoz rendelt rögzített plusz `TÉ/VÉ` (táblázat)
- biztos tudás ér csak, így próba se kell
- fortély fokait hogy differenciáljuk?

**k20 MODELL-B**
- `1.fok`: szintek `1/6` (⭕?) beszámít plusz `TÉ/VÉ` értékbe
- `2.fok`: szintek `1/3` (⭕?) beszámít plusz `TÉ/VÉ` értékbe
- 🟢 Bálint: ez az `6`-tal és `3`-mal osztás tök béna.

(`k100` modell)
- `1.fok`: szintek fele beszámít plusz `TÉ/VÉ` értékbe
- `2.fok`: szint `1:1` plusz `TÉ/VÉ`

<br />

---
### [Harcos elme](https://github.com/kaktusztea/szilankrpg/blob/k20/md/fortelyok.harci/harcos_elme.md) fortély (`k20`) ⭕

Átdolgozni `k20` modellre.

🟢 Bálint javaslat (lehet, hogy túl bonyolult)
- `1.fok`: páratlan ellenfél TÉ esetén: `1 VÉ csökk` mérséklése
- `2.fok`: `1 VÉ csökk` mérséklése
- `3.fok`: páratlan ellenfél TÉ esetén: `2 VÉ csökk` mérséklése, egyébként `1`
- `4.fok`: mint most

<br />

---
## KÉ számítása, Kezdeményező dobás a k20 rendszerben

**Kapcsolódó fejezetek**
- [Kezdeményező Érték](https://github.com/kaktusztea/szilankrpg/blob/master/md/062_01_ke_te_ve_ce.md#kezdem%C3%A9nyez%C5%91-%C3%A9rt%C3%A9k-k%C3%A9)
- [Fegyveres Kezdeményezés](https://github.com/kaktusztea/szilankrpg/blob/master/md/064_02_01_kezdemenyezes.md)
- [Varázslás Kezdeményezés](https://github.com/kaktusztea/szilankrpg/blob/master/md/064_02_01_kezdemenyezes.md#var%C3%A1zsl%C3%A1s-kezdem%C3%A9nyez%C3%A9se)

**Irányelv**
- `1` db `KÉ` értéke lesz mindenkinek
- megszűntetni a fegyver KÉ-t (Dávid: Kétkezes harcban a fegyverek **KÉ** értékek ne adódjanak össze - ezt is megoldja)
- 🟢 Bálint: Külön Harcmodor KÉ értékek legyenek esetleg?

**Kérdések**
- Mivel dobjunk? Felemelhetjük a `TÉ` felbontás szintjére és akkor az is mehet `k20` dobással
- Költhessünk rá HM-et?
  - 🟢 Bálint: Ha igen, akkor ugyanannyiba kerüljön, mint a `TÉ/VÉ/CÉ`-re költhető (`6`), NE legyen más költségű `KÉ-HM`.
- **[Gyors Kezdeményezés fortély](https://github.com/kaktusztea/szilankrpg/blob/master/md/fortelyok.harci/gyors_kezdemenyezes.md)** megszűnne (**k20** modell: `+1 KÉ / fok`)
  - `k20`  konverzió után: `+1 KÉ / fok` - most épp
  - (k100 eset: `+3 KÉ / fok`)

**Több támadást lehessen leadni akár egymás után is**
- Esetleg többet is lehessen egymás után támadni, mielőtt a másik támad
- Példa: `-3` vagy `-6`-zel is magasabb a KÉ értékem, mint az ellenfélé
- Ha úgy is a tied a magasabb, akkor te támadhatsz akkor is

**Gyorsítás ötlet: `1 db` Kezdeményezés némi extrával**
- Kezdemenyezést `1x` kelljen csak kidobni mindenkinek a harc kezdetén
- Ez fixen megadja minden kör kezdeményezését
- DE: Ha újra akarod dobni a `KÉ`-t, megteheted a következő körök bármelyikének kezdetén
  - cserébe e valami büntit kapsz 1 körre.
  - pl. nem csökkent `VÉ`-t az első támadásod a körben

<br />

---
## [Kiváró taktika](https://github.com/kaktusztea/szilankrpg/blob/master/md/065_02_harci_taktikak.md#kiv%C3%A1r%C3%B3-taktika)

Átengedett `KÉ`, cserébe első visszatámadásra `TÉ:+1`

 `1`, vagy `2` legyen?    (k100 alatt `+5 TÉ` volt)

Óvatosan, mert ha valaki direkt nem költ `KÉ`-re és mindig megjátssza ezt, az lehet, hogy problémás.

<br />

---
## SP dobás

Ugyanaz a `k20` legyen, mint a TÉ dobás, vagy külön?

🟡Márk: legyen ugyanaz.

<br />

---
## [CÉ módosítók](https://github.com/kaktusztea/szilankrpg/blob/k20/md/071_tavharc_ce.md#c%C3%A9-m%C3%B3dos%C3%ADt%C3%B3k)

- Konvertálni őket `Előny/Hátrány` modellre statikus `CÉ` helyett?
- Ahol "helyzet", "státusz" jellegűek, ott lehet. Viszont ezzel óvatosan, mert hard limitet von ÉS itt nincs Támadó/Védő taktika, amivel el lehet tolni pluszba a `CÉ`-t.

<br />

---
## [Harci taktikák](https://github.com/kaktusztea/szilankrpg/blob/master/md/065_02_harci_taktikak.md) - KÉ előtt vagy után bejelenteni?

KÉ **előtt**, vagy **után** kell megmondani, hogy milyen taktikát használunk? Jelenleg KÉ előtt.

Ha változtatunk, akkor a Kezdeményező taktika kivétellé válik, mert azt... "🔆 Kedvezményezés **előtt** kell bejelentened - ebben kivétel."

A taktikák kör végéig tartanak, nem lehet menet közben módosítani - kivéve ezt a hármat, ahol ez jelölve is van ⇄ szimbólummal:
- [Fárasztó taktika](https://github.com/kaktusztea/szilankrpg/blob/master/md/065_02_harci_taktikak.md#f%C3%A1raszt%C3%B3-taktika-) ⇄
- [Visszafogott taktika](https://github.com/kaktusztea/szilankrpg/blob/master/md/065_02_harci_taktikak.md#visszafogott-taktika-) ⇄
- [Érintő taktika](https://github.com/kaktusztea/szilankrpg/blob/master/md/065_02_harci_taktikak.md#%C3%A9rint%C5%91-taktika-) ⇄

🟢Bálint: nincs egyértelmű véleményem. Mindazonáltal ez egy nagyon fontos részlet, hiszen ha tudod, hogy ki támad előtted, akkor lehet h más taktikához nyúlsz.

🟣Freevo: nekem sincs határozott véleményem, de lehet, hogy néhány további játékalkalom után kialakulna. Perpill nem tudom megmondani, mekkora frusztrációt okozna az, ha a KÉ dobás után kiderülne, hogy rossz taktikát választottam. Eddig főleg olyan harcaink voltak, ahol egy ellenfél ellen harcoltunk egyszerre, amiben ennek nem volt jelentősége, de ha sok ellenfél ellen harcolunk, akik maguk is különböző taktikákat használnak, és nem mobként működnek, akkor lehet jelentősége. Szóval ezt sztem ki kéne tesztelni néhány nagyobb kombatban.

<br />

---
## Tulajdonságpróbánál is számítson a kiemelt siker/kudarc?

- [Képzettségpróbánál](https://github.com/kaktusztea/szilankrpg/blob/master/md/030_06_01_kepzettsegproba.md#sikerkudarc-m%C3%A9rt%C3%A9ke) `+/-6` (**már bevezetve**)
- [Tulajdonságpróbánál](https://github.com/kaktusztea/szilankrpg/blob/master/md/014_02_tulajdonsagproba.md) `+/-2` lenne a különbség

🟢Bálint: én megtartanám ezt kizárólag a képzettségpróbákra. A Tulajdonságpróba maradjon a “megvan” / “nincs meg”. 

🟣Freevo: erről sincs határozott véleményem, de inkább egyetértek veled, Bálint. Amúgy nem akarjuk jobban definiálni, mit értünk kiemelten nagy hiba és kiemelten jól sikerült próba alatt? Úgy értem, hogy kell-e, tudjuk-e játékmechanikailag konkretizálni a hatást, vagy csak annyit mondunk, hogy "majd a KM kitalál valamit"?

<br />

---
## Élőholtak VÉ regenerációja

Jelenleg az élőholtak Védő Értéke visszaáll minden kör elején.

Ez maradjon?

<br />

---
## VÉ és ÉP regenerálódás szörnyeknél harc közben

[Harcos elme](https://github.com/kaktusztea/szilankrpg/blob/master/md/fortelyok.harci/harcos_elme.md) fortéllyal azonos hatás egyes szörnyeknél?

<br />

---
## Teszt harc saját parti karakterek ellen

Egyszerre az összes.

<br />

---
## SP to ÉP táblázat egyszerűsítés

- [calc ods doksi](https://github.com/kaktusztea/szilankrpg/raw/master/work/SP_EP_tablazat_modok.ods?raw=true) ahol játszom az értekekkel
- megszűnne az átváltó táblázat  és simán `1 SP = 1 ÉP` lenne
- **minden fegyver** sebzésére egységes csökkentés ennyivel: `-5`
- Ha a `k20+X SP` dobott értéke `1` alatti, akkor az `0 ÉP` vagy `1 ÉP`... 
- Tőr sebzése például `k20-4`, azaz `25%`, hogy max `1 ÉP` lesz a seb. De az **Erőbónusz**, meg a **Mesterfegyver** fokai persze ezt enyhíti.
- Páncél `SFÉ` adaptálás? Csökkentelni az értékeket ott is? Nem lehet egységesen, mert a gyengébb páncéloké elég alacsony.

🟢Bálint: gondoljunk rá, hogy a `Mf` és mágia plusz bónuszokat is ad majd a jövőben. Az átváltós módszer azért lett bevezetve, hogy az alsó `SP` tartományban kis sebek legyenek csak, a középben kb. ugyanannyi, mint amennyi `SP`, aztán a legtetején már több - hogy nagy monsztákat is lehessen nagyon sebezni sok bónuszos fegyverekkel. 

<br />

---
## Fejlett-látás, Fejlett-hallás, Fejlett-szaglás fortélyok

Csak egyes fajok vehessék fel, ember ne?

- 🟣Freevo: Sztem jó a mostani "Faj-háttér" követelmény, nem változtatnék rajta semmit. Esetleg annyival kiegészíteném, hogy mi lenne, ha csinálnánk egy "kevert faj" hátteret, ami a játékos által kusztomizálható. Szóval magyarul nem dolgozzuk ki külön az összes lehetséges fajkombinációt, pl. dzsenn-ember, amund-elf, mittudomén, hanem azt mondjuk, hogy van egy "kevert faj háttér", amihez lehet választani 1 db olyan fortélyt, aminek alapból faji követelménye van. Ebbe a logikába bekavar ugye a félelf és a kyr-vérű, de mondhatjuk azt, hogy a szabályok értelmében ezek önálló fajnak számítanak, viszont egy félelf és egy sima ember keveréke már (ugyan genetikailag teljesen embernek számít, de) felvehet egyetlenegy fejlett érzékszervet, mondjuk egy "Fejlett látás"-t VAGY egy "Fejlett hallás"-t, de slussz-passz semmi mást. Ezt azért vezetném be, mert alapvetően az a Szilánk szemlélete, hogy mi odaadjuk a játékosnak az összes alkatrészt, és szerelje össze magának a karakterét azokból. Szóval én megteremteném a lehetőségét ennek a fajta faj-kusztomizációnak is, pont ugyanazért, amiért a kasztokat se nevezzük kasztoknak. Szóval lényeg hogy a klasszikus M.Ó.K.U.S. kasztbeli megkötéseit is kidobtuk, akkor hasonlóképp kidobhatjuk a faji megkötéseket is, de azért észszerű keretek között. 

<br />

---
## Hárítófegyverek: VÉ értékek felülvizsgálata

- [Közelharci hárítófegyverek VÉ](https://github.com/kaktusztea/szilankrpg/blob/master/md/068_02_kozelharci_fegyverek.md#k%C3%B6zelharci-h%C3%A1r%C3%ADt%C3%B3fegyverek)
- [Kardvívó Hárítófegyverek VÉ](https://github.com/kaktusztea/szilankrpg/blob/master/md/068_03_kardvivo_fegyverek.md#kard%C3%ADv%C3%B3-h%C3%A1r%C3%ADt%C3%B3fegyverek)
- [Hárítófegyver-használat](https://github.com/kaktusztea/szilankrpg/blob/25.33/md/fortelyok.harci/haritofegyver_hasznalat.md) fortély kapcsolódik ([Mf](https://github.com/kaktusztea/szilankrpg/blob/master/md/fortelyok.harci/mesterfegyver.md) felvehető)

<br />

---
## Faj képességek modellezése

**[ADR: Faj képességek modellezése](ADR.faj.kepessegek.modellezese)**

Jelenleg ez az utolsó, nagy horderejű potenciális módosítás a rendszerben.

<br />

---
## Páncélkesztyű

Dávid: Páncélkesztyű legyen. Jobb harcértékekkel, mint a puszta kéz.

```
Puszta kéz
 KÉ: -3
 TÉ: -3
 VÉ: -3
 SP: -5 SP (csak FP okozása!)
```

```
Vasököl / Páncélkesztyű
 KÉ: -2
 TÉ: -1
 VÉ: -2
 SP: +0 SP
```

<br />

---
## Harcrendszer review

Átnézni és hangolni az alábbi értékeket.

- ### [SFÉ, Páncél struktúrák](https://github.com/kaktusztea/szilankrpg/blob/master/md/069_02_SFE.md#1-p%C3%A1nc%C3%A9l-strukt%C3%BAr%C3%A1k)
- ### [Fegyverek harcértéke](https://github.com/kaktusztea/szilankrpg/blob/master/md/068_00_fegyverek.md)
