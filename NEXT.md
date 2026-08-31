# Következő lépések a fejlesztésben

<br />

---
## Harci akrobatika fortély

- Átsiklas manőver táp - nem kell
- Kibontakozás manőver - nem kell

<br />

---
## Új: Nyúlcipő fortély (2)

- Átsiklas manőver: +2/4
- Kibontakozás manőver: +2/4

<br />

---
## Harci anatómia fortély

- ne 3, csak 2 bónuszt adjon
- Leütés hátulról: az Orgyilkos fortély alá mehetne

<br />

---
## Alapesetek: 4 szekcióra bontani őket

- Harci: Harc fülre
- Távharci: Távharci fülre
- Mágia: Misztikus fül
- Nem harci: Aktív fül

Jelölések
- Ami legalább 1.fokú, annak lila keret
- Ami auto számítva van, annak zöld keret

<br />

---
## Szerepjátékos módosító


```
-3, +3, +6
```

A `-6` kiesik, mert alázó a játékosnak, hogy béna volt, meg ha nem akarja kijátszani, akkor ne okozzon auto balszerencsét.

Webappon is átvezetni.

<br />

----
## Képzettségpróba mentődobás

Olyan rontás után,

Vállalásba beforgatható X Tulajdonság

### Mászás képzettség

Erő bevetése mechanika most kivétel szabály.

Vállalás módosítón keresztül lehessen bevetni az Erőt?
- Erő-nyi Vállalás pont-rontás semlegesítődik.
- A jeleneten belül el is fogy.

Pl: rontott mászás, mentés próba jön (új dobás)
- Erő: `+2`
- `-3` a rontás miatt
- Vállalás: `+3` —- `1,2,3` lenne a végzetes hiba, de beveted a `+2` Erőt, így csak `1` esetén van végzetes hiba.
- Ha ezt is elrontja, akkor már nem tud plusz Erőt bevetni.

<br />

---
## Manőverek letiltása

- ha hiányzik követelmény. Például Lovas manőverek VAGY
- mindig meg lehet probalni, de fortellyal
  - nincs levonas vagy
  - van bonusz

<br />

---
## Manőver tápoló fortélyok

- 2 db manővert tápoljon mind
- 1.fok: +2, 2.fok: +4

<br />

---
## Fortély Alapeset to Harci helyzet

- Hol vannak még Alapesetek?
- Használjuk az Előny-Hátrány rendszert, ahol lehet!!!

Harci szekér - ez nem harci helyzet... vagy mégis?

<br />

### ⚜️ Spec. "távharci helyzetek" -- apró részei a távharcnak
Távharc fülön jelenhetne meg a hatás, Aktív fülön nem kell

#### Fortély: Mozgó cél könnyítése (fegyveres)

- Kiszámíthatatlan célpont: 4x Szorzó. Harcoló célpont: 5x Szorzó.

#### Fortély: Mozgó cél könnyítése (mágia)

- Kiszámíthatatlan Szorzó: 4x. Harcoló Szorzó: 5x.

#### Fortély: Lövés futás közben

- ⭕Átnevez: Távszorzó futás fejlesztése
- Lassú futás közben +2x Szorzó büntetés a célpont VÉ kiszámításánál.

<br />

### ⚜️ Státuszok

#### Státusz: Érzékvesztés - Látás (x)

Fortély: "Infralátás"

#### Státusz: Víz alatt

Ez nem biztos, hogy kéne!!

Fortély: Gyöngyhalász   (átnevez: "Víz alatt fejlesztése")

#### Fortély: Úszás

Ez nem biztos, hogy kéne!! Nem kell neki Státusz

#### 🟡Függőség

  - minden Alapeset megszűnjön és Státusz / Harci helyzet legyen?
  - amint ez eldőlt...

  alkalmazni a lentieket:

  - BUG: Márk karakterénél nem jelennek meg a Fortély bónuszok Aktív fülön
  - "Mozgó cél mestere mágiához": ne legyen Alapeset, hogy ne jelenjen meg ott
__
- "emlékeztető" mező majd eltávolítható a fortélyok yaml entry-kből, ha megszűnik a Hatás pool
- Harci anatómia: csökkenti a Visszafogott Taktika TÉ büntetését -- ez még nem aktív, csak narratív.
  Először megvizsgálni, hogy
  - van-e hatás-mechanizmus implemetálva a taktikákra
  - ha igen, akkor melyik taktikákra -- CSAK a Visszafogott Taktikára?
- Harci helyzetek picker: lila keret a "fejleszett" fortélyoknak


<br /><br />

---
## [Fegyvergenerátor](STUDY.fegyvergenerator)

- [STUDY.fegyvergenerator.2](STUDY.fegyvergenerator.2)
- [STUDY.fegyvergenerator_aktor_sp](STUDY.fegyvergenerator_aktor_sp)

<br />

---
## Lőfegyverek harcértékei

Fúvócső hova tartozik? Átnézni a táblázatot.

<br />


---
## Szöveggondozás és "Nyesegetés"

Next: [Távolsági fegyverek](https://github.com/kaktusztea/szilankrpg/blob/master/md/078_tavharc_fegyverek.md) - Hatótáv

- Átolvasni a kész fejezeteket: fogalmazás, helyesírás, tördelés, formázás.
- Alaprendszer általános átnézése.
- Túlbonyolított részek összegyűjtése: mi blokkolja a gördülékenységet, a játék sebességét? Ami blokkol, azt egyszerűsítéseni.

<br />

---
## Fegyverek 🕓

- Karakteralkotóban külön fülre tegyük a generátort
- Fogalmi átnevezés lesz: "Pengeméret" helyett: Fegyverhossz: `X`
- Különleges fegyver (KF)
  - megszűnnek. Igazából magas Ideájú (nagyon jó minőségű) fegyverek
  - Slan, Fejvadász, Amund és Dzsenn KF jelölők eltávolítása a [Kardvívó fegyverek](https://github.com/kaktusztea/szilankrpg/blob/master/md/068_03_kardvivo_fegyverek.md) oldalon. A3, D6, stb.
- Végső fegyver adatlapon: aktor mapping: egyszerűsített név

```
- vágóél-egyenes-rövid → vágó(1)
- vágóél-íves-átlagos  → vágó(2)
- lándzsahegy-tőrhossz → szúró(1)
```

---
## Jobban struktúrálni fegyver Megjegyzéseket 🕓

- Doksiban
- Karakteralkotóban (2 sorra formázni)
- Ha döntünk, hogy az SFÉ modellt átalakítjuk (vagy nem), akkor foglalkozzunk ezzel 🕓

<br />

---
## Fegyver megjegyzések a Harc fülre is 🕓

Katt a fegyver nevén.

Ha döntünk, hogy az SFÉ modellt átalakítjuk (vagy nem), akkor foglalkozzunk ezzel 🕓

<br />

---
## Bestiarium Hungaricum könyv

- varázslatok készítése
- bestiák készítése

<br />

---
## [Karakteralkotó ods](TODO.karakteralkoto.ods)

Implementálni a csinálható részeket.
