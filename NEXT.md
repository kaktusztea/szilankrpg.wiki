# Következő lépések a fejlesztésben

<br />

### Harci akrobatika fortély (`k20`) 

⭕ Karakteralkotót hozzáigazítani

⚫ Dávid:
- Harci Akrobatika most nem éri meg.
- Jobban megéri a kimaxolt HM-et felvenni.
- Legyen vagy ne legyen?

**k20 MODELL-A**
- célszámokhoz rendelt rögzített plusz `TÉ/VÉ` (táblázat)
- biztos tudás ér csak itt is
- fortély fokait hogy differenciáljuk?

🟡 Márk: Akrobatika képzettség követelmény lesz. Hely kell.\
✅ Legyen ez.

- `1.fok`
  - Követelmény: Akrobatika `3.szint`
  - `TÉ:+1, VÉ:+1`
- `1.fok`
  - Követelmény: Akrobatika `6.szint`
  - `TÉ:+2, VÉ:+`
- `1.fok`
  - Követelmény: Akrobatika `9.szint`
  - `TÉ:+3, VÉ:+3`

<br />

---
### [Harcos elme](https://github.com/kaktusztea/szilankrpg/blob/k20/md/fortelyok.harci/harcos_elme.md) fortély (`k20`) 

Átdolgozni `k20` modellre.

🟢 Bálint javaslat (lehet, hogy túl bonyolult)
- `1.fok`: páratlan ellenfél TÉ esetén: `1 VÉ csökk` mérséklése
- `2.fok`: `1 VÉ csökk` mérséklése
- `3.fok`: páratlan ellenfél TÉ esetén: `2 VÉ csökk` mérséklése, egyébként `1`
- `4.fok`: mint most

🟡 Márk\
✅ Legyen ez.

- `1.fok`: következő kör elején `1 VÉ` regeneráció (⭕vagy `2`?)
- `2.fok`: következő kör elején `2 VÉ` regeneráció (⭕vagy `4`?)
- `3.fok`: következő kör elején `3 VÉ` regeneráció (⭕vagy `6`?)

NJK paraméter: `VÉ` regeneráció érték

<br />

---
## `1`-es dobás

NEM kivételes, kiemelkedően rossz dobás. Sima dobás. Beírni mindenhova.
- Tulajdonságpróba
- Képzettségpróba
- Kezdeményezés
- Támadás
- Sebzés

`20`: csak a Támadó dobásnál kiemelkedő

---
## SP dobás

Ugyanaz a `k20` legyen, mint a TÉ dobás?  ❌ Nem, külön marad.

```
SP dobás

    1: nem számít kiemelkedően rossznak, sima dobás
16-19: Előny+1 Sebzésdobás ✅
   20: Előny+2 Sebzésdobás ✅

- ✅ Túlütés: 4, 8, 12: +3, +6, +9 SP   (mostani rendszer)
- ❌ Túlütés: 5, 10:    +4, +8 SP       (2 fokozatú)
- ❌ Túlütés 5-tel: Előny+1 Sebzésdobás (nincs többszörös túlütés)
```

<br />

---
## [KÉ számítása](ADR.ke.szamitasa)

Lásd az ADR doksit.

<br />

---
## [CÉ módosítók](https://github.com/kaktusztea/szilankrpg/blob/k20/md/071_tavharc_ce.md#c%C3%A9-m%C3%B3dos%C3%ADt%C3%B3k)

- Konvertálni őket `Előny/Hátrány` modellre statikus `CÉ` helyett? ❌
- Ahol "helyzet", "státusz" jellegűek, ott lehet. Viszont ezzel óvatosan, mert hard limitet von ÉS itt nincs Támadó/Védő taktika, amivel el lehet tolni pluszba a `CÉ`-t.

Maradjanak a statikus értékek ✅

Karakteralkotóban lehessen betikkelni őket ✅

<br />

---
## [Harci taktikák](https://github.com/kaktusztea/szilankrpg/blob/master/md/065_02_harci_taktikak.md) - KÉ előtt vagy után bejelenteni?

**KÉ előtt** ✅

KÉ **előtt**, vagy **után** kell megmondani, hogy milyen taktikát használunk? Jelenleg KÉ előtt.

Ha változtatunk, akkor a Kezdeményező taktika kivétellé válik, mert azt... "🔆 Kezdezményezés **előtt** kell bejelentened - ebben kivétel."

A taktikák kör végéig tartanak, nem lehet menet közben módosítani - kivéve ezt a hármat, ahol ez jelölve is van ⇄ szimbólummal:
- [Fárasztó taktika](https://github.com/kaktusztea/szilankrpg/blob/master/md/065_02_harci_taktikak.md#f%C3%A1raszt%C3%B3-taktika-) ⇄
- [Visszafogott taktika](https://github.com/kaktusztea/szilankrpg/blob/master/md/065_02_harci_taktikak.md#visszafogott-taktika-) ⇄
- [Érintő taktika](https://github.com/kaktusztea/szilankrpg/blob/master/md/065_02_harci_taktikak.md#%C3%A9rint%C5%91-taktika-) ⇄

🟢 Bálint: nincs egyértelmű véleményem. Mindazonáltal ez egy nagyon fontos részlet, hiszen ha tudod, hogy ki támad előtted, akkor lehet h más taktikához nyúlsz.

🟣 Freevo: nekem sincs határozott véleményem, de lehet, hogy néhány további játékalkalom után kialakulna. Perpill nem tudom megmondani, mekkora frusztrációt okozna az, ha a KÉ dobás után kiderülne, hogy rossz taktikát választottam. Eddig főleg olyan harcaink voltak, ahol egy ellenfél ellen harcoltunk egyszerre, amiben ennek nem volt jelentősége, de ha sok ellenfél ellen harcolunk, akik maguk is különböző taktikákat használnak, és nem mobként működnek, akkor lehet jelentősége. Szóval ezt sztem ki kéne tesztelni néhány nagyobb kombatban.

<br />

---
## VÉ és ÉP regenerálódás szörnyeknél harc közben

[Harcos elme](https://github.com/kaktusztea/szilankrpg/blob/master/md/fortelyok.harci/harcos_elme.md) fortéllyal azonos hatás egyes szörnyeknél?

- `I.` "Harcos elme 1,2,3.fok" ekvivalens ✅
- `II.` Mint az élőholtak:
  - minden kör elején visszaáll a full VÉ ("Teljes VÉ regeneráció" spec. szörny fortély), `ÉP`-ből kapott `VÉ` csökkentés nem
- `III.` `ÉP`-t is regenerál (pl. vámpír), akkor az `ÉP`-ből kapott `VÉ` csökkentést is visszaregenerálja
- `IV.`  vagy nekromancia varázslat aura: az élőholtak regenerálódnak

Papi varázslat: JK VÉ regeneráció ✅
- van narratív követelménye
- utána cserébe FP fáradság

<br />

---
## Erőpróba legyen?

🟡 Márk: legyen ✅

<br />

---
## Tulajdonságpróbánál is számítson a kiemelt siker/kudarc?

- [Képzettségpróbánál](https://github.com/kaktusztea/szilankrpg/blob/master/md/030_06_01_kepzettsegproba.md#sikerkudarc-m%C3%A9rt%C3%A9ke) `+/-6` (**már bevezetve**) ✅
- [Tulajdonságpróbánál](https://github.com/kaktusztea/szilankrpg/blob/master/md/014_02_tulajdonsagproba.md) `+/-3` lenne a különbség ✅

✅ Valamilyen narratív előnyt adnak, a játékos találja ki, hogy mit. KM bólinthat\
✅ Egy rövid időkereten belül lehet csak felhasználni. Egy társam is felhasználhatja ezt az előnyt. Például a társam használja fel az általam hamisított iratot a Befolyásolás próbájánál a kalandon belül.

🟢 Bálint: én megtartanám ezt kizárólag a képzettségpróbákra. A Tulajdonságpróba maradjon a “megvan” / “nincs meg”. 

🟣 Freevo: erről sincs határozott véleményem, de inkább egyetértek veled, Bálint. Amúgy nem akarjuk jobban definiálni, mit értünk kiemelten nagy hiba és kiemelten jól sikerült próba alatt? Úgy értem, hogy kell-e, tudjuk-e játékmechanikailag konkretizálni a hatást, vagy csak annyit mondunk, hogy "majd a KM kitalál valamit"?

<br />

---
## Élőholtak VÉ regenerációja

Jelenleg az élőholtak Védő Értéke visszaáll minden kör elején.

Ez maradjon?

Igen, de az ÉP-ből kapott VÉ csökkenés megmarad ✅

<br />

---
## Újragenerálni az ábrát Mac alatt

Úgy szebb a screenshot

https://github.com/kaktusztea/szilankrpg/blob/master/md/030_08_02_fortelyok_kepzettsegkiterjesztes_listaja.md

<br />

---
## code block automatic process to json

- https://github.com/kaktusztea/szilankrpg/blob/master/md/030_05_kepzettsegszintek_kp_igenye.md
  - Régi táblázat pattern
    - data/patterns/kepzettseg_kp_pattern.json
    - ezt törölni, vagy átnevezni és átírni a tartalmát, hogy passzoljon az újhoz
  - Új script és tag:
    - script: code/codeblock_to_json__kp_igeny.py
    - tag: md_codeblock_kepzettsegkp_start
    - tag: md_codeblock_kepzettsegkp_end
- https://github.com/kaktusztea/szilankrpg/blob/master/md/062_02_harcmodor_kepzettsegek_es_bonuszaik.md
  - Régi táblázat pattern
    - data/patterns/harcmodor_kepzettseg_bonuszok_pattern.json
    - ezt törölni, vagy átnevezni és átírni a tartalmát, hogy passzoljon az újhoz
  - Új script és tag:
    - Ezt is a codeblock_to_json__kp_igeny.py scriptre konvertálni
    - tag: md_codeblock_harcmodor_kepzettseg_bonuszok_start
    - tag: md_codeblock_harcmodor_kepzettseg_bonuszok_end

<br />

---
## Karakteralkotó ods

[csinálható elemek kidolgozása](TODO.karakteralkoto.ods#csin%C3%A1lhat%C3%B3)

<br />

---
## ⭕k20 ha a Kezdeményezés már egységes

```
cd md
git grep "⭕k20"
```

<br />

---
## `k20` távharc

Összehasonlító teszt a korábbi `k100` modell találati esélyeivel.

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