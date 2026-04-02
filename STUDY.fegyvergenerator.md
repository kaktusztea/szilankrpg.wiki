# Fegyvergenerátor

### Fegyverparaméterek

```
- fegyverhossz kategória: `1-7`
- lándzsahegy átlagos
  - SP: +3
- lándzsahegy széles
  - SP: +4
- lándzsahegy keskeny
  - SP: +2
  - Átütés: 4
- buzogányfej
   - eltolja a TÉ/VÉ-t ⭕valamennyire
- pontos
   - Pontra támadás manőverre: +2
   - Csak Szúró lehet
   - Negatívum: ⭕
   - Ár: +20x
- pengés
  - Szúró/Vágó tulajdonságot kap
  -  +1 TÉ/VÉ ⭕ SP független lesz
- másfélkezes
  - SP:-2 ha 1 kézzel van forgatva
- kétkezes
  - SP:-4 ha 1 kézzel van forgatva
- sebzés típusai (Sz, V, Z)
- SP
- átütés (szám)
  - ⭕ez összevonható más fegyver sebzés extrákkal?
- íves (i/n)
  - `SP:+2` páncéltalan ellen
- kampós (i/n)
- szálfegyver fanyél (i/n)
  - könnyű, de törhető
- szálfegyver vasaltszárú (i/n)
  - kicsi harcértéket csökkent
- szálfegyver tömörszárú (i/n)
  - harcértéket csökkent
- övön hordható (i/n)
- plusz fejdarab
  - (-2 TÉ / plusz fej)
- manőver bónuszok (lista)
- utazásnál akadályoztat ( [1,2] )
  - ostromfegyverek (pika, stb)
  - teljes vért
  - nagy pajzs
```


###  [Fegyver minősége (ideája)](https://github.com/kaktusztea/szilankrpg/blob/master/md/068_01_14_fegyverek_minosege_ideaja.md#-m%C3%A1gikus-fegyverek-%C3%A9s-a-fegyver-ide%C3%A1ja)

.


### Mechanika

- minden fegyvert ezzel készítünk, így a harcértékeik konzisztensek lesznek
- de `1` db egyedi fegyvert készíthetsz is magadnak a Karakteralkotóban
- minden spécinek
  - A.) legyen fonákja is
  - B.) esetleg egy spéci pontot növeljen és minden ilyen pont csökkent valamit
- Alapból mi botokat tervezünk plusz Paraméterekkel. Alap tulajdonságok:
  - bot
  - Zúzó fegyver
  - TÉ=VÉ

---
## Fegyverhossz kategóriák

Problema: hogy határozzuk meg a fegyverelőnyt?

#### 0.kategória:  TÉ/VÉ: 0

- Alapfegyver: Kő, kemény tompa tárgy
  - SP: +0
- Kés
  - pengés
  - `TÉ: 1, VÉ: 1, SP: +1`

#### 1.kategória: TÉ/VÉ=1

  - Tőr
   - pengés
   - `TÉ: 2, VÉ: 2, SP: +2`
  - Furkósbot
   - `TÉ: 1, VÉ: 1`

#### 2.kategória: TÉ/VÉ=2

- Egykezes Romboló fegyverek (buzogány, csatabárd, csatacsákány)
- Rövid kard


#### 3.kategória: TÉ/VÉ=3

- Egykezes kard (Hosszú kard)  == 1m
   - pengés
   - SP: 4
- Fokos
- Bot, közepes


#### 4.kategória: TÉ/VÉ=5

Ez a "másfélkezes" kategória
- Másfélkezes kard
   - pengés
   - másfélkezes
   - `TÉ/VÉ=6, SP=X-2`


#### 5.kategória: TÉ/VÉ=7

Ez a "kétkezes" kategória
- Kétkezes kard


#### 6.kategória: TÉ/VÉ=9

  Jellemzően "kétkezes" fegyverek

  Kivétel szabály 6.kategóriára: ha pengés IS van
 - párbajra alkalmatlan (`VÉ:0`)
 - csatafegyver, példa: Csatakard (zweihandler)
- Lándzsa, egykezes
   - kétkezes SP bünti jár rá
   - Sebesség: alacsonyabb?


#### 7.kategória: TÉ/VÉ=12

  Jellemzően "kétkezes" fegyverek
- Lándzsa, kétkezes
- Alabárd
- Hosszú bot


#### X. Spéci kategória
- Puszta kéz: `TÉ/VÉ: -3`
- Kopja
- Ostromfegyverek (pika, stb)


---
## Fegyver minőség - Ideák

068_01_14_fegyverek_minosege_ideaja.md


```
-5
  TÉ,CÉ,VÉ:-3, SP:-5; Ár:1/13 x
-4
  TÉ,CÉ,VÉ:-2, SP:-4; Ár:1/10 x
-3
  TÉ,CÉ,VÉ:-1; SP:-3; Ár:1/7 x
-2
  TÉ,CÉ,VÉ:-0; SP:-2; Ár:1/4 x
-1
  TÉ,CÉ,VÉ:-0; SP:-1; Ár:1/2 x
 0
  Nincs módosító; Ár:1x
+1
  TÉ,CÉ,VÉ:+0; SP:+1; Ár:2x
+2
  TÉ,CÉ,VÉ:+1; SP:+2; Ár:4x
+3
  TÉ,CÉ,VÉ:+1; SP:+3; Ár:7x
+4
  TÉ,CÉ,VÉ:+2, SP:+4; Ár:10x
+5
  TÉ,CÉ,VÉ:+3, SP:+5; Ár:13x
```

-----
## Fém-Idea (szuper fémek)

TODO: ezek bónuszait meghatározni (Agóra)


```
 0: Acél
+1: Abbitacél      TÉ/VÉ/CÉ/SP: +1?
+2:                TÉ/VÉ/CÉ/SP: +2?
+3: 
+4: 
+5: Élő ereklye, 1-2. kori ősfém, álomfém
```


---
## Ár
A lándzsa a default fegyver, mindig is az volt.
A kard ehhez képes drága.

---
## Konkrét fegyverek

### Slan kard

- Fegyverhossz: 4.kategória
- acél
- íves
- pengeformájú
- Idea: 2,3,4
  - slan             : Idea:2  - kezdő kalandozó (Mester készíti lelkiismeretesen)
  - slan,mesteri     : Idea:3  - mesterré váláskor
  - slan,nagymesteri : Idea:4  - kalandért meg lehet kapni, hatalmas hőstett
  - slan,legendás    : Idea:5  - Hattori Hanzo. Narratív követelmény.

-----
### Mara-Sequor
- Fegyverhossz: 5.kategória
- Idea: 3,4
- íves
- Fém-idea: X? (feketeacél)


