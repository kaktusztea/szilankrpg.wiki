# Javaslat: Aktorok SP értékei a fegyvergenerátorhoz

## Kiindulási keretszámok az éles anyagból

### ÉP tartomány
- Átlagos karakter: `ÉP = 28 + (Edzettség × 4)`, tehát `24–48` ÉP (Edzettség: `-1` … `+5`)
- Tipikus kalandozó: `32–40` ÉP (Edzettség: `+1` … `+3`)
- Sebesülés kategóriánként: `ÉP/4`, tehát tipikusan `8–10` ÉP/kategória
- Cél: egy jó találat (nem kritikus) páncéltalan ellen S1-be vigyen (~`8–10` ÉP), egy kiváló találat S2-be (~`16–20` ÉP). Páncélos ellen legyen érezhető, de ne legyen triviális az ölés.

### SFÉ tartomány (Fizikai)
| Páncél       | Alap SFÉ | Tipikus tartomány (Ideával, alapanyaggal) |
| ------------ | -------- | ----------------------------------------- |
| Posztó/Bunda | `2`      | `2`                                       |
| Fegyverkabát | `3`      | `3`                                       |
| Bőrpáncél    | `7`      | `6–8`                                     |
| Lánc/Sodrony | `10`     | `9–11`                                    |
| Pikkely      | `15`     | `13–17`                                   |
| Lemez        | `20`     | `15–23`                                   |

### Sebzéstípus bónuszok (éles anyagból)

```
Zúzó:      +3 SP fém vértek ellen
Szúró:     +3 SP láncing és alatta
Vágó:      +1 SP vért nélkül és bőrvért alatt
Vágó+Íves: +2 SP vért nélküli ellen
```

### Jelenlegi éles fegyver SP tartomány (referencia)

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

### Erő tartomány

- Tipikus kalandozó: Erő `+1` … `+3`
- Erős harcos: Erő `+3` … `+5`
- Az Erő `1:1` hozzáadódik az SP-hez (Erőbónusz limit fegyverenként eltérő)

---

## Javasolt Aktor SP delta értékek

Az Aktor SP delta az a szám, amit az adott sebzési felület ad hozzá az SP-hez. Ez NEM tartalmazza a fegyverhossz SP deltáját, a súly SP deltáját, az alapanyag SP deltáját, az Idea SP deltáját, a pengés SP deltáját és az Erőbónuszt – azok külön jönnek a képletből.

### Elv
Az Aktor SP delta azt fejezi ki, hogy mennyire hatékony sebzőfelület az adott Aktor önmagában. A fegyverhossz (erőkar) és a súly (lendület) külön paraméterek, tehát az Aktor delta legyen viszonylag kicsi – a "finom hangolás" szerepét töltse be.

---
### 💥 Zúzó Aktorok

| Aktor | SP delta | Átütés | TÉ delta | VÉ delta | Sebesség delta | Indoklás |
|---|---|---|---|---|---|---|
| botvég | `+0` | `0` | `0` | `0` | `0` | Alap referencia. Tompa, kerek vég, minimális sebzőhatás. A bot sebzése a fegyverhosszból és súlyból jön. |
| buzogányfej-tompa | `+2` | `0` | `0` | `-2` | `0` | Koncentrált tömeg, nagyobb roncsolás. A VÉ:`-2` a fejnehézség miatti nehezebb hárítást modellezi. |
| buzogányfej-szöges | `+1` | `2` | `0` | `-3` | `0` | Sebzéstípus: Zúzó. A szögek nem szúrnak, hanem betörik/benyomják a páncélt. Kisebb felületi roncsolás, de az Átütés kompenzál páncélosok ellen. |

Megjegyzés buzogányfej-szöges sebzéstípusához: Legyen Zúzó – a szöges kialakítás itt nem szúrást jelent, hanem a páncélba való benyomódást (mint a tollas buzogány). Ha mégis szúrónak akarod, akkor SP: `+2`, Átütés: `3`, de ez átfed a csatacsákánnyal.

---
### 💥 Szúró Aktorok (pengehegyek)

| Aktor | SP delta | Átütés | TÉ delta | VÉ delta | Sebesség delta | Indoklás |
|---|---|---|---|---|---|---|
| pengehegy-apró | `+0` | `0` | `0` | `0` | `0` | Kés méretű hegy. Minimális szúró felület, de a szúró típusbónusz (`+3` SP láncing és alatta) már önmagában erős. |
| pengehegy-tőr | `+1` | `0` | `0` | `0` | `0` | Tőr méretű hegy. Hosszabb, célzottabb, mélyebbre hatol. |
| pengehegy-kard | `+2` | `1` | `0` | `0` | `0` | Hosszúkard-méretű hegy. Jelentős behatolási mélység, enyhe Átütés a koncentrált erő miatt. |

Emlékeztető: Szúró sebzésnél a Súly SP delta NEM számít (ahogy a STUDY doksi is írja), tehát a szúró Aktorok SP deltája kicsit magasabb, mint a vágóké – ez kompenzálja a hiányzó Súly deltát.

---
### 💥 Vágó-egyenes Aktorok (3 méret)

| Aktor | SP delta | Átütés | TÉ delta | VÉ delta | Sebesség delta | Indoklás |
|---|---|---|---|---|---|---|
| vágóél-egyenes-rövid | `+0` | `0` | `+1` | `+1` | `0` | Rövid egyenes él (tőr, rövid kard). Alap vágófelület. |
| vágóél-egyenes-átlagos | `+1` | `0` | `+2` | `+2` | `0` | Hosszúkard-méretű egyenes él. Nagyobb vágási felület = több roncsolás. |
| vágóél-egyenes-nagy | `+2` | `0` | `+2` | `+2` | `0` | Kétkezes kard méretű él. Még nagyobb roncsolás, de a TÉ/VÉ nem nő tovább (a fegyverhossz paraméter már ad bőven). |

Megjegyzés: A vágó-egyenes típus a STUDY doksi szerint `TÉ/VÉ:+2` bónuszt kap alkotáskor. Ezt az Aktor-szintű TÉ/VÉ bónuszként osztottam el:
- rövid: TÉ/VÉ: `+1` (kisebb él, kisebb bónusz)
- átlagos: TÉ/VÉ: `+2` (teljes bónusz)
- nagy: TÉ/VÉ: `+2` (nem nő tovább, a fegyverhossz paraméter már kompenzál)

---
### 💥 Vágó-íves Aktorok (3 méret)

| Aktor | SP delta | Átütés | TÉ delta | VÉ delta | Sebesség delta | Indoklás |
|---|---|---|---|---|---|---|
| vágóél-íves-rövid | `+1` | `0` | `0` | `0` | `0` | Rövid íves él (kés, dzsambia, meneth). Az ív növeli a vágás hatékonyságát, de rövid, tehát nincs sebesség-hátrány. Plusz a típusbónusz (`+2` SP vért nélkül). |
| vágóél-íves-átlagos | `+2` | `0` | `0` | `0` | `+1` (lassabb) | Szablya/dzsenn szablya méretű íves él. Nagyobb ív = nagyobb roncsolás, de lassabb a visszahúzás. A `+1` Sebesség hátrány a STUDY docsiban is szerepel. |
| vágóél-íves-nagy | `+3` | `0` | `0` | `0` | `+1` (lassabb) | Kétkezes íves él (nagy szablya, Slan csatakard íves módja). Maximális íves roncsolás. Sebesség hátrány itt is érvényes. |

Megjegyzés: Az íves Aktorok SP-ben erősebbek, mint az egyenes társaik, cserébe:
- Nincs TÉ/VÉ bónuszuk (az egyenes él jobb hárításra és pontosabb csapásra)
- Az átlagos és nagy méretűeknél Sebesség hátrány (`+1`) jár
- A vágó-íves típusbónusz (`+2` SP vért nélkül) erősebb, mint a sima vágó (`+1` SP), de csak páncéltalan ellen

---
### 💥 Lándzsahegy Aktorok

| Aktor | SP delta | Átütés | TÉ delta | VÉ delta | Sebesség delta | Indoklás |
|---|---|---|---|---|---|---|
| lándzsahegy-rövid-átlagos | `+3` | `2` | `0` | `0` | `0` | ✅ Már a STUDY docsiban kitöltve. Kiegyensúlyozott. |
| lándzsahegy-rövid-széles | `+4` | `0` | `0` | `0` | `0` | ✅ Már a STUDY docsiban kitöltve. Nagy roncsolás, de nem üt át. |
| lándzsahegy-rövid-keskeny | `+2` | `4` | `0` | `0` | `0` | ✅ Már a STUDY docsiban kitöltve. Páncéltörő. |
| lándzsahegy-tőrhossz | `+4` | `0` | `0` | `0` | `0` | Mint egy tőr a lándzsa végén. Nagyobb sebfelület, de nincs Átütés. |
| lándzsahegy-rövidkardhossz | `+5` | `0` | `0` | `0` | `0` | Naginata-szerű. Jelentős szúró/vágó felület a szálon. |
| lándzsahegy-hosszúkardhossz | `+6` | `0` | `0` | `0` | `+1` (lassabb) | Alabárd-penge méretű. Hatalmas roncsolás, de a nagy fej lassít. |

---
### 💥 Egyéb Aktor

| Aktor | SP delta | Átütés | TÉ delta | VÉ delta | Sebesség delta | Indoklás |
|---|---|---|---|---|---|---|
| kampós-vég | `+0` | `0` | `0` | `0` | `0` | Nem sebző, hanem manőver-Aktor. Lábkirántás manőverre: `+2` (fegyverhossz `9+`). |

---
---
## Validáció: Hosszúkard összerakása a javasolt értékekkel

### 1. mód: Vágóél-egyenes-átlagos (elsődleges)
```
SP = Súly SP delta       (+0, átlagos)
   + Fegyverhossz SP     (+3, kat. 3)
   + Aktor SP delta      (+1, vágóél-egyenes-átlagos)
   + Pengés SP delta     (+1)
   + Alapanyag SP delta  (+0, acél)
   + Idea SP delta       (+0)
   + Erőbónusz           (+2, tipikus kalandozó)
   ────────────────
   = +7 alap

Végső: k20 + 7 = átlag ~17,5 SP
```

Páncéltalan ellen (`+1` SP vágó bónusz): ~`18,5` SP → ~2 sebesülés-kategória (S2). ✅ Erős, de nem instant kill.

Láncing ellen (SFÉ `10`): ~`7,5` SP → fél kategória. ✅ Érezhető, de a páncél véd.

Lemez ellen (SFÉ `20`): ~`0` SP → semmi. ✅ Kard nem vág át lemezen.

Éles anyag referencia: Hosszú kard SP: `+4`. A generátor `fegyverhossz(+3) + pengés(+1) + aktor(+1) = +5` ad, ami Erő nélkül. Az éles `+4` is Erő nélkül. A `+1` eltérés elfogadható, mert az éles anyag nem bontja szét az Aktor deltát. ✅

### 2. mód: Pengehegy-kard (szúrás, másodlagos)
```
SP = Aktor SP delta      (+2, pengehegy-kard)
   + Fegyverhossz SP     (+3, kat. 3)
   + Pengés SP delta     (+1)
   + Alapanyag SP delta  (+0, acél)
   + Idea SP delta       (+0)
   + Erőbónusz           (+2)
   (Súly NEM számít szúrásnál!)
   ────────────────
   = +8 alap (de másodlagos: Hátrány-1 Sebzésdobásra)

Végső: k20 + 8, Hátrány-1 = átlag ~17 SP
```

Láncing ellen (`+3` SP szúró bónusz, SFÉ `10`): ~`10` SP → 1 kategória. ✅ Szúrás jobb láncing ellen.

Lemez ellen (SFÉ `20`, Átütés `1` → eff. SFÉ `19`): ~`0` SP. ✅ Kard szúrása sem megy át lemezen.

---
## Validáció: Kés

### Vágóél-íves-rövid mód (elsődleges)
```
SP = Súly SP delta       (-1?, könnyű – de ez vitatott a docsiban)
   + Fegyverhossz SP     (+0, kat. 0)
   + Aktor SP delta      (+1, vágóél-íves-rövid)
   + Pengés SP delta     (+1)
   + Alapanyag SP delta  (+0, acél)
   + Erőbónusz           (+1, tipikus, limit: 2)
   ────────────────
   = +2 alap (ha könnyű súly nem ad SP deltát)

Végső: k20 + 2 = átlag ~12,5 SP
```

Páncéltalan ellen (`+2` SP íves bónusz): ~`14,5` SP → másfél kategória. ✅ Kés veszélyes páncéltalan ellen, de nem annyira, mint egy kard.

Láncing ellen (SFÉ `10`): ~`2,5` SP → alig sebez. ✅ Kés nem hatékony páncél ellen.

Éles anyag referencia: Kés SP: `+0`. A generátor `fegyverhossz(+0) + pengés(+1) + aktor(+1) = +2`. Az eltérés abból adódik, hogy az éles anyagban a kés SP-je nagyon alacsony, a generátor viszont a pengés paramétert is hozzáadja. Ez rendben van, mert a generátor más logikát követ. ✅

---
## Validáció: Tőr

### Pengehegy-apró mód (szúrás, elsődleges az éles anyagban S/V)

```
SP = Fegyverhossz SP     (+1, kat. 1)
   + Aktor SP delta      (+0, pengehegy-apró)
   + Pengés SP delta     (+1)
   + Alapanyag SP delta  (+0, acél)
   + Erőbónusz           (+1, tipikus, limit: 99)
   (Súly NEM számít szúrásnál!)
   ────────────────
   = +3 alap

Végső: k20 + 3 = átlag ~13,5 SP
```

Láncing ellen (`+3` SP szúró bónusz, SFÉ `10`): ~`6,5` SP → fél kategória. ✅ Tőr szúrása átmegy láncingen, de nem pusztító.

Éles anyag referencia: Tőr SP: `+1`. Generátor: `fegyverhossz(+1) + pengés(+1) + aktor(+0) = +2`. Közel. ✅

---
## Validáció: Kétkezes buzogány

```
SP = Súly SP delta       (+2, súlyos)
   + Fegyverhossz SP     (+5, kat. 7)
   + Aktor SP delta      (+2, buzogányfej-tompa)
   + Alapanyag SP delta  (+0, acél)
   + Erőbónusz           (+3, erős harcos, limit: 99)
   (pengés: 0, nem pengés fegyver)
   ────────────────
   = +12 alap

Végső: k20 + 12 = átlag ~22,5 SP
```

Lemez ellen (`+3` SP zúzó bónusz, SFÉ `20`): ~`5,5` SP → fél kategória. ✅ Zúzó fegyver érezhetően hat lemez ellen is, de nem triviális.

Láncing ellen (`+3` SP zúzó fém bónusz, SFÉ `10`): ~`15,5` SP → másfél kategória. ✅ Nagyon hatékony.

Éles anyag referencia: Buzogány, kétkezes SP: `+8`, Átütés: `5`. A generátor `fegyverhossz(+5) + súly(+2) + aktor(+2) = +9`. Közel, és az éles anyag Átütés:`5` is jól illeszkedik. ✅

---
## Validáció: Dzsenn szablya (íves kard)

### Vágóél-íves-átlagos mód
```
SP = Súly SP delta       (+0, átlagos)
   + Fegyverhossz SP     (+3, kat. 3)
   + Aktor SP delta      (+2, vágóél-íves-átlagos)
   + Pengés SP delta     (+1)
   + Alapanyag SP delta  (+0, acél)
   + Erőbónusz           (+2, tipikus, limit: 99)
   ────────────────
   = +8 alap

Végső: k20 + 8 = átlag ~18,5 SP
```

Páncéltalan ellen (`+2` SP íves bónusz): ~`20,5` SP → 2 kategória. ✅ Íves kard pusztító páncéltalan ellen.

Láncing ellen (SFÉ `10`): ~`8,5` SP → ~1 kategória. ✅ Érezhető.

Éles anyag referencia: Dzsenn szablya SP: `+4`. Generátor: `fegyverhossz(+3) + pengés(+1) + aktor(+2) = +6`. A `+2` eltérés abból adódik, hogy az íves Aktor erősebb SP-ben, cserébe Sebesség hátrány (`+1`) és nincs TÉ/VÉ bónusz. Az éles anyagban a dzsenn szablya Sebesség: `6` (gyorsabb, mint a hosszú kard `7`-ese), ami ellentmond – de az éles anyag nem a generátorral készült, tehát ez elfogadható eltérés. ✅

---
---
## Összefoglaló táblázat

| Aktor | Sebzéstípus | SP delta | Átütés | TÉ delta | VÉ delta | Sebesség delta | Megjegyzés |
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
| lándzsahegy-rövid-átlagos | Szúró | `+3` | `2` | `0` | `0` | `0` | ✅ Már kitöltve |
| lándzsahegy-rövid-széles | Szúró | `+4` | `0` | `0` | `0` | `0` | ✅ Már kitöltve |
| lándzsahegy-rövid-keskeny | Szúró | `+2` | `4` | `0` | `0` | `0` | ✅ Már kitöltve |
| lándzsahegy-tőrhossz | Szúró | `+4` | `0` | `0` | `0` | `0` | Tőrméretű lándzsahegy |
| lándzsahegy-rövidkardhossz | Szúró | `+5` | `0` | `0` | `0` | `0` | Naginata-szerű |
| lándzsahegy-hosszúkardhossz | Szúró | `+6` | `0` | `0` | `0` | `+1` | Alabárd-penge (lassabb) |
| | | | | | | | |
| kampós-vég | – | `+0` | `0` | `0` | `0` | `0` | Manőver Aktor |

---

## Tervezési elvek

1. Az Aktor SP delta tartománya szűk: `0–6`. A nagy SP különbségeket a fegyverhossz (`+0`…`+5`), a súly (`+0`…`+2`), az alapanyag (`-5`…`+2`) és az Erőbónusz (`+0`…`+5`) adják. Az Aktor a "finomhangolás".

2. Szúró Aktorok SP deltája kicsit magasabb, mert a Súly SP delta nem számít szúrásnál – ez kompenzálja azt a hiányt.

3. Vágó-egyenes Aktorok TÉ/VÉ bónuszt kapnak (ahogy a STUDY doksi is jelzi a sebzéstípusoknál: "TÉ/VÉ:`+2` alkotáskor"), mert az egyenes él jobb hárításra és pontosabb csapásra.

4. Vágó-íves Aktorok SP-ben erősebbek, de a Sebesség hátrány (`+1` az átlagos és nagy méretűeknél) és a TÉ/VÉ bónusz hiánya kiegyensúlyozza őket. Ez a trade-off: íves = több sebzés, de lassabb és pontatlanabb.

5. Buzogányfejek VÉ:`-2` hátrányt kapnak – a fejnehéz fegyverekkel nehezebb hárítani, cserébe erősebb a sebzés vagy az Átütés. A VÉ hátrány kumulálódik a harc során, így érezhetőbb fonák, mint egy TÉ levonás lenne.

6. Háromszintű vágóélek (rövid/átlagos/nagy): a méret növekedésével az SP delta nő (`+0`/`+1`/`+2` egyenesnél, `+1`/`+2`/`+3` ívesnél), de a TÉ/VÉ bónusz plafonál (`+2`-nél), mert a fegyverhossz paraméter már amúgy is ad TÉ/VÉ-t a nagyobb fegyvereknél.

7. A lándzsahegy-hosszúkardhossz a legerősebb Aktor (SP:`+6`), de Sebesség:`+1` hátrány jár hozzá – ez az alabárd/naginata penge, ami hatalmas, de lassú.

8. Validáció az éles anyag ellen: a javasolt értékek a fegyvergenerátor képleteivel összerakva az éles fegyvertáblázatok SP tartományait reprodukálják (±`1–2` SP eltéréssel), ami azt jelzi, hogy konzisztensek. A kis eltérések abból adódnak, hogy az éles anyag nem a generátorral készült.


---
```
 fegyverhossz ──→ forgatás          (kat. 0-3: egykezes, 5: másfélkezes, 7+: kétkezes)
               ──→ fegyverhossz+pengés ──→ VÉ:0 szabály  (kat. 9 + pengés → párbajra alkalmatlan)

  pengés ────────→ fejdarab          (+1 növelés)

  alapanyag ─────→ súly              (csont/szaru/fa → könnyű; mithrill → súly:-1; lunír → súly:-2)
             ────→ puha              (test, krumpli → puha:1)
             ────→ fegyverhossz      (test, krumpli, kő → fegyverhossz:0)

  idea ──────────→ súly              (+4: -1 súly delta; +5: -2 súly delta)

  súly ──────────→ alapanyag         (könnyű 🔗 csont/szaru/fa és alatta)

  szálfegyver nyél
    vasaltszárú ─→ súly              (+1 kategória)
    tömörszárú ──→ súly              (+2 kategória)

  pontos ────────→ aktorok           (csak "pengehegy" lehet)
         ────────→ forgatás          (csak "egykezes" lehet)

  kampós-vég ────→ fegyverhossz      (🔗 fegyverhossz: 9+)
```
