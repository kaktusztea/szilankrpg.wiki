# Fegyvergenerátor

Minden fegyvert ezzel generálunk, ebből származnak le az értékeik - mint a páncélgenerátornál, így a harcértékeik konzisztensek lesznek.

## Kapcsolódik

- Agóra mágia: [Rúnázás, mágikus felszerelések](AGORA.magia#m%C3%A1gikus-felszerel%C3%A9sek---er%C5%91ss%C3%A9g-szerint)
- Éles anyag:
  - [Varázstárgyak: Rúnamágiával felruházott tárgyak](https://github.com/kaktusztea/szilankrpg/blob/master/md/120_varazstargyak.md#r%C3%BAnam%C3%A1gi%C3%A1val-felruh%C3%A1zott-t%C3%A1rgyak)
  - [Fegyverek Ideája](https://github.com/kaktusztea/szilankrpg/blob/master/md/068_01_14_fegyverek_minosege_ideaja.md#-m%C3%A1gikus-fegyverek-%C3%A9s-a-fegyver-ide%C3%A1ja) (nem mágikus)
  - [Mágia-megkötés Idea-szabály](https://github.com/kaktusztea/szilankrpg/blob/master/md/068_01_14_fegyverek_minosege_ideaja.md#-m%C3%A1gikus-fegyverek-%C3%A9s-a-fegyver-ide%C3%A1ja)
  - [Élőholtak sebződése](https://github.com/kaktusztea/szilankrpg/blob/master/md/064_02_08_sebzodes_hatasa.md#élőholtak-sebződése) fontos

---
## Mechanika

- minden fegyverparaméternek
  - legyen fonákja is
  - esetleg minden paraméter növeljen egy pontot és minden ilyen pont csökkent valamit
- Alapfegyver: **bot**
  - ebből indulunk ki, erre tesszük rá az `X` darab paramétert minden fegyvernél
  - Zúzó fegyver
  - `TÉ=VÉ`
- Karakteralkotó: `1` db egyedi fegyvert készíthetsz is magadnak vele

<br />

---
## Kidolgozandók
### SP képlet kitalálása ⭕

- "pengés": +1 SP
- "buzogányfej": ⭕ +x SP?

Esetleg ezeket egy **ÚJ** közös Paraméterbe vonjuk össze...? Több választható❗

```
Fegyvervég 🔁  ???
- 0
- pengehegy
- buzogányfej
- vágófej...?
```

... és ez befolyásolja a "Fejdarab" Paramétert?? Emlékeztetőül:

```
Fejdarab
  - 0
  - 1: 0
  - 2: TÉ:-2
  - 3: TÉ:-4
```

<br />

### Paraméter: Átütés ⭕

Miből származzon? Épp használt Fegyvervégből? Akkor több SP/Átütés érték lesz..

<br />

### Több Ideás fegyverek

Hogy tároljuk le ezeket a fegyvertáblázatban? Pl. a 4 féle Idájú Slan kard.

<br />

### Fegyverelőnyt hogy határozzunk meg? ⭕

- 🟢 Bálint: `MIN 2` érték legyen a fegyverhossz kategóriák között
- 🟡 Márk: Jó, de valahogy egységesítsük.

<br />

### Rúnázás, mágikus felszerelések ⭕

[STUDY: Varázstárgyak](STUDY.varazstargyak)

Kidolgozni.

<br />

### [Fegyverek általános szabályai](https://github.com/kaktusztea/szilankrpg/blob/master/md/068_01_00_fegyverek_altalanos_szabalyai.md) ⭕

Fejezeteit teljesen újra kell írni.

<br />

### Legyen fonákja is egyes paramétereknek

Kitalálni őket.

<br />

---
## Fegyverparaméterek (19 db)

```
- átütés
  - ⭕ez is leszármazzon valamelyik paraméterből??
  - ⭕ez összevonható más fegyver sebzés extrákkal?
- fegyverhossz kategória
  - 0:  TÉ/VÉ: 0, SP:+0
  - 1:  TÉ/VÉ: 1, SP:+1
  - 2:  TÉ/VÉ: 2, SP:+2
  - 3:  TÉ/VÉ: 3, SP:+3
  - 5:  TÉ/VÉ: 5, SP:+4
  - 7:  TÉ/VÉ: 7, SP:+5
  - 9:  TÉ/VÉ: 9, SP:+5
  - 12: TÉ/VÉ:12, SP:+5
- fegyver-idea: [-5; +5]
  -5:  TÉ,CÉ,VÉ:-3, SP:-5; Ár:1/13 x
  -4:  TÉ,CÉ,VÉ:-2, SP:-4; Ár:1/10 x
  -3:  TÉ,CÉ,VÉ:-1; SP:-3; Ár:1/7 x
  -2:  TÉ,CÉ,VÉ:-1; SP:-2; Ár:1/4 x
  -1:  TÉ,CÉ,VÉ:-0; SP:-1; Ár:1/2 x
   0:  Nincs módosító;     Ár:1x
  +1:  TÉ,CÉ,VÉ:+0; SP:+1; Ár:2x
  +2:  TÉ,CÉ,VÉ:+1; SP:+2; Ár:4x
  +3:  TÉ,CÉ,VÉ:+1; SP:+3; Ár:7x
  +4:  TÉ,CÉ,VÉ:+2, SP:+4; Ár:10x
  +5:  TÉ,CÉ,VÉ:+3, SP:+5; Ár:13x
- puha
  - 0: nem
  - 1: igen - FP sebzést okoz, minden 5.ÉP
- Alapanyag: [-5; 5]
  -5: test (ököl, láb, krumpli, fagyott répa), TÉ/VÉ:-3; SP:-5   - 🔗puha:1 (csak)
  -4: fa              → SP:-5   - puha:0
  -3: csont/szaru/fa  → SP:-4   - természetes anyagú anyagok, lehet hosszú is
  -2: kő              → SP:-3   - pengehossz: max 0
  -1: bronz           → SP:-2
  +0: acél / vas      → SP:+0
  +1: abbitacél       →   TÉ/VÉ/CÉ/SP: +1?
  +2:                 →   TÉ/VÉ/CÉ/SP: +2?
  +3: 
  +4: 
  +5: Élő ereklye, 1-2. kori ősfém, álomfém
- lándzsahegy-típus
  - 0
  - átlagos
    - SP: +3
    - átütés: 2
  - széles
    - SP: +4
    - átütés: 0
  - keskeny
    - SP: +2
    - átütés: 4
- lándzsafej-hossz   - csak SP-t módosítson⭕
  - 0
  - késhossz:       SP:+1⭕
  - tőrhossz:       SP:+2⭕
  - rövidkardhossz  SP:+3⭕
  - hosszúkardhossz SP:+4⭕  - Naginatának +9-es sebzése lenne!!
- pengés
  - 0
  - 1: TÉ/VÉ:+1, SP:+1
- sebzés típusai 🔁
  - szúró: +3 SP (láncing és alatta)
  - vágó-egyenes: - páncéloknál;     alkotáskor: TÉ/VÉ:+2
  - vágó-íves: +3 SP vért nélküli ellen,
                természetes páncél ellen.
                Nagyobb méregadagot tárolhat
  - zúzó: +3 SP merev vértek ellen
- buzogányfej
  - 0
  - 1: eltolja a TÉ/VÉ-t ⭕valamennyire
- forgatás
  - forgatás: egykezes
  - másfélkezes: SP:-2 ha 1 kézzel van forgatva
  - kétkezes:    SP:-4 ha 1 kézzel van forgatva

- kampós
  - 0
  - 1: ⭕
- hajlékony
  - 0: Nem
  - 1: Igen   ⭕ VÉ: -x
- pontos
  - 0
  - 1
    - Pontra támadás manőverre: +2
    - Csak Szúró lehet
    - Csak egykezes lehet
    - Negatívum: ⭕
    - Ár: +20x
- szálfegyver nyél (set)
  - 0
  - fanyelű: könnyű, de ⭕törhető
  - vasaltszárú: ⭕kicsi harcértéket csökkent
  - tömörszárú: ⭕harcértéket csökkent
- övön hordható
  - 0
  - 1: ⭕
- fejdarab (szám)
  - 0
  - 1: 0
  - 2: TÉ:-2
  - 3: TÉ:-4
- manőver bónuszok (lista)
- utazásnál akadályoztat
  - 0: nem akadályoz
  - 1: lándzsa, kétfejű
  - 2
    - ostromfegyverek (pika, stb)
    - teljes vért
    - nagy pajzs
```

<br />

---
## Fegyverhossz kategóriák

```
→ 0:  TÉ/VÉ: 0, SP:+0
→ 1:  TÉ/VÉ: 1, SP:+1
→ 2:  TÉ/VÉ: 2, SP:+2
→ 3:  TÉ/VÉ: 3, SP:+3
→ 5:  TÉ/VÉ: 5, SP:+4
→ 7:  TÉ/VÉ: 7, SP:+5
→ 9:  TÉ/VÉ: 9, SP:+5
→ 12: TÉ/VÉ:12, SP:+5
```


```
0.kategória: TÉ/VÉ=0, SP:+0

# Fegyverek
- Kemény,tompa tárgy (Kő)
- Kés
```

```
1.kategória: TÉ/VÉ=1, SP:+1

# Fegyverek
- Tőr
- Furkósbot
```

```
2.kategória: TÉ/VÉ=2, SP:+2

# Fegyverek
- forgatás: egykezes Romboló fegyverek
- Rövid kard ⭕
- Buzogány ⭕
- Csatabárd ⭕
- Csatacsákány ⭕
```

```
3.kategória: TÉ/VÉ=3, SP:+3

# Fegyverek
- Hosszú kard (1m)
- Rapir
- Fokos⭕
  - forgatás: egykezes
- Bot, közepes⭕
  - forgatás: egykezes
```

```
5.kategória: TÉ/VÉ=5, SP:+4

# forgatás: másfélkezes

# Fegyverek
- Másfélkezes kard⭕
   - pengés
   - forgatás: másfélkezes
   - TÉ/VÉ=6, SP=⭕X-2
```

```
7.kategória: TÉ/VÉ=7, SP:+5

# forgatás: kétkezes

# Fegyverek
- Kétkezes kard⭕
   - pengés
   - forgatás: kétkezes
```

```
9.kategória: TÉ/VÉ=9, SP:+5

# forgatás: kétkezes

# kategória-szabály: ha pengés IS
- párbajra alkalmatlan (VÉ:0)
- csatafegyver, példa: Csatakard (zweihandler)

# Fegyverek
- Lándzsa, egykezes⭕
   - kétkezes (SP bünti jár rá ugye)
   - Sebesség: alacsonyabb?
```

```
12.kategória: TÉ/VÉ=12, SP:+5

# forgatás: kétkezes

# Fegyverek
- Lándzsa, kétkezes⭕
- Alabárd
- Hosszú bot⭕
```

```
X. Speciális kategória

# Fegyverek
- Puszta kéz: TÉ/VÉ: -3
- Kopja
- Ostromfegyverek (pika, stb)
```

<br />

---
## Vért Ideák bónuszai

```
SFÉ:            ∓1 / Idea szint
MGT könnyítés:  ∓1 / Idea szint
```

---
## Ár

A Lándzsa a default fegyver (`1x` ár). A kard **ehhez képes** drága.

<br />

---
---
## 🗡️ Konkrét fegyverek

### Kő

```
TÉ:0, VÉ:0, SP: +0
```

### Kés

```
TÉ:1, VÉ:1, SP:+1

- pengés
- sebzés típusai
  - szúró
  - vágó-íves
```

### Tőr

```
TÉ:2, VÉ:2, SP:+2

- fegyverhossz: 1
- pengés
- sebzés típusai
  - szúró
  - vágó-egyenes 
```

### Kard, rövid

```
TÉ:3, VÉ:3, SP:+3
- fegyverhossz: 2
- pengés
- sebzés típusai
  - szúró
  - vágó-egyenes
```


### Furkósbot

```
TÉ:1, VÉ:1, SP:⭕

- fegyverhossz: 1
```

### Hosszú kard

```
TÉ:4, VÉ:4, SP:4
- fegyverhossz: 3
- forgatás: egykezes
- pengés
- sebzés típusai
  - 1. vágó-egyenes
  - 2. szúró
```

### Kard, másfélkezes

```
TÉ:5, VÉ:5, SP:5
- forgatás: másfélkezes
- pengés
- sebzés típusai
  - 1. vágó-egyenes
  - 2. szúró
```

### Kard, kétkezes

```
TÉ:8, VÉ:8, SP:6     ⭕Figyelem!!
- forgatás: kétkezes
- pengés
- sebzés típusai
  - 1. vágó-egyenes
  - 2. szúró
```

### Rapír

```
TÉ:5, VÉ:5, SP:⭕

- fegyverhossz: 3
- pengés
- pontos
- sebzés típusai
  - 1. szúró
  - 2. vágó-egyenes
- övön hordható: ⭕
```

### Slan kard

```
- fegyverhossz: 3
- forgatás: másfélkezes
- pengés
- sebzés típusai
  - vágó-íves
  - szúró
- Alapanyag: acél
- idea: 2,3,4
  - slan             : Idea:2  - kezdő kalandozó (Mester készíti lelkiismeretesen)
  - slan,mesteri     : Idea:3  - mesterré váláskor
  - slan,nagymesteri : Idea:4  - kalandért meg lehet kapni, hatalmas hőstett
  - slan,legendás    : Idea:5  - Hattori Hanzo. Narratív követelmény.
```

### Mara-Sequor

```
- fegyverhossz: 5
- forgatás: másfélkezes
- pengés
- sebzés típusai
  - vágó-íves
- fegyver-idea: 3,4
- Alapanyag: ⭕X? (feketeacél)
- Speciális: Chi-harcban törhetetlen
```

### ⭕ Alabárd

```
- fegyverhossz: 12
- forgatás: kétkezes
- pengés
- fejdarab: 3
- sebzés típusai
  - vágó-íves
  - szúró
  - zúzó
- lándzsahegy: átlagos
- 
```

Átbeszélni. Fontos lenne, hogy ne ultimate fegyver legyen - akkor se, ha ez a valósághűség rovására megy.

Most 2 fajta van:
- Alabárd `S+V`
- Alabárd `Z`  (ehelyett Z/S??)

### ⭕ Lándzsa

- van kéthegyű, de macera vinni
- Fémből készült lándzsa (hogy ne legyen könnyebb a fegyvertörés manőver ellene):
  - nehezebb sokkal (szarabb harcértékek)
  - `+1` Felszerelés pontot foglaljon, mint a sima.

### ⭕ Lándzsa pajzzsal

A Lándzsa legyen "Kétkezes" paraméterű. Tehát 1 kézben alacsonyabb az `SP`.

Plusz vissza kéne fogni, hogy a "Lándzsa + Nagy pajzs" kombó ne legyen mindent verő. Esetleg pont a Felszerelés MGT-vel tartsuk kordában valahogy? Nagy pajzsot szekéren lehet csak szállítani.

- Lándzsa két kézzel: legjobb harértékek
- Sajnos van széleshegyű, meg keskeny hegyű, ez duplázná a lenti kombó számot...

✅ Agóra:
- Új fegyver: "Lándzsa + kis pajzs": alacsonyabb harcérték és SP  (de ugye a pajzs VÉ-t ad)
- Új fegyver: "Lándzsa + közepes pajzs": még alacsonyabb harcérték és SP
- Új fegyver: "Lándzsa + nagy pajzs": legalacsonyabb harcérték és SP  ÉS a nagy pajzs logisztika

### Wakizashi

```
- fegyverhossz: 2
- forgatás: kétkezes ❗
- pengés
- sebzés típusai
  - vágó-íves
- fegyver-idea: ??
```

### Naginata

```
- fegyverhossz: 12
- forgatás: kétkezes 
- pengés  +1 TÉ/VÉ
- sebzés típusai
  - vágó-íves
- alapanyag: acél
- fegyver-idea: +2
```
