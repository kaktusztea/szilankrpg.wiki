## Tervezésnapló: KÉ számítása, Kezdeményező dobás a k20 rendszerben
**2025-09-06**

- Hogyan számítsuk a Kezdeményező Értéket (`KÉ`)?
- Hogyan dobjuk a Kezdeményező Dobást?
- Milyen bónuszok számítsanak be?

**Kapcsolódó fejezetek**
- [Kezdeményező Érték](https://github.com/kaktusztea/szilankrpg/blob/master/md/062_01_ke_te_ve_ce.md#kezdem%C3%A9nyez%C5%91-%C3%A9rt%C3%A9k-k%C3%A9)
- [Fegyveres Kezdeményezés](https://github.com/kaktusztea/szilankrpg/blob/master/md/064_02_01_kezdemenyezes.md)
- [Varázslás Kezdeményezés](https://github.com/kaktusztea/szilankrpg/blob/master/md/064_02_01_kezdemenyezes.md#var%C3%A1zsl%C3%A1s-kezdem%C3%A9nyez%C3%A9se)

### Irányelv

- `1` db `KÉ` értéke lesz mindenkinek ✅
- Megszűnik a fegyver KÉ ✅
  - Kétkezes harc hatás ⭕Adaptálni⭕
- 🟢 Bálint: Külön Harcmodor KÉ értékek legyenek esetleg? ❌

<br />

---
### `KÉ` számítása


### Mivel dobjunk?

`k20` ✅

<br />

---
### Költhessünk rá HM-et? ❌

  - 🟢 Bálint: Ha igen, akkor ugyanannyiba kerüljön, mint a `TÉ/VÉ/CÉ`-re költhető (`6`), NE legyen más költségű `KÉ-HM`.
  - `k20`  konverzió után: `+1 KÉ / fok` - most épp
  - (k100 eset: `+3 KÉ / fok`)

<br />

---
### Több támadást lehessen leadni akár egymás után is? ❌

- Esetleg többet is lehessen egymás után támadni, mielőtt a másik támad
- Példa: `-3` vagy `-6`-zel is magasabb a KÉ értékem, mint az ellenfélé
- Ha úgy is a tied a magasabb, akkor te támadhatsz akkor is

<br />

---
### KÉ adná az Akciók számát ❌

Nem.

```
❌
KÉ dobás: 52
- 5 Akciót ad
- Közben mondjuk csak 3 Támadásod van

- 52, 42, 32 
  - ennyi Akció
  - lehet h csak 3x tud támadni
  - egy Akcióért pl. tud Taktikát váltani
```

<br />

---
### **Gyorsítás-1: `1 db` Kezdeményezés némi extrával** ❌

- Kezdemenyezést `1x` kelljen csak kidobni mindenkinek a harc kezdetén
- Ez fixen megadja minden kör kezdeményezését
- DE: Ha újra akarod dobni a `KÉ`-t, megteheted a következő körök bármelyikének kezdetén
  - cserébe e valami büntit kapsz `1` körre.
  - pl. nem csökkent `VÉ`-t az első támadásod a körben

### **Gyorsítás ötlet-2 : `1 db` Kezdeményezés némi extrával** ✅

- `1 db k20` dobás a partinak kör elején, mindenki azt adja hozzá
- `1 db k20` dobás az ellenfeleknek kör elején, mindenki azt adja hozzá

<br />

---
### Fortély Harckeret növelés ✅

Maradjon.

### Fortély: Gyors varázsló ✅

Maradjon.

### Fortély: Gyors Kezdeményezés (`3`) ✅

```
Bónuszok fokonként
- 4, 8, 12  (tesztelni)
  vagy
- 5, 10, 15  
```

<br />

---
### Varázskeret & Harckeret

Ha keverjük kör közben: ütők ÉS varázslok ugyanabban a körben, mi legyen?
- a kisebb számít: `MIN(harci támadás db, varázslás db)`
- Ha ez nincs leírva, beírni.

🟡 Márk: **Formula Sebesség** legyen fix, így megvan fixen, hogy hányszor varázsolhatok egy körben ⭕TODO⭕

<br />

---
### Akciók száma

- Annyi db, mint ahány támadásod ✅
- Egy körben `max 1 db` Akciót csinálhatsz, ami nem varázslás, vagy harc - és ez is `1db` Támadást elhasznál ✅
- `1 db` Akcióért cserébe Taktikát válthatok harc közben ❌

<br />

---
#### DnD actions  ❌

Csak érdekességképpen.

- attack
- dash: extra mozgás. sprint
- disangage: kibontakozás  -manőver
- dodge: védekező harc
- graple: megragadi valakit  - belharcos
- help: segítesz valakinek
- hide: elrejtőzni, fedezékbe bújás
- improvise:?  - x
- influence: karizmából befolyásolni meggyőzni (harci)
- magic
- combat ready: felkészülés. Lemondani a KÉ-ről. Mi triggereli az akciódat. Varázslás is lehet. "Addig várok, amíg..."
- search: megtalálni valamit. Detektálni valamit az ellenfélnél.
- shove: meglökni valakit
- study: valakit tanulmányozni. Pl. milyen varázslat zajlik. Milyen lény támad épp.
- utilize: egy tárgy használata, Fegyverrántás.

---
### Speciális szituáció: Harc ÉS Varázslás egy körben ❌

Ezt még akkor használtuk, mikor még külön volt a harc és varázslás KÉ.

Ha olyan speciális helyzet áll elő, hogy harcolni ÉS varázsolni is szeretnél körön belül váltva, akkor:
- KÉ dobás előtt válassz: melyik `KÉ` értékedet használod: "**Harci KÉ**", vagy "**Varázslás KÉ**".
- Ha a magasabb értékűt választod, akkor mindenképpen az annak megfelelő típusú támadást kell először kell használnod (harc, varázslás).
- Ha mire sorra kerülsz mégis váltanál a másik támadási formára (mágia→harci; harci→mágia), akkor automatikusan átváltasz az alacsonyabb KÉ-típus értékére - ezzel vállalva, hogy rögtön hátrébb is eshetsz a sorrendben
- Viszont ha az alacsonyabb KÉ-típus értéket választod, akkor **bármelyik** támadási formát (mágia/harci) válaszhatod mikor rád kerül a sor
- Többet is támadhatsz AKKOR ha a választott KÉ-típusban már többet tudsz támadni
- Támadás/kör: a választott KÉ-típus által adott. Ha támadás típust váltasz, de azzal a típussal nem lenne meg az újabb támadás, akkor természetesen nem is kapod meg.

