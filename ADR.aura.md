# Tervezésnapló: Aura modell
**2024-04**

- [ADR: Aura értékének kiszámítási modelljei](ADR.aura.szamitasa.magiaellenallas)
- [STUDY: Aura képessegei](STUDY.magia.aura.kepessegei)
- [ADR: Aurapárbaj módosítói](ADR.auraparbaj.modositoi)
- [ADR: Aura kiterjesztés varázsló részéről](ADR.aura.kiterjesztes)

---
### → [Éles oldal: Aura, mágia akarata, mágiaellenállás](https://github.com/kaktusztea/szilankrpg/blob/master/md/103_aura_magia_akarata_magiaellenallas.md)

Most üres. Majd oda kell mindent átmozgatni, ha itt kész.

---

## ⭕TODO↓ Aktualizálni, hozzáigazítani a doksi változtatásokhoz a lenti példákat és kimozgatni ADR oldal alá ⭕

### ⚡Példa

#### Varázsló, mint támadó

```
TSz: 7 → Aura Alap = 14
Önuralom: +3
Aurahangolás - 7.szint

Biztos Aura (TME) = 24
  + 14 (Aura Alap)
  + 10 (3+7+1)
```

#### Gyanútlan nemesember, mint védekező fél

```
TSz: 5 → Aura Alap = 10
Önuralom: +1
Aurahangolás - 5.szint

Biztos Aura (TME) = 15
  +10 (Aura Alap)
  +5  (1+5+1)
```

A varázsló megpróbálja asztrális befolyása alá vonni a nemesembert. Úgy dönt, nem dob, neki elég a Biztos Aura (24), áldozatát jóval gyengébbnek véli.

A nemesember érzékeli az Auraérintést és úgy véli támadója jelentősen erősebb nála - kockázat.
Szeretne `+25`-öt elérni az Aurahangolás próbadobás hatására, hogy Aura alapjával együtt `25`-as Aurát (Mágiaellenállást) érjen el (`10+15`).

A `25`-ös Aurához `12`-es célszámot kell megdobnia az `Önuralom + Aurahangolás` képzettségpróbán:

```
6 + k10  vs  12
```

Azaz ha legalább `6`-ot dob k10-en, akkor sikerrel jár. Dob: `8`

Ekkor a támadó vs Védő állás így néz ki:

```
24 (Varázsló Mágiájának Akarata)
  vs
25 (Nemesember Mágiaellenálása)
```

A nemesembernek szerencséje volt. Nem tudhatta, mekkora lesz ellenfele Mágiájának Akarata, de jól taktikázott és a kockázatot is megfelelő mederben tartotta. Megpróbálhatott volna `+20` Aura értékre dobni, de mivel annak Nehézsége `15`, így annak megdobására csak `20%` esélye lett volna (`6 + k10  vs 15`).

A mágiatudó csalódottan horkant fel, mágiája csődöt mondott.
