## Tervezésnapló: Aura modell
**2024-04**

- Hogyan számoljuk az Aura értékét?
- Hogyan számoljuk a Mágiaellenállást?

---

### → [Éles anyag](https://github.com/kaktusztea/szilankrpg/blob/master/md/104_aura_magia_akarata_magiaellenallas.md)

---
## Megoldási modellek

- ✅`MODELL-A`: `Aura Alap + dobás` → Aura célszámra
  - Ezt választottuk, mert dinamikusabb.
  - Jó, mert az Aura nem egy fix érték lesz, amin nem tud semmit alakítani a játékos. Dönthet úgy, hogy kockáztat a nagyobb aktuális Aura érdekében.
  - Rossz, mert számolgatósabb.
- ❌`MODELL-B`: TSz és Aurafejlesztés közti fix matematikai kapcsolat
- ❌`MODELL-C`: TSz és Aurafejlesztés közti variált matematikai kapcsolat

<br />

---
## Modellek bemutatása

### ⚜️`MODELL-A`: Aura Alap + dobás Aura célszámra

#### Aura Alap; Aura kiszámolása

```
Aura = Aura Alap
     + Aurafejlesztés próba eredménye
     - Aura kiterjesztés
```

```
Aurafejlesztés próba:
 Aurafejlesztés + Önuralom +k10
```

Az **Aura** egy változó érték, amit úgy kapunk meg, hogy a varázsló és a védekező fél is **Aurafejlesztés** képzettségpróbát dob az **általa önként kiválasztott Nehézségre**. Természetesen választhatják a **biztos tudás**t is, amit az `1`-es dobás (`k10`) által elérhető maximum jelent - ilyenkor nyilván nem kell dobni sem.

| Aurafejlesztés Próba<br>⭕TODO: más név? |       Aura       |
| :-------------------------------------: | :--------------: |
|                 `3`   →                 | `2 + Aura alap`  |
|                 `6`   →                 | `5 + Aura alap`  |
|                 `9`   →                 | `10 + Aura alap` |
|                 `12`  →                 | `15 + Aura alap` |
|                 `15`  →                 | `20 + Aura alap` |
|                 `18`  →                 | `25 + Aura alap` |
|                 `21`  →                 | `30 + Aura alap` |
|                 `24`  →                 | `35 + Aura alap` |
|                 `27`  →                 | `40 + Aura alap` |
|                 `30`  →                 | `45 + Aura alap` |

```
Ha sikerül a próba:
Aura = érték a táblázatból

Ha nem sikerül a próba:
Aura = Aura Alap
```

Tehát a **Mágia Átütését** és a **Mágiaellenállást** azonos módon kell meghatározni.


#### 🌀Előny-hátrány (A)

- Jó, mert az Aura nem egy fix érték lesz, amin nem tud semmit alakítani a játékos. Dönthet úgy, hogy kockáztat a nagyobb aktuális Aura érdekében.
- Jó, mert a magasabb TSz továbbra is erős Aura alapot ad
- Rossz, mert számolgatósabb, nincs fix aktuális Aura érték

<br />

---
### ⚜️`MODELL-B`: TSz és Aurafejlesztés közti fix matematikai kapcsolat

```
Aura = szint  x  (3 + Aurafejlesztés képzettség)
```

A `3` statikus alap azért van, hogy a képzettséget nem ismerő karakterek magas szinten azért rendelkezzenek számottevő Mágiaellenállással.

### ⚡ Példa-1
Egy `5.` Szintü karakter, Aurafejlesztés: `6.szint`
```
  Aura = 5 x (3+6) = 45
```

### ⚡ Példa-2
Egy `4.` Szintü karakter, Aurafejlesztés nélkül (tapasztalt, átlagos NJK)
```
Aura = 4 x 3 = 12
```

#### 🌀Előny-hátrány (B)

- Jó, mert fix érték, nem kell számolgatni
- Rossz, mert fix érték, nem lehet semmivel hangolni rajta, bevállalni.

<br />

---
### ⚜️`MODELL-C`: TSz és Aurafejlesztés közti variált matematikai kapcsolat

[8 modell - próbálkozás táblázatok](https://github.com/kaktusztea/szilankrpg/raw/master/archive/odt.work/aura.modell-b.ods?raw=true)

#### 🌀Előny-hátrány (C)

- Jó, mert fix érték, nem kell számolgatni
- Rossz, mert fix érték, nem lehet semmivel hangolni rajta, bevállalni.

<br />

---
## Megjegyzések

{megjegyzéseket ide}