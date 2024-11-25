# TODO


## [Forgószél támadás](https://github.com/kaktusztea/km100/blob/master/md/fortelyok.harci/forgoszel_tamadas.md) fortély

Elég táp, hangolni! NE LEGYEN BONYOLULT ÉS SOK HA-AKKOR SZABÁLY!

### MODELL-A: Legyen inkább Manőver

- Nehézség: `7 + ellenfél`
- Ellenfél Manőver Alap: a legmagasabb értékű ellenfélé számít
- Ellenfél VÉ: a legmagasabb értékű ellenfélé számít


### MODELL-B: Tám/kör variálás

- Max annyi ellenfélre lehessen egy csapással támadni, mint a karakter akt. tám/kör értéke
- Ez elhasználja az össz tám/kört! De ez így nem éri meg. Ha elrontja, elvesztette mind a 3 támadását.


### MODELL-C: TÉ levonás ellenfelenként

Plusz ellenfelenként `TÉ:-10` (?), tehát 2 ellenfél ellen még nincs levonás, 3 ellen `TÉ:-10`, 4 ellen `TÉ:-20` (persze ha van ennyi támadása). Ez lehet, hogy bonyolít és nem is éri meg felvenni akkor már..

<br />

---
## [Kínokozás](https://github.com/kaktusztea/km100/blob/master/md/fortelyok.harci/kinokozas.md) fortély

Átdolgozni. ⭕Van Kínzás képzettség is!⭕

Ellenfeled 🔵**Fájdalomtűrés** célszáma `3`-al nő. ⭕Milyen próbát dob alapból??⭕

A próba rontása esetén ⚪ **Önuralom** próba: `6` (nehéz) ellen.

<br />

---
## [Vakharc](https://github.com/kaktusztea/km100/blob/master/md/fortelyok.harci/vakharc.md) fortély

`2.foktól`
- Hatodik érzék pszí diszciplína hatása
- Képességnövelés pszí diszciplína hatása

<br />

---
## Támadás erőből nem éri meg

A többszörös túlütés van olyan jó.

Beta megoldás: helyette legyen ez alapból egy harci taktika ("Támadás erőből") és lehessen fortéllyal rátápolni (??)

<br />

---
## Közrefogás

- Kidolgozni
- Szálfegyverest ha közrefogják az 1 pengével kisebb fegyverű ellenfelek, akkor már ők is nagykockával csökkentenek VÉ-t.

<br />

---
## Nagy méretű lények

Hogy változzon a harcértékük? Fegyver-méret kategória, VÉ csökk, Sebzés, stb.

<br />

---
## Harci alakzatok összegyűjtése, kidolgozása

[Alakzatharc fortélyhoz](https://github.com/kaktusztea/km100/blob/master/md/fortelyok.harci/alakzatharc.md#-alakzatharc-2---spec)

<br />

---
## Átlagemberek szintje, értékei

- Harcértékeket be kellene lőni
- Közemberek harcértékei: Példákat írni majd (városőr, paraszt, veterán katona, stb)

<br />

---
## Megterheltség, kimerültség

- Kidolgozni
- "Tartós Kimerültség" tartós VÉ csökkenést okozhasson esetleg
- Nem regenerálódó KT

<br />

---
## Kábulat ÉP alkalmazás példa - aktualizálni

[link](https://github.com/kaktusztea/km100/blob/master/md/061_02_kabulat_ep.md#-p%C3%A9lda-k%C3%A1bulat-%C3%A9p-alkalmaz%C3%A1s%C3%A1ra)

<br />

---
## S4 kategóriás fájdalomtűrés - Harci láz ad bónuszt?

- [S4 kategória sebesülés](https://github.com/kaktusztea/km100/blob/master/md/061_03_sebesules.md#s4-kateg%C3%B3ri%C3%A1s-f%C3%A1jdalomt%C5%B1r%C3%A9s)
- [TODO wiki: Harci láz](https://github.com/kaktusztea/km100/wiki/TODO.ISSUE.fortelyok#harci-l%C3%A1z)

<br />

---
## Kezdeményezés

→ Most akkor vonjuk be a harci dominanciát, vagy csak a "ki üt előbb"-et jelentse?
→ A [Terelés](https://github.com/kaktusztea/km100/blob/master/md/066_05_altalanos_manoverek.md#terel%C3%A9s) Manőver miatt fontos

<br />

---
## Fegyverek forgatási módja

Szűnjön meg teljesen a fegyvereknél a "**Forgatási mód**" (egykezes, kétkezes)? 

Végülis már nem kell semmire. (talán ahhoz, hogy lehet -e pajzzsal együtt használni)

Fegyvereknek a Harc doksiban is külön oszlop: harcmodor (hogy szinkronban legyen a karakteralkotó táblázatával)

→ Forgatási mód pedig megszűnik..?

<br />

---
## 00-ás dobás

Ellenfél vért SFÉ nem számít. De mi van ezekkel?
- Aranyharang
- Elemi Erő aura (már be van írva, nem...?)

<br />

---
## Nem harci sebződések

[Éles anyag](https://github.com/kaktusztea/km100/blob/master/md/064_02_08_sebzodes_hatasa.md#zuhan%C3%A1s-meg%C3%A9g%C3%A9s-z%C3%BAz%C3%B3d%C3%A1s-var%C3%A1zslatok-sebz%C3%A9se)

Természetesen nem csak fegyverek okozhatnak sérülést, hanem egy mágikus tűzgolyó, zuhanás a tetőről, stb. A mágikus hatások sebzéseit a [Mágia](https://github.com/kaktusztea/km100/blob/master/md/090_magiarendszer.md) fejezetben tárgyaljuk, bővebben lásd ott.

Zuhanás, zúzódás, egyéb fizikai sérülések esetén a KM meghatároz egy sebzés értéket ugyanúgy, akár egy fegyver esetében. Pl. `K20+5`. Az **SFÉ** ilyen esetekben legtöbbször nem számít, vagy csak igen mérsékelten. Ha számít, akkor általában a **zúzó SFÉ** értéket használjuk, de KM dönt, mivel ahány eset annyiféle.

Zuhanásnál az Akrobatika képzettség csökkentse a sebzést.

<br />

---
## Példák sebzésre

[Egy harmadik, páncélos példa (páncéldobással!)](https://github.com/kaktusztea/km100/blob/master/md/064_02_07_sebzes.md#p%C3%A9ld%C3%A1k-sebz%C3%A9sre)