# Agóra

---
## k100 vs k20 Támadó dobás

[ADR: Támadódobás k100 vs k20](ADR.k100.vs.k20.md)

<br />

---
## SP dobás

Ugyanaz a `k20` legyen, mint a TÉ dobás, vagy külön?

Márk: legyen ugyanaz.

<br />

---
## KÉ számítása, Kezdeményező dobás

- Felemelhetjük a `TÉ` felbontás szintjére és akkor az is mehet `k20` dobással és a "Gyors kezdeményezés" fortéllyal is jobban lehet skálázni.
- Esetleg költhessünk rá HM-t. Megszűnne a Gyors Kezdeményezés.
- Márk: 1 db KÉ értéke legyen mindenkinek, ne legyen fegyver KÉ se. Megvizsgálni, mit tenne


Esetleg többet is lehessen egymás után támadni?
- `-5` vagy `-10`-zel??
- Ha úgy is a tied a magasabb, akkor te támadhatsz akkor is

<br />

---
## [Harci taktikák](https://github.com/kaktusztea/szilankrpg/blob/master/md/065_02_harci_taktikak.md)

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
## MGT hatása fizikai Tulajdonság- és Képzettségpróba dobásokra

Effektív MGT büntetés hatása:
- `0-10`: nincs bünti
- `11-20`: `Hátrány-1` próbákra
- `21-30`: `Hátrány-2` próbákra
- `31-40` : nem dobhat (`Hátrány-3`)
- `41-50` : dobás levonódik (`Hátrány-4`)
- `51+` : nagyobb dobás levonódik (`Hátrány-5`)

Vélemények:
- 🟡Márk: Legyen ez. 
- 🟢Bálint: Biztos? Nagyon kilóg a többiből, minden más Státusznál `Hátrány-2`-nél megállunk. Nem mennék a Hátrány skálázásnál tovább, túl bonyolult. Az én ötletem volt, de annyira nem szeretem 🙂 Vagy ugyanúgy álljunk meg `Hátrány-2`-nél, vagy valami más, egyszerű büntető mechanika kéne a páncél MGT-hez. A létező max érték amúgy `MGT: 52`. [Lásd a példát](https://github.com/kaktusztea/szilankrpg/blob/master/md/069_07_pancel_peldak.md#p%C3%A9lda-2-legvacakabb-teljes-lemezv%C3%A9rt).
- 🟣Freevo: Igazából a 31-40-es szinttől kezdve már akkora a bünti, hogy a gyakorlatban sztem soha senkinél sem fog előkerülni ez a szabály. Papíron sztem is kreatív ez a Hátrány-3-4-5 megoldás, de teljesen kizárt, hogy a gyakorlatba valaha is át legyen ültetve. Ha ekkora a bünti, akkor biztos, hogy inkább úgy fognak optimalizálni a játékosok, hogy ilyen hátrányuk ne adódjon. Szóval én is támogatom, hogy megálljunk Hátrány-2-nél. Esetleg azt mondhatjuk, hogy 31+-nál a karakter nem dobhat, és kész, de ezt nem kell elnevezni Hátrány-3-nak, lehet egy önmagában álló kemény szabály is. 

<br />

---
## Sebzés okozta `ÉP` és `VÉ` csökkentés ([táblázat](https://github.com/kaktusztea/szilankrpg/blob/master/md/064_02_06_sebzes.md#sp-%C3%A1tv%C3%A1lt%C3%A1sa-%C3%A9p-sebz%C3%A9sre-%C3%A9s-v%C3%A9-cs%C3%B6kkent%C3%A9sre))

`VÉ` csökkentés megálljon egy hard-limit X értéknél (`X=20`)?

- 🟣Freevo: Lehet! Tetszik a hard limit amiatt, hogy nem egy származtatott érték, nem kell matekozni és fejben tartani, hogy mennyi a limit (úgy értem, pl. nem úgy számoljuk a hard limitet, hogy teszem azt, a karakter Edzettség értékéből kalkulálunk vmi értéket). Sztem ezt Márkkal beszéld meg, hogy neki mi volt a tapasztalata a panthal-masszával, esetleg túl gyorsan ütöttük-e le a VÉ-jét az ő érzése szerint. De lehet, hogy le tudnánk szimulálni három-négy harc jelenetet, egyikünk egy bestiát, a többiek meg kalandozókat visznek, és megnézzük, mennyire működik a harc, ha van egy ilyen hard limit.
- 🟢Bálint: arra gondoltam, hogy lenne `-10 VÉ` egy ideig, aztán meg csak `-20 VÉ`. Ez így sokat egyszerűsítene.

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
## Harcrendszer review

Átnézni és hangolni az alábbi értékeket.

- ### [SFÉ, Páncél struktúrák](https://github.com/kaktusztea/szilankrpg/blob/master/md/069_02_SFE.md#1-p%C3%A1nc%C3%A9l-strukt%C3%BAr%C3%A1k)
- ### [Fegyverek harcértéke](https://github.com/kaktusztea/szilankrpg/blob/master/md/068_00_fegyverek.md)
