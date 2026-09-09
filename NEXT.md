# Következő lépések a fejlesztésben

<br />

## Viszafogott taktika (egyszerűsítés)

```
TÉ:-10   →  Hátrány-2 Sebzés dobásra
```

Kapcsolódó, új fortély:
- Tasli ??
- Taktikafejlesztés: Visszafogott

```
TÉ levonás nélkül minimum sebzés
(Dobás sincs)
```

<br />

---
## Manőver tápoló fortélyok

`1` vagy `2 db` manővert tápoljon (manőver erejétől függ). Fortély nevek:

- Manőverfókusz: foo (1 db)
- Dupla manőverfókusz: bar (2 db)

VAGY

"Manőverfókusz: Belharcba kerülés + Belharcból kibontakozás"

```
Bónusz: +2 Ellenpróbára
```

<br />

| Fortély        | Manőver(ek)                                 | darab manőver | Nehézség | Hatás  | Miért                 |
| -------------- | ------------------------------------------- | ------------- | -------- | ------ | --------------------- |
| Nyúlcipő       | Átsiklás + Kibontakozás                     | 2             | 6 / 5    | C      | menekülés, nem döntő  |
| ??Visszamozgás | Felállás földről + Áttörés                  | 2             | 6 / 5    | C      | mozgás-utility        |
| Belharcmozgás  | Belharcba kerülés + Belharcból kibontakozás | 2             | 9 / 5    | B      | magas belépő fékez    |
| Helyezkedések  | Mögékerülés + Terelés                       | 2             | 4-8 / 8  | B      | pozíció, sebzésmentes |
| Fegyvertörés   | Fegyvertörés                                | 1             | 12       | A (S?) | magas hatás, magas N  |
| Gáncs          | "Lábsöprés / Felöklelés" (vagy az új neve)  | 1             | 8        | A      | erős földre-vivő      |
| Pajzsrongálás  | Pajzsrongálás                               | 1             | 6        | B      | tartós, niche         |

<br />


---
## Manővereket módosító fortélyok

Márk-féle "Mesterfegyver-kapcsolódó fortélyok" legyenek?


Ez a RÉGI állapot:
```
Harci akrobatika
    Átsiklás manőver
      1.fok: +1
      2.fok: +2
      3.fok: +3    
    Kibontakozás manőver
      1.fok: +1
      2.fok: +2
      3.fok: +3

Harci anatómia
    Leütés_hátulról manőver
      1.fok: +2
      2.fok: +4
      3.fok: +6
    Precíz_támadás manőver
      1.fok: +2
      2.fok: +4
      3.fok: +6
    Visszafogott taktika
      1.fok: TÉ büntetést enyhít: 3
      2.fok: TÉ büntetést enyhít: 6
      3.fok: TÉ büntetést enyhít: 9
    
Lefegyverzés mestere (2)
    Lefegyverzés / Fegyvertörés manőver
      1.fok: +2
      1.fok: +4 
```

```
Léglovas harc (3)
  - Léglovas Manővereket végezhetsz.

Lovas harc (3)
  - Lovas Manővereket végezhetsz.

Mesterfegyver
  - Bizonyos manőverek végbevitelének követelménye
    lehet ennek a fortélynak valamely foka

Pajzshasználat
  - Tanulhatsz pajzsos manőver ismereteket
```

<br />

---
## Fortélyok felosztása

Ezen a felosztáson gondolkozom:

**Manőverfókusz: Szike (1 fok)**            (Ez az ex Harci anatómia fortély, 2. és 3. fok törölve)
  - csak `1 fokú`. Ez nem baj, túl durva lett volna a 2. és 3. fok bónuszai
  - Manőver bónusz: Leütés hátulról: +2   (marad itt)
  - Manőver bónusz: Precíz támadás: +2

  - Kínokozás fortély hatását is átírni!!!

  - a `3.fok` bónuszai NE vesszenek el!  -- ezeket betehetjük a "Precíz támadás" alá módosítóként
    - Ismer olyan kényes pontokat, amelyekkel béníthat, görcsöt vagy kábulatot okozhat, és az ilyen technikával okozott ugyanilyen hatásokat szüntethet meg.
    - Szemgolyót szedhet ki harc közben: Sikeres Precíz támadás Manőver (**Nehézség** alacsonyabb:`10`) Puszta kézzel

Foglyulejtő fortély (1)
  - Visszafogott Taktika: minden levonást nulláz
  - Átnézni pontosabban a taktikát

<br />

---
## Szerepjátékos módosító

```
-3, +3, +6
```

A `-6` kiesik, mert alázó a játékosnak, hogy béna volt, meg ha nem akarja kijátszani, akkor ne okozzon auto balszerencsét.

Szabályrendszeren, Webappon is átvezetni.

<br />

---
## Csonkolás manőver

Igazából a **Precíz támadás** manőver egy speciális esete? Érdemes lenne összevonni őket?

<br />

---
## [Fegyvergenerátor](STUDY.fegyvergenerator)

A három oldalt egyesíteni.

- [STUDY.fegyvergenerator.2](STUDY.fegyvergenerator.2)
- [STUDY.fegyvergenerator_aktor_sp](STUDY.fegyvergenerator_aktor_sp)

<br />

---
## Milyen "csapda-fortélyok" vannak még?

Amiket senki nem akarna felvenni.

<br />

---
## Kombó-folyamatok feltérképezése

- Pl. egy manőver kialakít egy helyzetet, amire egy másik bónusz is hozzátesz
- A manőver-tuningoló fortélyok chat-ből lehet továbbmenni
- Keresni túlbonyolított ÉS/VAGY rejtett táp-halmozásokat lehetővé tévő mechanikákat

<br />

----
## Képzettségpróba mentődobás - Agórára is bevinni ha kész

Olyan rontás után, ami végzetes lenne lehet mentődobást tenni.

Kitalálni a mechanikát.
- Most: `-3` büntivel újradobás
- Vállalás (1,2,3) értékébe beforgatható X Tulajdonság. Lásd lenn a Mászás példával. De ezt tegyük általánossá.
- KM mondja meg, hogy melyik tulajdonság. Az alapos pihenésig lecsökken

### Mászás képzettség

Erő bevetése mechanika most kivétel szabály. Ezt tegyük mentődobássá.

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
