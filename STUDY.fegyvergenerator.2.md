# Fegyvergenerátor

→ **[STUDY.fegyvergenerator_aktor_sp](STUDY.fegyvergenerator_aktor_sp)**

Minden fegyvert ezzel generálunk, ebből származnak le az értékeik - mint a páncélgenerátornál, így a harcértékeik konzisztensek lesznek.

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

Ezek az egyes fegyverek végleges értékei, amiket a játékban használunk majd. Mindegyik a lejjebb található **Fegyverparaméterekből** származik le.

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
  Forgatás (1k, mk, kk)

  Példa:
   • 1.Hosszúkard (vágóél-egyenes-átlagos)  → elsődleges támadási forma
      TÉ: 9, VÉ:10, SP:+3, Sebzéstípus: vágó-egyenes, Átütés:0, Sebesség:x, Forgatás: egkezes
   • 2.Hosszúkard (pengehegy)       → másodlagos támadási forma
      TÉ: 10, VÉ:12, SP:+4, Sebzéstípus: szúró, Átütés:1, Sebesség        ⭕dummy értékek!⭕

2. Fegyverhossz (n)

3. Manőver bónuszok (lista)

4. Akadály (utazásnál)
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
   7:  TÉ/VÉ: 7, SP:+5, ⭕Sebesség:+7   🔗 forgatás: kétkezes
   9:  TÉ/VÉ: 9, SP:+5, ⭕Sebesség:+8   🔗 forgatás: kétkezes
    → ha pengés IS: párbajra alkalmatlan (VÉ:0)
    → csatafegyver, példa: Csatakard (zweihandler)
  12:  TÉ/VÉ:12, SP:+5, ⭕Sebesség:+9  🔗 forgatás: kétkezes

aktorok 🔁
  • botvég
    • sebzéstípus: zúzó
    • SP: +0
  ━━━━━━━━
  • buzogányfej-tompa
    • sebzéstípus: zúzó
    • SP: +2
    • VÉ: -2
  • buzogányfej-szöges
    • sebzéstípus: zúzó
    • SP: +1
    • átütés: 2
    • VÉ: -3
  ━━━━━━━━
  • pengehegy-apró
    • sebzéstípus: szúró
    • SP: +0
  • pengehegy-tőr
    • sebzéstípus: szúró
    • SP: +1
  • pengehegy-kard
    • sebzéstípus: szúró
    • SP: +2
    • átütés: 1
  ━━━━━━━━
  • vágóél-egyenes-rövid
    • sebzéstípus: vágó-egyenes
    • SP: +0
    • TÉ/VÉ: +1
  • vágóél-íves-rövid
    • sebzéstípus: vágó-íves
    • SP: +1

  • vágóél-egyenes-átlagos
    • sebzéstípus: vágó-egyenes
    • SP: +1
    • TÉ/VÉ: +2
  • vágóél-íves-átlagos
    • sebzéstípus: vágó-íves
    • SP: +2
    • +1 sebesség (lassabb a vágóív miatt)

  • vágóél-egyenes-nagy
    • sebzéstípus: vágó-egyenes
    • SP: +2
    • TÉ/VÉ: +2
  • vágóél-íves-nagy
    • sebzéstípus: vágó-íves
    • SP: +3
    • +1 sebesség (lassabb a vágóív miatt)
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
    • SP: +4
    • átütés: 0
  • lándzsahegy-rövidkardhossz
    • sebzéstípus: szúró
    • SP: +5
    • átütés: 0
  • lándzsahegy-hosszúkardhossz
    • sebzéstípus: szúró
    • SP: +6
    • átütés: 0
    • +1 sebesség (lassabb a nagy fej miatt)
  ━━━━━━━━
  • kampós-vég
    • sebzéstípus: nincs
    • SP: +0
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
## Tranzitív fegyverparaméter hatások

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

<br />

---
## Ár

A Lándzsa a default fegyver (`1x` ár). A kard **ehhez képes** drága.

<br />

---
---
## 🗡️ Konkrét fegyverek

### Kő

WORK:
```
fegyverhossz: 0 | fejdarab: 1 (zúzófej) | pengés: 0 | láncos: 0
súly: könnyű | idea: 0 | puha: 0 | alapanyag: kő
forgatás: egykezes | hajlékony: 0 | pontos: 0
szálfegyver nyél: 0 | övön hordható: 0
aktorok: buzogányfej-tompa
```

GAME:
```
Kő (buzogányfej-tompa, zúzó)
  TÉ:0, VÉ:-2, SP:-1, Átütés:0, Sebesség:5
  Forgatás: egykezes, Fegyverhossz: 0
```

### Kés

WORK:
```
fegyverhossz: 0 | fejdarab: 1 (pengés +1) | pengés: 1 | láncos: 0
súly: könnyű | idea: 0 | puha: 0 | alapanyag: acél
forgatás: egykezes | hajlékony: 0 | pontos: 0
szálfegyver nyél: 0 | övön hordható: 0
aktorok: vágóél-íves-rövid, pengehegy-apró
```

GAME:
```
Kés (vágóél-íves-rövid, vágó-íves) → elsődleges
  TÉ:1, VÉ:1, SP:+2, Átütés:0, Sebesség:5
Kés (pengehegy-apró, szúró) → másodlagos
  TÉ:1, VÉ:1, SP:+1, Átütés:0, Sebesség:5
  Forgatás: egykezes, Fegyverhossz: 0
```

### Tőr

WORK:
```
fegyverhossz: 1 | fejdarab: 1 (pengés +1) | pengés: 1 | láncos: 0
súly: átlagos | idea: 0 | puha: 0 | alapanyag: acél
forgatás: egykezes | hajlékony: 0 | pontos: 0
szálfegyver nyél: 0 | övön hordható: 0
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
fegyverhossz: 2 | fejdarab: 1 (pengés +1) | pengés: 1 | láncos: 0
súly: átlagos | idea: 0 | puha: 0 | alapanyag: acél
forgatás: egykezes | hajlékony: 0 | pontos: 0
szálfegyver nyél: 0 | övön hordható: 0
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

### Furkósbot

WORK:
```
fegyverhossz: 1 | fejdarab: 0 | pengés: 0 | láncos: 0
súly: átlagos | idea: 0 | puha: 0 | alapanyag: acél
forgatás: egykezes | hajlékony: 0 | pontos: 0
szálfegyver nyél: 0 | övön hordható: 0
aktorok: botvég
```

GAME:
```
Furkósbot (botvég, zúzó)
  TÉ:1, VÉ:1, SP:+1, Átütés:0, Sebesség:5
  Forgatás: egykezes, Fegyverhossz: 1
```

### Hosszú kard

WORK:
```
fegyverhossz: 3 | fejdarab: 1 (pengés +1) | pengés: 1 | láncos: 0
súly: átlagos | idea: 0 | puha: 0 | alapanyag: acél
forgatás: egykezes | hajlékony: 0 | pontos: 0
szálfegyver nyél: 0 | övön hordható: 0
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
fegyverhossz: 5 | fejdarab: 1 (pengés +1) | pengés: 1 | láncos: 0
súly: átlagos | idea: 0 | puha: 0 | alapanyag: acél
forgatás: másfélkezes | hajlékony: 0 | pontos: 0
szálfegyver nyél: 0 | övön hordható: 0
aktorok: vágóél-egyenes-átlagos, pengehegy-kard
```

GAME:
```
Kard, másfélkezes (vágóél-egyenes-átlagos, vágó-egyenes) → elsődleges
  TÉ:8, VÉ:8, SP:+6, Átütés:0, Sebesség:7
Kard, másfélkezes (pengehegy-kard, szúró) → másodlagos
  TÉ:6, VÉ:6, SP:+7, Átütés:1, Sebesség:7
  Forgatás: másfélkezes (1 kézzel: SP:-2), Fegyverhossz: 5
```

### Kard, kétkezes

WORK:
```
fegyverhossz: 7 | fejdarab: 1 (pengés +1) | pengés: 1 | láncos: 0
súly: nehéz | idea: 0 | puha: 0 | alapanyag: acél
forgatás: kétkezes | hajlékony: 0 | pontos: 0
szálfegyver nyél: 0 | övön hordható: 0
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
fegyverhossz: 3 | fejdarab: 1 (pengés +1) | pengés: 1 | láncos: 0
súly: átlagos | idea: 0 | puha: 0 | alapanyag: acél
forgatás: egykezes | hajlékony: 0 | pontos: 1
szálfegyver nyél: 0 | övön hordható: 1
aktorok: pengehegy-kard, vágóél-egyenes-átlagos
```

GAME:
```
Rapír (pengehegy-kard, szúró) → elsődleges
  TÉ:4, VÉ:4, SP:+6, Átütés:1, Sebesség:7
Rapír (vágóél-egyenes-átlagos, vágó-egyenes) → másodlagos
  TÉ:6, VÉ:6, SP:+5, Átütés:0, Sebesség:7
  Forgatás: egykezes, Fegyverhossz: 3
  Pontra támadás manőverre: +2
```

### Slan kard

WORK:
```
fegyverhossz: 5 | fejdarab: 1 (pengés +1) | pengés: 1 | láncos: 0
súly: átlagos | puha: 0 | alapanyag: acél
forgatás: másfélkezes | hajlékony: 0 | pontos: 0
szálfegyver nyél: 0 | övön hordható: 0
aktorok: vágóél-íves-átlagos, pengehegy-kard
idea: 2,3,4,5
  - slan             : Idea:2  - kezdő kalandozó (Mester készíti lelkiismeretesen)
  - slan,mesteri     : Idea:3  - mesterré váláskor
  - slan,nagymesteri : Idea:4  - kalandért meg lehet kapni, hatalmas hőstett
  - slan,legendás    : Idea:5  - Hattori Hanzo. Narratív követelmény.
```

GAME (Idea:2 példa):
```
Slan kard (vágóél-íves-átlagos, vágó-íves) → elsődleges
  TÉ:6, VÉ:6, SP:+9, Átütés:0, Sebesség:8
Slan kard (pengehegy-kard, szúró) → másodlagos
  TÉ:6, VÉ:6, SP:+9, Átütés:1, Sebesség:7
  Forgatás: másfélkezes (1 kézzel: SP:-2), Fegyverhossz: 5
```

### Mara-Sequor

WORK:
```
fegyverhossz: 5 | fejdarab: 1 (pengés +1) | pengés: 1 | láncos: 0
súly: átlagos | idea: 3 (mesteri) | puha: 0 | alapanyag: ⭕feketeacél
forgatás: másfélkezes | hajlékony: 0 | pontos: 0
szálfegyver nyél: 0 | övön hordható: 0
aktorok: vágóél-íves-átlagos
Speciális: Chi-harcban törhetetlen
Idea variánsok: mesteri(+3), nagymesteri(+4)
```

GAME (Idea:3 példa):
```
Mara-Sequor (vágóél-íves-átlagos, vágó-íves)
  TÉ:7, VÉ:7, SP:+11, Átütés:0, Sebesség:7
  Forgatás: másfélkezes (1 kézzel: SP:-2), Fegyverhossz: 5
```

### Alabárd

WORK:
```
fegyverhossz: 9 | fejdarab: 3 | pengés: 1 | láncos: 0
súly: nehéz | idea: 0 | puha: 0 | alapanyag: acél
forgatás: kétkezes | hajlékony: 0 | pontos: 0
szálfegyver nyél: fanyelű | övön hordható: 0 | akadály: 1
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

Átbeszélni. Fontos lenne, hogy ne ultimate fegyver legyen - akkor se, ha ez a valósághűség rovására megy.

Most 2 fajta van:
- Alabárd `S+V`
- Alabárd `Z`  (ehelyett Z/S??)

### Lándzsa

WORK:
```
fegyverhossz: 9 | fejdarab: 1 | pengés: 1 | láncos: 0
súly: átlagos | idea: 0 | puha: 0 | alapanyag: acél
forgatás: kétkezes | hajlékony: 0 | pontos: 0
szálfegyver nyél: fanyelű | övön hordható: 0 | akadály: 1
aktorok: lándzsahegy-rövid-átlagos
```

GAME:
```
Lándzsa (lándzsahegy-rövid-átlagos, szúró)
  TÉ:10, VÉ:10, SP:+9, Átütés:2, Sebesség:9
  Forgatás: kétkezes, Fegyverhossz: 9
```

### ⭕ Lándzsa pajzzsal

A "Kétkezes" miatt `SP:-4`.

Plusz vissza kéne fogni, hogy a "Lándzsa + Nagy pajzs" kombó ne legyen mindent verő. Esetleg pont a Felszerelés MGT-vel tartsuk kordában valahogy? Nagy pajzsot szekéren lehet csak szállítani.

⭕ Agóra:
- Új fegyver: "Lándzsa + kis pajzs": alacsonyabb harcérték és SP  (de ugye a pajzs VÉ-t ad)
- Új fegyver: "Lándzsa + közepes pajzs": még alacsonyabb harcérték és SP
- Új fegyver: "Lándzsa + nagy pajzs": legalacsonyabb harcérték és SP  ÉS a nagy pajzs logisztika

### Wakizashi

WORK:
```
fegyverhossz: 2 | fejdarab: 1 (pengés +1) | pengés: 1 | láncos: 0
súly: átlagos | idea: 0 | puha: 0 | alapanyag: acél
forgatás: kétkezes ❗ | hajlékony: 0 | pontos: 0
szálfegyver nyél: 0 | övön hordható: 0
aktorok: vágóél-íves-rövid
```

GAME:
```
Wakizashi (vágóél-íves-rövid, vágó-íves)
  TÉ:3, VÉ:3, SP:+4, Átütés:0, Sebesség:6
  Forgatás: kétkezes, Fegyverhossz: 2
```

### Naginata

WORK:
```
fegyverhossz: 12 | fejdarab: 1 (pengés +1) | pengés: 1 | láncos: 0
súly: átlagos | idea: 2 | puha: 0 | alapanyag: acél
forgatás: kétkezes | hajlékony: 0 | pontos: 0
szálfegyver nyél: fanyelű | övön hordható: 0 | akadály: 1
aktorok: vágóél-íves-nagy
```

GAME (Idea:2):
```
Naginata (vágóél-íves-nagy, vágó-íves)
  TÉ:14, VÉ:14, SP:+11, Átütés:0, Sebesség:11
  Forgatás: kétkezes, Fegyverhossz: 12
```
