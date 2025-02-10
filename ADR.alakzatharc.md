## Tervezésnapló: Alakzatharc
**2025-02-08**

→ [Harci alakzatok főfejezet](https://github.com/kaktusztea/km100/blob/master/md/065_03_harci_alakzatok.md)

→ [Alakzatharc fortély](https://github.com/kaktusztea/km100/blob/master/md/fortelyok.harci/alakzatharc.md)

Hogyan modellezzük a csoportos, alakzatba szerveződött harci erők értékeit, viselkedését?

Lehet, hogy nem is kell majd konkrét alakzatokat adaptálni, egyszerűen csak az "együtt mozgás" előnyei jönnek ki az egyes fortély fokokon 🤔

Ami paraméter lehet:

- alakzatban résztvevők száma (min 3)
- támadó, védő jellegű
- lovas alakzatnál a lovasharc extrái

---
## ⚜️`1.ESET`: Egyének vs Alakzat

### Alakzat harcértékeinek meghatározása

```
Átlagos harcérték + Alakzatharc bónuszai
```

Az alakzat tagjainak harcérték átlaga. Ehhez jön bónuszban az Alakzatharc-képzettség bónusza (`TÉ;VÉ)`. Lásd lenn.

<br />

### Alakzatharc képzettség egyénenként

Egy adott embernek az alakzat részeként mennyinek számít a képzettség-szintje.

Alakzatharc képzettség, amit...
- (Normál) kiterjeszt: "Támadó-alakzat" fortély (új)
	- **X bónusz TÉ-re**
- (Normál) kiterjeszt: "Védő-alakzat" fortély (új) - esetleg ez nem kell, a képzettségben ez default benne van
	- **Y bónusz TÉ-re**

### Alakzatharc bónuszainak számítása (X és Y)

Alapul vesszük: a fenti értéket minden résztvevőnél az alakzatban.

⭕TODO: képlet⭕

🔆`MODELL-A.)` Alakzatharc képzettség-szintek **ÁTLAGA** számít

🔆`MODELL-B.)` `MAX(Alakzatharc képzettség-szint)` számít.\
Ez a már kitalált modellt a [Kooperáció](ADR.kooperacio#%EF%B8%8F-2-kooper%C3%A1ci%C3%B3-azonos-ismereten-bel%C3%BCl) fejezetből. Lehet, hogy itt is jó, bár az a modell inkább szellemi képzettségeknél jó...

#### Személy száma bónusz

A személyek száma is növeli az alakzat harcértékét.

```
⭕+3 TÉ;VÉ / fő⭕
```

---
### Kezdeményezés szabályai

Mindig az alakzat nyeri.

<br />

---
### VÉ csökkentés szabályai

- Egyén NEM csökkent VÉ-t!
- Alakzat VÉ csökkentése:
  - ⭕`8 VÉ / kör`  vagy  ⭕`10 VÉ / kör` fixen  (⭕még nem eldöntött melyik⭕)
  - `+ [0-5]`, ami túlerő személyenként `+1`, de max `5`.

Tehát az egyén számára legrosszabb esetben minden körben `-15 VÉ csökkentést` szenved el.

---
### Alakzat `ÉP`

Összesített `ÉP` értéke van, tehát az alakzatban levő összes ember `ÉP` értékét egybe vesszük

Minden ember `10 ÉP`-nek számít. Minden `10. ÉP` elvesztésénél `1` fővel csökken az Alakzat száma. Ez kihat a VÉ csökkentésre és harcértékekre is.

Egyes lényeknél eltérhet ez a szám. Pl. orkok esetén vehetjük `15 ÉP` értékűnek `1` személyt.

<br />

---
### Alakzat sebzése

A jellemző főfegyver sebzése.

<br />

---
## ⚜️`2.ESET`: Alakzat vs Alakzat

Maximum létszám: `25`❓ .

Ennél nagyobb létszámú összecsapásokat nem modellezünk.

Minden mint, az `1.ESETBEN`, kivéve...

```
VÉ csökkentés/kör: csak `5`
  + túlerő személyenként `+1` (max: `+5`)
```
