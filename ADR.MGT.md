## Tervezésnapló: MGT számítása
**2025-09-13**

Hogyan számítsuk ki a Mozgásgátló Tényezőt?

[Éles anyag](https://github.com/kaktusztea/szilankrpg/blob/master/md/069_03_MGT.md)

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

### `2.` Alapanyag MGT

A különböző fém ötvözetek alapanyagai változtathatnak az `MGT` értékén:

```
Alapanyag MGT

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

> 🔄 **Terminológiai frissítés:** a hatályos szabályban „Nem lemez vért" → **Hajlékonyvért**,
> „Lemezvért/Nehézfém" → **Merevvért**, a fortély neve **Merevvértviselet** (lásd
> [069_03_MGT.md](https://github.com/kaktusztea/szilankrpg/blob/master/md/069_03_MGT.md)).
> A választott MODELL-B (MGT a páncélra, harckeretet csökkent; merevvért +TÉ-büntetés)
> maga ÉRVÉNYES. Az alábbi Torzó-MGT számértékek a döntéskori illusztrációk, a hangolt
> éles értékekért lásd `konstansok.yaml` → `páncél_struktúrák` / `merevvértviselet_bónuszok`.

```
Nem lemez vértek (Hajlékonyvért)
 1 MGT == -1 Harckeret

Lemezvértek (Merevvért)
 1 MGT == -1 Harckeret
          -1 TÉ

 Merevvértviselet fortély
   Csökkenti a TÉ büntetést
```


```
MGT: Hajlékonyvért, nem fém

Torzó MGT
 2: Posztó
 3: Fegyverkabát
 5: Bőr

+ tag MGT (max 5 db) ↑
 1: Pocsék
 0.5: Átlagos
 0: Mestermunka
```


```
MGT: Hajlékonyvért, fém

Torzó MGT
 6: Brigantin
 8: Lánc/Sodrony

+ tag MGT (max 5 db) ↑
 2: Pocsék
 1: Átlagos
 0.25: Mestermunka
```

```
MGT Nehézfém

Torzó MGT
 8: Pikkely
10: Lemez

+ tag MGT (max 5 db) ↑
 +3: Pocsék
 +2: Átlagos
 +1: Mestermunka

Alapanyag
 +0: Acél
 +2: Bronz
 -2: Abbitacél
-4: Mithrill
-6: Lunír      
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
3-7            +0
8-10           +1
11-13          +2
14-17          +3
```
