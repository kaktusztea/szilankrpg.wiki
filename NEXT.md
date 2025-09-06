# Következő lépések a fejlesztésben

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