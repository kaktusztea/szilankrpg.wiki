## Tervezésnapló: Képzettségpróbák bónuszlimitje
**2026-11-11** · 🚧 DRAFT — Agóra elé kerül

A képzettségpróbákra sok forrásból érkezhet pozitív módosító: fortély-kiterjesztés, helyzetfüggő módosító, felszerelés, társ segítése, mágia, karma, háttér, mesterbónusz. Ezeket úgy kell összehangolni, hogy maximálva legyen az összeadódó statikus bóniszok értéke, hogy ne lehessen ilyen módon elinflálni a k10 dobás értékét.

Kérdés: legyen-e globális plafon a képzettségpróbák pozitív módosítóinak összegére? Ha igen, mennyi legyen, és mi számítson bele?

A cél a D&D 5e *bounded accuracy* szelleméhez hasonló: a kocka maradjon releváns, a specializáció érje meg, de a bónuszhalmozás ne tegye triviálissá a magas nehézségeket.

TODO: még át kell nézni a mágiarendszert, át kell nézni a képzettségdobásokról szóló doksit, és az alapján kell az alábbi AI által generált megoldási modelleket pontosítani.

---
## Megoldási modellek

- ✅ `MODELL-A`: Globális plafon: minden pozitív módosító összege max `+6`; egyetlen forrásból max `+3`.
  - Egyszerű az asztalnál, egy számot kell figyelni.
  - Megtartja a specializációt, de nem engedi a „buff-torony” auto-sikert.
- ❌ `MODELL-B`: Kategóriánkénti plafonok + teljes plafon (helyzet `+3`, fortély `+3`, felszerelés `+3`, segítség `+3`, mágia `+3`; összesen `+6`).
  - Kiszámíthatóbb, de több könyvelés, és a kategóriák határai vitathatók.
- ❌ `MODELL-C`: Csökkenő hozadék: `+3`-ig teljes érték, afölött minden `+2` csak `+1`-et ér.
  - Szép elv, de az asztalnál számolgatós, és nehezen magyarázható.
- ❌ `MODELL-D`: Nincs globális plafon; marad a jelenlegi Előny/Hátrány `[-2,+2]` és a forrás-specifikus limitek.
  - Egyszerű, de nem oldja meg a bónuszhalmozást.

<br />

---
## ⚜️ `MODELL-A`: Globális plafon `+6`, forrásonként `+3`

### Miért `+6`?

A képzettségpróba alapja `Tulajdonság + Képzettség + k10`. A `k10` terjedelme `10`; a `+6` már a kocka `60%`-a. Ez elég ahhoz, hogy egy specialista érdemben javítson egy nehéz próbán, de nem elég ahhoz, hogy a `21`-es (Emberfeletti) célszámot pusztán bónuszokból automatikusan hozza.

Példa: `Természetjárás 6 + Érzékenység +1 = 7`. Egy `15`-ös (Nagyon nehéz) nyomkövetéshez `8`-at kell dobni. `+3` helyzeti bónusszal `5`-öt, `+6`-tal `2`-t kell dobni. A `+6` még mindig hagy `20%` rontásesélyt; a `+9` már `10%` alá vinné, a `+12` pedig gyakorlatilag auto-siker.

### Mi számít bele?

Minden pozitív módosító, ami a képzettségpróbát éri:

- Helyzetfüggő módosítók (időjárás, felszerelés, környezet, hírnév, stb.)
- Fortély-kiterjesztések (`Előny+1 = +1`, `Előny+2 = +2`)
- Társak segítése (Asszisztencia)
- Mágikus/szakrális buffok
- Karma, háttér, numerikus mesterbónusz
- Felszerelés, varázstárgy, ereklye
- Bármilyen egyéb, a dobásra adott pozitív módosító

### Mi nem számít bele?

- Az alap `Tulajdonság` és `Képzettség` érték.
- A `k10` dobás.
- `Biztos tudás` (auto-siker): ez külön kapu, a plafon nem írja felül.
- `Vállalás` (kockázatos emelés): ez nem bónusz, hanem kockázat.
- Negatív módosítók: ezekre nem javasolunk globális sapkát; a KM józanésze és a `[-2,+2]` Előny/Hátrány korlát már kezeli.

### Hogyan kell alkalmazni?

1. Gyűjtsd össze az összes pozitív módosítót.
2. Ha bármelyik forrás `+3` fölé menne, azt `+3`-ra vágd.
3. A források összegét vágd `+6`-ra.
4. A maradékot add a `Tulajdonság + Képzettség + k10` dobáshoz.
5. Az `Előny/Hátrány` kockadobásos hatását ezután alkalmazd, de a plafon számításánál már számoltál vele.

### 🌀Előny-hátrány

- Jó, mert egy szám, az asztalnál gyors.
- Jó, mert a specializáció (magas képzettség, jó tulajdonság) továbbra is a fő erőforrás.
- Jó, mert a mesterbónuszok és a buffok sem tudják teljesen kiváltani a tudást.
- Rossz, mert a `+6` önkényesnek tűnhet; hangolni kell a meglévő tartalmakhoz.
- Rossz, mert az `Előny` beszámítása plusz egy gondolati lépés.

<br />

---
## ⚜️ `MODELL-B`: Kategóriánkénti plafonok

A pozitív módosítókat forrás szerint külön plafonolja, majd az összeget is:

```text
Helyzetfüggő módosító: max +3
Fortély-kiterjesztés:   max +3 (Előny formában is)
Felszerelés:            max +3
Társak segítése:        max +3
Mágia / karma / háttér: max +3
--------------------------------
Összesen:               max +6
```

### 🌀Előny-hátrány

- Jó, mert nem lehet egyetlen forrásból extrém bónuszt szerezni.
- Jó, mert a források átláthatóak maradnak.
- Rossz, mert öt kategóriát kell fejben tartani.
- Rossz, mert a kategóriák határai vitathatók (pl. a mesterbónusz hova tartozik).

<br />

---
## ⚜️ `MODELL-C`: Csökkenő hozadék

A bónuszok összeadódnak, de `+3` fölött csökkenő hozadékkal:

```text
+1 .. +3   → teljes érték
+4         → +3.5
+5         → +4
+6         → +4.5
+7         → +5
...
```

vagy egyszerűbben:

```text
+3-ig: minden +1 számít
+3 fölött: minden +2 csak +1-et ér
```

### 🌀Előny-hátrány

- Jó, mert a sok kicsi bónusz továbbra is hasznos, de nem robban.
- Jó, mert nincs kemény „fal”, ami miatt egy bónusz elveszne.
- Rossz, mert a legtöbb játékosnak nem intuitív.
- Rossz, mert a webappban és az asztalnál is számolgatós.

<br />

---
## ⚜️ `MODELL-D`: Nincs globális plafon

Marad a jelenlegi rendszer: az `Előny/Hátrány` `[-2,+2]` korlátja, a forrás-specifikus limitek (pl. csoportos segítés `+3`), és a KM józanésze.

### 🌀Előny-hátrány

- Jó, mert nincs új szabály, nincs migráció.
- Jó, mert a meglévő tartalmak változatlanok.
- Rossz, mert a bónuszhalmozás továbbra is auto-sikerhez vezethet.
- Rossz, mert a magas nehézségek és a mesterbónuszok értéke csökken.

<br />

---
## Méregkeverés mint sorvezető

A méregkeverés azért jó példa, mert a nehézség egy zárt, összeadható komplexitás:

```text
Méreg komplexitása =
  Erősség + Súlyosság + Hatáskezdet + Hatástartam
  + Bomlási idő + Kimutatási idő + Elállás + Speciális
```

A próba `Mérgek + Intelligencia + k10` a komplexitás ellen. A komplexitás tipikusan `12–30`; a `+6` plafon itt is azt jelenti, hogy egy `24`-es méreghez `18 + k10` kell, nem `21 + k10`. A `+6` nem engedi, hogy egy alacsony szintű keverő egy legendás méretet hozzon össze puszta buffokkal.

Fontos: a **biztos tudás** követelmények (`Mk`) továbbra is kemény kapuk. A bónuszplafon nem helyettesíti a `Mérgek` képzettség szintjét; csak a módosítók összegét korlátozza.

Példa:

```text
Mérgek 10 + Intelligencia +2 = 12

labor                +3
ritka alapanyag      +3
rituálé              +3
--------------------------
összeg               +9
plafon               +6

végső: 18 + k10  vs  24  → 6-ot kell dobni
plafon nélkül: 21 + k10 vs 24 → 3-at kell dobni
```

A `+6` megtartja a tétet; a `+9` már túl kényelmes.

<br />

---
## Bounded accuracy párhuzam

A D&D 5e *bounded accuracy* lényege, hogy a támadóbónusz és az AC egy szűk sávban marad, így a `d20` mindig számít, és a gyenge ellenfelek sem válnak teljesen irrelevánssá. Itt a `d10` még érzékenyebb: egy `+6` már a kocka `60%`-a.

A javaslat nem a teljes `Tulajdonság + Képzettség` értéket plafonolja, hanem a **halmozott külső módosítókat**. Így a karakter fejlődése (képzettség, tulajdonság, mesterbónusz) továbbra is érdemi, de a buffok nem nyomják el a kockát.

<br />

---
## Implementációs pontok

- Az éles szabály: `md/010_11_bonuszok_alkalmazasi_sorrendje_okolszabalyok.md` — új „Ökölszabály: Képzettségpróba bónusz limit” szekció.
- A bónuszsorrendben a `max_limit` lépés már létezik; a plafont ott kell alkalmazni, az `Előny/Hátrány` előtt vagy azzal együtt.
- A webapp `rules.json` / engine: a `max_limit` mező használható; a tesztesetekben ellenőrizni kell, hogy az `Előny` beszámít a plafonba.
- A meglévő `[-2,+2]` Előny/Hátrány korlát marad; ez nem helyettesíti, hanem kiegészíti a globális plafont.
- A `Biztos tudás` és a `Vállalás` logikáját nem érinti.
- A harci értékekre (`TÉ`, `VÉ`, `SP`) nem terjed ki; ez képzettségpróba-plafon.

<br />

---
## Nyitott kérdések

- `X = +6` vagy `+9`? A draft `+6`-ot javasol; a `+9` lazább, de a `d10`-hez képest már nagyon erős.
- Az `Előny` számítson-e bele a plafonba? A draft szerint igen (`+1/+2` equivalent), különben az `Előny` kikerüli a sapkát.
- A numerikus mesterbónuszok számítsanak-e bele? A draft szerint igen; a kvalitatív mesterbónuszok különlegesek maradhatnak.
- Negatív módosítókra legyen-e `-6` sapka? A draft nem javasol; a KM és a `[-2,+2]` Előny/Hátrány kezeli.
- A `Csoportos képzettségpróba` segítői bónusza (`+3`, vezetővel `+4`) hogyan illeszkedjen? A draft szerint a `+6` plafonba beszámít, a csoportos szabály külön maximuma megmarad.

<br />

---
## Döntési javaslat

`MODELL-A`, `X = +6`, forrásonként `+3`. Az `Előny` és a numerikus mesterbónuszok beszámítanak. A plafon csak a képzettségpróbákra vonatkozik, a harci értékekre nem.

A méregkeverés legyen a pilot: itt vezessük be először, és ha ott működik, terjesszük ki a többi képzettségre.

---
## Megjegyzések

- A jelenlegi `Előny/Hátrány` `[-2,+2]` korlát már jó irány; ez a javaslat nem váltja le, hanem kiegészíti.
- A `VÉ` eltolás `[-10,+10]` korlátja és a csoportos próba `+3` limitje azt mutatja, hogy a rendszer már használ hasonló plafonokat; ez a lépés ezeket egységesíti a képzettségpróbákra.
- Ha a `+6` túl szigorúnak bizonyul a tesztelés során, a `+9` a következő jelölt; a `+12` már nem javasolt.
