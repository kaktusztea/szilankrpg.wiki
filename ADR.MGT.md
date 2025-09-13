## Tervezésnapló: MGT számítása
**2025-09-13**

Hogyan számítsuk ki a Mozgásgátló Tényezőt?

## Megoldási modellek

- ❌ Torzó MGT, Kidolgozottság szorozva plusz tagok számára
  - Ezt választottuk, mert {érvek felsorolása}
  - Jó, mert {pozitív következmények felsorolása}
  - Rossz, mert {negatív következmények felsorolása}
- ✅ Kisebb MGT értékek, MGT Harckeretet csökkent
- ❌{harmadik modell}

<br />

---
## ⚜️ MODELL-A: Kidolgozottság szorozva plusz tagok számára

### `1.` Torzó MGT

```
 Torzó MGT
 
 3: Posztó
 3: Fegyverkabát
 8: Bőr
11: Brigantin
13: Lánc/Sodrony
17: Pikkely
18: Lemez
```

### `2.` Fémalapanyag MGT

A különböző fém ötvözetek alapanyagai változtathatnak az `MGT` értékén:

```
Fémalapanyag MGT

 +0: Acél
 +6: Bronz
 -5: Abbitacél
-10: Mithrill
-15: Lunír
```

### `3.1` Kidolgozottság

A lenti **Struktúra** táblázatokból megállapított szám, amely jellemző a vértre.

```
A. Nem merev, nem fém

  3: Pocsék
  2: Gyenge munka
  1: Átlagos
  0.5: Jó munka
  0: Mestermunka
```

```
B. Nem merev, fém
  4: Pocsék
  3: Gyenge munka
  2: Átlagos
  1: Jó munka
  0.5: Mestermunka
```

```
C. Merev, fém
  5: Pocsék
  4: Gyenge munka
  3: Átlagos
  2: Jó munka
  1: Mestermunka
```

```
Rossz méretű vért
 Kidolgozottság büntetés

+0: passzol a méret
+1: közepesen más méret
+2: nagyon más méret
```

### `3.2` Csatolható tagok száma

```
Max 6 darab tag

→ torzó (!)
→ felkar-tagok
→ alkar-tagok
→ comb-tagok
→ lábszár-tagok
→ sisak
```

<br />

---
---
## ⚜️ MODELL-B: MGT Harckeretet csökkent

```
Nem lemez vértek
 1 MGT == -1 Harckeret

Lemezvértek
 1 MGT == -1 Harckeret
          -1 TÉ

 Nehézvértviselet fortély
   Csökkenti a TÉ büntetést
```


```
MGT: nem merev, nem fém

Torzó
 1: Posztó
 2: Fegyverkabát
 4: Bőr

Plusz tag (max 5 db) ↑
 0.5: Átlagos
 1.5: Pocsék
 0: Mestermunka
```

```
MGT: nem merev, fém

Torzó
 5: Brigantin
 7: Lánc/Sodrony

Plusz tag (max 5 db) ↑
 1: Átlagos
 2: Pocsék
 0.25: Mestermunka
```

```
MGT: merev, fém

Torzó
 8: Pikkely
 9: Lemez

Plusz tag (max 5 db) ↑
 +1: Átlagos
 +2: Pocsék 
 +0.5: Mestermunka

Fémalapanyag
 +0: Acél
 +2: Bronz
 -2: Abbitacél
-3: Mithrill
-5: Lunír      
```

```
Rossz méretű vért

+0: passzol a méret
+3: közepesen más méret
+6: nagyon más méret
```

### MGT Erő követelménye

```
Full MGT   Erő követelmény
3-7            +1
8-10           +2
11-13          +3
14-17          +4
```

### Hozzáigazítani

- 069_01_pancelok_jellemzoi
- 082_statuszok
  - Páncél akadályoztatása (1 MGT, ♾️ MGT)
- 069_05_vertviselet_fortely_bonuszai
- 069_07_pancel_peldak
