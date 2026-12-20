## Tervezésnapló: Képzettségpróba-módosítók halmozódása és tervezési irányelvei (`k10`)

**2026-12-20** *(eredeti draft: 2026-11-11; előző frissítés: 2026-12-08)* · 🚧 DRAFT — Agóra elé kerül

### Kiinduló probléma és cél

A Szilánkban egy `k10`-es [Képzettségpróbára](https://github.com/kaktusztea/szilankrpg/blob/master/md/030_06_01_kepzettsegproba.md) számos forrásból érkezhetnek pozitív és negatív módosítók: a képzettség saját helyzetfüggő táblái, szituáció-specifikus körülmények, társak segítése (`Asszisztencia`), fortély-bónuszok és kiterjesztések, `Vállalás`, Karma, vajákos készítmények, valamint a későbbiekben mágikus/szakrális hatások és varázstárgyak.

Az eredeti kérdés az volt, hogy vezessünk-e be egy **globális plafont** (az 5e *bounded accuracy* mintájára), amely minden pozitív — és esetleg negatív — módosító összegét egy fix értékben (pl. `+6` / `-6`) maximálja, hogy ne lehessen elinflálni a `k10` dobást.

A teljes szabálykönyv, a strukturált YAML-adatréteg és a webapp próba-motorjának átvizsgálása után azonban **egyértelművé vált, hogy egy globális, minden módosítót levágó plafon ellentmondana a Szilánk alapfilozófiájának**. Így az Agóra elé két, egymással közvetlenül összevethető modellt teszünk le (`MODELL-A` és `MODELL-B`), kiegészítve a közös **tervezési ökölszabályokkal** (amelyek tartalomírásnál adnak egységes léptéket, védik a játékosi *agency*-t, és biztosítják a karakterek szintjével való skálázódást).

---

## Megoldási modellek (összefoglaló)

- ⚖️ **`MODELL-A` *(alternatíva)*: Külső rásegítések nem halmozódnak (csak a legnagyobb számít)**
  - A fizikai/környezeti helyzetfüggő módosítók, a Fortélyok, a Vállalás és `1` fő Asszisztencia szabadon érvényesülnek (legitim módon vezethetnek *Biztos sikerhez*).
  - A **külső rásegítések** (mágia, szakrális áldás, rituálé, varázstárgy/ereklye, bájital, vajákos készítmény, alkimista esszencia) statikus bónuszként **nem adódnak össze**, csak a legnagyobb számít; a további külső hatások legfeljebb az `Előny/Hátrány [-2, +2]` tengelyre hathatnak.
  - *Előny:* egyetlen, a Szorzó hatásoknál már ismert szabállyal megfogja a „buff-torony” szabály-ügyvédkedést, miközben minden valós, fizikai előkészületet érintetlenül hagy.
  - *Hátrány:* játék közben meg kell különböztetni, hogy egy adott bónusz „fizikai/helyzetfüggő” vagy „külső rásegítés”-e, és elveszíthet néhány izgalmas, többrétegű mágikus kombinációt.
- ✅ **`MODELL-B` *(javasolt / tervezői döntés)*: Külső rásegítések is szabadon halmozódnak (diegetikus fékekkel)**
  - A fizikai helyzetfüggők mellett a külső/mágikus/készítmény-bónuszok is szabadon összeadódhatnak (marad az `Előny/Hátrány [-2, +2]` korlát, az `Asszisztencia` max `1` fő, és a tartós varázstárgyak Aura-lekötése).
  - A buff-tornyokat **nem globális halmozástiltás**, hanem a **tervezési ökölszabályok** (főleg `Előny/Hátrány` adása statikus számok helyett), **diegetikus fékek** (szerek/főzetek: *összeférhetetlenség/túladagolás*; mágia/áldások: későbbi *ad-hoc kizáró szabályok* a mágiarendszerben) és a **KM józan esze** tartja kordában.
  - *Előny:* nulla új kivételszabály az asztalnál; a karakterek megszerzett erőforrásai „érződnek”; működnek az atmoszférikus, több forrásból érkező mágikus kombók (pl. sassá változás + gyorsítás + félelmetes kisugárzás).
  - *Hátrány:* az Aura-lekötés csak tartós varázstárgyakat fog meg; harcon kívül (idő/akciókorlát nélkül) több független statikus külső forrás összeadódva buff-torony problémát okozhat, és *ellenpróbákban* is növeli a fegyverkezési verseny kockázatát.

*(A korábban felmerült globális statikus plafon `[-9, +6]` / `[-6, +6]` tudatosan elvetésre került — lásd 2. fejezet.)*

---

### Kapcsolódó szabályok, ADR-ek és STUDY-k (referenciapontok)

**Éles szabálykönyv (`szilank`):**
- [Bónuszok alkalmazásának sorrendje, ökölszabályok](https://github.com/kaktusztea/szilankrpg/blob/master/md/010_11_bonuszok_alkalmazasi_sorrendje_okolszabalyok.md) — meglévő ökölszabályok (*Szorzó hatások*, *VÉ-eltolás*, *Előny/Hátrány `[-2, +2]`*)
- [Képzettségpróba](https://github.com/kaktusztea/szilankrpg/blob/master/md/030_06_01_kepzettsegproba.md) — `Tulajdonság + Képzettség + k10 vs Célszám`, *Vállalás*, *Biztos tudás*, *Képzetlen próba*, *Mentődobás*, *Asszisztencia*
- [Csoportos képzettségpróba](https://github.com/kaktusztea/szilankrpg/blob/master/md/030_06_02_csoportos_kepzettsegproba.md) és [Csoportosan végezhető képzettségek](https://github.com/kaktusztea/szilankrpg/blob/master/md/030_06_03_csoportosan_vegezheto_kepzettsegek.md) — `MIN`/`MAX` szabály és Vezető fortélyok (`+2 / +4`)
- [Képzettségszint skála](https://github.com/kaktusztea/szilankrpg/blob/master/md/030_03_kepzettsegszint_skala.md) — `[0; 15]` szintskála
- [Képzettségek és fortélyok kapcsolata](https://github.com/kaktusztea/szilankrpg/blob/master/md/030_08_01_kepzettsegek_fortelyok_kapcsolata.md) — statikus fortély-bónuszok és Normál/Erős kiterjesztések (statikus `-3 / letilt ; 0 ; +2` modell, nem `Előny/Hátrány`)
- [Kézműves tárgyak Ideái](https://github.com/kaktusztea/szilankrpg/blob/master/md/030_10_kezmuves_targyak_ideai.md) és [Fegyverek ideája](https://github.com/kaktusztea/szilankrpg/blob/master/md/068_01_02_fegyver_idea.md) — tárgyminőség (`[-5; +5]`) és a mágikus befogadóképesség Idea-korlátja
- [Hatások](https://github.com/kaktusztea/szilankrpg/blob/master/md/081_hatasok.md) és [Státuszok](https://github.com/kaktusztea/szilankrpg/blob/master/md/082_statuszok.md) — az `Előny/Hátrány [-2, +2]` és az *Automatikus kudarc* mechanikája
- [Felszerelés](https://github.com/kaktusztea/szilankrpg/blob/master/md/010_03_06_felszereles.md) — túlterhelés okozta `Hátrány-1/-2` fizikai próbákra
- [Karma Hátterek](https://github.com/kaktusztea/szilankrpg/blob/master/md/023_karma_hatterek.md) — Pro/Kontra elv és a kevés statikus kivétel (`Árnyjáró`, `Mágia: Profán`)
- [Méregrendszer](https://github.com/kaktusztea/szilankrpg/blob/master/md/140_meregrendszer.md), [Méreggenerátor](https://github.com/kaktusztea/szilankrpg/blob/master/md/141_mereggenerator.md), [Méregérzékelés](https://github.com/kaktusztea/szilankrpg/blob/master/md/145_meregerzekeles.md), [Méregazonosítás](https://github.com/kaktusztea/szilankrpg/blob/master/md/146_meregazonositas.md), [Ellenméreg keverése](https://github.com/kaktusztea/szilankrpg/blob/master/md/147_ellenmereg_keverese.md), [Példamérgek](https://github.com/kaktusztea/szilankrpg/blob/master/md/148_peldamergek.md) és a [Mérgek képzettség](https://github.com/kaktusztea/szilankrpg/blob/master/md/kepzettsegek.primer/altalanos/mergek.md)
- [Varázslat Komplexitása](https://github.com/kaktusztea/szilankrpg/blob/master/md/102_06_varazslat_komplexitasa.md), [Mágia metódusok](https://github.com/kaktusztea/szilankrpg/blob/master/md/104_magia_metodusok.md), [Mágia akarata](https://github.com/kaktusztea/szilankrpg/blob/master/md/103_04_magia_akarata.md) és [Varázstárgyak](https://github.com/kaktusztea/szilankrpg/blob/master/md/120_varazstargyak.md)
- [Manőver végbevitelének lépései](https://github.com/kaktusztea/szilankrpg/blob/master/md/066_04_manover_vegbevitele.md) — különálló harci `k10` Ellenpróba

**Kapcsolódó tervezési dokumentumok (`szilankwiki`):**
- [ADR: Játékstílus](ADR.jatekstilus) — OSG szellemiség, *„Batman, not Superman”*, szabadság és következmények
- [ADR: Képzettség kiterjesztések](ADR.kepzettseg.kiterjesztesek) és [ADR: Csoportos képzettségpróba](ADR.csoportos.kepzettsegproba)
- [ADR: Varázslat Komplexitása](ADR.varazslat.komplexitasa)
- [STUDY: Varázstárgyak](STUDY.varazstargyak) — Aura-lekötés, képzettség-követelmény és Idea-plafon
- [STUDY: Vajákos-készítmény-generátor](STUDY.vajakos.keszitmeny.generator) — készítmények adta `+3/+6` és `Előny/Hátrány` hatások
- [STUDY: Mágikus komponensek, összhangok](STUDY.magikus.komponensek.osszhangok) és [STUDY: Mágikus hatások, státuszok](STUDY.magikus.hatasok.statuszok)

---

## 1. A döntés sarokpontjai (alapfogalmak és tervezési elvek)

Az alábbi hat fogalom alkotja a döntés elméleti alapját; a későbbi szabály- és tartalomfejlesztések során ezekre hivatkozunk.

### 1.1 Kompetencia-alapú próbamodell *(miért NEM 5e-féle bounded accuracy)*
Az 5e *bounded accuracy* rendszerében a `d20` kocka dominál: a karakter alapbónusza 1. és 20. szint között mindössze `+5`-ről `+11`-re nő (a `d20` terjedelmének ~55%-a), és a statikus módosítókat szinte teljesen eltörölték. Ennek eredménye, hogy egy kezdő is megdobhat nehéz próbát puszta szerencsével, egy nagymester viszont 15%-kal elronthat egy átlagos feladatot is.

A Szilánk **tudatosan más utat jár**:
- A karakter hozott értéke (`Tulajdonság [-5; +7]` + `Képzettség [0; 15]`, jellemzően `4..20` pont) a `k10` kocka terjedelmének **180–200%-a**.
- A `k10` itt nem élet és halál ura, hanem a karakter tudásszintje körüli **~3 nehézségi fokozatnyi bizonytalansági ablak**.
- Emiatt a Szilánkban a **Biztos tudás** (amikor `alap + 1 ≥ Célszám`, tehát nem kell dobni) nem hiba, hanem az alapfilozófia része: egy tapasztalt karakter a szakmája rutinfeladatait ne rontsa el egy szerencsétlen dobáson.
- A *bounded accuracy* kifejezést ezért a Szilánkban **nem használjuk**; helyette a **kompetencia-alapú próbamodell** és a **biztos tudás és kockadobás egyensúlya** fogalmakat alkalmazzuk.

### 1.2 Két független módosító-tengely (`k10`)
A Szilánk próbarendszere ([Bónuszok alkalmazási sorrendje](https://github.com/kaktusztea/szilankrpg/blob/master/md/010_11_bonuszok_alkalmazasi_sorrendje_okolszabalyok.md)) két egymástól független mechanikával módosít egy `k10`-es dobást:

1. **Kocka-tengely (`Előny / Hátrány`, már korlátozott: `[-2, +2]`):**
   - `Előny+1` = `2k10` közül a nagyobb (várható érték: `7.15`, azaz `+1.65`); `Előny+2` = `3k10` közül a legnagyobb (`7.97`, azaz `+2.47`).
   - `Hátrány-1` = `2k10` közül a kisebb (`3.85`, azaz `-1.65`); `Hátrány-2` = `3k10` közül a legkisebb (`3.02`, azaz `-2.48`).
   - **Kritikus matematikai tulajdonsága:** az `Előny/Hátrány` **soha nem tolja el a *Biztos siker* és a *Lehetetlen* küszöbét**! Ami dobás nélkül nem volt meg (`alap + 1 < Célszám`), az `Előny+2`-vel is dobásos marad; ami elérhetetlen volt (`alap + 10 < Célszám`), az `Előny+2`-vel is lehetetlen marad. Csak a dobható sávon belül görbíti az esélyt és csökkenti a szórást.
2. **Statikus módosító-tengely (`±N` a dobáshoz vagy a célszámhoz):**
   - `1` pont statikus módosító `k10`-en **`10%`** siker-esély eltolás; a rendszer standard `±3`-as lépcsője **`30%`** (1 teljes nehézségi fokozat).
   - **Kritikus matematikai tulajdonsága:** a statikus módosító **lineárisan eltolja magát a dobható ablakot** — pozitív irányban elérhetővé tehet korábban lehetetlen célszámokat (vagy *Biztos sikerré* tehet egy próbát), negatív irányban pedig dobhatatlanná tehet korábban megoldható feladatokat.

### 1.3 Legitim felkészültség vs. szabály-ügyvédkedés („buff-torony”)
- **Legitim felkészültség:** ha a játékosok a fikcióban kézzelfogható, valós előkészületeket tesznek (pl. stabil kötelet rögzítenek, egy társuk felülről biztosítja a mászást, jól felszerelt laborban kevernek mérget, könyvtárban kutatnak), akkor a módosítók összeadódása **jutalmazandó kreatív játék**. Ha egy magas szintű karakter ilyenkor eléri a *Biztos sikert*, az teljesen logikus és kívánatos.
- **Szabály-ügyvédkedés („buff-torony”):** az a jelenség, amikor a játékos több független, fizikai korlát nélküli **külső rásegítést** halmoz egymásra (pl. 3 különböző vajákos főzet + papi áldás + mágikus rituálé + ereklye), hogy alacsony képzettségszinttel is automatikusan átüssön magas célszámokat. A rendszernek **kizárólag ezt** kell megakadályoznia, nem a valós felkészültséget.

### 1.4 Játékosi *agency* és *agency-deficit* (negatív módosítók dilemmája)
A negatív módosítókkal a játékos nem tud „tápolni”, mégis komoly játéktervezési kockázatot jelentenek: ha a levonások kontroll nélkül halmozódnak (`-15`, `-24`), az **agency-deficitet** okozhat — vagyis olyan helyzetet, ahol a játékosnak nincs érdemi döntési lehetősége, csak passzívan elszenvedi a karaktere elkerülhetetlen kudarcát.

Ezért élesen megkülönböztetünk kétféle negatív módosítót:
- **Döntés-alapú negatív *(van agency)*:** a játékos maga vállalja a hátrányt egy előnyért cserébe (pl. *gyors haladás `-6`*, *testközelbe lopakodás orvtámadáshoz `-9`*, *kapkodás `-3`*), vagy fortéllyal/eszközzel tudja semlegesíteni (pl. `Suhanó árnyék`, `Zártörő`, `Pók`).
- **Környezet-rákényszerített negatív *(agency-deficit veszély)*:** a játékostól független, a KM által adott külső tényezők (pl. *szélsőséges időjárás `-6` + sziklás talajon `-6` + több napos nyom `-6` = `-18`*). Ezeket nem kemény alsó plafonnal kell „mesterségesen feljavítani”, hanem **tervezési egyensúllyal** és **asztali KM-irányelvvel** (lásd 3.4 és 4.1).

### 1.5 A játékosok szintjével való skálázódás (különösen varázstárgyaknál)
Jelenleg a szabályok többsége egy földi, *gritty* fizikai világra kalibrált. Amikor a játékosok varázstárgyakat, ereklyéket vagy elátkozott tárgyakat szereznek, fontos alapelv, hogy az elérhető módosítók **skálázódjanak a karakterek tapasztalati szintjével (`TSz`) és képzettségszintjével**:
- Egy tárgy akkor váljon használhatóvá, amikor a bónusza a karakter aktuális kihívásaihoz képest még **nem garantál minden helyzetben 100%-os sikert**.
- Ehhez a Szilánkban már létezik egy organikus hármas fék ([STUDY: Varázstárgyak](STUDY.varazstargyak), [Fegyverek ideája](https://github.com/kaktusztea/szilankrpg/blob/master/md/068_01_02_fegyver_idea.md)): az **Aura-lekötés** (`Aura = 2 × (TSz + Önuralom)`), a **képzettség-küszöb** és a **tárgy Ideája (`+1..+5`)**.

### 1.6 Játék közbeni szabály vs. Tervezési ökölszabály
Tudatosan elválasztjuk azt,
- amit **az asztalnál** kell alkalmazni játék közben (ez legyen a lehető legkevesebb és legegyszerűbb szabály, hogy a rendszer „háttérbe tudjon húzódni” — [ADR: Játékstílus](ADR.jatekstilus)), és azt,
- amit **tartalomtervezés közben** követünk (léptékek, inkrementumok, táblaszám, varázstárgy-skálázás), hogy a rendszer organikusan egyensúlyban maradjon anélkül, hogy játék közben mesterségesen le kellene vágni a számokat.

---

## 2. Tudatosan elvetett irányok

1. **❌ Globális pozitív/negatív statikus plafon (`[-9, +6]` vagy `[-6, +6]`):**
   - **Elvetve.** Egy kemény felső plafon igazságtalanul levágná a legitim felkészültséget (pl. stabil kötél `+6` + biztosító társ `+6` mászásnál). Egy kemény alsó plafon pedig mesterségesen megkönnyítené a valóban extrém helyzeteket (pl. terepi méregazonosítás `-15` esetén a ~20%-os esély valójában reális; ha `-9`-re vágnánk, 60–80%-ra ugrana fel). Ráadásul három éles képzettségben (`Alkímia`, `Hajózás`, `Lopakodás/rejtőzés`) már önálló `-9`-es sor is létezik.
2. **❌ Az `Előny/Hátrány` beleszámítása a statikus módosítókba:**
   - **Elvetve.** A kocka-tengely (`[-2, +2]`) külön réteg a bónuszsorrendben, már önmagában korlátozott, és matematikailag máshogy viselkedik, mint a statikus `±N`.
3. **❌ Csökkenő hozadékú számolás (pl. `+3` fölött minden `+2` csak `+1`-et ér):**
   - **Elvetve.** Az asztalnál lassú, nehezen magyarázható, és ellentmond a rendszer `3`-as léptékű egyszerűségének.

---

## 3. Döntés: Játék közben alkalmazandó szabályok (`MODELL-A` vs. `MODELL-B`)

A 3.1, 3.2 és 3.4 pont **mindkét modellben közös**; a két modell kizárólag a **3.3-as pontban** (a külső rásegítések halmozódásában) tér el egymástól.

### 3.1 Helyzetfüggő módosítók, Fortélyok és Vállalás: nincs globális cap *(közös)*
- A képzettségek és szituációk **helyzetfüggő (fizikai/környezeti) módosítói**, a **Fortély-bónuszok** (beleértve a *Csoportos Vezető* fortélyokat), a **Képzettség-kiterjesztések** (statikus `-3 / letilt ; 0 ; +2` a próba alapjára — nem `Előny/Hátrány`, így a Státuszok `[-2, +2]` korlátja nem nyeli el) és a **Vállalás** (`+1..+3`, kritikus hiba kockázattal) **szabadon összeadódnak**.
- Ha ezek együtt elérik vagy meghaladják a célszámot (`alap + 1 ≥ Célszám`), az **legitim Biztos siker** — nem kell dobni.
- A **Biztos tudás követelmények** (pl. mérgeknél `Mk`, vajákos szereknél `Vk`) továbbra is kemény kapuk: bónuszokkal nem válthatók ki.
- *Pontosítás a [Képzettségszint skálához](https://github.com/kaktusztea/szilankrpg/blob/master/md/030_03_kepzettsegszint_skala.md):* a `15. szint` maximum a karakterlapon lévő képzettségszintre vonatkozik, nem a próbadobás módosítókkal növelt összegére (különben egy `15.` szintű nagymester sem tudná kihasználni a jó felszerelést a `24–30`-as célszámok ellen).

### 3.2 `Asszisztencia`: legfeljebb `1` segítő próbánként *(közös)*
- A [Képzettségpróba – Asszisztencia](https://github.com/kaktusztea/szilankrpg/blob/master/md/030_06_01_kepzettsegproba.md#asszisztencia) szabálya szerint továbbra is csak a 8 engedélyezett képzettségnél alkalmazható (`Akrobatika`, `Mászás`, `Lopakodás/rejtőzés`, `Csapdaállítás`, `Zárnyitás`, `Hajózás`, `Lovaglás`, `Léglovaglás` — **Mérgeknél és tudományos próbáknál nem!**).
- **Rögzített korlát:** egy próbába legfeljebb **`1` fő** segíthet be (`+3` vagy `+6` bónusz, összhangban a webapp jelenlegi `single` tábláival). Nem kombinálható a *Csoportos képzettségpróba* Vezető-bónuszával.

### 3.3 Külső rásegítések halmozódása *(itt tér el `MODELL-A` és `MODELL-B`)*

**Mi tartozik a „külső rásegítések” körébe?**
- Mágikus és szakrális buffok, áldások, rituálék, csillag-együttállások, szimpatikus komponensek
- Varázstárgyak és ereklyék statikus próba-bónuszai
- Egyszer használatos szerek: bájitalok, tekercsek, vajákos készítmények (pl. orvosi gyógyszer, vadászkence) és alkimista esszencia

#### ⚖️ `MODELL-A` *(alternatíva)*: „Csak a legnagyobb számít”
Az *Ökölszabály: Szorzó hatások* ([010_11](https://github.com/kaktusztea/szilankrpg/blob/master/md/010_11_bonuszok_alkalmazasi_sorrendje_okolszabalyok.md#-ökölszabály-szorzó-hatások)) mintájára:

```text
Külső rásegítések (statikus bónuszok):
  → több forrás esetén CSAK a legnagyobb számít (nem adódnak össze!)
  → további külső hatások legfeljebb az Előny/Hátrány [-2, +2] tengelyre hathatnak
```

- Ha valakire egyszerre hat egy `+3`-as rituálé, egy `+3`-as ereklye és egy `+6`-os vajákos főzet, egyszerűen **a legnagyobb (`+6`) él**, a többi nem adódik hozzá statikusan.
- A *fizikai/szakmai környezet* (pl. `+3` Jól felszerelt labor) és a *karakter saját tudása* (pl. `+2` Élettan fortély) **továbbra is összeadódik** ezzel az egy külső rásegítéssel — így megmarad az előkészület értelme, de lehetetlenné válik a végtelen buff-torony.

#### ✅ `MODELL-B` *(javasolt / tervezői döntés)*: Külső rásegítések is szabadon halmozódnak
```text
Külső rásegítések (statikus bónuszok):
  → szabadon összeadódnak egymással is (nincs globális halmozástiltás)
  → az egyensúlyt a tervezési ökölszabályok (4. fejezet), a tartós
    varázstárgyak Aura-lekötése, diegetikus fékek és a KM józan esze tartja kézben
```

- Nincs globális szabály az asztalnál a külső és a fizikai bónuszok szétválasztására: minden aktív forrás összeadódik.
- **Tervezési döntés — diegetikus fékek és nyitott kockázatok *(itt még NEM kodifikált)*:**
  - **Szerek / főzetek *(vajákos készítmények, bájitalok, alkimista esszenciák)*:** bevezetésre kerül az **összeférhetetlenség / túladagolás**, mint *diegetikus (fikción belüli)* fék. Több szer egyidejű fogyasztása nem egy elvont szabály miatt tiltott, hanem kézzelfogható következménnyel (mellékhatás, kioltás, `Hátrány`, mérgezés/kimerülés kockázata) jár — pontos kidolgozása a vonatkozó alrendszer feladata.
  - **Mágia / papi áldások:** **nincs globális halmozási limit**, mert kifejezetten hangulatos és kívánatos, ha több különböző eredetű mágia egyszerre hat egy karakterre (pl. valaki sassá változtat, egy másik felgyorsít, egy harmadik félelmetes kisugárzást ad). Később, a mágiarendszer kidolgozásakor legfeljebb **ad-hoc, specifikus kizáró szabályok** kerülhetnek be.
  - **Ismert kockázat (buff-torony és vakfoltok):** a tervezők tudatosan vállalják, hogy az *Aura-lekötés* csak a tartós varázstárgyakat fogja meg, és harcon kívül (akciógazdaság hiányában) vagy *ellenpróbákban* (ahol nincs `Mk`/`Vk` kapu) a halmozódó statikus buffok később **buff-torony problémát** okozhatnak. Szintén figyelni kell arra, hogy a `4.2`-es elv szerint preferált `Előny/Hátrány` a `[-2, +2]` korlát miatt a `3.` `Előny+1` forrástól már nem ad további bónuszt.

### 3.4 Negatív halmozódás és *agency*-védelem (KM-irányelv) *(közös)*
- Negatív módosítókra nincs kemény alsó cap, **DE** a KM ne használja a halmozódó levonásokat a játékos tehetetlen „büntetésére”.
- Ha a játékostól független külső körülmények már eleve dobhatatlanná tesznek egy próbát, a KM ne `-20`-ra dobasson, hanem **jelezze előre**, miért lehetetlen jelenleg a feladat, és adjon teret arra, hogy a játékosok a feltételek megváltoztatásával (időnyerés, jobb felszerelés, kerülőút, más képzettség, Szilánk pont) visszaszerezzék a kezdeményezést.

---

## 4. Döntés: Tervezési ökölszabályok (tartalomgyártáshoz)

Az alábbi irányelvek **nem a játékosoknak**, hanem a rendszer fejlesztőinek szólnak, amikor új képzettséget, szituációt, mérget, vajákos készítményt vagy varázstárgyat terveznek.

### 4.1 Módosítók léptéke, inkrementuma és táblaszáma (`k10`)

| Módosító típusa | Standard lépték (inkrementum) | Tervezési keret | Megjegyzés / Cél |
|---|---|---|---|
| **Helyzetfüggő módosító** (`1️⃣` single / `🔀` multi) | Kizárólag **`3`-as lépték** (`±3`, `±6`, kivételesen `-9`) | Egyetlen pozitív sor max **`+6`**. Képzettségenként cél: **`2–4` kategória**. | `3` pont = `1` nehézségi fokozat (`30%`). A 6–7 táblás képzettségek (korábban pl. `Lopakodás` 7, `Természetjárás` 6 — azóta konszolidálva 6 ill. 4 kategóriára) extrém kilengést és lassú asztali kezelést okoznak — új tartalomnál kerülendő! |
| **Negatív helyzetfüggők aránya** | `-3`, `-6`, ritkán `-9` | A negatív kategóriák **legalább fele** legyen játékosi döntéssel befolyásolható (tempó, felszerelés, előkészület, enyhítő fortély). | Megelőzi a játékosi **agency-deficitet**. |
| **Fortély statikus bónusz** | **`2`-es lépték** (`+2` / `+4`) | Szűk, tematikus szituációra, vagy negatív sor **enyhítéseként** (`0`-ig). | A fortély értékes, de egyetlen fokon nem ugrik át teljes nehézségi fokozatot, és nem nyomja el a képzettségszintet. |
| **Képzettség-kiterjesztés** *(Normál / Erős)* | Statikus **`-3` / `letilt` ; `+0` ; `+2`** | `0.fok`: Normál `-3` (több hiányzónál is max `-3`), Erős letilt; `1.fok`: `+0`; `2.fok`-tól fokonként `+2`. Több fortély esetén a legalacsonyabb nem kimaxolt fok számít. | **Nem** `Előny/Hátrány`: a próba alapjára hat, így a Státuszok `[-2, +2]` korlátja nem nyeli el (`6383c9d51`, `4b2bbca01`). |
| **Státuszok, Mágikus/Készítmény hatások** | **`Előny / Hátrány` (`±1 / ±2`)** | Alapértelmezett eszköz minden nem-fizikai buffra és debuffra (valamint Státuszokra és túlterhelésre). | Automatikusan korlátozott (`[-2, +2]`), nem töri meg a *Biztos siker* és *Lehetetlen* határokat. |

### 4.2 Varázstárgyak és elátkozott tárgyak tervezési és skálázási elvei

Ahhoz, hogy a mágikus tárgyak ne borítsák fel a *gritty* alapegyensúlyt és ne csináljanak minden próbából 100%-os sikert, négy tervezési szabályt követünk:

1. **Elsődleges hatásmechanika az `Előny/Hátrány` (`±1 / ±2`) és a *feltételes enyhítés*:**
   - Egy `Előny+1`-es varázstárgy (pl. tolvajkesztyű) vagy egy enyhítő tárgy (pl. *„sötétben nem jár a `-3` büntetés”*) **soha nem tolja el a *Biztos siker* küszöbét**, mégis minden éles, dobható helyzetben érezhető, izgalmas előnyt ad.
2. **Statikus bónuszt (`+2 / +3`, ereklyénél max `+6`) csak ritkán, szűk feltétellel adjunk:**
   - Ne *„+3 minden Mérgek próbára”*, hanem pl. *„+3 növényi alapú mérgek azonosítására”* — így a tárgy specializál, nem általános tápolást ad.
3. **Skálázódás a játékosok szintjével (a meglévő Szilánk-hármasra építve):**
   A [STUDY: Varázstárgyak](STUDY.varazstargyak) és a [Fegyverek ideája](https://github.com/kaktusztea/szilankrpg/blob/master/md/068_01_02_fegyver_idea.md) szabályai alapján a tartós varázstárgyak használatát **három tényező** köti a karakter szintjéhez:
   - **Tárgy Ideája (`+1..+5`):** a tárgy legfeljebb az Ideájával arányos mágiát fogadhat be (a készítéshez magas `Kézművesség` szint és magas ár társul).
   - **Aura-lekötés (`Aura = 2 × (TSz + Önuralom)`):** a használónak le kell kötnie a tárgy Auráját; több tárgy Aurája **összeadódik**, így természetes felső korlátot szab az egyszerre használt varázstárgyak számának.
   - **Képzettség-küszöb:** komolyabb varázstárgyakhoz megfelelő szintű kapcsolódó képzettség szükséges (pl. `6.` / `9.` / `12.` szint), ezért egy alacsony szintű karakter akkor sem tudja elinflálni a próbáit, ha korán jut egy csúcstárgyhoz.

| Karakter sáv / Tárgy Idea | Javasolt tárgy-hatás (`k10` képzettségpróbára) | Miért ez a sáv? |
|---|---|---|
| **Kezdő (`TSz 3–6`, Idea `+1..+2`)** | **Feltételes enyhítés** (egy `-3` hátrány törlése) vagy **szűk `Előny+1`** *(elátkozott: feltételes `Hátrány-1`)* | `3–6.` szinten egy statikus `+3` megduplázná a képzettséget; egy enyhítés viszont eszköz-jellegű *agency*-t ad anélkül, hogy biztos sikert csinálna. |
| **Haladó (`TSz 7–11`, Idea `+3`)** | **`Előny+1`** (tágabb körre) VAGY **szűk, feltételes `+2 / +3`** *(elátkozott: `Hátrány-1`)* | Itt már `12–21`-es célszámok jönnek; egy szűk `+3` érezhető, de nem tesz mindent triviálissá. |
| **Mester / Epikus (`TSz 12+`, Idea `+4..+5`, ereklye)** | **`Előny+2`** VAGY **`+3` (ereklyénél max `+6`)** *(elátkozott: `Hátrány-2`)* | Itt már `21–30`-as célszámok (mestermérgek, ősi rituálék, legendás alapanyagok) jelennek meg, ahol a `+3/+6` a csúcs-küszöb megközelítéséhez kell. |

4. **Elátkozott tárgyak és *agency*:**
   - Az elátkozott tárgyak tükörképei a fentieknek (`Hátrány-1/-2` vagy feltételes `-3`), de a [Karma Hátterek](https://github.com/kaktusztea/szilankrpg/blob/master/md/023_karma_hatterek.md) Pro/Kontra szellemében mindig legyen bennük **játékosi agency**: az átok legyen kideríthető és feloldható/megkerülhető, vagy párosuljon csábító előnnyel, hogy a viselése tudatos dilemma legyen, ne puszta büntetés.

---

## 5. Kódbázis-audit: Jelenlegi `k10` módosítók és sávok

Az alábbi adatok a teljes `szilank` szabálykönyv (`md/`) és adatréteg (`data/sources/`) tételes felméréséből származnak.

### 5.1 A Méregrendszer `k10` próbái (és kapcsolódó képzettségek)

| Próba (`k10`) | Képlet és Célszám | Helyzetfüggő sáv | Fortély / Vállalás | Kölcsönös kizárások és megjegyzések |
|---|---|---:|---|---|
| **Méreg kikeverése** ([141](https://github.com/kaktusztea/szilankrpg/blob/master/md/141_mereggenerator.md), [Mérgek](https://github.com/kaktusztea/szilankrpg/blob/master/md/kepzettsegek.primer/altalanos/mergek.md)) | `Mérgek + Int + k10 vs Komplexitás (9–30)` | `-6 .. +3` | `Élettan (+2)` · `Vállalás (+1..+3)` | Felszerelés (`1️⃣`) és Komponensek (`1️⃣`). Asszisztencia és Csoportos próba **nem** alkalmazható. A külső/mágikus bónuszokra a 3.3 `MODELL-B` irányelvei vonatkoznak (szereknél későbbi összeférhetetlenség/túladagolás, mágiánál nincs globális halmozástiltás). |
| **Méregérzékelés** ([145](https://github.com/kaktusztea/szilankrpg/blob/master/md/145_meregerzekeles.md)) | `Mérgek (min 3) + Érz + k10 vs 12` | `-12 .. +6` | `Élettan (+2)` · `Vállalás (+1..+3)` | *Szagtalan* ↔ *Büdös* kizáró; *Kis adag* ↔ *Nagy adag* kizáró. *(Tisztázandó: Kis adag `-3` és Kis adag+Sűrű `-3` összeadódik-e `-6`-ra.)* |
| **Méregazonosítás** ([146](https://github.com/kaktusztea/szilankrpg/blob/master/md/146_meregazonositas.md) + `Mérgek`) | `Mérgek + Int + k10 vs 9` | `-15 (-18) .. +6` | `Élettan (+2)` · `Vállalás (+1..+3)` | *Szagtalan* ↔ *Büdös* kizáró; *Félrevezető tünetek 3* ↔ *6* kizáró. |
| **Ellenméreg keverése** ([147](https://github.com/kaktusztea/szilankrpg/blob/master/md/147_ellenmereg_keverese.md) + `Mérgek`) | `Mérgek + Int + k10 vs Komplexitás` | `-9 .. +3` | `Élettan (+2)` · `Vállalás (+1..+3)` | Rontott azonosítás (`-3`) + Szegényes felszerelés (`-3`) + Hiányzó komponens (`-3`) = `-9`. |
| **Vajákosság** ([Vajákosság](https://github.com/kaktusztea/szilankrpg/blob/master/md/kepzettsegek.szekunder/vajakossag.md), [STUDY](STUDY.vajakos.keszitmeny.generator)) | `Vajákosság + Int + k10 vs Komplexitás` | `-3 .. +6` | `Vállalás (+1..+3)` | Labor (`+3`) + Alkimista esszencia (`+3`, külső rásegítés). |
| **Alkímia** ([Alkímia](https://github.com/kaktusztea/szilankrpg/blob/master/md/kepzettsegek.szekunder/alkimia.md)) | `Alkímia + Int + k10 vs 6–21` | `-9 .. 0` | `Vállalás (+1..+3)` | Labor-fokozatok (`-9/-6/-3/0`) belsőleg kizárók (`1️⃣`). |

> **Elhatárolás (nem `k10` próbák):**
> - A [Méregellenállás próba](https://github.com/kaktusztea/szilankrpg/blob/master/md/144_meregellenallas_proba.md) **Tulajdonságpróba (`Edzettség + k6 vs Méreg Erőssége`)**, nem `k10`! Ugyanígy a [Méregérzékelés](https://github.com/kaktusztea/szilankrpg/blob/master/md/145_meregerzekeles.md) 2. próbája is `Érzékenység + k6 vs 4`.
> - Az [Aurapárbaj / Mágia Akarata](https://github.com/kaktusztea/szilankrpg/blob/master/md/103_04_magia_akarata.md) `k20`-as dobás (csak az opcionális *Auraerősítés* próba `k10`).
> - A [Manőver Ellenpróba](https://github.com/kaktusztea/szilankrpg/blob/master/md/066_04_manover_vegbevitele.md) bár `k10`-es, önálló harci alrendszer saját `MP` (`max 4 / 2`) és `Belharc` gazdasággal — ez az ADR nem vonatkozik rá.

### 5.2 A többi képzettség kiugró sávjai (32 módosítós képzettség átvizsgálása alapján)

A 32 helyzetfüggő módosítóval rendelkező képzettség túlnyomó többsége (24 db) jelenleg is **`-12 .. +6`** közötti sávban marad. Az alábbi néhány képzettség mutat kiugró elméleti sávot:

| Képzettség                            | Helyzetfüggő sáv (YAML + szituációk) | Mi okozza a kilengést?                                                                                                                                                                       |
| ------------------------------------- | -----------------------------------: | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| **Lopakodás/rejtőzés** *(ellenpróba)* |                         `-27 .. +30` | **6** egymásra adódó `single` kategória (`Láthatóság`, `Látótér, környezet`, `Mozgás, viselet zaja`, `Környezet zajai`, `Távolság`, `Asszisztencia` — *korábban 7 kategória, `-39 .. +33`*). A gyakorlati példák (`Orvtámadás`) előjeles összege `0` és `-6`. |
| **Természetjárás**                    |                          `-24 .. +3` | **4** kategória: `Időjárás` (`-6..0`), `Körülmények (multi)` (`-6..0`), `Nyom jellege követésnél` (`-6..+3`), `Nyom kora` (`-6..0`) — *`Évszak` törölve, `Talaj` összevonva; korábban 6 kategória, `-30 .. +6`*. Nyomkövetés nélkül **`-12 .. 0`**. |
| **Hajózás**                           |                          `-21 .. +6` | Vihar/orkán (`-9`) + súlyosan sérült hajó (`-6`) + képzetlen legénység (`-6`).                                                                                                               |
| **Akrobatika** *(ugrással, asszisztenciával)* |                  `-18 .. +9` | **4** `single` kategória: `Talaj` (`-6..0`), `Felszerelés` (`-6..0`, páncél és túlsúly összevonva), `Ugrás` (`-6..+3`, szituációból átemelve), `Asszisztencia` (`0..+6`). *Korábban Ugrás szituációban `-18 .. +6`.* |
| **Mászás**                            |                         `-15 .. +12` | Negatív: sötét+gyors+mentő (`-9`) + nagy túlsúly (`-6`). Pozitív: stabil kötél (`+6`) + Asszisztencia (`+6`).                                                                                |
| **Csapdaállítás**                     |                          `-15 .. +6` | Kapkodás (`-6`) + zavaró+rossz látás (`-6`) + nyom nélkül (`-3`).                                                                                                                            |
| **Kirurgia**                          |                         `-12 .. +9`* | ⚠️ Adathiba: a `Körülmény (multi)` táblában együtt választható a `+3` hasznos és `+6` legjobb gyógyszer (valójában kölcsönösen kizáró → javítva `+6`).                                       |
| **Nyomozás**                          |                           `-9 .. +9` | Szemtanú (`+3`) + eszközök (`+3`) + szerepjátékos módosító (`+3`).                                                                                                                           |

### 5.3 Mágia Komplexitás-próbák (`k10`)
A [Varázslat Komplexitása](https://github.com/kaktusztea/szilankrpg/blob/master/md/102_06_varazslat_komplexitasa.md) és a [Mágia metódusok](https://github.com/kaktusztea/szilankrpg/blob/master/md/104_magia_metodusok.md) összes alapmódosítója (Spontán/Formula/Tekercs, Harci/Nyugalmi/Rituális, Metódus fok, több Arkánum) már jelenleg is az **`Előny/Hátrány [-2, +2]`** tengelyen működik. A későbbi statikus Komponens/Összhang módosítókra ([STUDY: Mágikus komponensek, összhangok](STUDY.magikus.komponensek.osszhangok)) a **3.3-as `MODELL-B` irányelv** vonatkozik (nincs globális halmozástiltás; esetleges ad-hoc kizáró szabályokat a mágiarendszer kidolgozása fogja rögzíteni).

---

## 6. ⚡ Gyakorlati játékbeli példák (a szabályok működése élesben)

### 1. Falmászás — Legitim felkészültségből *Biztos siker* *(MODELL-A = MODELL-B)*
- **Helyzet:** Egy gyakorlott mászó (`Mászás 8 + Ügyesség +2 = 10`) egy *Nagyon nehéz (`15`)* sziklafalnak vág neki, de a csapat jól felkészült: stabil kötelet rögzítettek (`+6`), és a társa fentről biztosítja (`Asszisztencia +6`, max `1` segítő).
- **Eredmény (mindkét modellben):** `10 + 6 + 6 = 22` → `22 + 1 ≥ 15` (**Biztos siker**, nem kell dobni). Ez nem tápolás, hanem a valós fizikai előkészület logikus jutalma.
- **Vészhelyzet (Mentődobás + Vállalás):** Ha kötél nélkül, sötétben (`-3`), gyorsan (`-3`) mászva megcsúszik és *Mentődobásra (`-3`)* kényszerül (`-9` összesen → `1 + k10 vs 15`, lehetetlen), még mindig dönthet úgy, hogy `Vállalás (+3)`-mal (`k6 ≤ 3` Kritikus hiba kockázattal) megpróbálja legalább `4 + k10`-re felhozni — vagy `Biztos kezű mászó` fortéllyal eleve semlegesíti a Mentődobás `-3`-át.

### 2. Méregkeverés — Mesteri méreg („Múló évszakok”, Komplexitás `28`) vs. „buff-torony” *(itt ütközik ki MODELL-A vs. MODELL-B!)*
- **Reális mester-előkészület *(MODELL-A = MODELL-B)*:** Mester méregkeverő (`Mérgek 12 + Int +4 = 16`, `Élettan +2` fortély). Jól felszerelt laborban (`+3`, fizikai környezet) dolgozik, és egy szimpatikus rituáléval (`+3`, külső rásegítés) támogatja meg.
  - Mindkét modellben ugyanaz, mert csak `1` külső rásegítés van: `+3 (labor) + 2 (Élettan) + 3 (rituálé) = +8` → `24 + k10 vs 28` → `4+` kell (**70% esély** — a kocka izgalmas marad, a mesterszint és a felkészülés is kifizetődik).
- **Buff-torony kísérlet (több külső rásegítés egyszerre):** Egy középszintű méregkeverő (`Mérgek 7 + Int +2 = 9`, `Élettan +2`) halmozni próbálja a külső buffokat egy `27`-es komplexitású (`Mk 7` kapujú, pl. `Szemmel verő`) méreghez: Labor (`+3`) + Rituálé (`+3`) + Ereklye (`+3`) + Vajákos koncentráció-főzet (`+6`).
  - **`MODELL-A`:** a három külső rásegítésből (`+3`, `+3`, `+6`) **csak a legnagyobb (`+6`) számít** → `9 + 3 (labor) + 2 (Élettan) + 6 (főzet) = 20 + k10 vs 27` → `7+` (**40% esély** — komoly tétje marad a dobásnak!).
  - **`MODELL-B`:** mindhárom külső rásegítés összeadódik (`+12`) → `9 + 3 (labor) + 2 (Élettan) + 12 (külsők) = 26 + k10 vs 27` → **`26 + 1 ≥ 27`, azaz 100%-os Biztos siker** egy `7.` szintű karakternek egy `27`-es csúcsméregre!

### 3. Terepi méregazonosítás — Miért NEM vágjuk le a negatív módosítókat *(MODELL-A = MODELL-B)*
- **Helyzet:** A karaván vezetőjét útközben megmérgezték egy 2-hordozós (`-3`), szagtalan/ízetlen (`-3`), félrevezető tünetű (`-6`) méreggel. A parti méregkeverője (`Mérgek 10 + Int +3 = 13`, `Élettan +2`) útközben csak szegényes felszereléssel (`-3`) próbálja azonosítani (`Nehézség: 9`).
- **Eredmény (mindkét modellben):** `13 + 2 (Élettan) - 3 - 3 - 6 - 3 = 0 + k10 vs 9` → `9+` (**20% esély**).
- **Miért jó ez így?** Egy direkt álcázott, kétkomponensű mestermérget az út szélén, labor nélkül azonosítani valóban legyen ~20%-os esélyű! Ha viszont a csapat elviszi a mintát egy rendes laborba (`+3` a `-3` helyett → `+6` javulás), az esély rögtön **`80%`**-ra ugrik — **a játékosoknak tiszta *agency*-jük van** arra, hogy okos döntéssel javítsanak a helyzeten!

### 4. Téli, sziklás nyomkövetés — Az *agency-deficit* elkerülése *(MODELL-A = MODELL-B)*
- **Helyzet:** Szélsőséges időjárás (`-6`), sziklás talajon (`-6`), több napos (`-6`) ork nyom = **`-18`** külső levonás *(felszerelés hiányával és kapkodással akár `-24`)*.
- **Rossz kezelés:** a KM rákényszeríti a dobást, a játékos `Természetjárás 12 + Érz +3 - 18 = -3 + k10`-zel tehetetlenül elbukik.
- **Jó kezelés (3.4 KM-irányelv):** a KM előre kimondja, hogy *„a viharban, a sziklákon ez a régi nyom most követhetetlen”*, és felkínálja a játékosi döntést: várnak a hó/idő enyhülésére, keresnek egy puhább völgyi átkelőt (ahol a talaj `+3` a `-6` helyett, és nincs kapkodás), vagy más forrásból (pl. `Városi jártasság`, `Varázslás`, `Szilánk`) próbálnak irányt találni.

### 5. Lopakodás/rejtőzés — Vegyes előjelű módosítók és enyhítő fortély *(MODELL-A = MODELL-B)*
- **Helyzet:** A tolvaj szürkületben (`+3`), az őr látókörén kívül (`+6`), gyorsan haladva (`-6`), süket csendben (`-3`), testközelbe (`-9`) lopakodik orvtámadáshoz, társa elterelésével (`Asszisztencia +3`).
- **Eredmény (mindkét modellben):** az előjeles nettó összeg `+3 + 6 - 6 - 3 - 9 + 3 = -6`. Ha rendelkezik a `Suhanó árnyék` fortéllyal, az eltörli a `-6` gyors haladást, így a nettó **`0`**. A döntés-alapú negatívok (`-9` testközel, `-6` gyors haladás) és a pozitív előkészületek (`+6` látókörön kívül, `+3` elterelés) szépen kiegyensúlyozzák egymást.

### 6. Varázstárgy + bájital + áldás — Skálázódás és halmozódás *(MODELL-A vs. MODELL-B)*
- **Helyzet A (alacsony szintű varázstárgy skálázása, közös):** Egy `5.` szintű tolvaj (`Zárnyitás 5 + Ügy +2 = 7`) talál egy `+2` Ideájú mágikus álkulcsot.
  - Ha a tárgy **statikus `+3`**-at adna, akkor `10 + k10`-zel dobna: az *Átlagos (`9`)* zárak azonnal *Biztos sikerré* válnának, a *Nehéz (`12`)* zárak 90%-osak lennének — elinflálná a karakter saját fejlődését.
  - A **4.2 irányelv** szerint viszont egy `TSz 3–6` sávú tárgy **`Előny+1`**-et ad (vagy eltörli a `-3` *sötétben/hiányos eszközzel* büntetést): az *Átlagos (`9`)* zár továbbra is dobásos (`2+` kell, `80%` → `96%`), a *Nagyon nehéz (`15`)* zár esélye pedig `30%`-ról `51%`-ra nő — a tárgy értékes, de a kocka és a képzettség-fejlesztés is értelmes marad.
- **Helyzet B (magasabb szintű külső buff-kombó — `MODELL-A` vs. `MODELL-B`):** Egy `10.` szintű diplomata (`Emberismeret 10 + Érz +3 = 13`) egy *Emberfeletti (`21`)* intrikus elleni próbára egyszerre visel egy `+3`-as mágikus amulettet, megiszik egy `+3`-as vajákos elmetisztító főzetet, és megkapja a pap `Áldás (+3)` varázslatát.
  - **`MODELL-A`:** a három külső rásegítésből **csak a legnagyobb (`+3`) számít** → `16 + k10 vs 21` → `5+` kell (**60% esély**, marad a feszültség).
  - **`MODELL-B`:** mindhárom összeadódik (`+9`) → `22 + k10 vs 21` → **`22 + 1 ≥ 21`, azaz 100%-os Biztos siker** egy *Emberfeletti (`21`)* próbán is!

---

## 7. Implementációs és adatjavítási teendők (az audit során feltárt eltérések)

1. **Szabálykönyv frissítése (Agóra-jóváhagyás után):**
   - [010_11_bonuszok_alkalmazasi_sorrendje_okolszabalyok.md](https://github.com/kaktusztea/szilankrpg/blob/master/md/010_11_bonuszok_alkalmazasi_sorrendje_okolszabalyok.md): rögzíteni, hogy `MODELL-B` szerint **nincs globális statikus plafon / külső halmozástiltás** (marad az `Előny/Hátrány [-2, +2]` korlát).
   - **Szerek/főzetek alrendszer (későbbi kidolgozás):** összeférhetetlenség és túladagolás szabályok bevezetése diegetikus fékként.
   - **Mágiarendszer (későbbi kidolgozás):** szükség esetén ad-hoc, specifikus kizáró szabályok meghatározása — globális limit nélkül, figyelve az esetleges buff-torony problémákra.
   - [030_06_01_kepzettsegproba.md](https://github.com/kaktusztea/szilankrpg/blob/master/md/030_06_01_kepzettsegproba.md#asszisztencia): `Asszisztencia` pontosítása (`max 1 segítő`, nem kombinálható Csoportos Vezetővel).
   - [030_03_kepzettsegszint_skala.md](https://github.com/kaktusztea/szilankrpg/blob/master/md/030_03_kepzettsegszint_skala.md): pontosítás, hogy a `15. szint` maximum a karakterlap szintjére vonatkozik, nem a módosított próbadobásra.
2. **Kódbázis-inkonzisztenciák javítása (MD ↔ YAML):**
   - **Kirurgia** (`kirurgia.md` / `kirurgia.yaml`): a `Körülmény (multi)` táblában jelenleg egyszerre bekapcsolható a `+3: hasznos gyógyszer` és a `+6: legjobb gyógyszer` (`+9`!). Külön `1️⃣ single` `Gyógyszer` kategóriába kell emelni őket.
   - **Mechanika** (`mechanika.md`, `zarnyitas.md` ↔ `mechanika.yaml`): a `.md` még `+2/+4` statikus Zárnyitás-bónuszt ír, míg a `.yaml`-ban már `módosítók: []` (csak kiterjesztés). Összhangba hozandó.
   - **Történelemismeret 2. fok** (`tortenelemismeret.md` / `.yaml`): az új kiterjesztés-modellben egyszerre ad **`+2` kiterjesztés-bónuszt ÉS `+2` statikus bónuszt** `Lexikum`/`Hadászat` próbára (korábban `Előny+1` + `+2` volt). Eldöntendő, hogy a `módosítók`-ban lévő `+2` régi maradvány-e.
   - **Méregérzékelés / Méregazonosítás / Ellenméreg** (`145`–`147` ↔ `mergek.yaml`): a `145`-ben tisztázandó, hogy a `-3: Kis adag` és a `-3: Kis adag és "Sűrű"` összeadódik-e (`-6`) vagy kizáró (`1️⃣`); a három oldal módosítóit célszerű beemelni a `mergek.yaml`-ba is.
   - **Vajákos készítmények (PILOT)** ([STUDY.vajakos.keszitmeny.generator](STUDY.vajakos.keszitmeny.generator)): a `Theriaca` `+3` bónusza a `k6`-os Méregellenálláson aránytalanul nagy (a `144` adag-módosítója `±1`), célszerű `k6`-os léptékhez (`+1 / +2`) vagy `Előny+1`-hez igazítani.
