# Következő lépések a fejlesztésben

<br />

---
## Gyors újratöltés

- `1.fok`: Teljes Mozgásodat felhasználod a körben újratöltésre, így minden körben lőhetsz
- `2.fok`: mint most az 1.fok, mozoghatsz is

<br />

---
## \[Edge case\] Pajzs + [Kétkezesség](https://github.com/kaktusztea/szilankrpg/blob/master/md/fortelyok.harci/ketkezesseg.md) fortély bónusza

Egyik kézben fegyver, a másikban pajzs.

A Kétkezesség ne adjon ebben a helyzetben Harckeret `+1` bónuszt!

✅ Agóra: Ne.

<br />

---
## Pajzs vs Harckeret vs MGT számítása

Ugye az `MGT` lejön `1:1` a Harckeret-ből.

Jelenleg a pajzs a Felszerelés `MGT` értékén keresztül érvényesül. Jó ez így?

✅ Agóra: Jó ez így.

<br />

---
## \[Edge case\] Nyílpuskával lövés után (ez Akció) rögtön kardot húznál

Ezt megteheted még abban a körben?

Ha igen, akkor...

- `A.)` rögtön megteszed és semmi hátrány nem ér, már karddal kezedben várhatod a támadásokat ugyanebben a körben
- `B.)` ha a következő támadás pont ellened megy, akkor még kelljen fegyverrántást kell dobnod?

✅ Agóra:

Harcmodor képzettségpróba `12` Célszámra:

```
Tőr méretű:
  nincs KÉ dobás módosító

Kard méretű:
  Hátrány-1 KÉ dobásra

Csatabárd méretű:
  Hátrány-2 KÉ dobásra
```

- Fegyverrántás fokai ezt shift-eli a fortélynál leírtaknak megfelelten.

<br />

---
## Lándzsa pajzzsal

Legyen(ek) új speciális fegyver(ek), mert két kézzel jobb a lándzsa harcértéke.

Plusz vissza kéne fogni, hogy a "Lándzsa + Nagy pajzs" kombó ne legyen mindent verő. Esetleg pont a Felszerelés MGT-vel tartsuk kordában valahogy? Nagy pajzsot szekéren lehet csak szállítani.

- Lándzsa két kézzel: legjobb harértékek

✅ Agóra:
- Új fegyver: "Lándzsa + kis pajzs": alacsonyabb harcérték és SP  (de ugye a pajzs VÉ-t ad)
- Új fegyver: "Lándzsa + közepes pajzs": még alacsonyabb harcérték és SP
- Új fegyver: "Lándzsa + nagy pajzs": legalacsonyabb harcérték és SP  ÉS a nagy pajzs logisztika

<br />

---
## Vértek hatása Felszerelésre - raw

- A könnyűvért: `1` Felszerelés pont ??
- Merevvért: `2` Felszerelés pont ??

```
MGT/10 = 1 Felszerelés pont
```

<br />

----
## Vért SFÉ újragondolása

### MODELL-X: `1 db` vért SFÉ lenne

A Fegyvereknek (!) lenne előny/hátrány sebzésük:

```
+3 E1 szúró  (Előny-1) - de ez interferál a jó TÉ dobás miatt kapott Előnnyel
+3 vágó
```

Vagy

```
+3 E1 Lemez ellen
+3 lànc ellen
```

 Vagy

```
3 fele Sp
 +5 poszto, bőr ellen
 +3 lanc ellen
 +1 merev ellen
```

<br />

---
## Teszt harc (Max HM / Unlimited HM)

- `1.` karakter: "Hegy" fortélyokkal
- `2.` karakter: "Hegy" unlimited Max HM-mel, minden arra pakol, nem vesz fel fortélyokat

<br />

---
## Harci jártasság felmérése

Nehézségek csökkenő sorrendben. Kitalálni a konkrét Célszámokat.
`1.` Legnehezebb: harc előtt
`2.` Alacsonyabb: `1` kör harc után
`3.` Még alacsonyabb `2` kör harc után

[Harcmodor](https://github.com/kaktusztea/szilankrpg/blob/master/md/kepzettsegek.primer.harci/harcmodor.md) képzettségpróba kell hozzá. (Legmagasabb Harcmodorod + Érzékenység) értékkel dobsz.

Mit tudhatok meg:
- Mennyire képzett a másik?
- Jobb/gyengébb nálam?
- Ki a gyenge láncszem a másik csapatban?
- Sebesült -e a másik?
- adott fegyverben járatos -e (neked is járatosnak kell lenned benne)
- fortélyok meglétének felmérésére is vonatkozik (van -e Pajzshasználat fortélya, ha van, mekkora?)

Hova kell beírni:
- Új **Szituációt** csinálni belőle.
- Harcmodor képzettség alatt behivatkozni címmel az új Szituációt

<br />

---
## Tettetés - új Harci Taktika

- Próba: Harcmodor képzettségpróba kell hozzá.  (Aktuális Harcmodorod + Ügyesség) értékkel dobsz
- Hatás:
  - Alacsonyabb harcértékekkel harcolsz, mint a valós, hogy átverd ellenfeled
  - Megadod, mennyivel legyen alacsonyabb TÉ/VÉ értéked.
  - TÉ/VÉ értéke együtt csökkenthető `5`-ös lépésekkel.
  - Kevesebbet támadsz

Hova kell beírni:
- Új Harci Taktikát csinálni belőle.
- Harcmodor képzettség alatt behivatkozni címmel az új Taktikát

<br />

---
## 069_03_MGT

Átnevezni: Vért/páncél MGT. Az összefoglaló MGT oldal legyen a toplevel - ne pedig ez.

---
## Fogalmak egységesítése

"Pengeméret-különbség" és "Fegyverméret-különbség" fogalmak mind használva vannak. Egységesíteni.

<br />

---
## Célszám és Nehézség 🕓

Várakozás Agórára.

<br />

---
## Szöveggondozás és "Nyesegetés"

Next: [Harc alakzatban](https://github.com/kaktusztea/szilankrpg/blob/master/md/065_03_harc_alakzatban.md)

- Átolvasni a kész fejezeteket: fogalmazás, helyesírás, tördelés, formázás.
- Alaprendszer általános átnézése.
- Túlbonyolított részek összegyűjtése: mi blokkolja a gördülékenységet, a játék sebességét? Ami blokkol, azt egyszerűsítéseni.

<br />

---
## Főoldal átrendezése 🕓

Tradíciókat (5. fejezet) a Mágia alá áttenni?

Még ne, várjuk meg a Slan és Fejvadász Tradíciók sorsát.

---
## [Lopás/kirablás szituáció](https://github.com/kaktusztea/szilankrpg/blob/master/md/szituaciok/lopas_kirablas.md)

Ellenpróbássá alakítani.

A Lopás képzettség leírásánál levő "Próba" szekciót is ellenpróbássá alakítani.

Van olyan próba egyáltalán, amikor nem ellenpróbás a szitu? Szerintem nincs.

<br />

---
## json data

Nincsenek már követelmények, lehet egyszerűsíteni!

<br />

---
## [Karakteralkotó ods](TODO.karakteralkoto.ods)

Implementálni a csinálható részeket.