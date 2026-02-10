# Tervezésnapló: Aurakiterjesztés, Varázslók hatótávja
**2026-01-05**

[ADR: Aura](ADR.aura) főoldal

✅ `MODELL-A`: Lépték szerinti csökkenés

❌ `MODELL-B`: Fix hatótáv, nincs csökkenés

❌ `MODELL-C`: Kiterjesztéssel csökken

## ✅⚜️MODELL-A: Lépték szerinti csökkenés

Az Auraérintéshez a varázsló kiterjeszti az Auráját és úgy éri el a célpontot.

Kiterjesztheti
- szellemkézzel
- zónában

Ekkor az aktuális Aurája gyengül. Ennek léptékeit itt találhatjuk:

```
Érintés / szemkontaktus
  szellemkéz: 0
  zóna: 0
Szoba
  szellemkéz: 0
  zóna: -3
Terem
  szellemkéz: -3
  zóna: -6
Mező
  szellemkéz: -6
  zóna: -9
Csatatér
  szellemkéz: -9
  zóna: -15
```

<br />

---
## ❌⚜️MODELL-B: Fix hatótáv, nincs csökkenés

`Aurahangolás képzettség x3 méter`

- minden nem-pap
- ezen kívül nem tudsz varázsolni
- ezen belül nincs Mágia Akarata csökkenés (kinyúlsz az Aurával, de nem csökken az értéke)
- Misztikus fortély: messzebbre tudsz kinyúlni (szorzót növelje, vagy adjon fixen +métert??)

<br />

---
### ❌⚜️MODELL-C: Kiterjesztéssel csökken

- Nincs limit
- Szellemkéz kiterjesztéssel: `1/m` Aura csökkenés
- Gömbben kiterjesztett Aura: `3/m ` Aura csökkenés  (vagy `2`?)

---
