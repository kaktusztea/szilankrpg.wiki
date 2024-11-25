## Tervezésnapló: Forgószél támadás
**2024-11-25}**

A Forgószél támadás modellezése nem könnyű. Nem lehet túl tápos, de meg is érje alkalmazni.

---
## Megoldási modellek

- ✅ MODELL-A: Legyen manőver
  - Ezt választottuk, mert egyszerű, nem kellenek kivételszabályok
  - Jó, mert beleilleszkedik a manőver-rendszerbe
- ❌ MODELL-B: Tám/kör variálás
- ❌ MODELL-C: Tám/kör variálás

<br />

---
## ⚜️`MODELL-A`: Legyen Manőver

- Nehézség: `7 + ellenfél`
- Ellenfél Manőver Alap: a legmagasabb értékű ellenfélé számít
- Ellenfél VÉ: a legmagasabb értékű ellenfélé számít

<br />

## ⚜️`MODELL-B`: Tám/kör variálás

- Max annyi ellenfélre lehessen egy csapással támadni, mint a karakter akt. tám/kör értéke
- Ez elhasználja az össz tám/kört! De ez így nem éri meg. Ha elrontja, elvesztette mind a 3 támadását.

<br />

## ⚜️`MODELL-C`: TÉ levonás ellenfelenként

Plusz ellenfelenként `TÉ:-10` (?), tehát 2 ellenfél ellen még nincs levonás, 3 ellen `TÉ:-10`, 4 ellen `TÉ:-20` (persze ha van ennyi támadása). Ez lehet, hogy bonyolít és nem is éri meg felvenni akkor már..