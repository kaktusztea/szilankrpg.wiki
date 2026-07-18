# Következő lépések a fejlesztésben

<br />

---
## Teszt

[adr/teszt](adr/teszt)

<br />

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
