## Tervezésnapló: Aura modell
**2024-04**

- Hogyan számoljuk az Aura értékét?
- Hogyan számoljuk a Mágiaellenállást?

---
## Megoldási modellek

- ✅MODELL-A: Aura Alap + dobás AuraErő célszámra
- ❌MODELL-B: TSz és Aurafejlesztés közti fix matematikai kapcsolat
- ❌MODELL-C: TSz és Aurafejlesztés közti variált matematikai kapcsolat

<br />

---
## Végeredmény, választott modell

✅**MODELL-A**, mert dinamikusabb.

### Következmények

- Jó, mert az Aura nem egy fix érték lesz, amin nem tud semmit alakítani a játékos. Dönthet úgy, hogy kockáztat a nagyobb aktuális Aura érdekében.
- Rossz, mert számolgatósabb.

<br />

---
## Modellek bemutatása

### ⚜️`MODELL-A`: Aura Alap + dobás AuraErő célszámra

#### Aura Alap; AuraErő; Aktuális Aura kiszámolása

```
Aura Alap == Tsz x 2

AuraErő =
   Aurafejlesztés + Önuralom képzettségpróba
   a táblázatos célszámokra
```

```
Aktuális Aura = Aura alap
              + Aura Erő
              - Aura kiterjesztés
```

Az AuraErő egy változó érték, amit úgy kapunk meg, hogy a varázsló és a védekező fél is **Aurafejlesztés** képzettségpróbát dob az **általa önként kiválasztott Nehézségre**. Természetesen választhatják a biztos tudást, amit az `1`-es dobás (k10) által elérhető maximum jelent - ilyenkor nyilván nem kell dobni sem (ez a "Biztos Átütés" a támadó felől, és a "Tudatalatti Mágiaellenállás" a védekező fél felől).

| Aurafejlesztés Próba | AuraErő |
|:--------------------:|:-------:|
|          3   →       |    2    |
|          6   →       |    5    |
|          9   →       |   10    |
|          12  →       |   15    |
|          15  →       |   20    |
|          18  →       |   25    |
|          21  →       |   30    |
|          24  →       |   35    |
|          27  →       |   40    |
|          30  →       |   45    |

```
Ha sikerül a próba:
Aktuális Aura = (2x TSz) + AuraErő

Ha nem sikerül a próba:
Aktuális Aura = (2x TSz)
```

Tehát a **Mágia Átütését** és a **Mágiaellenállást** azonos módon kell meghatározni.


#### Előny-hátrány (A)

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
<br />

#### Előny-hátrány (B)

- Jó, mert fix érték, nem kell számolgatni
- Rossz, mert fix érték, nem lehet semmivel hangolni rajta, bevállalni.

<br />

---
### ⚜️`MODELL-C`: TSz és Aurafejlesztés közti variált matematikai kapcsolat

[8 modell - próbálkozás táblázatok](https://github.com/kaktusztea/km100/raw/master/archive/odt.work/Aura.keplet_modell.b.ods?raw=true)

#### Előny-hátrány (C)

- Jó, mert fix érték, nem kell számolgatni
- Rossz, mert fix érték, nem lehet semmivel hangolni rajta, bevállalni.

<br />

---
## Megjegyzések

{megjegyzéseket ide}