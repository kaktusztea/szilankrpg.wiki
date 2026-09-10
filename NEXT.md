# Következő lépések a fejlesztésben

<br />

---
## Manőver tápoló fortélyok

| Fortély         | Manőver(ek)                                 | darab manőver |
| --------------- | ------------------------------------------- | ------------- |
| ?? Gáncs        | "Lábsöprés / Felöklelés" (vagy az új neve)  | 1             |
| ?? Visszamozgás | Felállás földről + Áttörés                  | 2             |

**Manőverfókusz: Szike** (1 fokú)   (Ez az ex Harci anatómia fortély, 2. és 3. fok törölve)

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
## Táp edge case

Ez a kombó nagyon tápos / mindent vivő:
- Nagy pajzs mint elsődleges fegyver (nagyon nagy VÉ)
- Belharci helyzet (csak 0 pengés fegyverek számítanak)
- Belharcos - 2.fok (fortély)

Megoldás esetleg: Belharc max kis pajzzsal lehet...?

<br />

---
## Páncél SFÉ

Hangolni ezeket.

| Vért kategória | Fizikai SFÉ | Energia SFÉ | Típus (Bónuszokhoz)     |
| -------------- | :---------: | :---------: | ----------------------- |
| Posztó / Bunda |      4      |      4      | Lánc alatti, Bőr alatti |
| Fegyverkabát   |      6      |      8      | Lánc alatti, Bőr alatti |
| Bőrpáncél      |      8      |     14      | Lánc alatti             |
| Lánc / Sodrony |     10      |     10      | Fém, lánc               |
| Pikkelyvért    |     15      |     10      | Fém, merev              |
| Lemezpáncél    |     20      |      8      | Fém, merev              |

## [Természetes páncél](https://github.com/kaktusztea/szilankrpg/blob/master/md/fortelyok.harci/termeszetes_pancel.md) fortély

SFÉ értékek beálítása.

Valami olyan volt, hogy egyszerre nem lehet természetes páncél + páncél mint tárgy az Idea/Aura valami miatt.

| Vért kategória  | Fizikai SFÉ | Energia SFÉ | Típus (Bónuszokhoz)     |
| --------------- | :---------: | :---------: | ----------------------- |
| Természetes I   |     ⭕2      |      ⭕      | Lánc alatti, Bőr alatti |
| Természetes II  |     ⭕6      |      ⭕      | Lánc alatti, Bőr alatti |
| Természetes III |     ⭕9      |      ⭕      | Lánc alatti             |

<br />

---
## [Harci láz fortély](https://github.com/kaktusztea/szilankrpg/blob/master/md/kepzettsegek.primer/harci/harci_laz.md)

Bónuszait hangolni.

Új: "Harci taktikák, manőverek tiltottak, kivéve Roham taktika"  -- ez OK?

<br />

---
## [Harci taktikák](https://github.com/kaktusztea/szilankrpg/blob/master/md/065_02_harci_taktikak.md)

A leírásukban megadott kombinálási engedélyek/tiltások jók így?

Balanszolás.

<br />

---
## Általános fortély lista, amik tápolnak

#### 1. Hany db van/legyen?

#### 2. Legyen még plusz??

- Taktika fejlesztő fortélyok
    - Taktikafókusz: Lefegyverzés
    - Taktikafókusz: Nyúlcipő
    - Taktikafókusz: ...
- Manőver fejlesztő fortélyok
    - Manőverfókusz: foo
    - ezek nagyrészt megvannak, még pár hiányzik
- Harci helyzet fejlesztő fortélyok
  - TODO -- lehet, hogy nem is kellenek, csak bonyolítanának
  - lekérdezni, hogy mik vannak jelenleg

<br />

---
## [Fortélyok képzettség követelményei](ADR.fortelyok.es.kepzettsegek.kovetelmenyei)

Átvezetni a döntéseket ott.

<br />

---
## [Fegyvergenerátor](STUDY.fegyvergenerator)

- [v1: unified alap](STUDY.fegyvergenerator)
- [v2: balanced](STUDY.fegyvergenerator_v2_balanced)

__
- [Fegyverlista - fél adag, generated](STUDY.fegyvergenerator_v2_fegyverlista)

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
