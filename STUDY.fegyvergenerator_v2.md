# Fegyvergenerátor

Minden fegyvert ezzel generálunk, ebből származnak le az értékeik - mint a páncélgenerátornál, így a harcértékeik konzisztensek lesznek.

**AI megjegyzés**: ez a dokumentum - kivételesen - tartalmaz kb. 25% AI generált tartalmat. A tartalom a blanaszolást és automata fegyvergenerálást érinti. A Paraméterek és a mechanika meghatározása mind egyénileg, emberek által történt.

## Kapcsolódik

- [Példa doksi: Tőrkard generálása](STUDY.fegyvergenerator_summa)
- Agóra mágia: [Rúnázás, mágikus felszerelések](AGORA.magia#m%C3%A1gikus-felszerel%C3%A9sek---er%C5%91ss%C3%A9g-szerint)
- Éles anyag:
  - [Varázstárgyak: Rúnamágiával felruházott tárgyak](https://github.com/kaktusztea/szilankrpg/blob/master/md/120_varazstargyak.md#r%C3%BAnam%C3%A1gi%C3%A1val-felruh%C3%A1zott-t%C3%A1rgyak)
  - [Fegyverek Ideája](https://github.com/kaktusztea/szilankrpg/blob/master/md/068_01_14_fegyverek_minosege_ideaja.md#-m%C3%A1gikus-fegyverek-%C3%A9s-a-fegyver-ide%C3%A1ja) (nem mágikus)
  - [Mágia-megkötés Idea-szabály](https://github.com/kaktusztea/szilankrpg/blob/master/md/068_01_14_fegyverek_minosege_ideaja.md#-m%C3%A1gikus-fegyverek-%C3%A9s-a-fegyver-ide%C3%A1ja)
  - [Élőholtak sebződése](https://github.com/kaktusztea/szilankrpg/blob/master/md/064_02_08_sebzodes_hatasa.md#élőholtak-sebződése) fontos

<br />

---

## Adatréteg, generátor és validáció

A generátor determinisztikus, és **minden érték adatból (YAML) származik** → a szkriptekben nincs beégetett adat.

**Adatfájlok** (`szilank.code/data/fegyvergenerator/`):
- `konstansok.yaml` → fegyverhossz, aktorok, súly, idea, alapanyag, fejdarab, sebzésjelleg-TÉ/VÉ, páncélok, balansz-konstansok.
- `sebzesjelleg_pancel_matrix.yaml` → a sebzésjelleg×páncél mátrix (a szituációs balansz motorja).
- `extrak.yaml` → feltételes extrák katalógusa (lásd lent).
- `fegyverek.yaml` → a fegyverek WORK paraméterei (egy fegyver = egy rekord); sémája: `fegyverek.schema.yaml`.

**Extrák** (`extrak.yaml`) → feltételes `{feltétel → hatás}` bejegyzések, **id-vel hivatkozva**:
- Hivatkozás két helyről: a fegyveren (`extrak: [id]`, egyedi) ÉS a fegyverhossz-kategórián (`konstansok.yaml`, öröklődik minden ilyen hosszú fegyverre → így pl. a Beszorított nincs per-fegyver duplikálva).
- `csoport`: `felkészítés` (kiképzett, opt-in → pl. **KF**) vagy `harci_helyzet` (szituációs → pl. **Beszorított**, Páncéltalan szúrás).
- A tábla-értékek a **felkészítetlen/alap** állapotot mutatják; az extrák szituációsan jönnek rá (a futásidejű kiértékelés a reactive engine feladata).

**Szkriptek** (`szilank.code/code/balance/`):
- `fegyvergenerator_balansz.py` → a modell + balansz self-test (regresszió, sebzés-mátrix, tempó); induláskor validál.
- `fegyvergenerator_fegyverlista.py` → a mainstream fegyverlistát emittálja md-be (a wiki [fegyverlista](STUDY.fegyvergenerator_v2_fegyverlista) oldal ebből **generált**).
- `fegyvergenerator_json.py` → a mainstream fegyverlistát JSON-ba emittálja (`data/fegyvergenerator/fegyverek.generated.json`); **a jövőbeli webapp adatforrás első lépése** (lásd lent, "JSON export" alszekció).
- `fegyverek_validator.py` → a `fegyverek.yaml`-t a sémához méri (kötelező/ismeretlen mezők, típusok, enumok, katalógus-hivatkozások), bekötve a balansz.py-ba.
- `extrak_validator.py` → a `extrak.yaml`-t az `extrak.schema.yaml` egységes effekt-modell vokabulárjához méri, bekötve a balansz.py-ba.

### JSON export (`fegyvergenerator_json.py`)

```
Futtatás:  python3 code/balance/fegyvergenerator_json.py > data/fegyvergenerator/fegyverek.generated.json
```

- **Scope**: a mainstream fegyverek (`fegyverek.yaml` → a `kategória` mezővel bíró rekordok) → ugyanaz a szűrés, mint a `fegyvergenerator_fegyverlista.py`-ban.
- **Struktúra**: **egy JSON-elem = egy fegyver**, benne egy `módok: []` tömb (fegyvermódonként → Aktoronként egy elem). NEM lapított/kompatibilis a régi `data/tables/fegyverek.json` formátumával (nincs `MK_pár`/`Alapnév` név-konkatenálás) → a régi rendszert a cserénél több szabály is felváltja majd, a cél a generátor natural (nested) modellje, nem a visszafelé kompatibilitás.
- **Mezők** (fegyver szintjén): `név`, `kategória`, `megjegyzés`, `fegyverhossz`, `akadály`, `övön_hordható`, `ár` (jelenleg **placeholder** `null` → kalkulált érték lesz később, lásd az "Ár" szekció szorzó-koncepcióját), `extrák` (`[{id, név}]` → saját + öröklött, ugyanaz a leszármaztatás mint a markdown "Extrák" oszlopa), `módok`.
- **Mezők** (mód szintjén): `aktor`, `jelleg` (sebzésjelleg), `sebzéstípus` (elsődleges/másodlagos), `TÉ`, `VÉ`, `SP`, `Átütés`, `Sebesség`, `Forgatás` (a másfélkezes fegyvereknél két mód-készlet: `"másfélkezes"` és `"másfélkezes · 1 kéz"`), `Erőlimit`, `FP` (bool → puha ütőfelület, ÉP helyett FP-sebzés).
- **Erő=0 bázisérték** (mint a markdown fegyverlista) → a játékban az Erőbónusz hozzáadódik az SP-hez.
- **Validálva**: a szkript a JSON-írás előtt lefuttatja `extrak_validator` + `fegyverek_validator`-t (a print-jeik stderr-re mennek, hogy a stdout tiszta JSON maradjon).
- **Ellenőrzés**: cherry-pick összevetés a generált markdown fegyverlistával (Kő, Alabárd, Kard·Slan, Ostorkard, Puszta kéz, Mara-sequor, Szigony·egykezes) → minden TÉ/VÉ/SP/Átütés/Sebesség/Forgatás/Erőlimit/extra érték pontosan egyezik; a markdown "Extrák" cellája helyesen szétválik a JSON `extrák` tömbjére (csak `extrak.yaml`-id-k) és a `övön_hordható`/`akadály` top-level mezőkre (nem `extrak.yaml`-hatások, logisztikai adat).
- **FIGYELEM**: jelenleg **nem** része a `generate_tables.py` build pipeline-nak, és a webapp **nem olvassa** ezt a fájlt → ez a fegyver-JSON forma véglegesítésének első lépése. A pipeline-bekötés és a webapp `fegyver-calc.ts`/`types.ts`/`ketkezes.ts` átírása a nested (egy fegyver → több mód) modellre külön, későbbi lépés.

### Fixed (kézzel írt) JSON réteg (`fegyverek_fixed.json`)

- **Cél**: azok a fegyverek, amik **nem illenek a generátor WORK-paraméter modelljébe** (pl. a
  `hossz`-hoz kötött forgatás-derivációba, vagy kör-függő/nem-statikus SP-be), de mégis szeretnénk
  őket **ugyanabban a végső JSON formában** kezelni, mint a generált fegyvereket → mert a webapp
  egyszer majd egységesen fogja összefésülni a két forrást.
- **"Generálás"**: ezt a fájlt **mi írjuk kézzel**, a `fegyvergenerator_json.py` kimeneti struktúráját
  másolva (fegyver mezők + `módok: []` tömb) → nincs Python szkript, ami előállítja, de a formátum
  szigorúan ugyanaz, mint a `fegyverek.generated.json`-é.
- **`aktor: "kivétel"`** → dedikált jelzőérték (NEM valós `konstansok.yaml` aktor-kulcs), ami
  explicit kommunikálja, hogy ennek a módnak nincs valódi aktor-tábla mögötte, a TÉ/VÉ/SP/stb.
  értékek kézzel lettek megállapítva.
- **`fegyverhossz: -1`** → a régi `068_02` tábla "-1 = speciális" jelölése, nem valódi WORK-hossz
  (a `fegyverek_fixed.json`-ban szabadon írható, nem kell a generátor `FEGYVERHOSSZ` enumjához
  igazodnia).
- **`SP`/`Sebesség`**: ahol a valós érték kör-függő vagy N/A, a mező kap egy legjobb egyszeri
  közelítést (pl. Garott `SP:8` = az 1. kör értéke) VAGY `null`-t, és a pontos szabály a
  `megjegyzés` mezőbe kerül.
- **Első bejegyzés**: **Garott** (fojtóhurok) → `TÉ:0, VÉ:0, SP:8 (1. kör, lásd megjegyzés a
  +4/kör folytatásról), Forgatás:kétkezes, Erőlimit:5, aktor:"kivétel"`. A `megjegyzés` mezőben a
  teljes narratív szabály: Orvtámadás → Belharci helyzet trigger, Leforgatás/Irányítás manőverrel
  terelhető, Belharcból kibontakozás (Nehézség:9) a szabadulás, a használó is Helyhez kötve.
- **Második bejegyzés**: **Hárító: Csatakesztyű** (`kardvívó`) → `TÉ:0, VÉ:2, SP:0,
  Forgatás:egykezes, Erőlimit:99, aktor:"kivétel"`. Az első **tisztán hárító** (nincs támadó mód)
  fegyver a rétegben → a `módok:` egyetlen eleme csak a passzív VÉ-bónuszt jelzi, a `megjegyzés`
  rögzíti, hogy nem támadható vele, csak a gyengébb kézben forgatható a Hárítófegyver használat
  fortéllyal, és két hárítófegyver együtt sem összeadódó bónuszt.
- **Harmadik–ötödik bejegyzés**: **Hárító: Alkarvédő** / **Hárító: Tonfa** (`közelharci`) és
  **Hárító: Köpeny** (`kardvívó`) → a többi hárítófegyvertől eltérően **negatív SP**-vel
  (Alkarvédő `VÉ:2, SP:-10`, Tonfa `VÉ:2, SP:-3`, Köpeny `VÉ:3, SP:-20`) → ez a régi `068_02`/
  `068_03` tábla szerint NEM a hárítás értéke, hanem a nem-rendeltetésszerű (támadásra próbált)
  használat büntetése, a `megjegyzés` mezőben jelezve. Az Alkarvédő/Tonfa "csak ≤1 pengés fegyver
  ellen", a Köpeny "csak ≤1 penge hosszú fegyver ellen" feltétele is csak megjegyzés (nincs
  kiértékelve).
- **Hatodik–hetedik bejegyzés**: **Kopja, harci** / **Kopja, torna** (`lándzsavívó`) → `TÉ:13,
  VÉ:13` (a `hossz:12` + `lándzsahegy-rövid-keskeny` aktor generátor-kombináció ezt pontosan
  reprodukálná, de az `SP`/`Átütés` nem esik ki egyezően, ezért fixed), `Erőlimit:0` ("a ló
  lendülete már beszámításra került a Sebzésbe, a személyes Erőbónusz nem számít" → a régi
  `068_04` indoklása). Harci kopja `SP:10, Átütés:5`, torna kopja `SP:-3, Átütés:0` (puhafa). A
  **Lovas roham taktika `+10 SP` bónusza** mindkettőnél csak a `megjegyzés`-ben él → az egy külön
  rendszerből (taktikák) jövő, szituációs bónusz, amit a generátor/fixed réteg egyaránt nem tud
  reprezentálni.
- **Hatókör**: később más, hasonlóan generátor-modellbe nem illő fegyver is bekerülhet ide →
  eseti mérlegeléssel, nem automatikusan.

---
---
## ⚙️ Mechanika (fegyveralkotás)

```
Alapfegyver: bot
 → Zúzó fegyver
 → TÉ=VÉ
 → ebből indulunk ki, erre
   tesszük rá az X darab paramétert
   minden fegyvernél

A fegyverparamétereknek lehetőleg legyen fonákja is!
```

## Aktor fogalma

Sebzési "felületek" listája, amellyel egy fegyver rendelkezik és ami **NEM azonos a fejdarabokkal**,
VISZONT van, hogy több Aktor eléréséhez növelni szükséges a `fejdarab` paraméter értékét.

Tehát van, hogy **1 fejdarabon több Aktor is van**. Pl. az Alabárdnál egy "fejdarabon" van a szúró
(lándzsahegy) és a vágóél → ez `fejdarab:1`-nek számít, NEM `fejdarab:2`-nek, mert a fejdarab a
**fizikailag külön darabok** számát méri, nem az Aktorok (funkciók) számát.

```
Példa: Hosszúkard
 • 1 db pengéje van, DE...
 • 2 db Aktor van rajta:
   • pengehegy
   • vágóél-egyenes-átlagos
 • fejdarab NEM nő → a pengehegy+vágóél EGY fizikai penge két funkciója.

Példa: Alabárd
 • A fej 2 db fizikai darabból áll, 3 funkcióval:
   • 1. darab (pengevas): vágóél + lándzsahegy (szúró) → EGY fizikai darabon KÉT funkció
   • 2. darab: buzogányfej (zúzógömb, a fejvas hátán)
 • fejdarab: 2 → a fizikai darabszámot tükrözi (nem a 3 funkciót/Aktort).
 • DE a `pengés:1` (van éle) automatikusan +1-et ad a fejdarab-indexhez
   (`konstansok.yaml → pengés[1].fejdarab: 1`) → végleges `fejdarab_idx = 2+1 = 3`.
   Ez MINDEN pengés fegyvernél így megy (nem Alabárd-specifikus), csak itt esik egybe
   a már magas explicit `fejdarab:2`-vel, ezért kerül a legmagasabb (`3`-as) sávba.
```

### Elsődleges vs. másodlagos aktor

Egy fegyver Aktor-listája **rangsorolt** → ez képződik le az éles **Sebzéstípus** mechanikára
(`064_02_05_fegyver_sebzes_jellege_tipusa`):

- **Elsődleges aktor** = a lista **első** eleme → a fegyver alap sebzésmódja. Ha a karakter nem
  jelent be mást, mindig ezt használjuk. **Nincs** büntetés.
- **Másodlagos aktor(ok)** = a lista **többi** eleme (**lehet több is**) → támadás előtt
  bejelenthető, ekkor a Sebzésdobás `Hátrány-1` módosítót kap.
- **Alkalmatlan** = amire a fegyvernek **nincs** aktora (se nem elsődleges, se nem másodlagos) →
  nem generált mód; ha a KM engedi, `Hátrány-2` a Sebzésdobásra.

Ez a rang **nem** flat SP-büntetés (a másodlagos mód bázisértékei ugyanúgy számítódnak), hanem a
Sebzésdobás szituációs Hátránya. A generátor minden Aktor-módhoz kiírja a `Sebzéstípus`-t
(elsődleges / másodlagos), a `Jelleg` oszlop pedig a sebzés jellegét (szúró / vágó / zúzó) adja.

## 🗡️ Fegyver Harcértékek (végső)

Ezek az egyes fegyverek végleges értékei, amiket a játékban használunk majd. Mindegyik a lejjebb található **Fegyverparaméterekből** származik le. A korábbi "Pengehossz" kifejezés helyett "Fegyverhossz" lesz és a jelentése is kicsit eltér.

Mindegyik Aktorral fel kell venni a fegyvertáblázatban az adott fegyvert (eltérnek az értékek). Ez csak látszólag bonyolít, mert csomó egyéb paraméter, ami eddig volt (pl. "íves", "MK", "KF") eltűnik az oszlopokból.

```
1. Fegyvermódok ("list of sets")
  TÉ
  VÉ
  Aktor (vágóél-egyenes-átlagos; pengehegy...)
  SP
  Sebzésjelleg
  Átütés
  Sebesség
  Forgatás (1k, mk, kk)

  Példa:
   • 1.Hosszúkard (vágóél-egyenes-átlagos)  → elsődleges támadási forma
      TÉ: 6, VÉ:6, SP:+5, Sebzésjelleg: vágó-egyenes, Átütés:0, Sebesség:7, Forgatás: egykezes
   • 2.Hosszúkard (pengehegy-kard)          → másodlagos támadási forma
      TÉ: 4, VÉ:4, SP:+6, Sebzésjelleg: szúró, Átütés:1, Sebesség:7, Forgatás: egykezes

2. Fegyverhossz (n)

3. Manőver bónuszok (lista)

4. Akadály (utazásnál; NINCS harcérték-hatás, csak leíró/logisztikai; fegyver bemenő paraméter,
   enum: 0/1/2, default: 0 → opcionális, csak akkor írjuk ki, ha akadályoz)
   0: nem akadályoz (alap eset, a legtöbb fegyver)
   1: lándzsa-kétfejű jellegű (pl. Alabárd, Lándzsák, Naginata, Szigony kétkezes)
   2: ostromfegyver-jellegű (pl. Pika-k) / teljes vért / nagy pajzs → csak szekéren szállítható
   Megvalósítva: fegyverek.schema.yaml → akadály (EGYEDI per-fegyver érték, nem levezetett)
```

<br />

---
---
## Sebzésjellegek (4)

- A Szúró típusnál nem számít az erőkar, mert nem csapást végzünk.
- Így Szúró sebzésnél **NEM** számít a "Súly" paraméter SP deltája‼️
- Például egy kisebb, "egykezes", **DE NEHÉZ** csatabárdnak lehet nagy sebzése.
- Megvalósítva: `konstansok.yaml → sebzésjelleg_alapérték` (jelleg → TÉ/VÉ + `súly_számít`).
  Jelenleg minden jelleg TÉ/VÉ:`0` → a vágó-egyenes TÉ/VÉ bónusz NEM itt, hanem méret-függően
  az `aktor:` paraméterben él (lásd lent, Aktor tervezési elvek 3. pont).

### Sebzésjelleg × páncél mátrix (a szituációs balansz LELKE)

A sebzésjelleg a páncél **fajtájától** függően kap bónuszt VAGY büntetést (flat SP delta, az
SFÉ-levonás mellett). Így minden fegyver szituáció-függően jó → nincs "mindent vivő".
Páncélosztályok: csupasz | puha (posztó/kabát) | bőr | fém-hajlékony (lánc/sodrony) |
fém-merev (pikkely/lemez).

| Sebzésjelleg     | csupasz | puha | bőr  | lánc | pikkely/lemez | Jellem                                |
| ---------------- | ------- | ---- | ---- | ---- | ------------- | ------------------------------------- |
| **Zúzó**         | `0`     | `0`  | `+1` | `+3` | `+3`          | Páncéltörő; húson gyenge              |
| **Szúró**        | `+2`    | `+3` | `+1` | `0`  | `-3`          | Réseket talál; merev vérten lecsúszik |
| **Vágó-egyenes** | `+1`    | `+1` | `0`  | `-2` | `-4`          | Húson jó, fémen rossz; cserébe TÉ/VÉ  |
| **Vágó-íves**    | `+3`    | `+2` | `0`  | `-2` | `-4`          | Húson a legjobb, fémen a legrosszabb  |
|                  |         |      |      |      |               |                                       |

Következmény: a **zúzó** a páncélos ellenfél válasza (egy olcsó buzogány veri a legendás
kardot lemez ellen), a **vágó-íves** a páncéltalan mészárlás királya, a **szúró** a rugalmas
középút (lánc ellen is használható). Merev vért ellen az **Átütés** (Aktor/anyag) segít:
csökkenti az effektív SFÉ-t.

> **Tudatos eltérés az éles rendszertől + kognitív teher.** Az éles rendszer (`069_02_SFE`,
> `ADR.pancel.struktura.kutatas`) szándékosan **egyetlen Fizikai SFÉ**-re egyszerűsödött, és a
> sebzésjelleg-hatás ott **csak bónusz** (büntetés nélkül) → a cél a gyorsaság volt az asztalnál.
> Ez a mátrix visszahoz büntetéseket, de a teher minimális marad, mert:
> - A módosító a **támadó SP-oldalán** van, **nem a védő SFÉ-jén** → a védő továbbra is **egyetlen
>   fix SFÉ**-t von le, a k10 pillanatában, a típus bejelentésére várás nélkül (az éles egyszerűsítés
>   fő haszna megmarad).
> - **Per támadás ~0 plusz interakció:** a támadó a bónusz-only modellben is hozzáadott egy számot;
>   itt egy előjeleset ad hozzá. A hurok nem lassul.
> - **Setup egyszeri:** harconként/páncélosztályonként 1 lookup fegyvermódonként (a KM úgyis bemondja
>   a vért fajtáját). Papíron ez a **fegyver saját 5-értékű sora** a karakterlapon (nem a teljes tábla);
>   appban **0 lookup** (a fegyverkártya kiírja páncélosztályonként az effektív SP-t).
> - A többlet nagyrészt **döntési mélység** ("melyik fegyver/mód e vért ellen?") → ez a cél, nem súrlódás.

Közös SP-képlet minden típusnál:
```
SP = Fegyverhossz SP + Aktor SP + Alapanyag SP + Idea SP + Erőbónusz
     (+ Súly SP delta → DE szúrásnál NEM!)
     (+ pengés +1, láncos +1, ha van)
     + Sebzésjelleg × páncél módosító (fenti mátrix)
```

### 💥Szúró
- Nem csapás → a **Súly SP delta NEM számít**.
- `átütés` > 0 lehetséges; `pontos` lehetséges.
- Nincs flat TÉ bónusz: a pontosságot a `pontos` paraméter (+2 Pontra támadás) és az Aktor
  Átütése fejezi ki (a flat TÉ átfedne és felülerősítené → balansz teszt).
- Páncél: réseket talál (`+2/+3` csupasz-puha), de merev vérten lecsúszik (`-3`) → Átütés kell.

### 💥Vágó-egyenes (él)
- `TÉ/VÉ:+2` alkotáskor → az Aktor mérete szerint elosztva (egyenes-rövid `+1`;
  egyenes-átlagos/nagy `+2`). Az egyenes él jobb hárításra/pontos csapásra.
- Páncél: húson jó (`+1`), fémen rossz (`-2/-4`).

### 💥Vágó-íves (él)
- Nincs TÉ/VÉ bónusz, cserébe magasabb SP a húson + nagyobb méregadagot tárolhat.
- Páncél: húson a **legjobb** (`+3` csupasz), de fémen a **legrosszabb** (`-4`).

### 💥Zúzó
- A **páncéltörő** típus: fém vért ellen `+3` (lánc és merev egyaránt), de csupasz húson
  gyenge (`0`) → a tompa trauma kevésbé véres, mint egy vágás.

<br />

---
---
## Aktorok → SP értékek (mérvadó)

### 💥 Zúzó Aktorok

| Aktor | SP delta | Átütés | TÉ delta | VÉ delta | Sebesség delta | Indoklás |
|---|---|---|---|---|---|---|
| botvég | `+0` | `0` | `0` | `0` | `0` | Alap referencia. Tompa, kerek vég, minimális sebzőhatás. A bot sebzése a fegyverhosszból és súlyból jön. |
| buzogányfej-tompa | `+2` | `0` | `0` | `-2` | `0` | Koncentrált tömeg, nagyobb roncsolás. A VÉ:`-2` a fejnehézség miatti nehezebb hárítást modellezi. |
| buzogányfej-szöges | `+1` | `2` | `0` | `-3` | `0` | Sebzésjelleg: Zúzó. A szögek nem szúrnak, hanem betörik/benyomják a páncélt. Kisebb felületi roncsolás, de az Átütés kompenzál páncélosok ellen. |

### 💥 Szúró Aktorok (pengehegyek)

| Aktor | SP delta | Átütés | TÉ delta | VÉ delta | Sebesség delta | Indoklás |
|---|---|---|---|---|---|---|
| pengehegy-apró | `+0` | `0` | `0` | `0` | `0` | Kés méretű hegy. Minimális szúró felület, de a szúró típus a réseknél jó (`+2/+3` könnyű vért ellen, lásd mátrix). |
| pengehegy-tőr | `+1` | `0` | `0` | `0` | `0` | Tőr méretű hegy. Hosszabb, célzottabb, mélyebbre hatol. |
| pengehegy-kard | `+2` | `1` | `0` | `0` | `0` | Hosszúkard-méretű hegy. Jelentős behatolási mélység, enyhe Átütés a koncentrált erő miatt. |

Emlékeztető: Szúró sebzésnél a Súly SP delta NEM számít, tehát a szúró Aktorok SP deltája kicsit magasabb, mint a vágóké – ez kompenzálja a hiányzó Súly deltát.

### 💥 Vágó-egyenes Aktorok (3 méret)

| Aktor | SP delta | Átütés | TÉ delta | VÉ delta | Sebesség delta | Indoklás |
|---|---|---|---|---|---|---|
| vágóél-egyenes-rövid | `+0` | `0` | `+1` | `+1` | `0` | Rövid egyenes él (tőr, rövid kard). Alap vágófelület. |
| vágóél-egyenes-átlagos | `+1` | `0` | `+2` | `+2` | `0` | Hosszúkard-méretű egyenes él. Nagyobb vágási felület = több roncsolás. |
| vágóél-egyenes-nagy | `+2` | `0` | `+2` | `+2` | `0` | Kétkezes kard méretű él. Még nagyobb roncsolás, de a TÉ/VÉ nem nő tovább (a fegyverhossz paraméter már ad bőven). |

Megjegyzés: A vágó-egyenes típus `TÉ/VÉ:+2` bónuszt kap alkotáskor. Ezt az Aktor-szintű TÉ/VÉ bónuszként osztottuk el: rövid `+1`, átlagos `+2`, nagy `+2` (nem nő tovább, a fegyverhossz paraméter már kompenzál).

### 💥 Vágó-íves Aktorok (3 méret)

| Aktor | SP delta | Átütés | TÉ delta | VÉ delta | Sebesség delta | Indoklás |
|---|---|---|---|---|---|---|
| vágóél-íves-rövid | `+1` | `0` | `0` | `0` | `0` | Rövid íves él (kés, dzsambia, meneth). Az ív növeli a vágás hatékonyságát, de rövid, tehát nincs sebesség-hátrány. Plusz a típus csupasz-bónusza (`+3`, lásd mátrix). |
| vágóél-íves-átlagos | `+2` | `0` | `0` | `0` | `+1` (lassabb) | Szablya/dzsenn szablya méretű íves él. Nagyobb ív = nagyobb roncsolás, de lassabb a visszahúzás. |
| vágóél-íves-nagy | `+3` | `0` | `0` | `0` | `+1` (lassabb) | Kétkezes íves él (nagy szablya, Slan csatakard íves módja). Maximális íves roncsolás. |

Megjegyzés: Az íves Aktorok SP-ben erősebbek, mint az egyenes társaik, cserébe nincs TÉ/VÉ bónuszuk, az átlagos és nagy méretűeknél Sebesség hátrány (`+1`) jár, a típus csupasz ellen a legerősebb (`+3`), fém vért ellen a legrosszabb (`-4`).

### 💥 Lándzsahegy Aktorok

| Aktor | SP delta | Átütés | TÉ delta | VÉ delta | Sebesség delta | Indoklás |
|---|---|---|---|---|---|---|
| lándzsahegy-rövid-átlagos | `+3` | `2` | `0` | `0` | `0` | Kiegyensúlyozott. |
| lándzsahegy-rövid-széles | `+4` | `0` | `0` | `0` | `0` | Nagy roncsolás, de nem üt át. |
| lándzsahegy-rövid-keskeny | `+2` | `4` | `0` | `0` | `0` | Páncéltörő. |
| lándzsahegy-tőrhossz | `+4` | `0` | `0` | `0` | `0` | Mint egy tőr a lándzsa végén. Nagyobb sebfelület, de nincs Átütés. |
| lándzsahegy-rövidkardhossz | `+5` | `0` | `0` | `0` | `0` | Naginata-szerű. Jelentős szúró/vágó felület a szálon. |
| lándzsahegy-hosszúkardhossz | `+6` | `0` | `0` | `0` | `+1` (lassabb) | Alabárd-penge méretű. Hatalmas roncsolás, de a nagy fej lassít. |

### 💥 Egyéb Aktor

| Aktor | SP delta | Átütés | TÉ delta | VÉ delta | Sebesség delta | Indoklás |
|---|---|---|---|---|---|---|
| kampós-vég | `+0` | `0` | `0` | `0` | `0` | Nem sebző, hanem manőver-Aktor. Lábkirántás manőverre: `+2` (fegyverhossz `9+`). |

### Összefoglaló tábla (mérvadó)

| Aktor | Sebzésjelleg | SP delta | Átütés | TÉ delta | VÉ delta | Sebesség delta | Megjegyzés |
|---|---|---|---|---|---|---|---|
| botvég | Zúzó | `+0` | `0` | `0` | `0` | `0` | Referencia |
| buzogányfej-tompa | Zúzó | `+2` | `0` | `0` | `-2` | `0` | Fejnehéz → nehezebb hárítás |
| buzogányfej-szöges | Zúzó | `+1` | `2` | `0` | `-3` | `0` | Páncéltörő zúzás |
| | | | | | | | |
| pengehegy-apró | Szúró | `+0` | `0` | `0` | `0` | `0` | Kés/tőr hegy |
| pengehegy-tőr | Szúró | `+1` | `0` | `0` | `0` | `0` | Tőr hegy |
| pengehegy-kard | Szúró | `+2` | `1` | `0` | `0` | `0` | Kard hegy |
| | | | | | | | |
| vágóél-egyenes-rövid | Vágó-egyenes | `+0` | `0` | `+1` | `+1` | `0` | Rövid egyenes él |
| vágóél-egyenes-átlagos | Vágó-egyenes | `+1` | `0` | `+2` | `+2` | `0` | Kard méretű egyenes él |
| vágóél-egyenes-nagy | Vágó-egyenes | `+2` | `0` | `+2` | `+2` | `0` | Kétkezes méretű egyenes él |
| | | | | | | | |
| vágóél-íves-rövid | Vágó-íves | `+1` | `0` | `0` | `0` | `0` | Rövid íves él |
| vágóél-íves-átlagos | Vágó-íves | `+2` | `0` | `0` | `0` | `+1` | Kard méretű íves él (lassabb) |
| vágóél-íves-nagy | Vágó-íves | `+3` | `0` | `0` | `0` | `+1` | Kétkezes méretű íves él (lassabb) |
| | | | | | | | |
| lándzsahegy-rövid-átlagos | Szúró | `+3` | `2` | `0` | `0` | `0` | |
| lándzsahegy-rövid-széles | Szúró | `+4` | `0` | `0` | `0` | `0` | |
| lándzsahegy-rövid-keskeny | Szúró | `+2` | `4` | `0` | `0` | `0` | |
| lándzsahegy-tőrhossz | Szúró | `+4` | `0` | `0` | `0` | `0` | Tőrméretű lándzsahegy |
| lándzsahegy-rövidkardhossz | Szúró | `+5` | `0` | `0` | `0` | `0` | Naginata-szerű |
| lándzsahegy-hosszúkardhossz | Szúró | `+6` | `0` | `0` | `0` | `+1` | Alabárd-penge (lassabb) |
| | | | | | | | |
| kampós-vég | – | `+0` | `0` | `0` | `0` | `0` | Manőver Aktor |

<br />

---
---
## Fegyverparaméterek (a generátor bemenetei → mérvadó: `fegyverek.schema.yaml`)

```
fegyverhossz kategória
   0:  TÉ/VÉ: 0, SP:+0, Sebesség:5   🔗 forgatás: egykezes
   1:  TÉ/VÉ: 1, SP:+1, Sebesség:5   🔗 forgatás: egykezes
   2:  TÉ/VÉ: 2, SP:+2, Sebesség:5   🔗 forgatás: egykezes
   3:  TÉ/VÉ: 3, SP:+3, Sebesség:6   🔗 forgatás: egykezes
   5:  TÉ/VÉ: 5, SP:+4, Sebesség:6   🔗 forgatás: másfélkezes
   7:  TÉ/VÉ: 7, SP:+5, Sebesség:7   🔗 forgatás: kétkezes, Beszorított(2)
   9:  TÉ/VÉ: 9, SP:+5, Sebesség:8   🔗 forgatás: kétkezes, Beszorított(2)
    → Beszorított(2): ha az ellenfél bejut, TÉ:0 ÉS VÉ:0 → SZITUÁCIÓS harci helyzet, nem a bázisérték (pengétől független)
    → csatafegyver
    → példa: Csatakard (zweihandler)
  12:  TÉ/VÉ:12, SP:+5, Sebesség:9  🔗 forgatás: kétkezes

aktorok 🔁   (⚠️ mérvadó értékek: lásd "Aktorok → SP értékek" szekció)
  • botvég
    • sebzésjelleg: zúzó
    • SP: +0
  ━━━━━━━━
  • buzogányfej-tompa
    • sebzésjelleg: zúzó
    • SP: +2
    • VÉ: -2
  • buzogányfej-szöges
    • sebzésjelleg: zúzó
    • SP: +1
    • átütés: 2
    • VÉ: -3
  ━━━━━━━━
  • pengehegy-apró
    • sebzésjelleg: szúró
    • SP: +0
  • pengehegy-tőr
    • sebzésjelleg: szúró
    • SP: +1
  • pengehegy-kard
    • sebzésjelleg: szúró
    • SP: +2
    • átütés: 1
  ━━━━━━━━
  • vágóél-egyenes-rövid
    • sebzésjelleg: vágó-egyenes
    • SP: +0
    • TÉ/VÉ: +1
  • vágóél-íves-rövid
    • sebzésjelleg: vágó-íves
    • SP: +1

  • vágóél-egyenes-átlagos
    • sebzésjelleg: vágó-egyenes
    • SP: +1
    • TÉ/VÉ: +2
  • vágóél-íves-átlagos
    • sebzésjelleg: vágó-íves
    • SP: +2
    • +1 sebesség (lassabb a vágóív miatt)

  • vágóél-egyenes-nagy
    • sebzésjelleg: vágó-egyenes
    • SP: +2
    • TÉ/VÉ: +2
  • vágóél-íves-nagy
    • sebzésjelleg: vágó-íves
    • SP: +3
    • +1 sebesség (lassabb a vágóív miatt)
  ━━━━━━━━
  • lándzsahegy-rövid-átlagos
    • sebzésjelleg: szúró
    • SP: +3
    • átütés: 2
  • lándzsahegy-rövid-széles
    • sebzésjelleg: szúró
    • SP: +4
    • átütés: 0
  • lándzsahegy-rövid-keskeny
    • sebzésjelleg: szúró
    • SP: +2
    • átütés: 4
  • lándzsahegy-tőrhossz
    • sebzésjelleg: szúró
    • SP: +4
    • átütés: 0
  • lándzsahegy-rövidkardhossz
    • sebzésjelleg: szúró
    • SP: +5
    • átütés: 0
  • lándzsahegy-hosszúkardhossz
    • sebzésjelleg: szúró
    • SP: +6
    • átütés: 0
    • +1 sebesség (lassabb a nagy fej miatt)
  ━━━━━━━━
  • kampós-vég
    • sebzésjelleg: nincs
    • SP: +0
    • Lábkirántás Manőverre: +2    🔗fegyverhossz: 9+


fejdarab
  0: alap Sebesség   (bot)
  1: +1 Sebesség     (penge, zúzófej, kampó is az!) 
  2: +2 Sebesség, TÉ:-2
  3: +3 Sebesség, TÉ:-4

  INVARIÁNS: fejdarab (a fegyver bemenő paramétere) = 0 CSAK botvég/ököl aktornál
  (nincs "rátett fej"). Minden más aktornál (buzogányfej-*, lándzsahegy-*, vágóél-*,
  pengehegy-*, …) a végleges index (fejdarab + pengés) legyen ≥1 → a "rátett fej"
  magának a fejdarab-hatásnak a forrása, függetlenül attól, hogy a fegyver egyébként "pengés"-e.

pengés   (kard jellegű)
  0
  1
    • TÉ/VÉ:+1
    • SP:+1
    • fejdarab: +1 növelés❗

láncos
  0
  1
    • +1 Sebesség (lassabb a lendítés miatt)
    • +1 SP       (nagyobb lendület)
    • Extra: ellenfél pajzs VÉ feleződik

súly   (önálló tengely; a fegyverhossz+alapanyag adta "természetes" súlytól max ±1 kategória)
  könnyű   → példa: kés, tőr, apró rögtönzött fegyver
   • -1 SP        (kevesebb lendület)
   • -1 Sebesség  (gyorsabb)
   • 🔗 alapanyag: { csont/szaru/fa és alatta }
  átlagos  → példa: rövid kard – hosszú kard, rapír, szablya
   • +0 SP, +0 Sebesség
  nehéz    → példa: másfél/kétkezes kard, csatabárd 1K, alabárd, buzogány 1K
   • +1 SP VAGY +1 Átütés  (alkotáskor választott → lásd súly_delta_cél lent)
   • +1 Sebesség  (lassabb)
   • Erő-követelmény: 2
  súlyos   → példa: kétkezes buzogány, csatabárd 2K, nagy csatafegyverek
   • +2 SP VAGY +2 Átütés  (alkotáskor választott → lásd súly_delta_cél lent)
   • +2 Sebesség  (lassabb)
   • Erő-követelmény: +3

  Erő-követelmény mechanika: (⭕ nyitott kérdés, lásd "Nyitott kérdések → Még nyitott")
   Ha a viselő Erő-je < a fegyver követelménye, akkor hiányzó pontonként:
     • TÉ: -2,  Sebesség: +1
     • az Erőbónusz az SP-hez a követelmény szintjén maxolódik
   → a nehéz/súlyos magas SP-je NEM vihető gyenge karakterrel;
     az "Erőbónusz duplikátum" aggály így megszűnik (a gate maga a balansz).

súly_delta_cél   (önálló bemenő paraméter, FÜGGETLEN a súlytól; enum: sp/átütés; default: sp)
   Csak akkor releváns, ha a súly (nehéz/súlyos) egyáltalán ad deltát → de a mező maga
   nem a súly al-mezője, top-level fegyverparaméter. Melyik harcérték-mezőbe menjen a delta:
   SP-be (alap eset) VAGY Átütésbe (pl. Csatabárd → a nyers sebzés helyett a páncélt töri jobban).
   A konkrét delta-érték magából a súly táblából jön (fent), ez a mező csak a CÉL-mezőt választja.
   Megvalósítva: konstansok.yaml → súly_delta_cél (metaadat/leírás, a séma enum-ja a forrás).

idea: [-5; +5]   (mágikus minőség = "pénz/ritkaság vesz erőt" tengely; a +4/+5 NARRATÍV-gate-elt)
  -5:  TÉ,CÉ,VÉ:-3, SP:-5; Sebesség:+2, Ár:1/13 x
  -4:  TÉ,CÉ,VÉ:-2, SP:-4; Sebesség:+1, Ár:1/10 x
  -3:  TÉ,CÉ,VÉ:-1; SP:-3; Sebesség:+1, Ár:1/7 x
  -2:  TÉ,CÉ,VÉ:-1; SP:-2; Ár:1/4 x
  -1:  TÉ,CÉ,VÉ:-0; SP:-1; Ár:1/2 x
   0:  Nincs módosító;     Ár:1x
  +1:  TÉ,CÉ,VÉ:+0; SP:+1; Ár:2x
  +2:  TÉ,CÉ,VÉ:+1; SP:+2; Ár:4x
  +3:  TÉ,CÉ,VÉ:+1; SP:+3; Sebesség:-1, Ár:7x
  +4:  TÉ,CÉ,VÉ:+2, SP:+4; Sebesség:-1, -1 Súly delta, Ár:10x
  +5:  TÉ,CÉ,VÉ:+3, SP:+5; Sebesség:-2, -2 Súly delta, Ár:13x

alapanyag   (a köznapi fémek fölött a legendás anyagok RITKASÁG/ÁR-gate-eltek → lásd fonák)
 • csont/szaru      → -4 SP delta   (természetes, törékeny anyagok)
 • fa               → 0 SP delta    (semleges; a gyengeség a botvég aktorban, törhetőség a fanyelű nyélben) 🔗botvég
 • kő               → -3 SP delta   🔗fegyverhossz:0
 • bronz            → -2 SP delta
 • acél / vas       → Alap SP (0)
 • abbitacél        → TÉ/VÉ/CÉ:+1; +1 SP delta                     Ár: ~4x
 • feketeacél       → TÉ/VÉ/CÉ:+1; +1 SP delta; Chi-harcban törhetetlen  (pl. Mara-Sequor)
 • mithrill         → TÉ/VÉ/CÉ:+1; +2 SP delta;  🔗súly:-1         Ár: ~10x
      Identitás: könnyű ÉS éles. Fonák: a súly:-1 miatt vágásnál kevesebb súly-SP.
 • lunír            → TÉ/VÉ/CÉ:+1; +0 SP delta;  🔗súly:-2         Ár: ~8x
      Identitás: "holdfém", a leggyorsabb (súly:-2 → jóval gyorsabb Sebesség).
      Fonák: nem tart nagy sebzést (SP:0), zúzó/nehéz szerepre alkalmatlan.
 • álomfém          → TÉ/VÉ/CÉ:+1; +1 SP delta;  Átütés:+2         Ár: ~7–10x
      Identitás: részben áthalad a páncélon (Átütés).
      Fonák: Mana-holt / mágiamentes zónában ELVESZTI minden bónuszát ÉS az Átütését
             (sima acélként viselkedik).
 • 1-2. kori ősfém  → TÉ/VÉ/CÉ:+2; +2 SP delta                     Ár: narratív (csak lelet)
      Identitás: szellem-, árny- és élőholt lényeket is sebzi (megkerüli a nem-fizikai
                 ellenállást → lásd "Élőholtak sebződése" hivatkozás a lap tetején).
      Fonák: nem megmunkálható újra (fix forma, nem Ideázható felül), rendkívül ritka.
 • Élő ereklye      → egyedi harcérték bónuszok; törhetetlen        Ár: egyedi/narratív
      Identitás: él; Fegyvertörés-immunis.
      Fonák: EGY viselőhöz kötődik (ráhangolódás)

hajlékony   (ostor/korbács jellegű → a TELJES fegyver hajlik; vö. láncos = csuklós fej)
  0: Nem
  1: Igen
    • VÉ: -2        (rossz vele hárítani)   ← BÁZIS
    • +1 Sebesség   (nehéz kontrollálni)    ← BÁZIS
    • megkerüli a pajzsot   → **extra** (örökölt): `pajzs_megkerules` (a pajzs-VÉ NEM számít ellene)
    • Fegyvertörés-immunis  → **extra** (örökölt): `fegyvertores_immunis` (nem merev)
    • alacsony SP-plafon (nincs nagy erőkar) → jelenleg leíró, nem modellezett

szálfegyver nyélanyag   (a súly/SP hatás a modellben; lásd konstansok.yaml → szálfegyver_nyélanyag)
  • sima (alap)
  • fanyelű: súly/SP hatás nincs; a fa nyél könnyebben törik → Fegyvertörés-ellenpróba `-2` → **extra** (örökölt): `fanyel_fegyvertores_konnyebb`
  • vasaltszárú: súly:+1 kategória
  • tömörszárú
    • SP:+1
    • súly:+2 kategória
    • +1 Felszerelés pontot foglal (nehéz cipelni)

erőbónusz_limit   (az SP-re alkalmazható Erőbónusz felső plafonja; EGYEDI per-fegyver érték → nem levezetett)
  • 99 = nincs plafon (default; a legtöbb fegyver)
  • 0–5 = a fegyver plafonozza (pl. tőrök, könnyű/finesse pengék, egykezes buzogány/csatabárd)
  • az Erő=0 bázist NEM érinti → 1:1 áthalad a generált rekordba; a fegyverlistában külön "Erőlimit" oszlop
```

### Nem önálló generátor-paraméter (levezetett / extra / logisztika)

A fenti listából az alábbiak **nem** a generátor bemenetei (a generátor csak a harcértékeket számolja) → máshol kezeljük őket:

- **forgatás**
  - származtatott `fegyverhossz`-ból (`egykezes`/`másfélkezes`/`kétkezes`).
  - A **másfélkezes** fegyver 1 kézzel is forgatható (a régi „MK"): a generátor automatikusan emittál egy **`másfélkezes · 1 kéz`** sort
    - KONTROLL-levonás (TÉ:-2, VÉ:-2, Átütés→0, erőbónusz_limit→2)
    - SP változatlan.
    - **kétkezes** fegyver 1 kézzel (kiesett kéz / pajzs) szituáció (TÉ:-4, VÉ:-4, Átütés→0, erőbónusz_limit→0), nem fegyver-input.
    - Levonás-értékek: `konstansok.yaml → egykezes_forgatás` (a `másfélkezes` sor `mindig_emittált: true`, a `kétkezes` `mindig_emittált: false` → csak szituációs). (A régi `MK`/`MK_pár` + `(1K)`/`(2K)` duplikátumok megszűntek → egy rekord, a generátor adja mindkét fogást.)
- **puha** → PER-AKTOR flag (`konstansok.yaml` aktor `puha: true`), NEM az egész fegyver anyaga
  - a puha ütőfelület (pl. `ököl`) FP-sebzést okoz ÉP helyett; az `alapanyag` továbbra is a MINŐSÉG (SP/TÉ/VÉ) → külön tengely
  - SFÉ az FP-t is csökkenti (a sebzésjelleg×páncél mátrix + SFÉ az FP-mennyiségre is hat)
  - a sebzésből minden 5. pont ÉP, a többi FP (…FP FP FP FP ÉP…) → futásidejű (webapp); az SP (mennyiség) változatlan
  - első fegyver: **Puszta kéz** (`ököl` aktor, `TÉ:-3,VÉ:-3,SP:-5` → a fegyvertelen alap-büntetés, `068_02`).
  - **Puszta kéz, belharcban** (`ököl-belharc` aktor, `TÉ:0,VÉ:0,SP:0`) → külön fegyver-rekord, mert a
    Belharci helyzetben (`065_01_02`) a fegyvertelen büntetés nullázódik. NEM futásidejű override a
    generátorban (a webapp `harci_helyzetek.yaml` jelenlegi `fegyver_override`-ja a MÁSIK irányba
    dolgozik: hosszú fegyvert büntet Belharcban, nem a Puszta kezet emeli) → két statikus rekord,
    ugyanaz a minta, mint a másfélkezes fegyverek `· 1 kéz` variánsa.
  - **Jövőbeli terv (NEM extra, NEM most megvalósítandó)**: egy leendő Harcművész fortély/tradíció
    (Slan?) `TÉ:+3,VÉ:+3,SP:+5` deltát adna (ez `extrak.yaml`-ba illő minta, ha eljön az ideje) ÉS
    a `puha`/`FP` jelleget felülírná ÉP-sebzésre → DE ez a `puha`-felülírás **runtime, webapp-oldali
    döntés** (a generátor csak a bázis-flaget adja build-time, nem ismeri a fortélyt) → a séma
    jelenleg nem is támogatja aktor-tulajdonság futásidejű felülírását célként, ezért ez nyitott
    kérdés, lásd "Nyitott kérdések → Még nyitott".
- **övön hordható**
  - logisztika/Felszerelés (előrántás, cipelés), nem harcérték
  - Megvalósítva: `konstansok.yaml → fegyverhossz[n].övön_hordható` (kat. 0/1/2 sorban `true`,
    a hosszabbaknál hiányzik/`false`) → a kód puszta lookup, nincs benne küszöb-összehasonlítás.

<br />

---
## Tranzitív fegyverparaméter hatások

```
 fegyverhossz ──→ forgatás          (kat. 0-3: egykezes, 5: másfélkezes, 7+: kétkezes)
               ──→ Beszorított(2) ──→ TÉ:0/VÉ:0 ha bejut  (kat. 7 és 9; kat. 12 NEM)
               ──→ övön hordható    (kat. 0/1/2: hordható; 3+: NEM)
               Megvalósítva: konstansok.yaml → fegyverhossz[n].forgatás / .extrak / .övön_hordható

  pengés ────────→ fejdarab          (+1 növelés)
               Megvalósítva: konstansok.yaml → pengés[1] (TÉ/VÉ/SP/fejdarab teljes hatás-tábla)

  idea ──────────→ súly              (+4: -1 súly delta; +5: -2 súly delta)
               Megvalósítva: konstansok.yaml → idea[n].súly

  alapanyag ─────→ súly              (mithrill → súly:-1; lunír → súly:-2)
               Megvalósítva: konstansok.yaml → alapanyag[x].súly

  szálfegyver nyélanyag
    vasaltszárú ─→ súly              (+1 kategória)
    tömörszárú ──→ súly              (+2 kategória)
               Megvalósítva: konstansok.yaml → szálfegyver_nyélanyag[x].súly

  pontos ────────→ aktorok           (csak "pengehegy" lehet)
         ────────→ forgatás          (csak "egykezes" lehet)
               Megvalósítva: extrak.yaml → extrak[pontos].feltétel (aktor: pengehegy, forgatás: egykezes).
               A feltétel RUNTIME kiértékelendő (nincs build-idejű validátor-kikényszerítés);
               jelenleg csak a Tőrkard rekord használja (extrak: [pontos]).

  kampós-vég ────→ fegyverhossz      (🔗 fegyverhossz: 9+)
               Jelenleg NINCS fegyver, ami a kampós-vég aktort használja (dead reference, fenntartva jövőbeli fegyverhez).
```

<br />

---
## Példafegyverek Fegyverhossz paraméterre

Ez illusztratív kategória-besorolás → az alábbi példák mind kiszámíthatók a generátorból.

```
0.kategória: TÉ/VÉ=0, SP:+0
- Kemény,tompa tárgy (Kő)
- Kés

1.kategória: TÉ/VÉ=1, SP:+1
- Tőr
- Furkósbot

2.kategória: TÉ/VÉ=2, SP:+2
- Romboló fegyverek
- Rövid kard
- Buzogány
- Csatabárd
- Csatacsákány

3.kategória: TÉ/VÉ=3, SP:+3
- Hosszú kard (1m)
- Rapir
- Fokos
- Bot, közepes

5.kategória: TÉ/VÉ=5, SP:+4
- Másfélkezes kard

7.kategória: TÉ/VÉ=7, SP:+5
- Kétkezes kard

9.kategória: TÉ/VÉ=9, SP:+5
- Lándzsa (kétkezes)
- Alabárd (kétkezes)

12.kategória: TÉ/VÉ=12, SP:+5
- Lándzsa-hosszú / Pika (kétkezes)
- Hosszú bot
```

```
X. Speciális kategória

# Fegyverek
- Puszta kéz: TÉ/VÉ:-3, SP:-5 (implementálva: `fegyverek.yaml` → `ököl` aktor, `hossz:0`; ÉP helyett FP-sebzés, lásd `puha`); Belharcban nullázódik (`ököl-belharc` aktor, külön rekord: `Puszta kéz, belharcban`)
- Kopja
- Ostromfegyverek (pika, stb)
```

<br />

---
---
## Ár

A Lándzsa a default fegyver (`1x` ár). A kard **ehhez képes** drága.

<br />

---
---
## 🗡️ Konkrét fegyverek (kidolgozott példák)

> **Ezek NEM különleges fegyverek** → csak minta/példa gyanánt kiemelt, teljesen hétköznapi fegyverek, amelyeken a generátor WORK→GAME leszármaztatása lépésről lépésre bemutatható. A helyük a többi fegyver KÖZÖTT van (a generált fegyverlistában is ott szerepelnek, saját kategóriájukban) → itt csak illusztrációként vannak kiemelve.
>
> A `WORK:` blokk a fegyver paraméterei (generátor input), a `GAME:` blokk a leszármaztatott játékbeli harcértékek (fegyvermódonként).

### Kő

WORK:
```
fegyverhossz: 0 | fejdarab: 1 | súly: könnyű | alapanyag: kő
aktorok: buzogányfej-tompa
```

GAME:
```
Kő (buzogányfej-tompa, zúzó)
  TÉ:0, VÉ:-2, SP:-2, Átütés:0, Sebesség:5
  Forgatás: egykezes, Fegyverhossz: 0
```

### Kés

WORK:
```
fegyverhossz: 0 | pengés: 1 | súly: könnyű | erőbónusz_limit: 2
aktorok: vágóél-íves-rövid, pengehegy-apró
```

GAME:
```
Kés (vágóél-íves-rövid, vágó-íves) → elsődleges
  TÉ:1, VÉ:1, SP:+1, Átütés:0, Sebesség:5
Kés (pengehegy-apró, szúró) → másodlagos
  TÉ:1, VÉ:1, SP:+1, Átütés:0, Sebesség:5
  Forgatás: egykezes, Fegyverhossz: 0
```

### Tőr

WORK:
```
fegyverhossz: 1 | pengés: 1
aktorok: vágóél-egyenes-rövid, pengehegy-tőr
```

GAME:
```
Tőr (vágóél-egyenes-rövid, vágó-egyenes) → elsődleges
  TÉ:3, VÉ:3, SP:+2, Átütés:0, Sebesség:6
Tőr (pengehegy-tőr, szúró) → másodlagos
  TÉ:2, VÉ:2, SP:+3, Átütés:0, Sebesség:6
  Forgatás: egykezes, Fegyverhossz: 1
```

### Kard, rövid

WORK:
```
fegyverhossz: 2 | pengés: 1 | erőbónusz_limit: 2
aktorok: vágóél-egyenes-rövid, pengehegy-tőr
```

GAME:
```
Kard, rövid (vágóél-egyenes-rövid, vágó-egyenes) → elsődleges
  TÉ:4, VÉ:4, SP:+3, Átütés:0, Sebesség:6
Kard, rövid (pengehegy-tőr, szúró) → másodlagos
  TÉ:3, VÉ:3, SP:+4, Átütés:0, Sebesség:6
  Forgatás: egykezes, Fegyverhossz: 2
```

### Bot, furkós

WORK:
```
fegyverhossz: 3 | alapanyag: fa | szálfegyver_nyélanyag: fanyelű | erőbónusz_limit: 2
aktorok: botvég
```

GAME:
```
Bot, furkós (botvég, zúzó)
  TÉ:3, VÉ:3, SP:+3, Átütés:0, Erőlimit:2, Sebesség:6
  Forgatás: egykezes, Fegyverhossz: 3
  Extrák: Fanyél fegyvertörése könnyebb
```

### Hosszú kard

WORK:
```
fegyverhossz: 3 | pengés: 1
aktorok: vágóél-egyenes-átlagos, pengehegy-kard
```

GAME:
```
Hosszú kard (vágóél-egyenes-átlagos, vágó-egyenes) → elsődleges
  TÉ:6, VÉ:6, SP:+5, Átütés:0, Sebesség:7
Hosszú kard (pengehegy-kard, szúró) → másodlagos
  TÉ:4, VÉ:4, SP:+6, Átütés:1, Sebesség:7
  Forgatás: egykezes, Fegyverhossz: 3
```

### Kard, másfélkezes

WORK:
```
fegyverhossz: 5 | pengés: 1
aktorok: vágóél-egyenes-átlagos, pengehegy-kard
```

GAME:
```
2 kéz:
  Kard, másfélkezes (vágóél-egyenes-átlagos, vágó-egyenes) → elsődleges
    TÉ:8, VÉ:8, SP:+6, Átütés:0, Erőlimit:99, Sebesség:7
  Kard, másfélkezes (pengehegy-kard, szúró) → másodlagos
    TÉ:6, VÉ:6, SP:+7, Átütés:1, Erőlimit:99, Sebesség:7
1 kéz (MK → kontroll-levonás, a sebzés/SP változatlan):
  Kard, másfélkezes (vágóél-egyenes-átlagos, vágó-egyenes) → elsődleges
    TÉ:6, VÉ:6, SP:+6, Átütés:0, Erőlimit:2, Sebesség:7
  Kard, másfélkezes (pengehegy-kard, szúró) → másodlagos
    TÉ:4, VÉ:4, SP:+7, Átütés:0, Erőlimit:2, Sebesség:7
  Fegyverhossz: 5
```

### Kard, kétkezes

WORK:
```
fegyverhossz: 7 | pengés: 1 | súly: nehéz
aktorok: vágóél-egyenes-nagy, pengehegy-kard
```

GAME:
```
Kard, kétkezes (vágóél-egyenes-nagy, vágó-egyenes) → elsődleges
  TÉ:10, VÉ:10, SP:+9, Átütés:0, Sebesség:9
Kard, kétkezes (pengehegy-kard, szúró) → másodlagos
  TÉ:8, VÉ:8, SP:+8, Átütés:1, Sebesség:9
  Forgatás: kétkezes, Fegyverhossz: 7
```

### Rapír

WORK:
```
fegyverhossz: 3 | pengés: 1 | erőbónusz_limit: 3
aktorok: pengehegy-kard, vágóél-egyenes-átlagos
```

GAME:
```
Rapír (pengehegy-kard, szúró) → elsődleges
  TÉ:4, VÉ:4, SP:+6, Átütés:1, Sebesség:7
Rapír (vágóél-egyenes-átlagos, vágó-egyenes) → másodlagos
  TÉ:6, VÉ:6, SP:+5, Átütés:0, Sebesség:7
  Forgatás: egykezes, Fegyverhossz: 3
```

### Kard, Slan

WORK:
```
fegyverhossz: 5 | pengés: 1
aktorok: vágóél-íves-átlagos, pengehegy-kard
extrák: kulonleges_felkeszites
idea (példány-szintű variánsok → a katalógus-alap `idea:3`, "mesteri"):
  - slan             : Idea:2  - kezdő kalandozó (Mester készíti lelkiismeretesen)
  - slan,mesteri     : Idea:3  - mesterré váláskor
  - slan,nagymesteri : Idea:4  - kalandért meg lehet kapni, hatalmas hőstett
  - slan,legendás    : Idea:5  - Hattori Hanzo. Narratív követelmény.
```

GAME (Idea:2 példa → a "kezdő" variáns, bemutató célból):
```
2 kéz:
  Kard, Slan (vágóél-íves-átlagos, vágó-íves) → elsődleges
    TÉ:7, VÉ:7, SP:+9, Átütés:0, Erőlimit:99, Sebesség:8
  Kard, Slan (pengehegy-kard, szúró) → másodlagos
    TÉ:7, VÉ:7, SP:+9, Átütés:1, Erőlimit:99, Sebesség:7
1 kéz (MK → kontroll-levonás, SP változatlan):
  Kard, Slan (vágóél-íves-átlagos, vágó-íves) → elsődleges
    TÉ:5, VÉ:5, SP:+9, Átütés:0, Erőlimit:2, Sebesség:8
  Kard, Slan (pengehegy-kard, szúró) → másodlagos
    TÉ:5, VÉ:5, SP:+9, Átütés:0, Erőlimit:2, Sebesség:7
  Fegyverhossz: 5
```

### Mara-Sequor

WORK:
```
fegyverhossz: 5 | pengés: 1 | idea: 3 | alapanyag: feketeacél
aktorok: vágóél-íves-átlagos
extrák: kulonleges_felkeszites
Speciális: Chi-harcban törhetetlen (feketeacél). Idea variánsok: mesteri(+3), nagymesteri(+4)
```

GAME (Idea:3 példa):
```
2 kéz:
  Mara-Sequor (vágóél-íves-átlagos, vágó-íves)
    TÉ:8, VÉ:8, SP:+11, Átütés:0, Erőlimit:99, Sebesség:7
1 kéz (MK → kontroll-levonás, SP változatlan):
  Mara-Sequor (vágóél-íves-átlagos, vágó-íves)
    TÉ:6, VÉ:6, SP:+11, Átütés:0, Erőlimit:2, Sebesség:7
  Fegyverhossz: 5
```

### Alabárd

WORK:
```
fegyverhossz: 9 | fejdarab: 2 | pengés: 1 | súly: nehéz | szálfegyver_nyélanyag: fanyelű
aktorok: vágóél-íves-nagy, lándzsahegy-rövid-átlagos, buzogányfej-tompa
```

GAME:
```
Alabárd (vágóél-íves-nagy, vágó-íves) → elsődleges
  TÉ:6, VÉ:10, SP:+10, Átütés:0, Sebesség:13
Alabárd (lándzsahegy-rövid-átlagos, szúró)
  TÉ:6, VÉ:10, SP:+9, Átütés:2, Sebesség:12
Alabárd (buzogányfej-tompa, zúzó)
  TÉ:6, VÉ:8, SP:+9, Átütés:0, Sebesség:12
  Forgatás: kétkezes, Fegyverhossz: 9
```

*(Nem "ultimate fegyver" → lásd Nyitott kérdések → Megoldott döntések + Balansz teszt szekció.)*

### Lándzsa

WORK:
```
fegyverhossz: 9 | pengés: 1 | szálfegyver_nyélanyag: fanyelű
aktorok: lándzsahegy-rövid-átlagos
```

GAME:
```
Lándzsa (lándzsahegy-rövid-átlagos, szúró)
  TÉ:10, VÉ:10, SP:+9, Átütés:2, Sebesség:9
  Forgatás: kétkezes, Fegyverhossz: 9
```

### Lándzsa pajzzsal

A lándzsa alapból **kétkezes** (TÉ:10, VÉ:10, SP:+9, Átütés:2, Sebesség:9). Pajzzsal (vagy kiesett kézzel)
1 kézzel kell fogni → **kétkezes fegyver 1 kézzel (szituáció): TÉ:-4, VÉ:-4, Átütés→0, erőbónusz_limit→0**
→ a sebzés (SP) VÁLTOZATLAN, cserébe a pajzs VÉ-t ad. Három variáns (a pajzs pontos VÉ-je a Pajzs táblából, §13):

```
Lándzsa + kis pajzs
  Lándzsa (lándzsahegy-rövid-átlagos, szúró)
    TÉ:6, VÉ:6 + kis pajzs VÉ, SP:+9, Átütés:0, erőbónusz_limit:0, Sebesség:9
    akadály: 0  (mozgékony)

Lándzsa + közepes pajzs
  Lándzsa (lándzsahegy-rövid-átlagos, szúró)
    TÉ:6, VÉ:6 + közepes pajzs VÉ, SP:+9, Átütés:0, erőbónusz_limit:0, Sebesség:10
    akadály: 1

Lándzsa + nagy pajzs
  Lándzsa (lándzsahegy-rövid-átlagos, szúró)
    TÉ:6, VÉ:6 + nagy pajzs VÉ (legmagasabb), SP:+9, Átütés:0, erőbónusz_limit:0, Sebesség:11
    akadály: 2  (csak szekéren szállítható) → falanx / védekező alakzat
```

**Balansz:** a "reach + magas VÉ" fölényt ellensúlyozza az egykezes-kényszer levonása (TÉ/VÉ:-4,
Átütés→0, nincs erőbónusz), a lassuló Sebesség, a nagy pajzs logisztikája (szekér), és a **Beszorított**
sebezhetőség (kat. 9 tag): ha az ellenfél bejut, a lándzsa hátrányba kerül. Erős védekező alakzatban
(falanx), de lassú, egy kézzel esetlen és beszorítva kiszolgáltatott → nem "mindent verő".

### Wakizashi

WORK:
```
fegyverhossz: 2 | pengés: 1
aktorok: vágóél-íves-rövid
```

GAME:
```
Wakizashi (vágóél-íves-rövid, vágó-íves)
  TÉ:3, VÉ:3, SP:+4, Átütés:0, Sebesség:6
  Forgatás: egykezes, Fegyverhossz: 2
```

### Naginata

WORK:
```
fegyverhossz: 12 | pengés: 1 | idea: 2 | szálfegyver_nyélanyag: fanyelű
aktorok: vágóél-íves-nagy
```

GAME (Idea:2):
```
Naginata (vágóél-íves-nagy, vágó-íves)
  TÉ:14, VÉ:14, SP:+11, Átütés:0, Sebesség:11
  Forgatás: kétkezes, Fegyverhossz: 12
```

<br />

---
## Speciális fegyverek (generátoron kívül)

> **Két csoport, NE keverd össze:**
> - **Teljesen generátoron kívüliek** (ez a szekció) → NINCSENEK a `fegyverek.yaml` katalógusban,
>   nincs `fegyver:` WORK paraméterük, egyedi mechanikájuk/védekező szerepük miatt kézzel kezeljük
>   őket. Egyszerű felsorolás a lényegi egyedi hatással.
> - **A generátorBAN benne vannak, csak extra mechanikájuk van** (lásd lentebb, "Egyedi szabályú
>   fegyverek" alszekció) → ezek szerepelnek a `fegyverek.yaml`-ban, a mainstream fegyverlistában
>   és a JSON exportban (`fegyvergenerator_json.py`), a harcértékeik a generátorból jönnek, CSAK a
>   `extrak.yaml`-hivatkozott extra viselkedésük (pl. beakadás, önsebzés-kockázat) nem numerikus/
>   szituációs jellegű, ezért itt is dokumentáljuk (nem duplikáció, kereszthivatkozás).

### Védekező (hárító) fegyverek → nem támadnak *(MÁR MIND A NÉGY A `fegyverek_fixed.json`-BAN VAN)*

Alkarvédő, Tonfa, Köpeny, Csatakesztyű → mind bekerültek a `fegyverek_fixed.json` rétegbe (lásd
"Fixed (kézzel írt) JSON réteg" szekció). Mindegyik `aktor:"kivétel"`, `TÉ:0`, pozitív `VÉ`-bónusz,
és a régi tábla szerinti **negatív SP** (ami a nem-rendeltetésszerű, támadásra próbált használat
büntetése, NEM a hárítás értéke) → Alkarvédő `VÉ:2, SP:-10`, Tonfa `VÉ:2, SP:-3`, Köpeny `VÉ:3,
SP:-20`, Csatakesztyű `VÉ:2, SP:0`. Az Alkarvédő/Tonfa "csak ≤1 pengés fegyver ellen", a Köpeny
"csak ≤1 penge hosszú fegyver ellen" feltétele a `megjegyzés` mezőben él (nincs kiértékelve, mint
minden más feltétel jelenleg).

### Ököl-kiegészítők *(MÁR MIND A HÁROM A GENERÁTORBAN VAN)*

Mindhárom fegyver `fegyverek.yaml`, `közelharci` kategóriában él, a "teljesen generátoron kívüli"
lista alól kikerültek:

- **Vasököl / páncélkesztyű** + **Markolatgomb** → új `vasököl` aktor: `TÉ:-1, VÉ:-2, SP:0,
  erőbónusz_limit:5` → fém ütőfelület, ÉP-sebzés, nem `puha`, a Puszta kéznél kevésbé büntetett. A
  Markolatgomb ugyanazt a `vasököl` aktort használja (explicit "ugyanazok az értékei, mint a
  Vasökölnek" → a régi `068_02` táblából), csak `megjegyzés` mezőben jelezve, hogy fizikailag egy
  kard gombja, nem önálló tárgy.
- **Tőr, ököl** → tenyérbe rejtett ököltőr. Új `pengehegy-rejtett` aktor: `TÉ:0, VÉ:-3, SP:0,
  erőbónusz_limit:2` → tisztán szúró, egyaktoros, nincs kompenzáló másodlagos mód (a `pengehegy-apró`
  aktort más fegyverek, pl. Dzsambia/Kés/Kriszkés/Levéltőr/Tőr·kígyó másodlagos szúró módként
  használják, ott a vágóél kompenzálja a hárítást; a Tőr·ököl-nél nincs ilyen kompenzáció, ezért
  külön aktor a natív VÉ-büntetésre). **Jelenleg egyedi eset** (nincs más fegyver, ami natívan illő
  lenne rá) → tudatosan elfogadva, hogy az aktor-tábla emiatt nő; ha a jövőben más "rejtett/kis
  tüske" fegyver is felmerül, ugyanezt az aktort újrahasználhatja.
- Semelyiküknek nincs strukturált `extrak.yaml` hatása → lásd lent, "Egyedi szabályú fegyverek" NEM
  tartalmazza őket.

### Orv- és beakadó fegyverek

> A **Garott** **MÁR NEM "teljesen generátoron kívüli"** → bekerült a `fegyverek_fixed.json`
> rétegbe (lásd fent, "JSON export" szekció utáni "Fixed (kézzel írt) JSON réteg" alszekció).

> A **Méregfog** (mindenben azonos a "Tőr" fegyverrel, csak sebzéskor a tárolt mérget
> befecskendezi) **MÁR A GENERÁTORBAN VAN** (`fegyverek.yaml`, `közelharci`, azonos WORK-paraméterek
> a Tőrrel: `hossz:1, aktorok:[vágóél-egyenes-rövid, pengehegy-tőr], pengés:1`) → a méreg-extra és a
> várt `5x` ár-szorzó jelenleg a `megjegyzés` mezőben él (nincs még strukturált `extrak.yaml`-hatás
> vagy ár-mechanika). A **Béltépő** (karambit-jellegű, ívelt penge → `vágóél-íves-rövid` aktor) is
> **MÁR A GENERÁTORBAN VAN** (`panceltalant_jobban_sebez` + `pocsek_vedekezo_pancelos_ellen` +
> `beakadas_kockazat` extrák; a régi `≥11 SP → +5 SP` threshold-bónusz és a pontos beakadás-eloszlás
> → páncélos: mindig, páncéltalan: `K6` 1–2 → egyszerűsítve/elhagyva, lásd lent). A **Csatacsákány**
> (beakadás-kockázat) és az **Ostorkard** ("Urumi" néven is ismert; önsebzés-kockázat) is HASONLó jellegű,
> nem-numerikus mechanikával bír, DE **ők is a generátorban vannak** → lásd lent, "Egyedi szabályú
> fegyverek". NE ide sorold be őket, ha módosítod ezt a listát.

### Lovas szálfegyver

> A **Kopja, harci** és **Kopja, torna** **MÁR NEM "teljesen generátoron kívüli"** → bekerültek a
> `fegyverek_fixed.json` rétegbe (lásd fent, "Fixed (kézzel írt) JSON réteg" szekció).

### Egyedi szabályú fegyverek *(A GENERÁTORBAN BENNE VANNAK → csak az extra mechanikájuk nem numerikus/szituációs)*

**Strukturált extrák** (`extrak.yaml`, a generátor id-vel hivatkozza):
- **Béltépő** → karambit-jellegű, ívelt penge (`vágóél-íves-rövid` aktor, `erőbónusz_limit:0`);
  `panceltalant_jobban_sebez` (vérttelen célon `+3` SP) + `pocsek_vedekezo_pancelos_ellen`
  (páncélos ellenfél ellen VÉ override `0`, feltétele `cél_páncél: páncélos`; páncéltalan ellen a
  kontakt-fenyegetés miatt a bázis VÉ marad) + `beakadas_kockazat` (`szöveges`, ~`50%`, mint a
  Csatacsákány → a régi, pontosabb "páncélos: mindig / páncéltalan: `K6` 1–2" eloszlás és a
  `≥11 SP → +5 SP` threshold-bónusz EGYSZERŰSÍTVE/ELHAGYVA, mert a séma jelenleg nem tud saját
  sebzés-eredménytől függő feltételes bónuszt kifejezni). **FIGYELEM**: a `cél_páncél` feltétel-típus
  (Meneth-nél is használt) jelenleg CSAK deklarált, futásidőben SEHOL nincs kiértékelve → sem a
  generátor Python szkriptjeiben, sem a webapp reactive engine-jében (nincs "ellenfél páncélja"
  kontextus-adat). Ez akkor oldódik fel, ha a Sebzés popup-ba bekerül a tervezett "Ellenfél páncél"
  választó (`csupasz/puha/bőr/lánc/pikkely-lemez`) → a `cél_páncél: páncélos` durva kategória ekkor a
  4 nem-csupasz osztályra fog leképződni. Lásd "webapp-integráció akadályai" munkanapló.
- **Tőr, páncélszúró** → `pancelszuras_belharcban`: belharcban földön lévő ellen SFÉ:`0` (rések közt szúr).
- **Buzogány, láncos** → `pajzs_ve_felezes`: a láncos fej megkerüli a pajzsot → a pajzs VÉ-je feleződik.
- **Meneth** → `panceltalant_jobban_sebez` (vérttelen célon `+3` SP) + `sfe_duplazodik`: íves rövid penge; a cél páncél SFÉ-je duplán számít (fémen különösen gyenge).
- **Csatacsákány** → `beakadas_kockazat` (`szöveges`): páncéltörő; találat után ~`50%` beakad, harc közben nem húzható ki (KM).
- **Ostorkard** (Urumi néven is ismert) → `onsebzes_kockazat` (`szöveges`): hajlékony penge; Mesterfegyver-fok nélkül önsebzés-kockázat (KM).
- **Pugoss / Ramiera / Slan / Mara** → `kulonleges_felkeszites` (**KF**): iskola + Mesterfegyver fortély nélkül a **felkészítetlen** bázis-értékek érvényesek; felkészítve a Mesterfegyver e fegyverre adott bónusza **megduplázódik**. (A Slan/Mara emellett `Idea`-val is bír → inherens minőség, ami mindig benne van a bázisban.)

Minden egyedi fegyver-mechanika strukturált extra (`extrak.yaml`); a `szöveges` mód a nem-numerikus, KM-döntéses hatásokat jelöli (nincs külön prózás lista).

**Örökölt (paraméter-alapú) extrák** → nem per-fegyver hozzárendelt, hanem a paraméter/kategória örökíti (mint a fegyverhossz → `beszorithato`):
- **fegyverhossz** kat. 7/9 → `beszorithato` (Beszorítható).
- **hajlékony** (ostor/korbács) → `pajzs_megkerules` (a pajzs-VÉ megkerülése) + `fegyvertores_immunis`.
- **szálfegyver nyélanyag = fanyelű** → `fanyel_fegyvertores_konnyebb` (Fegyvertörés-ellenpróba `-2`, könnyebb eltörni).

<br />

---
---
## Validáció

> **Nem cél a régi éles fegyvertáblához igazodni** → ez új rendszer, a mérce a balansz és a
> szituáció-függő egyediség. A példák a végleges modellel (sebzésjelleg×páncél mátrix) készültek;
> a teljes gépi számítás: `szilank.code/code/fegyvergenerator_balansz.py`.

### Hosszúkard (Erő=2) → a két mód szituáció-függő

```
Vágóél-egyenes-átlagos (vágó-egyenes): SP_flat = hossz(3)+aktor(1)+pengés(1)+Erő(2) = +7
  • csupasz (+1 típus):        10,5 +7 +1        = ~18,5 → ~2 kat    ✅ erős húson
  • lánc    (-2 típus, SFÉ10): 10,5 +7 -2 -10    = ~5,5  → ~0,6 kat     a láncot alig sebzi
  • lemez   (-4 típus, SFÉ20): 10,5 +7 -4 -20    < 0     → 0 kat    ✅ kard NEM vág át lemezen

Pengehegy-kard (szúró): SP_flat = hossz(3)+aktor(2)+pengés(1)+Erő(2) = +8   (Súly nem számít)
  • lánc    (0 típus, SFÉ10):  10,5 +8 -10       = ~8,5  → ~0,9 kat  ✅ a szúrás JOBB láncon a vágásnál
  • lemez   (-3, Átütés1→SFÉ19): 10,5 +8 -3 -19  < 0     → 0 kat        plate ellen szúrni is hiába
```
→ Ugyanaz a kard: **vágj a páncéltalanra, szúrj a láncingesre, plate ellen válts fegyvert.**

### Kés (könnyű, Erő=2) → gyors, de csak húson

```
Vágóél-íves-rövid (vágó-íves): SP_flat = hossz(0)+aktor(1)+pengés(1)+könnyű(-1)+Erő(2) = +3
  • csupasz (+3 típus):        10,5 +3 +3       = ~16,5 → ~1,8 kat  ✅ veszélyes páncéltalanra
  • lánc    (-2 típus, SFÉ10): 10,5 +3 -2 -10   < 0     → 0 kat        a láncon semmi

Pengehegy-apró (szúró): SP_flat = hossz(0)+aktor(0)+pengés(1)+Erő(2) = +3   (Súly nem számít)
  • lánc    (0 típus, SFÉ10):  10,5 +3 -10      = ~3,5  → ~0,4 kat      szúrva is alig
```
→ A könnyű `-1` SP miatt gyors, de kis sebzésű: páncéltalanra jó, vért ellen nem.

### Tőr (Erő=2) → a szúrás rést talál

```
Vágóél-egyenes-rövid (vágó-egyenes): SP_flat = hossz(1)+aktor(0)+pengés(1)+Erő(2) = +4
  • csupasz (+1 típus):        10,5 +4 +1       = ~15,5 → ~1,7 kat
  • lánc    (-2 típus, SFÉ10): 10,5 +4 -2 -10   = ~2,5  → ~0,3 kat

Pengehegy-tőr (szúró): SP_flat = hossz(1)+aktor(1)+pengés(1)+Erő(2) = +5   (Súly nem számít)
  • lánc    (0 típus, SFÉ10):  10,5 +5 -10      = ~5,5  → ~0,6 kat  ✅ szúrás átmegy láncon (rést talál)
  • lemez   (-3 típus, SFÉ20): 10,5 +5 -3 -20   < 0     → 0 kat        plate ellen semmi
```
→ Szúrómódban a tőr láncon is sebez (rést talál), vágva kevésbé → a szúró/vágó választás számít.

### Kétkezes buzogány (súlyos, Erő=4) → a páncélos ellenfél válasza

```
SP_flat = hossz(5)+aktor(2)+súly(2)+Erő(4) = +13   (zúzó)
  • csupasz (0 típus):         10,5 +13          = ~23,5 → ~2,6 kat  (nyers erő; húson a penge jobb)
  • lánc    (+3 típus, SFÉ10): 10,5 +13 +3 -10   = ~16,5 → ~1,8 kat  ✅
  • lemez   (+3 típus, SFÉ20): 10,5 +13 +3 -20   = ~6,5  → ~0,7 kat  ✅ egyedül a zúzó dönt a plate-en
```

### Dzsenn szablya (íves kard, Erő=2) → húson pusztító, fémen gyenge

```
Vágóél-íves-átlagos (vágó-íves; Seb +1 lassabb): SP_flat = hossz(3)+aktor(2)+pengés(1)+Erő(2) = +8
  • csupasz (+3 típus):        10,5 +8 +3       = ~21,5 → ~2,4 kat  ✅ íves kard pusztító húson
  • lánc    (-2 típus, SFÉ10): 10,5 +8 -2 -10   = ~6,5  → ~0,7 kat
  • lemez   (-4 típus, SFÉ20): 10,5 +8 -4 -20   < 0     → 0 kat        fémen a legrosszabb

Pengehegy-kard (szúró): SP_flat = hossz(3)+aktor(2)+pengés(1)+Erő(2) = +8   (Súly nem számít)
  • lánc    (0 típus, SFÉ10):  10,5 +8 -10      = ~8,5  → ~0,9 kat  ✅ szúrva jobb a láncon
```
→ Az íves él a hús királya, de fémen a legnagyobb büntetést kapja → a szúrómód menti a lánc ellen.

### Legendás vs olcsó, lemez ellen (a lényeg)

```
Mara-Sequor (Idea3 íves kard, Erő4): vágó-íves lemez -4 típus → lemez ellen 0 kat.
Kétkezes buzogány (mundán, Erő4):    zúzó     lemez +3 típus → lemez ellen ~0,7 kat.
```
→ Egy legendás penge is **szituáció-függő**: húson felülmúlhatatlan, de lemez ellen egy olcsó
buzogány veri. Nincs mindent vivő fegyver.

<br />

---
## Balansz teszt

> Determinisztikus szimuláció: `szilank.code/code/fegyvergenerator_balansz.py` → a paramétertáblákból
> generálja minden fegyver harcértékeit, és tempóval súlyozott sebzést számol páncélonként.
> A szkript **reprodukálja** a lenti Konkrét fegyverek GAME értékeit (regresszió: MIND OK).

**Módszer.** Effektív sebzés = `k20_átlag(10,5) + SP_flat + Erő + sebzésjelleg×páncél-módosító − (SFÉ − Átütés)`,
sebesülés-kategóriában (`ÉP/4 ≈ 9`). A sebzésjelleg×páncél-módosító a mátrixból jön (bónusz ÉS büntetés →
lásd Sebzésjellegek szekció). Tempó-súlyozás: `kategória / Sebesség` (magasabb = jobb throughput,
mert a gyorsabb fegyver többször támad).

**Eredmény → mundán fegyverek (Idea 0, acél), tempó-győztes páncélonként:**

| Páncél | Legjobb mundán fegyver |
|---|---|
| csupasz | **Kés** (gyors, könnyű) |
| posztó → lánc | **Kard, másfélkezes** (sokoldalú generalista) |
| pikkely, lemez | **Kétkezes buzogány** (zúzó = páncéltörő) |

Tiszta kő-papír-olló: **tőr → páncéltalan, kard → közepes vért, buzogány → nehéz fém**.
Egyetlen mundán fegyver sem visz mindent. A "generalista" másfélkezes kard a legtöbb sávban jó,
de mindkét szélen kikap (tőr a páncéltalannál, buzogány a lemeznél).

**Mindent-vivő ellenőrzés.**
- **Alabárd** a 3 módja ellenére a **legalacsonyabb** tempó-throughput (Sebesség `12–13`) → a
  sokoldalúság stratégiai, nem taktikai. NEM ultimate.
- **Idea/legendás fegyverek** (Slan kard, Mara-Sequor) a hús és a könnyű vért ellen vezetnek →
  ez a szándékolt, ár- és narratív-gate-elt "pénz/ritkaság vesz erőt" tengely. DE a sebzésjelleg×páncél
  büntetés miatt **fém vért ellen nem dominálnak**: a Mara-Sequor (vágó-íves) lemez ellen `0.00`
  effektív kategória, míg egy olcsó Kétkezes buzogány `0.50` → a páncélos ellenfél válasza a zúzó,
  nem a legendás penge. Így egy legendás fegyver is szituáció-függő.
- **Módon belüli trade-off:** a szúró jobb a réseknél (`+2/+3` könnyű vért), a vágó-egyenes jobb
  TÉ/VÉ-t ad (védekezés), a vágó-íves nagyobb sebzést húson → de a fém vért mindet bünteti.

### Hosszútávú hatás: Sebesség és a támadásszám (szintfüggő)

Éles modell (`063_04`, `ADR.tobb.tamadas.harckeret.modell`):
```
Harckeret = Harcmodor szint + Gyorsaság − Páncél MGT
Támadás/kör = 1 + ⌊Harckeret / Fegyver Sebesség⌋
  (Primer harcmodor szint plafonja = Tapasztalati szint, max 21)
  (2+ támadásnál fix −3 TÉ minden csapásra; van "1 támadás taktika" levonás nélkül)
```

Támadások száma / kör (dedikált harcos, könnyű vért):
```
Sebesség:          5   6   7   8   9  10  11  12  13  14
ALACSONY  HK=5     2   1   1   1   1   1   1   1   1   1
KÖZEPES   HK=13    3   3   2   2   2   2   2   2   2   1
MAGAS     HK=24    5   5   4   4   3   3   3   3   2   2
MAGAS+lemez HK=12  3   3   2   2   2   2   2   2   1   1
```

**A támadásszám lépcsős függvény, széles sávokkal → ez tervezési korlát:**
- **Alacsony szinten** szinte lapos: csak a Seb 5 kap 2. támadást, minden más 1. Ekkor a Sebesség
  gyakorlatilag irreleváns a támadásszámra; nem éri meg attack-countot hajszolni (az 1→2. támadás
  ráadásul `−3` TÉ-be kerül).
- **Közepes szinten** a Seb 7–13 mind `2` támadás (egy Hosszú kard és egy Alabárd ugyanannyi). Csak
  a Seb ≤6 (`3`) és a Seb 14 (`1`) lóg ki.
- **Magas szinten** válik szét igazán (5/4/3/2), itt a gyors fegyver (Seb 5–7) messze elhúz. A 2.+
  extra támadások tiszta nyereség, mert a `−3` TÉ már "ki van fizetve".
- **Nehézvért (MGT)** visszahúzza a Harckeretet → a lemezes hős magas szinten úgy támad, mint egy
  közepes szintű páncéltalan.

**Következmény a balanszra:** a Sebesség **durva, szintfüggő, lépcsős** eszköz → egy `+1` általában
egy sávon belülre esik (nulla hatás), ritkán viszont egy egész támadást levág (szikla). Ezért a
Sebesség NEM finomhangoló: csak akkor használjuk, ha egy fegyvert szándékosan egy lassabb
attack-sávba akarunk tenni, és ilyenkor a fenti táblával ellenőrizzük a küszöböt. A **finomhangolás
a folytonos karokon** történjen: SP, VÉ, sebzésjelleg×páncél mátrix, Átütés, Erő-követelmény.

> **Caveat a fenti tempó-teszthez:** a "kat / Sebesség" throughput-metrika a Sebesség-et folytonosnak
> kezeli, ezért **túlbecsüli** a kis Sebesség-különbségek hatását. A valós játék egész támadásszámmal
> dolgozik (lásd a fenti táblát). A tempó-teszt így a relatív rangsorra jó, de a `±1` Sebesség
> finom-hatását felülértékeli.

<br />

---
## Kapcsolódás az éles szabályrendszerhez (ADR-ek)

A generátor több ponton az éles `md/` szabályokra és a döntött ADR-ekre épül. Megerősítések,
kapcsolódások és tudatos eltérések:

**Megerősített alapok (a modell konzisztens az élessel):**
- **Tempó-teszt alapja:** `ADR.tobb.tamadas.harckeret.modell` → `Plusz támadások = Harckeret / Fegyver Sebesség`
  (Harckeret = Harcmodor szint + Gyorsaság − 3). A balansz-teszt "effektív kat / Sebesség"
  throughput-metrikája **pontosan ezt** tükrözi; a "magasabb Sebesség = lassabb" konvenció is innen jön.
- **SFÉ értékek:** `069_02_SFE` → Fizikai `2/3/7/10/15/20` (posztó…lemez). A szimulátor ezekkel számol.
- **Átütés:** `Aktuális SFÉ = SFÉ − Átütés` (`064_02_05`) → pontos egyezés.
- **Anyaghierarchia:** az éles páncél-anyag SFÉ/MGT sorrend (Acél < Abbitacél < Mithrill < Lunír,
  Lunír a legkönnyebb) egybevág a fegyver-oldali anyagsorrenddel (lunír = súly−2/leggyorsabb).

**Kapcsolódások (más alrendszerek kezelik a részleteket):**
- **Másodlagos sebzésmód = `Hátrány-1 Sebzésdobásra`** (`064_02_05`, státusz). A multi-Aktor
  "elsődleges/másodlagos" címkék erre a meglévő éles mechanikára képződnek le (nem flat SP-büntetés).
- **Lándzsa + nagy pajzs ↔ Alakzatharc** (`ADR.alakzatharc`): a falanx-erő a külön Alakzatharc
  alrendszerből jön (képzettség-gate, pengeméret VÉ-csökkentés sávok), NEM a fegyverből. Ez erősíti
  a balanszot: az egyéni fegyver gyenge (`SP−4`), az erő csak alakzatban, gate mögött bomlik ki.
- **'pontos' paraméter ↔ Pontra támadás** (`ADR.sebzes.bonusz.erzekeny.pontokra`): a Harci anatómia
  fortély ad `+2 SP/fok`-ot (csak vértmentes ponton). Ez alátámasztja, hogy a szúró NE kapjon flat
  TÉ-t → az átfedést az ADR is kerüli.
- **Feketeacél "Chi-harcban törhetetlen" ↔ `ADR.slan.chi.harc`** (Mara-Sequor anyaga).
- **Felszerelés pont** (`ADR.felszereles`): keret `2 + Erő`, közepes 1 / nagy 2 pont. A tömörszárú
  `+1 Felszerelés pont` és az övön hordható paraméterek ebbe illeszkednek.

**Tudatos eltérések (az új rendszer célja szerint):**
- **Sebzésjelleg × páncél mátrix (bónusz + büntetés)** → az éles `csak bónusz` + egyetlen SFÉ modellhez képest.
  Indoklás és kognitív-teher elemzés: lásd a Sebzésjellegek → mátrix szekció keretes megjegyzését.
- **Agóra VÉ csökkentés** (`0/1/2 + k20T`) → lefelé hangolt javaslat a döntött `ADR.ve.csokkentes`
  alaphoz (`1/2/2/3 + k20T`) képest, hogy az apró-fegyveres "varrógépek" ne csökkentsenek túl sok VÉ-t.
- **könnyű = −1 SP, szúró nincs flat TÉ, legendás anyagok** → mind az új balansz-logikából, nem az
  éles fegyvertáblából (az igazodás nem cél).

<br />

---
## A régi fegyverrendszer lecserélésének akadályai (webapp-integráció előtti állapot)

> A generátor (data layer + doksi) önmagában konzisztens és validált (self-test, naming-lint zöld).
> A webapp jelenleg **egyáltalán nem** ezt a rendszert használja → a lecserélés több, egymásra épülő
> akadályt igényel. Ez a szekció a felmért állapotot rögzíti (nem terv, státusz-pillanatkép).

**A jelenlegi (régi) pipeline**, amit a generátor kiváltana: `md/068_0x_*.md` fegyvertáblák →
`process_fegyverek.py` (`MdToJsonConverter`) → `data/tables/fegyverek.json` → webapp
(`fegyver-calc.ts`, `ketkezes.ts`, `types.ts`). A generátor (`data/fegyvergenerator/`) jelenleg
**kimarad** a `generate_tables.py` build pipeline-ból → tisztán tervezői eszköz (`code/balance/`).

**Data layer oldali akadályok:**
- **Séma-váltás, nem átnevezés.** A régi `fegyverek.json` **egy sor = egy fegyver-mód** (pl.
  `"Alabárd S+V"`, `"Alabárd Z"` külön rekordok, `MK_pár`/`Alapnév` mezőkkel összefűzve). A generátor
  **egy fegyver = egy rekord, N aktor-móddal** (`aktorok` lista + WORK paraméterek), amit a `modok()`
  bont ki futásidejűleg. Ez a `fegyvergenerator_json.py` JSON exporttal már megoldott (lásd fent) →
  de a webapp oldalnak ehhez a nested formához kell igazodnia, nem fordítva.
- **Idea mező holt kód.** A DEVSTATE.md TODO szerint `fegyverek[].idea` `[-5;+5]` **létezik és
  szerializálódik, de EGYETLEN kalkuláció sem használja** a webappban (`md/068_01_14`). A generátor
  Idea-mechanikája (TÉ/CÉ/VÉ/SP/Sebesség módosító) csak akkor lesz látható a játékban, ha ez a
  reactive engine-ben (`rules.json`) implementálódik → ez a generátortól függetlenül is hiányzó feature.
- **Sebzésjelleg × páncél mátrix nincs a webappban.** Az éles rendszer (`069_02_SFE`) szándékosan
  **egyetlen Fizikai SFÉ**-t használ, bónusz-only sebzésjelleg-hatással. A generátor tudatosan eltér
  (bónusz **és** büntetés, lásd a Sebzésjellegek szekció keretes megjegyzését) → ha ezt a webapp is
  átveszi, az **engine_spec § módosítás** (új rule-ok a páncélosztály-lookuphoz), nem csak adatcsere.
  Design-döntés: vagy a webapp is átveszi a bónusz+büntetés modellt, vagy a mátrix csak a generátor
  tervezési fázisában marad referencia, és az éles values-ok kézzel, bónusz-only formában lesznek átvezetve.
- **`cél_páncél` feltétel-kiértékelés hiánya** (érinti: Meneth `sfe_duplazodik` + `panceltalant_jobban_sebez`,
  Béltépő `panceltalant_jobban_sebez` + `pocsek_vedekezo_pancelos_ellen`) → ezek az extrák CSAK
  deklarálva vannak az `extrak.yaml`-ban, futásidőben SEHOL nincs kiértékelve (nincs "ellenfél
  páncélja" kontextus-adat, ellentétben a saját `páncél_van`-nal, ami MÁS irányú kérdés). **Tervezett
  feloldás** (user-jelzés): a Sebzés popup-ba bekerül egy "Ellenfél páncél" választó
  (`csupasz/puha/bőr/lánc/pikkely-lemez` → pontosan a sebzésjelleg×páncél mátrix 5 osztálya), ami a
  `cél_páncél: vérttelen/páncélos` durva feltételt is ki fogja tudni elégíteni (`csupasz`→`vérttelen`,
  a többi 4→`páncélos`). Ez a választó egyben a Sebzésjelleg×páncél mátrix lookupjának is
  adatforrása lenne → a két hiányzó feature (mátrix + `cél_páncél` extrák) egy közös UI-elemmel oldódik fel.
- **Új per-fegyver paraméterek** (`súly_delta_cél`, `szálfegyver_nyélanyag`, `akadály`,
  `erőbónusz_limit` egyedi értékkel) → a régiben csak az `Erőbónusz limit` létezik hasonló formában,
  a többinek nincs megfelelője; migráláskor minden mezőt le kell képezni vagy be kell vezetni az engine-be.
- **Extrák (`extrak.yaml`) még csak 1. fázisban.** Az "egységes effekt-modell" (`engine_spec.md §42`)
  a DEVSTATE.md szerint: *"1. fázis kész (szabvány + extrak.yaml pilot); 2. adat-migráció opportunista;
  3. kód-összeolvasztás a reactive runtime effekt-fázisnál"* → a reactive engine **még nem tudja**
  futásidőben kiértékelni ezt a feltétel→hatás formátumot.

**Webapp/engine oldali akadályok:**
- **MK-pár mechanika belegyökerezve.** A `fegyver-calc.ts` (`buildFegyverRows`), a `ketkezes.ts` és a
  `types.ts` (`MK_pár`, `Alapnév`, `MK` mező) mind az **1K/2K két-sor + páros-lookup** modellre épülnek.
  A generátor ezt egyetlen rekord + a `modok()` runtime két fogás-variánsával helyettesíti → ez a
  `buildFegyverRows` logika átírását igényli, nem csak az adatforrás cseréjét.
- **`SP_override` fortély-hack** (`Természetes fegyver → Puszta kéz`, `calcSpOverride`) → ad-hoc
  speciális eset a régi rendszerben. A generátor Puszta kéz kezelése (`ököl` aktor, `puha: true`,
  FP-sebzés → ÉP helyett, minden 5. pont ÉP) **más mechanika**, amit a webapp jelenleg egyáltalán
  nem implementál (nincs FP-sebzés fogalom a `rules.json`-ban).
- **Sebzéstípus (elsődleges/másodlagos) `Hátrány-1`** → a generátor kiszámolja és megjelöli, de a
  Sebzésdobás popup (`SebzesPopup.tsx`) és az Előny/Hátrány rendszer jelenleg **nem kap ehhez inputot**
  a fegyveradatból (nincs állapot arra, melyik aktort/módot választotta a karakter egy több-módú fegyvernél).
- **A "vegyes forrású katalógus" kérdés MEGOLDOTT** a `fegyverek_fixed.json` réteggel (lásd "Fixed
  (kézzel írt) JSON réteg" szekció) → Garott, a 4 hárítófegyver (Csatakesztyű, Alkarvédő, Tonfa,
  Köpeny) és a 2 Kopja (harci, torna) mind ide kerültek, ugyanabban a JSON formátumban, mint a
  generált fegyverek. A build pipeline-nak a jövőben ezt a fájlt is össze kell fésülnie a
  `fegyverek.generated.json`-nal (még nem történt meg → lásd "Javasolt blokkoló sorrend").
  *(Megkülönböztetendő a Csatacsákány/Ostorkard/Pugoss/Ramiera/Slan/Mara-tól → ÖK a generátorban
  vannak, csak az extra mechanikájuk nem numerikus/szituációs, lásd v2.md "Egyedi szabályú fegyverek".)*
- **Kategória-eltérés.** A generátor kategóriái (`közelharci, kardvívó, lándzsavívó, romboló, ostorharc`
  → kisbetűs, mint minden data layer enum-érték) **MOST MÁR EGYEZNEK** a webapp
  `konstansok.yaml → fegyver_kategória_harcmodor` kulcsaival (`közelharci, kardvívó, romboló,
  lándzsavívó, ostorharc, pajzs`) → csak a `pajzs` kulcs hiányzik a generátorból (nem fegyver). A
  felosztás is egyezik (nincs eltérő csoportosítás). A `fegyver_kategória_harcmodor` VÉGSŐ,
  megjelenítendő értéke ("Közelharc", "Kardvívás", stb.) marad Nagy kezdőbetűs → az egy MÁS szintű
  mező (harcmodor-név, nem kategória-azonosító).
- **Pajzs-hozzáfűzés** a `process_fegyverek.py`-ban közvetlenül a `fegyverek.json` végére van varrva
  (`pajzsok.json` merge) → ezt a generátor-alapú pipeline-nak is reprodukálnia kell, vagy külön kell tartani.

**Javasolt blokkoló sorrend** (a lecserélés megindításához):
1. Idea-mechanika bevezetése a reactive engine-be (ez már most is hiányzó feature, függetlenül a váltástól).
2. Sebzésjelleg×páncél mátrix design-döntés lezárása (webapp is átveszi, vagy csak tervezési referencia marad).
3. Az egységes effekt-modell (`extrak.yaml`, §42) 2-3. fázisának lezárása (reactive runtime effekt-kiértékelés).
4. `fegyver-calc.ts` / `ketkezes.ts` / `types.ts` átírása a több-aktoros, egy-rekord (nested) modellre.
5. Build pipeline: a generátor JSON exportjának (`fegyvergenerator_json.py`) bekötése a `generate_tables.py`-ba.

<br />

---
## Kiindulási keretszámok az éles anyagból (referencia)

Ezek a régi éles rendszer értékei, amelyekhez a generátort validáltuk → nem a generátor kimenete.

#### ÉP tartomány
- Átlagos karakter: `ÉP = 28 + (Edzettség × 4)`, tehát `24–48` ÉP (Edzettség: `-1` … `+5`)
- Tipikus kalandozó: `32–40` ÉP (Edzettség: `+1` … `+3`)
- Sebesülés kategóriánként: `ÉP/4`, tehát tipikusan `8–10` ÉP/kategória
- Cél: egy jó találat (nem kritikus) páncéltalan ellen S1-be vigyen (~`8–10` ÉP), egy kiváló találat S2-be (~`16–20` ÉP). Páncélos ellen legyen érezhető, de ne legyen triviális az ölés.

#### SFÉ tartomány (Fizikai)
| Páncél       | Alap SFÉ | Tipikus tartomány (Ideával, alapanyaggal) |
| ------------ | -------- | ----------------------------------------- |
| Posztó/Bunda | `2`      | `2`                                       |
| Fegyverkabát | `3`      | `3`                                       |
| Bőrpáncél    | `7`      | `6–8`                                     |
| Lánc/Sodrony | `10`     | `9–11`                                    |
| Pikkely      | `15`     | `13–17`                                   |
| Lemez        | `20`     | `15–23`                                   |

#### Jelenlegi éles fegyver SP tartomány (referencia)

| Fegyver | SP | Tipikus teljes SP (k20 + SP + Erő) |
|---|---|---|
| Kés | `+0` | k20 + 0–2 ≈ `11–12` átlag |
| Tőr | `+1` | k20 + 1–3 ≈ `12–14` átlag |
| Rövid kard | `+2` | k20 + 2–4 ≈ `13–15` átlag |
| Hosszú kard | `+4` | k20 + 4–6 ≈ `15–17` átlag |
| Másfélkezes kard (2K) | `+5` | k20 + 5–7 ≈ `16–18` átlag |
| Kétkezes kard | `+8` | k20 + 8–10 ≈ `19–21` átlag |
| Buzogány, egykezes | `+4` | k20 + 4–8 ≈ `15–19` átlag |
| Buzogány, kétkezes | `+8` | k20 + 8–12 ≈ `19–23` átlag |
| Csatabárd, egykezes | `+4` | k20 + 4–8 ≈ `15–19` átlag |
| Csatabárd, kétkezes | `+8` | k20 + 8–12 ≈ `19–23` átlag |
| Lándzsa, széles hegyű | `+4` | k20 + 4–6 ≈ `15–17` átlag |

#### Erő tartomány

- Tipikus kalandozó: Erő `+1` … `+3`
- Erős harcos: Erő `+3` … `+5`
- Az Erő `1:1` hozzáadódik az SP-hez (Erőbónusz limit fegyverenként eltérő)

### Aktor tervezési elvek

1. Az Aktor SP delta tartománya szűk: `0–6`. A nagy SP különbségeket a fegyverhossz (`+0`…`+5`), a súly (`+0`…`+2`), az alapanyag (`-5`…`+2`) és az Erőbónusz (`+0`…`+5`) adják. Az Aktor a "finomhangolás".
2. Szúró Aktorok SP deltája kicsit magasabb, mert a Súly SP delta nem számít szúrásnál – ez kompenzálja azt a hiányt.
3. Vágó-egyenes Aktorok TÉ/VÉ bónuszt kapnak (`konstansok.yaml → aktor`, per-aktor beírva → NEM a `sebzésjelleg_alapérték` táblából öröklődik, mert a bónusz mérettől is függ, lásd 6. pont), mert az egyenes él jobb hárításra és pontosabb csapásra.
4. Vágó-íves Aktorok SP-ben erősebbek, de a Sebesség hátrány (`+1` az átlagos és nagy méretűeknél) és a TÉ/VÉ bónusz hiánya kiegyensúlyozza őket. Ez a trade-off: íves = több sebzés, de lassabb és pontatlanabb.
5. Buzogányfejek VÉ:`-2` hátrányt kapnak – a fejnehéz fegyverekkel nehezebb hárítani, cserébe erősebb a sebzés vagy az Átütés. A VÉ hátrány kumulálódik a harc során, így érezhetőbb fonák, mint egy TÉ levonás lenne.
6. Háromszintű vágóélek (rövid/átlagos/nagy): a méret növekedésével az SP delta nő (`+0`/`+1`/`+2` egyenesnél, `+1`/`+2`/`+3` ívesnél), de a TÉ/VÉ bónusz plafonál (`+2`-nél), mert a fegyverhossz paraméter már amúgy is ad TÉ/VÉ-t a nagyobb fegyvereknél.
7. A lándzsahegy-hosszúkardhossz a legerősebb Aktor (SP:`+6`), de Sebesség:`+1` hátrány jár hozzá – ez az alabárd/naginata penge, ami hatalmas, de lassú.
8. Validáció az éles anyag ellen: a javasolt értékek a fegyvergenerátor képleteivel összerakva az éles fegyvertáblázatok SP tartományait reprodukálják (±`1–2` SP eltéréssel), ami azt jelzi, hogy konzisztensek. A kis eltérések abból adódnak, hogy az éles anyag nem a generátorral készült.

<br />

---
---
## Nyitott kérdések / megoldott döntések

### ✅ Megoldott döntések

- **Meneth `erőbónusz_limit`** → **`99` (nincs plafon).** A régi táblában a Meneth `99/0`-t kapott, de a `/0` részt egyetlen szabály sem magyarázza (a Speciális mező csak az „SFÉ duplán számít ellene"-t említi). Az új, egy-aktoros modellben a `99` a mérvadó; ha a `/0` később valós mechanikának bizonyul, külön szabály + aktormód nyithatja újra.

- **Súly SP delta könnyű fegyvereknél** → **könnyű = `-1` SP ÉS `-1` Sebesség.** A vita lezárva: a könnyű fegyver gyorsabb, de kevesebbet sebez (tiszta trade-off). Ez a Kés vágó-módját `+2`-ről `+1`-re, a Kő SP-jét `-1`-ről `-2`-re állítja (közelebb az éles anyaghoz is). Megakadályozza a "gyors ÉS ütős" apró fegyvert.

- **Súly és Fegyverhossz átfedése** → **a súly önálló tengely, a fegyverhossz+alapanyag adta "természetes" súlytól legfeljebb `1` kategóriával térhet el** (narratív indok: üreges vagy tömör kialakítás). Így nem minden rövid fegyver kényszerül "könnyű"-be (egy tömör kis buzogány lehet átlagos/nehéz). A dupla-sebesség aggály megszűnik, mert a könnyű már `-1` SP-t fizet érte.

- **Paraméter: Átütés → miből származzon?** → **három forrásból, NEM a puszta fegyverméretből:**
  - (1) **Aktor** (pl. lándzsahegy-keskeny `+4`, buzogányfej-szöges `+2`, pengehegy-kard `+1`)
  - (2) **nehéz/súlyos súly** választható `+Átütés` módja (`+1`/`+2` az SP helyett)
  - (3) **alapanyag** (álomfém `+2`). Az Átütés tudatos konstrukciós döntés.

- **Fegyverelőny (reach) meghatározása**
  - régi neve: "Pengeelőny" - md/065_01_04_fegyver_harci_helyzetek.md
  - Mikor van Fegyverelőny? Ha `MIN 2 db` fegyverméret kategória van közöttük (pl. `1 vs 3`)

- **Beszorított** állapotban (kat. 7 és 9 tag): hátrányba kerül → ha az ellenfél bejut
  - `TÉ: 0`
  - `VÉ: 0`

- **Több Ideás fegyverek tárolása** → **bázis-sablon + példány-szintű Idea mező.** A fegyver a bázisparamétereivel tárolódik (Idea nélkül); az Idea szint a karakter konkrét példányán van, a generátor abból számol. Nem kell 4 sor a Slan kardhoz → 1 sablon + a példány Idea-ja. A névvariáns (slan / slan-mesteri…) csak megjelenítési címke. Illeszkedik a webapp fegyver-property modelljéhez.

- **Szúró TÉ bónusz**
  - a régi `⭕+X TÉ`** → **NEM adunk flat TÉ bónuszt a szúró típusnak.**
  - A szúró pontosságát a `pontos` paraméter (`+2` Pontra támadás, csak pengehegy) és az Aktor Átütés fejezi ki.
  - A szúró módok már jó SP-t kapnak könnyű vért ellen (`+2/+3`, lásd sebzésjelleg×páncél mátrix)
  - egy plusz flat TÉ átfedne a `pontos`-sal és felülerősítené a szúrást (a balansz teszt ezt igazolta).

- **Alabárd ne legyen "ultimate fegyver"**
  - igazolva, hogy nem az.
  - A 3 mód (vágó-íves-nagy / lándzsahegy-szúró / buzogányfej-zúzó) látszólag mindent tud, DE a tempó-teszt szerint az **egyik legalacsonyabb throughput** (lassú: Sebesség `12–13`), és minden dedikált fegyver megveri a saját terepén. Fonák-csomag: lassú + nehéz (Erő-követelmény) + fanyelű (Fegyvertörés `+2` ellene) + akadály `1` + **mód-váltás tempó-költség** (egy összecsapásban gyakorlatilag 1 módot használsz). A sokoldalúság **stratégiai** (ellenfélhez mód-választás), nem **taktikai** (nem spammelhető). Értékei maradnak.

- **buzogányfej-szöges sebzésjellege**
  - **Zúzó** (a szöges kialakítás a páncélba nyomódik, mint a tollas buzogány)
  - `SP: +1`
  - `Átütés: 2`
  - `VÉ: -3`

- **Forgatás a "fegyvermód set" alatt?**
  - **igen**, a Forgatás a fegyvermód set része
  - megszorító elem: adott Aktor csak adott forgatással

### ✅ Scope-döntések (lezárva)

- **Rúnázás, mágikus felszerelések** → **külön kezelve**, nem része ennek a generátornak
  (lásd [STUDY: Varázstárgyak](STUDY.varazstargyak)). A generátor scope-ja: **nem-mágikus közelharci fegyverek**.
- **Távfegyverek (hajító / lő)** → **kizárva** ebből a generátorból (külön távharc alrendszer).
- **Pajzsok** → külön alrendszer (nem ez a generátor).
- **Sebesség-módosító Aktorok** → **nem bővítjük**: a Sebesség lépcsős, nem finomhangoló eszköz
  (lásd Balansz teszt → szintfüggő támadásszám). Marad a jelenlegi (íves + hosszúkardhossz lándzsahegy `+1`).

### ⭕ Még nyitott

- **Erő-követelmény mechanika** (súly paraméter, nehéz/súlyos) → ha a viselő Erő-je < a fegyver
  követelménye, hiányzó pontonként `TÉ:-2, Sebesség:+1` ÉS az Erőbónusz az SP-hez a követelmény
  szintjén maxolódik → **ezt még át kell gondolni** (a konkrét levonás-értékek és a maxolás pontos
  szabálya nincs balansz-tesztelve). Lásd "Fegyverparaméterek" → `súly` blokk.
- **Ár-modell** → paraméter-alapú alapár (fegyverhossz/anyag/Idea szorzókból)? Döntés folyamatban.
- **Speciális fegyverek** *(a "Speciális fegyverek (generátoron kívül)" szekcióban maradt tételek,
  ha vannak → jelen állapotban minden korábban listázott fegyver MEGOLDOTT: a generátorban van,
  vagy a `fegyverek_fixed.json` rétegben)* → best-effort alapérték + szöveges hatás, vagy kézzel
  írt kivétel a jövőbeli, még fel nem merült esetekre? Döntendő elvi kérdésként marad. *(A Puszta
  kéz, Csatacsákány, Ostorkard, Méregfog, Béltépő, Vasököl/páncélkesztyű, Markolatgomb és
  Tőr·ököl a generátorban vannak, `ököl`/`ököl-belharc`/`vasököl`/`pengehegy-rejtett` aktor /
  strukturált `extrak.yaml` hatás / azonos WORK-paraméterek mint a Tőr + szöveges megjegyzés, lásd
  "Egyedi szabályú fegyverek" / "Ököl-kiegészítők". A Garott, a 4 hárítófegyver (Csatakesztyű,
  Alkarvédő, Tonfa, Köpeny) és a 2 Kopja (harci, torna) is MEGOLDOTT, de MÁS
  úton → `fegyverek_fixed.json`, "Fixed (kézzel írt) JSON réteg", nem a generátor WORK-paraméterei.)*
- **`cél_páncél` feltétel-kiértékelés hiánya** (Meneth, Béltépő) → a `panceltalant_jobban_sebez` és
  `pocsek_vedekezo_pancelos_ellen` extrák CSAK deklarálva vannak, futásidőben SEHOL nincs
  kiértékelve (nincs "ellenfél páncélja" kontextus-adat sem a generátor Python szkriptjeiben, sem a
  webapp reactive engine-jében). Feloldás terve: Sebzés popup "Ellenfél páncél" választó
  (`csupasz/puha/bőr/lánc/pikkely-lemez`) → akkor a durva `vérttelen`/`páncélos` kategória a
  `csupasz`/`{többi 4}` leképezésre esne. Lásd "webapp-integráció akadályai" munkanapló.
- **[Fegyverek általános szabályai](https://github.com/kaktusztea/szilankrpg/blob/master/md/068_01_00_fegyverek_altalanos_szabalyai.md)** → az éles fejezeteit a generátorhoz kell igazítani (teljes újraírás; integráció).
- **Harcművész fortély/tradíció (Slan?) → Puszta kéz felturbózása.** Terv: `TÉ:+3,VÉ:+3,SP:+5` delta
  (ez maga `extrak.yaml`-illő minta, ha a fortély/tradíció megvan) ÉS a `puha`/`FP` jelleg felülírása
  ÉP-sebzésre. A delta-rész most is megvalósítható extraként, DE a `puha`-felülírás **NEM extra**
  (a séma `hatás.cél` jelenleg nem támogat aktor-tulajdonság futásidejű felülírást célként) → ez
  **runtime, webapp-oldali döntés** lenne (a generátor csak a bázis `FP` flaget adja build-time).
  Fortély/tradíció még nem létezik, nem sürgős → csak jelezve, hogy a `puha` mező jövőbeli felülírása
  itt fog felmerülni, ha a fortély megszületik.
- **További fonákok** → finomhangolás játékteszt után.
