# Fegyvergenerátor

Minden fegyvert ezzel generálunk, ebből származnak le az értékeik - mint a páncélgenerátornál, így a harcértékeik konzisztensek lesznek.

- [STUDY.fegyvergenerator.2](STUDY.fegyvergenerator.2)
- [STUDY.fegyvergenerator_aktor_sp](STUDY.fegyvergenerator_aktor_sp)

## Kapcsolódik

- Agóra mágia: [Rúnázás, mágikus felszerelések](AGORA.magia#m%C3%A1gikus-felszerel%C3%A9sek---er%C5%91ss%C3%A9g-szerint)
- Éles anyag:
  - [Varázstárgyak: Rúnamágiával felruházott tárgyak](https://github.com/kaktusztea/szilankrpg/blob/master/md/120_varazstargyak.md#r%C3%BAnam%C3%A1gi%C3%A1val-felruh%C3%A1zott-t%C3%A1rgyak)
  - [Fegyverek Ideája](https://github.com/kaktusztea/szilankrpg/blob/master/md/068_01_14_fegyverek_minosege_ideaja.md#-m%C3%A1gikus-fegyverek-%C3%A9s-a-fegyver-ide%C3%A1ja) (nem mágikus)
  - [Mágia-megkötés Idea-szabály](https://github.com/kaktusztea/szilankrpg/blob/master/md/068_01_14_fegyverek_minosege_ideaja.md#-m%C3%A1gikus-fegyverek-%C3%A9s-a-fegyver-ide%C3%A1ja)
  - [Élőholtak sebződése](https://github.com/kaktusztea/szilankrpg/blob/master/md/064_02_08_sebzodes_hatasa.md#élőholtak-sebződése) fontos

<br />

---
## 🔵Agóra

<br />

### VÉ csökkentés változtatás

```
0 + k20T: Pengehátrány ⭕ÚJ
1 + K20T: Alappenge
2 + k20T: Pengeelőny
```

Ez azért kell, hogy az apró fegyveres sok-támadásos "varrógépek" ne csökkentsenek több VÉ-t, mint mondjuk egy kardos.

<br />

---
## SP Alap számítása

Sebzéstípusok (4) szekció alatt találhatóak a képletek ↓

<br />

---
## Probléma: Súly és Fegyverhossz paraméterek

Nem egymástól elválaszthatóak teljesen.

Pl. a nagyon rövid fegyverek szinte mindig "Könnyű" kategóriába kerülnek és ezáltal rögtön kapnak Sebesség bónuszt, miközben már amúgy is a legjobb Sebesség kategóriában vannak.



---
### Paraméter: Átütés ⭕

Miből származzon?
- Aktor:  Kell egy új Aktor, ami ⭕ nagyon keskeny, de merev hegy ⭕
- Fegyverméret számít?

<br />

---
### Fegyverelőnyt hogy határozzunk meg? ⭕

- 🟢 Bálint: `MIN 2` érték legyen a fegyverhossz kategóriák között
- 🟡 Márk: Jó, de valahogy egységesítsük.

<br />

---
### Több Ideás fegyverek

Hogy tároljuk le ezeket a fegyvertáblázatban? Pl. a 4 féle Ideájú Slan kard.

<br />

---
### Rúnázás, mágikus felszerelések ⭕

[STUDY: Varázstárgyak](STUDY.varazstargyak)

Kidolgozni.

<br />

---
### Legyen fonákja is egyes paramétereknek

Kitalálni őket.

<br />

---
### [Fegyverek általános szabályai](https://github.com/kaktusztea/szilankrpg/blob/master/md/068_01_00_fegyverek_altalanos_szabalyai.md) ⭕

Fejezeteit teljesen újra kell írni.

<br />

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

Sebzési "felületek" listája, amellyel egy fegyver rendelkezik és ami NEM azonos a fejdarabokkal, VISZONT van hogy több Aktor eléréséhez növelni szükséges a "fejdarab" paraméter értékét.

```
Példa: Hosszúkard
 • 1 db pengéje van, DE...
 • 2 db Aktor van rajta:
   • pengehegy
   • vágóél-egyenes-átlagos
```

#### ⭕TODO⭕

Módosítsanak a Sebesség értéken egyes paraméterek?

Most, jelenleg `1 db` Aktor módosít Sebesség paramétert:\
→ "vágóél-íves-átlagos+": `+1` Sebesség (lassabb a vágóív miatt)

Legyen máshol is, vagy szűntessük ezt meg? Mivel úgy is minden Aktornak külön sora lesz, meghagyhatjuk, "nem kér kenyeret" :)

## 🗡️ Fegyver Harcértékek (végső)

Ezek az egyes fegyverek végleges értékei, amiket a játékban használunk majd. Mindegyik a lejjebb található **Fegyverparaméterekből** származik le. A korábbi "Pengehossz" kifejezés helyett "Fegyverhossz" lesz és a jelentése is kcsit eltér.

Mindegyik Aktorral fel kell venni a fegyvertáblázatban az adott fegyvert (eltérnek az értékek). Ez csak látszólag bonyolít, mert csomó egyéb paraméter, ami eddig volt (pl. "íves", "MK", "KF") eltűnik az oszlopokból.

```
1. Fegyvermódok ("list of sets")
  TÉ
  VÉ
  Aktor (vágóél-egyenes-átlagos; pengehegy...)
  SP
  Sebzéstípus
  Átütés
  Sebesség

  Példa:
   • 1.Hosszúkard (vágóél-egyenes-átlagos)  → elsődleges támadási forma
      TÉ: 9, VÉ:10, SP:+3, Sebzéstípus: vágó-egyenes, Átütés:0, Sebesség  ⭕dummy értékek!⭕
   • 2.Hosszúkard (pengehegy)       → másodlagos támadási forma
      TÉ: 10, VÉ:12, SP:+4, Sebzéstípus: szúró, Átütés:1, Sebesség        ⭕dummy értékek!⭕

2. Forgatás (1k, mk, kk)

3. Fegyverhossz (n)

4. Manőver bónuszok (lista)

5. Akadály (utazásnál)
   0: nem akadályoz
   1: lándzsa-kétfejű
   2
     → ostromfegyverek (pika, stb)
     → teljes vért
     → nagy pajzs
```

#### ⭕TODO⭕

Esetleg a "forgatás" is menjen be a "fegyvermód set" alá, mert különböző Aktorok használata lehet másféle forgatású?

Ez lehet egy plusz megszorító elem (adott sebzés Aktor csak adott forgatással használható).

<br />

---
---
## Sebzéstípusok (4)

- A Szúró típusnál nem számít az erőkar, mert nem csapást végzünk.
- Így Szúró sebzésnél **NEM** számít a "Súly" paraméter SP deltája‼️
- Például egy kisebb, "egykezes", **DE NEHÉZ** csatabárdnak lehet nagy sebzése.

### 💥Szúró

```
+3 SP (láncing és alatta)

SP =
 + Aktor SP delta
 + Alapanyag SP delta
 + Idea SP delta
 + Erőbónusz

'átütés' > 0 lehetséges

'pontos' lehetséges

⭕+X TÉ bónusz (pontosabb)
```

### 💥Vágó-egyenes (él)

```    
TÉ/VÉ:+2 (alkotáskor) ⭕hogyan?

SP =
 + Súly SP delta
 + Aktor SP delta
 + Alapanyag SP delta
 + Idea SP delta
 + Erőbónusz
```

### 💥Vágó-íves (él)

```
+3 SP
  • vért nélküli ellen
  • természetes páncél ellen

SP =
 + Súly SP delta
 + Aktor SP delta
 + Alapanyag SP delta
 + Idea SP delta
 + Erőbónusz

Nagyobb méregadagot tárolhat
```

### 💥Zúzó

```
+3 SP merev vértek ellen

SP =
 + Súly SP delta
 + Aktor SP delta
 + Alapanyag SP delta
 + Idea SP delta
 + Erőbónusz
```

---
## Fegyverparaméterek (14 db)

```
fegyverhossz kategória
   0:  TÉ/VÉ: 0, SP:+0, ⭕Sebesség:+5   🔗 forgatás: egykezes
   1:  TÉ/VÉ: 1, SP:+1, ⭕Sebesség:+5   🔗 forgatás: egykezes
   2:  TÉ/VÉ: 2, SP:+2, ⭕Sebesség:+5   🔗 forgatás: egykezes
   3:  TÉ/VÉ: 3, SP:+3, ⭕Sebesség:+6   🔗 forgatás: egykezes
   5:  TÉ/VÉ: 5, SP:+4, ⭕Sebesség:+6   🔗 forgatás: másfélkezes
   7:  TÉ/VÉ: 7, SP:+5, ⭕Sebesség:+7   🔗 forgatás: kétkezes, Beszorított(2)
   9:  TÉ/VÉ: 9, SP:+5, ⭕Sebesség:+8   🔗 forgatás: kétkezes, Beszorított(2)
    → ha pengés IS: párbajra alkalmatlan (VÉ:0)
    → csatafegyver, példa: Csatakard (zweihandler)
  12:  TÉ/VÉ:12, SP:+5, ⭕Sebesség:+9  🔗 forgatás: kétkezes

aktorok 🔁
  • botvég
    • sebzéstípus: zúzó
    • SP: ⭕
  ━━━━━━━━
  • buzogányfej-tompa
    • sebzéstípus: zúzó
    • SP: ⭕
    • ⭕eltolja a TÉ/VÉ-t ⭕valamennyire
  • buzogányfej-szöges
    • sebzéstípus: ⭕???⭕
    • SP: ⭕
  ━━━━━━━━
  • pengehegy-apró
    • sebzéstípus: szúró
    • SP: ⭕
  • pengehegy-tőr
    • sebzéstípus: szúró
    • SP: ⭕
  • pengehegy-kard
    • sebzéstípus: szúró
    • SP: ⭕
  ━━━━━━━━
  • vágóél-egyenes-rövid
    • sebzéstípus: vágó-egyenes
    • SP: ⭕
  • vágóél-íves-rövid
    • sebzéstípus: vágó-íves
    • SP: ⭕

  • vágóél-egyenes-átlagos
    • sebzéstípus: vágó-egyenes
    • SP: ⭕
  • vágóél-íves-átlagos
    • sebzéstípus: vágó-íves
    • SP: ⭕
    • +1 sebesség (lassabb a vágóív miatt) ‼️‼️

  • vágóél-egyenes-nagy
    • sebzéstípus: vágó-egyenes
    • SP: ⭕
  • vágóél-íves-nagy
    • sebzéstípus: vágó-íves
    • SP: ⭕
    • +1 sebesség (lassabb a vágóív miatt) ‼️‼️
  ━━━━━━━━
  • lándzsahegy-rövid-átlagos
    • sebzéstípus: szúró
    • SP: +3
    • átütés: 2
  • lándzsahegy-rövid-széles
    • sebzéstípus: szúró
    • SP: +4
    • átütés: 0
  • lándzsahegy-rövid-keskeny
    • sebzéstípus: szúró
    • SP: +2
    • átütés: 4
  • lándzsahegy-tőrhossz
    • sebzéstípus: szúró
    • SP: ⭕
    • átütés: 0
  • lándzsahegy-rövidkardhossz
    • sebzéstípus: szúró
    • SP: ⭕
    • átütés: 0
  • lándzsahegy-hosszúkardhossz
    • sebzéstípus: szúró
    • SP: ⭕
    • átütés: 0
  ━━━━━━━━
  • kampós-vég
    • sebzéstípus: nincs
    • SP: ⭕
    • Lábkirántás Manőverre: +2    🔗fegyverhossz: 9+


fejdarab
  0: alap Sebesség   (bot)
  1: +1 Sebesség     (penge, zúzófej, kampó is az!) 
  2: +2 Sebesség, TÉ:-2
  3: +3 Sebesség, TÉ:-4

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

súly
  könnyű
   • -1 Sebesség  ⭕Probléma: nagyon rövid fegyverek szinte mindig "Könnyű"
                    kategóriába kerülnek és ezáltal rögtön kapnak
                    Sebesség bónuszt, miközben már amúgy is a legjobb
                    Sebesség kategóriában vannak⭕
   • 🔗 alapanyag: { csont/szaru/fa és alatta }
  átlagos  (tőrtől-hosszúkardig súlyú??⭕)
   • +0 Sebesség
  nehéz
   • +1 Sebesség
   • +1 SP vagy +1 Átütés
   • Erő-követelmény: ⭕+2
  súlyos
   • +2 Sebesség
   • +2 SP vagy +2 Átütés    ⭕Az Erőbonusz is ad (követelmény miatt
                               tuti lesz nagy Erő). Duplikátum lesz.
   • Erő-követelmény: ⭕+3

idea: [-5; +5]
  -5:  TÉ,CÉ,VÉ:-3, SP:-5; ⭕Sebesség:+2, Ár:1/13 x
  -4:  TÉ,CÉ,VÉ:-2, SP:-4; ⭕Sebesség:+1, Ár:1/10 x
  -3:  TÉ,CÉ,VÉ:-1; SP:-3; ⭕Sebesség:+1, Ár:1/7 x
  -2:  TÉ,CÉ,VÉ:-1; SP:-2; Ár:1/4 x
  -1:  TÉ,CÉ,VÉ:-0; SP:-1; Ár:1/2 x
   0:  Nincs módosító;     Ár:1x
  +1:  TÉ,CÉ,VÉ:+0; SP:+1; Ár:2x
  +2:  TÉ,CÉ,VÉ:+1; SP:+2; Ár:4x
  +3:  TÉ,CÉ,VÉ:+1; SP:+3; ⭕Sebesség:-1, Ár:7x
  +4:  TÉ,CÉ,VÉ:+2, SP:+4; ⭕Sebesség:-1, ⭕-1 Súly delta, Ár:10x
  +5:  TÉ,CÉ,VÉ:+3, SP:+5; ⭕Sebesség:-2, ⭕-2 Súly delta, Ár:13x

puha
  0
  1
    • FP sebzést okoz
    • minden 5.FP: 1 ÉP

alapanyag
 • test (ököl, láb) → TÉ/VÉ:-3; -5 SP delta  🔗puha:1 🔗fegyverhossz: 0
 • krumpli,fagyrépa → TÉ/VÉ:-3; -5 SP delta  🔗puha:1 🔗fegyverhossz: 0
 • csont/szaru/fa   → -4 SP delta   🔗puha:0  (természetes anyagok)
 • kő               → -3 SP delta   🔗fegyverhossz: 0
 • bronz            → -2 SP delta
 • acél / vas       → Alap SP
 • abbitacél        → ⭕TÉ/VÉ/CÉ:+1; +1 SP delta
 • mithrill         → ⭕TÉ/VÉ/CÉ:+1; +2 SP delta  ⭕🔗súly:-1
 • lunír            → ⭕                  ⭕🔗súly:-2
 • ......           → ⭕
 • Élő ereklye      → ⭕
 • 1-2. kori ősfém  → ⭕
 • álomfém          → ⭕

forgatás
  • egykezes
  • másfélkezes: SP:-2 ha 1 kézzel van forgatva
  • kétkezes:    SP:-4 ha 1 kézzel van forgatva

hajlékony
  0: Nem
  1: Igen   ⭕VÉ: -x

pontos
  0
  1
    • Pontra támadás manőverre: +2
    • aktor:    "pengehegy" lehet csak (szúró) kizárólag
    • forgatás: "egykezes" lehet csak
    • Ár: +20x

szálfegyver nyél
  • 0
  • fanyelű: ellene Fegyvertörés manővernél: +2 Ellenpróbánál
  • vasaltszárú: súly:+1 kategória
  • tömörszárú
    • SP:+1
    • súly:+2 kategória
    • ⭕+1 Felszerelés pontot foglal

övön hordható
  0: kézben kell vinni
  1: ⭕TODO
```

<br />

---
## Példafegyverek Fegyverhossz paraméterre

```
0.kategória: TÉ/VÉ=0, SP:+0
- Kemény,tompa tárgy (Kő)
- Kés

1.kategória: TÉ/VÉ=1, SP:+1
- Tőr
- Furkósbot

2.kategória: TÉ/VÉ=2, SP:+2
- Romboló fegyverek
- Rövid kard ⭕
- Buzogány ⭕
- Csatabárd ⭕
- Csatacsákány ⭕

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
- Lándzsa, rövid (másfélkezes?) ⭕legyen ilyen?

12.kategória: TÉ/VÉ=12, SP:+5
- Lándzsa-hosszú⭕ (kétkezes)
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
## Ár

A Lándzsa a default fegyver (`1x` ár). A kard **ehhez képes** drága.

<br />

---
---
## 🗡️ Konkrét fegyverek

### Kő

```
TÉ:0, VÉ:0, SP:  Sebesség: 5
• fegyverhossz: 0
  • TÉ/VÉ: 0, SP:+0
  • sebesség: 5
• aktorok:
  • buzogányfej-tompa → SP:⭕x⭕
• fejdarab: 0
  • sebesség: +0
• pengés: 0
• láncos: 0
• súly: könnyű
  • sebesség: -1
• idea: 0
• puha: 0
• alapanyag: kő
  • SP:-3
• forgatás: egykezes
• hajlékony: 0
• pontos: 0
• szálfegyver nyél: 0
• övön horható: 0
```

### Kés

```
TÉ:1, VÉ:1, Sebesség: 6

• fegyverhossz: 0
  • TÉ,VÉ: 0
  • sebesség: 5
• aktorok:
  • vágóél-íves-rövid → SP:⭕x⭕
  • pengehegy-apró:   → SP:⭕x⭕
• fejdarab: 1 (penge)
  • sebesség: +1
• pengés: 1
  • fejdarab: +1
  • TÉ/VÉ:+1
  • SP:+1  
• láncos: 0
• súly: könnyű
  • sebesség: +0 vagy -1?⭕
• idea: 0
• puha: 0
• alapanyag: acél
  • SP: nincs delta
• forgatás: egykezes
• hajlékony: 0
• pontos: 0
• szálfegyver nyél: 0
• övön horható: 0
```

### Tőr

```
TÉ:2, VÉ:2, Sebesség: 6

• fegyverhossz: 1
  • TÉ,VÉ: 1
  • sebesség: +5
• aktorok:
  • vágóél-egyenes-rövid → SP:⭕x⭕
  • pengehegy-apró:      → SP:⭕x⭕
• fejdarab: 1 (penge)
  • sebesség: +1
• pengés: 1
  • fejdarab: +1
  • TÉ/VÉ:+1
  • SP:+1  
• láncos: 0
• súly: átlagos
  • sebesség: +0⭕
• idea: 0
• puha: 0
• alapanyag: acél
  • SP: nincs delta
• forgatás: egykezes
• hajlékony: 0
• pontos: 0
• szálfegyver nyél: 0
• övön horható: 0
```

### Kard, rövid

⭕Aktualizálni⭕
```
TÉ:3, VÉ:3, SP:+3
- fegyverhossz: 2
- pengés
- sebzés típusai
  - szúró
  - vágó-egyenes
```

### Furkósbot

⭕Aktualizálni⭕
```
TÉ:1, VÉ:1, SP:⭕

- fegyverhossz: 1
```

### Hosszú kard

```
TÉ:4, VÉ:4, Sebesség: 7

• fegyverhossz: 3
  • TÉ,VÉ: 3
  • sebesség: +6
• aktorok:
  • vágóél-egyenes-átlagos → SP:⭕x⭕
  • pengehegy:     → SP:⭕x⭕
• fejdarab: 1 (penge)
  • sebesség: +1
• pengés: 1
  • fejdarab: +1
  • TÉ/VÉ:+1
  • SP:+1  
• láncos: 0
• súly: átlagos
  • sebesség: +0
• idea: 0
• puha: 0
• alapanyag: acél
  • SP: nincs delta
• forgatás: egykezes
• hajlékony: 0
• pontos: 0
• szálfegyver nyél: 0
• övön horható: 0


- fegyverhossz: 3
- forgatás: egykezes
- pengés
- sebzés típusai
  - 1. vágó-egyenes
  - 2. szúró
```

### Kard, másfélkezes

⭕Aktualizálni⭕
```
TÉ:5, VÉ:5, SP:5
- forgatás: másfélkezes
- pengés
- sebzés típusai
  - 1. vágó-egyenes
  - 2. szúró
```

### Kard, kétkezes

⭕Aktualizálni⭕
```
TÉ:8, VÉ:8, SP:6     ⭕Figyelem!!
- forgatás: kétkezes
- pengés
- sebzés típusai
  - 1. vágó-egyenes
  - 2. szúró
```

### Rapír

⭕Aktualizálni⭕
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

⭕Aktualizálni⭕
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

⭕Aktualizálni⭕
```
- fegyverhossz: 5
- forgatás: másfélkezes
- pengés
- sebzés típusai
  - vágó-íves
- idea: 3,4
- Alapanyag: ⭕X? (feketeacél)
- Speciális: Chi-harcban törhetetlen
```

### Alabárd

⭕Aktualizálni⭕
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
- ??
```

Átbeszélni. Fontos lenne, hogy ne ultimate fegyver legyen - akkor se, ha ez a valósághűség rovására megy.

Most 2 fajta van:
- Alabárd `S+V`
- Alabárd `Z`  (ehelyett Z/S??)

### ⭕ Lándzsa

⭕Aktualizálni⭕
```
TÉ:9, VÉ:9, SP:     ⭕
- forgatás: kétkezes
- pengés
- sebzés típusai
  - szúró
- szálfegyver nyél: fanyelű
- fejdarab: 1
- utazásnál akadályoztat: 0
```

### ⭕ Lándzsa pajzzsal

A "Kétkezes" miatt `SP:-4`.

Plusz vissza kéne fogni, hogy a "Lándzsa + Nagy pajzs" kombó ne legyen mindent verő. Esetleg pont a Felszerelés MGT-vel tartsuk kordában valahogy? Nagy pajzsot szekéren lehet csak szállítani.

⭕ Agóra:
- Új fegyver: "Lándzsa + kis pajzs": alacsonyabb harcérték és SP  (de ugye a pajzs VÉ-t ad)
- Új fegyver: "Lándzsa + közepes pajzs": még alacsonyabb harcérték és SP
- Új fegyver: "Lándzsa + nagy pajzs": legalacsonyabb harcérték és SP  ÉS a nagy pajzs logisztika

### Wakizashi

⭕Aktualizálni⭕
```
- fegyverhossz: 2
- forgatás: kétkezes ❗
- pengés
- sebzés típusai
  - vágó-íves
- idea: ??
```

### Naginata

⭕Aktualizálni⭕
```
- fegyverhossz: 12
- forgatás: kétkezes
- pengés  +1 TÉ/VÉ
- sebzés típusai
  - vágó-íves
- alapanyag: acél
- idea: +2
```
