# Aura értékének kiszámítási modelljei
2026-01-23

[ADR: Aura](ADR.aura) főoldal

---
✅`MODELL-A`: Fix származtatott érték, de lehet apránként tápolni

❌`MODELL-B`: `Aura Alap + dobás` → Aura célszámra
  - Ezt választottuk, mert dinamikusabb.
  - Jó, mert az Aura nem egy fix érték lesz, amin nem tud semmit alakítani a játékos. Dönthet úgy, hogy kockáztat a nagyobb aktuális Aura érdekében.
  - Rossz, mert számolgatósabb.

❌`MODELL-B`: Aura Alap + dobás Aura célszámra

❌`MODELL-C`: TSz és Aurafejlesztés közti fix matematikai kapcsolat

❌`MODELL-D`: TSz és Aurafejlesztés közti variált matematikai kapcsolat

<br />

---
## ⚜️`MODELL-A`: Fix származtatott érték, de lehet apránként tápolni

```
Aura alapértéke
  2x (TSz + Önuralom)

Védő:
+10

Támadó:
+ k20  (kockadobás legyen)
+ Plusz extrák (lásd lenn)


Aura TÉ
 + Aura Alap
 + k20  (kockadobás legyen)
 + Plusz extrák (lásd lenn)

Aura VÉ:
 + Aura Alap
 + 10
```

### ✅ Agóra: Aurabontás

- Ha direkt csak Aurát bontanál a célpontnál
- Statikusan `-2 aura`
- Aurafejlesztés arkánum
- Komplexitás: `6.szint`
- mint a VÉ csökkentés, de inkább magasabb szintű ellenfelek ellen érdemes
- Fix Formula Sebessége legyen.

Visszatérés áldozatnál:
- 1 / óra, mint az FP
- 1 körös visszanyerés próba, ugyanaz a táblázat
  - Rontás esetén:
    - annyit veszít, amennyit vissza akart nyerni
    - Óránként 1x próbálkozhat

### ✅ Agóra: Auraérintés érzékelése

(Aurafejlesztés + Érzékenység) képzettségpróba

Nehézség:
- Varázslatnál == Varázslat Erőssége
- Aurabontásnál == fix Erősség ⭕MENNYI?⭕


### ✅ Agóra:
0 Auránál: Zavarodottság Státusz?
 - magabiztosság elszáll, zavarodottság
- Emberismeret Hátrány-2 befolyásolás ellen

Pl. gazdag özvegy, akinek csak Aurafejlesztése van és ledominál más nemeseket és befolyásolja őket.




### Plusz-1: Sikeres Aurafejlesztés dobás bónusza  - Támadó Aura +/-

```
Próbadobás
 Aurafejlesztés + Intelligencia + k10
```

⭕Probléma: az Önuralom az Alap része is és a próbadobásban is részt vesz. Az Alapban mindenképp maradjon meg.⭕ ✅ Agóra: Intelligencia lesz.

| **Aurafejlesztés<br>Próba Nehézség** | **Aura bónusz** |
| :----------------------------------: | :-------------: |
|                 `9`                  |      `+1`       |
|                 `12`                 |      `+3`       |
|                 `15`                 |      `+5`       |
|                 `18`                 |      `+7`       |
|                 `21`                 |      `+9`       |
|                 `24`                 |      `+11`      |
|                 `27`                 |      `+13`      |
|                 `30`                 |      `+15`      |

- Siker esetén ad bónuszt.
- Rontás esetén:
  - levonás Aurára: -2, ami azonnal, az adott támadás/védekezésnél már rögtön érvényesül.
  - De lehet, hogy még így is sikerül. Nem automatikus a kudarc.
  - ⭕VITA⭕Regeneráció: 1 / óra (mint az FP)    VAGY    Akkor jön vissza, mint a VÉ  (egyelőre az első)
    - ✅ Agóra:
  - varázstárgyakban megkötött Aurát nem érinti. Nem "vonul ki" az Aura a tárgyakból.

✅ Agóra:
- Csak támadó dobhatja


### Plusz-2: Metódus 3. foka  - Támadó Aura +/-

Adjon a Metódus `3.foka` extra `+2` Aurát ad az adott varázslatra ??? ⭕

Ez csak random ötlet. És ne feledjük, a Metódus-fortély ad már amúgy is más bónuszt! ⭕
(Előny-Hátrány Komplexitás dobásra)

✅ Agóra: statikus +2

### Plusz-3: Amulett, varázstárgy, ereklye - Védő Aura +/-

- nagyon konkrét esetekben, helyzetben valami/valaki ellen véd: ⚡Példa: csak idős nők bájolása ellen véd :)
- átlagos amulettek max 10% extrát adnak
- de vannak epikus erejű varázstárgyak, mágikus ereklyék
- ne feledjük, hogy saját Aurát kell megkötni bennük!

✅ Agóra:

`1.` Átlagos "piacos" amulett.
- széles körű `+1` (általános asztrál / mentál)
- nagyon szűk: `+3`
  - idős nők bájolása ellen
  - Szellemtől védő amulettek
  - Élőholttól védő amulettek
  - mindentől védő is van (Ranagoltól védő)

`2.` Komponenses
- ezt is mindenre lehet csinálni, de sokkal erősebb
- Démoni amulett démontestből cafattal
- Aquir amulett



### Plusz-4: Szituáció, összhang - Támadó kockadobás E/H

Ez a célpont Aurája által jellemzett körülmény. ⭕CSAK HA VAN KOCKADOBÁS!!!⭕

⭕VAGY STATIKUS BÓNUSZ LEGYEN? Használni kéne az Kockadobás E/H rendszert is a Bónuszoknál!⭕

```
Előny-Hátrány skálán eltolás (k10)

-2: ⭕

-1: Friss szerelmes érzelmét elorozni (nehezebb)

+1: frissen összetört szívű fiatal
    ficsúrt asztrálmágiával elbájolni (könnyebb)

+2: ⭕
```


⭕ TODO: ezeket Előny/Hátránya átalakítani⭕

```
Érzelmi sokk
  Aura Alap diff: -3  (Asztrális)

Kiégettség
  Aura Alap diff: +1-3 (Asztrális)

Erős koncentrálás másra
  Összpontosítás próba: [6-9-12-15]
  Ha nincs meg, -3 Aura

Harci láz
  Aura Alap diff: +3
  Asztrál/Mentál hatások ellen


⭕ TODO: ezek nem biztos ide jönnek⭕
Papi védő áldás
  Aura Alap diff: +⭕X⭕ adott hatások ellen

Isteni kegy

Védőszellem

⭕ TODO: ne itt legyen, hanem a varázslatnál konkrétan. Átmozgatni
Olyan érzelmi befolyás, ami
  tudat alatt kedvére van a célpontnak
  Aura Alap diff: -3 ilyen Asztrál hatás ellen
```

### Plusz-5: Litániák, versek (fortély kell!) - Védő Aura +

Mormolásuk védhet.

✅ Agóra:
- mint az amulettek, amíg mormolja
  - általános, széles (asztrál/mentál/fizikai): `+1`
  - konkrétabb: `+2`
  - nagyon konkrét: `+3`
- harc közben nem

Fortélyok
- asztrál - 1.fok
- mentál - 1 fokú
- fizikai - 1 fokú

Választhat, hogyan használja (mint az amulettek)
- `1.` Általános tudod. "minden Asztrálmágia / Mentálmágia / Fizikai ellen"
- `2.` Metódus + Arkánum kombó
  - "Bájitalos asztrálmágia"
- `3.` nagyon konkrét szitura
  - "Öreg nénik betegségmágiája ellen"
  - "Kört rajzolok a szívem fölé, ami megvéd a szellemektől"

A játékos választja ki, hogy melyik fokot használja és azt is, hogy mi ellen.
Lore: jellemzően papoktól tanulható. A paraszt is imát mond

A papoknak NEM kell ezeket felvenni, benne van a Tradícióban.

### Plusz-6: képzettségek másodlagos hatásai  - Védő Aura +/-

Pl. Hajózás: nyílt vízen védhet.

- Örület varázslása viharos tengeren.
- Védelem: a hajóskapitányra nyugodt tengeren nehezebb rá őrületet varázsolni

✅ Agóra:
Képzettségszinttől függ. Aura TÉ/VÉ

```
+1: 3.szint
...
+5: 15.szint
```

⭕TODO: Összhangoknál is nézzük át ⭕

<br /><br />

---
## ⚜️`MODELL-B`: Aura Alap + dobás Aura célszámra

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

<br /><br />

---
## ⚜️`MODELL-C`: TSz és Aurafejlesztés közti fix matematikai kapcsolat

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
## ⚜️`MODELL-D`: TSz és Aurafejlesztés közti variált matematikai kapcsolat

[8 modell - próbálkozás táblázatok](https://github.com/kaktusztea/szilankrpg/raw/master/archive/odt.work/aura.modell-b.ods?raw=true)

#### 🌀Előny-hátrány (C)

- Jó, mert fix érték, nem kell számolgatni
- Rossz, mert fix érték, nem lehet semmivel hangolni rajta, bevállalni.

<br />

---

