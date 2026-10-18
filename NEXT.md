# ⚜️ Fő backlog

<br />

---
## Bónuszok alkalmazásának sorrendje, korlátok

Ezt a szabálykönyvbe is beírni külön fejezetbe.

```
  1. override   → az alapértéket cseréli (ha több van: az utolsó a forrás-sorrendben)
  2. flat + scaled
  3. szorzó     (egy félen belül a legnagyobb)
  4. max_limit
  5. előny/hátrány
  6. letilt
```

- A bónuszok halmozása is átkerülhet oda a Státuszok alól. Linkelni rá.
- A ±10-es VÉ plafon
- Előny-Hátrány korlátok

<br />

---
## Nagyon alap bestia páncél jellegek

Elég néhány belőle. Megfeleltetni a humán páncéloknak (lásd táblázat).

```
Sebzésmód csupasz  puha  bőr  lánc  merev

zúzó          0      0    +1   +3    +3
szúró        +2     +3    +1    0    -3
vágó-egyenes +1     +1     0   -2    -4
vágó-íves    +3     +2     0   -2    -4
```

🔵Agóra-döntés:
- csupasz: egér
- puha: bundás állatok
- bőr: elefánt, bivaly
- lánc: krokodil
- merev: teknős, mágikus bestiák

<br />

---
## Fegyver Ár

🔵Agóra-döntés: a fegyvereknél határozzuk meg az `1x`-et, a páncélokat igazítsuk hozzájuk. A páncélok mindig drágábbak voltak.

Származtatott. Fegyverparaméterek adjanak szorzót.

Összehasonlításul: [Páncélok ára](https://github.com/kaktusztea/szilankrpg/blob/master/md/069_06_pancel_ara.md)

A standard ez legyen
- a) fanyelű lándzsa az `1x`
- b) acél hosszú kard az `1x`
Páncélokkal kéne szinkronba hozni. Ott ugye a Bőrvért az `1x`. A kettőt egy rendszerben értelmezzük, tehát egy standard fanyelű lándzsa VAGY acél hosszúkard annyiba kerül, mint egy standard bőrvért.

Fegyvertulajdonságok, amik szóba jöhetnek:
- hossz
- alapanyag (fém) (copy páncél)
- idea

```
1️⃣ Hossz ???

0,5x - 1-3 hossz
  1x - 4-6 hossz
  2x - 7+  hossz
```

```
2️⃣ Alapanyag  A)

  0.1x : Fa
  0.5x : Bronz
    1x: Acél
   10x: Abbitacél
  100x: Mithrill
   ∞  : Lunír
```

```
2️⃣Alapanyag  B)

    1x : Fa
    5x : Bronz
   10x: Acél
  100x: Abbitacél
 1000x: Mithrill
   ∞  : Lunír
```

```
3️⃣Idea   Ár (páncél)    Ár (fegyver)
 -5        0.05x   ? 1/13 x
 -4        0.1x    ? 1/10 x
 -3        0.15x   ?  1/7 x
 -2        0.25x   ?  1/4 x
 -1        0.5x    ?  1/2 x
  0        1x
 +1        2x
 +2        4x
 +3        7x
 +4       10x
 +5       13x
```

<br />

---
## Manőver - Végrehajtás lépés TÉ fix bónusza

```
Most: 4
Emeljük: 5??
```

<br />

---
## Manőver Helyzetfüggő módosító ↔️ Fegyver Extra

TODOS
- Szabálykönyvbe is bekötni a Helyzetfüggő módosítók alá a fegyver Extrákat, hogy ne duplikátumok legyenek! (lefegyverezhetobb)
- extra: lefegyverezhetobb: NE legyen fegyvertörő is

Irányelvek
- Igyekezzünk olyan manővert tápolni fegyver Extrával, amit nem tápol fortély.
- Óvatosan az "Aktív" manőver tápokkal
- Nézzük meg, hogy van-e még több ilyen "extra", ami manőverhez ad Helyzetfüggő módosítót.
- NEM kell mindegyik Manőverhez, néhány kiemeltnek kéne adni, ami NEM a legtáposabb. Pl. Lefegyverzés/Fegyvertörést NE tápoljuk tovább. Főleg Aktív oldalon.
- Óvatosan ezekkel, mert már vannak "Manőverfókusz: xyz" fortélyok - nehogy azzal +1 spéci fegyverrel túltápolható legyen egy-egy manőver.

#### Manőverfókusz fortélyok
- Áttörés
- Átsiklás
- Felállás földről
    - Fegyvertörés
- Földrevitel
- Kibontakozás
    - Lefegyverzés
- Leütés hátulról
- Mögékerülés
- Precíz támadás
- Terelés
#### Fegyver Extra - táp - aktív 🔆
- pontos
  - Precíz támadás
  - aktív
  - táp
- kampos_veggel_labkirantas
  - Lábkirántás szálfegyverrel
  - aktív
  - táp
#### Fegyver Extra - táp - passzív
- fegyvertores_immunis
  - Fegyvertörés
  - passzív
  - táp
- lefegyverzese_nehezebb
  - Lefegyverzés
  - passzív
  - táp
#### Fegyver Extra - bünti - passzív
- lefegyverezhetobb
  - Lefegyverzés/ Fegyvertörés
  - passzív
  - bünti
- fanyel_fegyvertores_konnyebb
  - Fegyvertörés
  - passzív
  - bünti

<br />

---
## Manőverek nem lapolódnak át?

- Feszites/Leszoritas
- Leforgatás/Irányítás

<br /><br />

---
# ⚜️ Webapp

## DEVSTATE

```
- TODO: Fegyverek: hangolás és utómunka
  
- TODO: Harc alakzatban (§28)
- TODO: Méreggenerátor (§39)
```

<br />

---
## DEVSTATE TODO frissítése

- Ezt főelembe tenni "Good to have" alól ki: kocka-hatások a közös gyűjtőre
- ezeket "Good to have alá":
  - TODO: Harc alakzatban (§28)
  - TODO: Méreggenerátor (§39)

---
## DEVSTATE elem: kocka-hatások a közös gyűjtőre

Nagyobb refaktor. Megvalósítani.

A fegyver Idea ±5 → `konstansok.fegyver_idea_plusz_minusz` (a páncél mintájára); a `páncélLefedettség` / `calcManőverPont` rules.json-tükrök `ponytail:` + drift-őr teszt (`rules-tukor.test.ts`) alá kerültek. A két fortély-hatás-kódolás (Lövéskitérés +2, Alkalmi tárgy Osztó) a „Good to have → Kocka-hatások a közös gyűjtőre" alatt.

<br />

---
## Fortély-követelmények gépesítése

Szöveges maradók (Kínokozás: használati feltétel; Körkörös harc: körönkénti próba; Éneklés: KM-mérlegelés) - jelölés (pl. `csak_szöveges`) + build-gate: szöveges követelmény gépi pár vagy jelölés nélkül → hiba.

<br />

---
## Tulajdonságpróba "vasban"

Páncélban megjelenik most a hatása a webapp-ban?

<br />

---
## Nem létező státusz: beszoritható

Egy fegyver extra hivatkozik rá.

Ez egy nem létező „Beszorított (2)" státuszra hivatkozik, ezért soha nem teljesül.\
Új státusz legyen, vagy a meglévő „Beszorított ellenfél" helyzetre mutasson? Utána bekötöm a build-gate-be is.

`beszorithato` extra halott hivatkozás: `státusz: Beszorított (2)`, ilyen státusz nincs → soha nem teljesül. Döntés: új státusz, vagy a `Beszorított ellenfél` helyzetre mutasson? Utána build-gate az extrák státusz-/helyzet-hivatkozásaira (`validate_effekt_hivatkozasok`).

<br />

---
## Hatás: Sebzés csökkentett

- sehol nem használt
- van még ilyen Hatás, ami sehol nem használt?

<br />

---
## "Akadály" megvalósítása

webapp alatt, a Felszerelés alatt.

<br />

---
## Méreg kikeverése

- simán integrálhatóak Helyzetfüggő módosítókként képzettségpróba alá
- kepzettseg sablon alatt a helyzetfuggo modositok csoportjai kozt uj:
  - kapcsolodas meghatarozasa: bizonyos csoportok egy topikba tartoznak. Így mindegyikbol kell valasztani egyet h ervenyes legyen a dobas. Vagy mindegyikbol vagy egyikbol sem. Hivjuk ezt a csoportot: Tevékenység-nek.
  - egy tevekenyseg lehet
    - kizarolagos (mas tev. nem kehet aktiv kozben)
    - kiegeszitheto: mas tev.vagy modosito is lehet aktiv kozben

<br />

---
## Hatásoknak új,floating, glowing button

- aggregalva minden HATÁST mutat ami rajtad van
- Plusz az aktualis fegyver extráit is
- egyéb??

<br />

---
## Webapp tesztelése

karakterrel

<br /><br />

---
---
# ⚜️ Átfogóbb

## Szöveggondozás és "Nyesegetés"

Next: [Távolsági fegyverek](https://github.com/kaktusztea/szilankrpg/blob/master/md/078_tavharc_fegyverek.md) - Hatótáv

- Átolvasni a kész fejezeteket: fogalmazás, helyesírás, tördelés, formázás.
- Túlbonyolított, gördülékenységet, sebességet blokkoló részek egyszerűsítése.

<br />

---
## Új [Szituációk](https://github.com/kaktusztea/szilankrpg/blob/master/md/150_szituaciok.md) meghatározása

- Történelemismeret
- Humán ismeret próbák

<br /><br />

---
---
# ⚜️ Hangolások

## Fegyver értékek hangolása

- Sebzés mátrixot balanszolni, mert eléggé egyenlőtlen.
- Fegyverek összevonása: 1 manifesztum alatt több név. Pl. "Hosszúkard" alá
  - hosszúkard
  - mesterkard

❗Összehasonlítás a régi fegyver v1 értékekkel.

<br />

---
## Harcszimulátor fejlesztése

Hogy minél több szituációt le tudjunk fedni. Lehet, hogy nekem kéne konkrét helyzeteket leírni.

<br />

---
## Szilánk elemzések átnézése

- Szilánk elemzés: fortély táp
- Szilánk elemzés: képzettség táp

<br />

---
## [Státuszok, Hatások](https://github.com/kaktusztea/szilankrpg/blob/master/md/080_hatasok_es_statuszok.md) tesztelése

- Kellően gyors harcban?
- Mennyire molyolós?
- Mi van ha több Státusz egyszerre súlyt valakit?
