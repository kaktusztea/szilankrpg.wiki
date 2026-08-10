# Következő lépések a fejlesztésben

<br />

---
## [Egyszerűsítő javaslatok](NEXT.egyszerusitesek)

Átnézni őket.

<br />

---
## [Lövéskitérés](https://github.com/kaktusztea/szilankrpg/blob/master/md/073_tavharci_taktikak.md)

Bejöjjön a 6-os Nehézség is? Sok helyen az már hatótávon túlnyúlna, de nem baj, mert a hatótáv nem egységes.

<br />

---
## "Mozgó cél mestere fegyverrel/mágiához" fortély

- Átnevezni, mert nem értelmes a neve
- ugyanez a "... fegyverrel" fortélynál is

<br />

---
## Alapeset to Harci helyzet

- Hol vannak még Alapesetek?
- Használjuk az Előny-Hátrány rendszert, ahol lehet!!!

### I. Spec. "távharci helyzetek" -- apró részei a távharcnak
Távharc fülön jelenhetne meg a hatás, Aktív fülön nem kell

#### Fortély: Mozgó cél mestere fegyverrel

- Átnevez: Szorzó mozgás fegyverrel
- Kiszámíthatatlan célpont: 4x Szorzó. Harcoló célpont: 5x Szorzó.

#### Fortély: Mozgó cél mestere mágiához

- ⭕Átnevez: Szorzó mozgás mágiával
- Kiszámíthatatlan Szorzó: 4x. Harcoló Szorzó: 5x.

#### Fortély: Lövés futás közben

- ⭕Átnevez: Távszorzó futás fejlesztése
- Lassú futás közben +2x Szorzó büntetés a célpont VÉ kiszámításánál.

### II. Státuszok

#### Státusz: Érzékvesztés - Látás (x)

Fortély: "Infralátás"

#### Státusz: Víz alatt

Ez nem biztos, hogy kéne!!

Fortély: Gyöngyhalász   (átnevez: "Víz alatt fejlesztése")

#### Fortély: Úszás

Ez nem biztos, hogy kéne!! Nem kell neki Státusz

<br />

---
## Tápolós fortélyok

### Általános fortély lista, amik tápolnak

- harci taktikát
- harci helyzetet
- manővert

\1. Hany db van/legyen?

\2. Legyen még plusz?? Sok legyen?
- Taktika fejlesztő fortélyok
- Harci helyzet fejlesztő fortélyok
- Manőver fejlesztő fortélyok

### Példa

-  "Fárasztás taktika fejlesztése" → új fortély
-  (VÉ csökk: 2 helyett 3 / kör)

### Files

```
md/fortelyok.harci/taktikak.fejlesztese/
harci.helyzetek.fejlesztett
```

<br />

---
## Szituációk

Az alábbi helyzetekben a bónuszokat írjuk össze előbb és AZOKRA illesszük a harci helyzeteket

<br />

### I. Érzékelhetetlen támadó   vs   nappali fényben harcoló

```
Orvtámadás   vs   alap
```

<br />

### II. Vakharc

```
1. Vakharc harci helyzet    vs  ugyanilyen körülmények
                             Tehát a másiknak is félhomány van.

2. Vakharc félhomályban   vs   Vakharc félhomályban

Hallás: nem számít direktben, CSAK ha mellette
  még Orvtámadás harci helyzetet is akar az egyik fél.

3. Orvtámadás sötétben:
  a sötét a Lopakodás/Rejtőzés vs Észlelésben ad bónuszt
```

<br />

### III. Láthatatlan harcoló  vs. nappali fényben harcoló

```
Láthatatlan - teljesen    vs    alap
```

### IV. Láthatatlan harcoló   vs.  Sötét

Spec eset, bónuszok megszűnnek.

---
## Fegyverrántás váratlanul - harci helyzet

- kiszerkeszteni Szituációba, amit lehet
- a harci helyzet maradjon szikár

<br />

---
## Táp

- Nagy pajzs mint elsődleges fegyver
- Belharci helyzet
- Belharcos - 2.fok (fortély)

Belharc max kis pajzzsal lehet?

<br />

---
## Alakzatharc

- Hányadik fok a max? 2?
- yaml fájlban a Fokok leírása, mik a különbségek.

<br />

---
## Segédlet pdf

Új Harci helyzeteket is betenni.

<br />

---
## Lopakodás/rejtőzés módosítók

Ne Nehézséget módosítsanak, hanem bónuszt, MERT ellenpróbás!

<br />

---
## Webapp

Stressz teszt, karakter kreálás, értékek ellenőrzése.

<br />

---
## Fortélyok, amik Manővereket tápolnak

Eddig csak ennyi van, lehetne még. Egységesíteni a bónuszokat.

```
  Harci akrobatika
    kibontakozás manőver
      1.fok: +1
      2.fok: +3

  Harci anatómia
    leütés_hátulról manőver
      1.fok: +2
      2.fok: +4
      3.fok: +6
    precíz_támadás manőver
      1.fok: +2
      2.fok: +4
      3.fok: +6
```

Ha ezeket megtartjuk, akkor a Webapp alatt: Fortélyok hatása manőverre
  - a manőverek csak hatástext-ben vannak! Bevezetni őket a manőver bónusz rendszerbe
  - Manőver hatás bevezetése: FORTÉLY--> Manőver bónusz, HA az adott manőver van kiválasztva!
- de lehet h eleg az info sor

<br />

---
## Természetes páncél fortély SFÉ értékei

WORK portálon van róla valami?

Valami olyan volt, hogy egyszerre nem lehet természetes páncél + páncél mint tárgy az Idea/Aura valami miatt.

<br />

---
## Harci helyzetek és taktikák

Végigmenni rajtuk, hogy melyik milyen másikkal kombinálható, kizáró kapcsolatok.
- harci helyzettel
- harci taktikával

<br />

---
## Üldözés modell (szituáció)

- Gyorsaság ellenpróba (Sprint fortély extrát ad)
- Távolság: 1 db szám. Minél távolabb vagy, annál nagyobb.
  - Ha megnyersz egy ellenpróbát, akkor csökken 1-gyel
  - Ha elvesztesz egy ellenpróbát, akkor nő 1-gyel
  - Ha 0-ra csökkented, akkor utolérted.

A szám nem mindig publikus. Nagy távolságú üldözéseknél pl. a KM nem mondja meg. Olyankor ráadásul más ismeretekre dobathat próbákat.

<br />

---
## Szöveggondozás és "Nyesegetés"

Next: [Távolsági fegyverek](https://github.com/kaktusztea/szilankrpg/blob/master/md/078_tavharc_fegyverek.md) - Hatótáv

- Átolvasni a kész fejezeteket: fogalmazás, helyesírás, tördelés, formázás.
- Alaprendszer általános átnézése.
- Túlbonyolított részek összegyűjtése: mi blokkolja a gördülékenységet, a játék sebességét? Ami blokkol, azt egyszerűsítéseni.

<br />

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

Fegyver sorok magasságát lehet ezért 2 sornyira emelni.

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
