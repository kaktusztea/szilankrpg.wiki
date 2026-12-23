## Fegyver értékek

[Hangolás](ADR.fegyver.extrak.balanszolas)

<br />

---
## Fegyverek új adatlapja

```
Kard, dzsenn szablya
  TÉ: 4;  VÉ: 4;  SP: +6
  Sebesség: 8
  Hossz: 3
  Átütés: 0
  Erőlimit: 99
  Aktorok:
    vágóél-íves-átlagos
  Sebzésjelleg: vágó-íves
  Sebzéstípus: elsődleges
  Forgatás: egykezes
  Felszerelés pont: 0
  Extrák:
    Páncéltalant jobban sebez
  Megjegyzés: -
```
---
## Másik fegyvert ismerni kell egyes fegyver-extráknak

Ez gond. Manőveres extrák nem érintik ezt.

- Láncos: pajzs VÉ felezés
- Pajzs megkerülése
- Hárítás csak rövid fegyver ellen
- Pocsék védekező (páncélos ellen) ???

#### Modellek

Pl: ne pajzs VÉ felezés legyen hanem bónusz TÉ az extra aktiválásnál
- fegyver beállítás gomb? Villanykörte
- Ellenfél fegyver beállítás? A 3 méretű pajzs miatt ez macera
  - nagy pajzs ellen: +5 TÉ ??
  - közepes pajzs ellen: +3 TÉ ??

#### webapp pajzs VÉ érték / rongálódás állítása

- Kapcsolódik: Pajzsrongáló fegyver-extra
- webapp: a pajzs "rongálódás" / "amortizáció" modellezése -- mint a páncél rongálódás

<br />

---
## Másfélkezes, Kétkezes fegyver 1 kézzel

- webapp implementáció
- harci helyzet: Kéz, bénult -- esetén auto aktív

<br />

---
## "Beakad" fegyver-extra

Pajzsbénítást is okozzon?

<br />

---
## Egyszerűsítés: Harci taktikák

 grouping
 - aktív
 - inaktív grouping

Most 14 taktika van, mindegyiknek saját listája arról, mivel kombinálható. Helyette két hely lenne: egy eltolás (pl. Támadó, Védő) és egy mód (pl. 1 támadás, Érintő), mellettük a Roham, a Teljes Védekezés és a Fárasztás csak magában választható. A mostani listák nagyjából 90%-ban ugyanezt adják ki.

Bálint: megfontolni

A Szilánk RPG rendszerében jelenleg 14 különálló harci taktika szerepel, és a szabálykönyv minden egyes taktikánál külön, egyedi listában rögzíti az azzal engedélyezett (✅) és tiltott (❌) egyéb taktikákat [230–245]. Emellett érvényben van egy általános ökölszabály is, miszerint a Védő Érték (VÉ) semmilyen kombinációval nem tolható el jobban, mint **`-12/+12`**.

A harc közbeni gyorsabb döntéshozatal és a szabályok átláthatósága érdekében az egyedi tiltólisták helyett az alábbi **három jól működő egyszerűsítési modell** egyikét érdemes alkalmazni:

Gem javaslata:

#### 1. Kategóriaalapú egyszerűsítés (Ajánlott)

Az egyedi ✅/❌ listák magukra a taktikák tulajdonságaira épülnek, így a taktikákat **4 fő kategóriába** sorolva egyetlen univerzális szabállyal kiváltható az összes tiltólista:

1. **Kizárólagos (Extrém) taktikák (költség: teljes kör):** _Roham, Öngyilkos roham, Teljes Védekezés, Fárasztó taktika_.
2. **Attitűd / Irány taktikák:** _Támadó taktika, Védő taktika, Kiváró taktika, Tettetés_.
3. **Ritmus / Ütem taktikák:** _1 támadás taktika, Plusz támadás taktika, Kezdeményező taktika_.
4. **Technikai módosítók:** _Támadás erőből, Érintő taktika, Visszafogott taktika_.

**Egyszerűsített alapszabály:**

- **Ha Kizárólagos taktikát választasz**, más taktika nem használható abban a körben.
- **Minden más esetben:** Körönként legfeljebb **1 Attitűd + 1 Ritmus vagy Technikai taktika** kombinálható (például _Támadó + Plusz támadás_ vagy _Védő + 1 támadás_).

#### 2. Slot-rendszer (Taktikai keret)

Minden karakter a kör elején (a Kezdeményezés bejelentése előtt) [228–229] **2 Taktikai Slot-tal** rendelkezik:

- **Sima / Módosító taktika:** 1 Slotba kerül (pl. _Támadó, Védő, Támadás erőből, 1 támadás_).
- **Nehéz / Összetett taktika:** 2 Slotba kerül (pl. _Roham, Öngyilkos roham, Teljes Védekezés, Fárasztó taktika_).

**Szabály:** Egy körben maximum 2 Slot használható fel, azzal a megkötéssel, hogy ellentétes irányú taktikák (például a _Támadó_ és a _Védő_) nem választhatók egyszerre.

#### 3. VÉ-korlátra épülő tiszta logika

Megtartjuk a szabálykönyv meglévő **`-12/+12`-es VÉ eltolási korlátját**, mint egyetlen matematikai korlátot, és mindössze egyetlen általános elvet vezetünk be:

- **Logikai ellentmondás tilalma:** Nem kombinálható két olyan taktika, amely egymással ellentétes szándékot fejez ki (pl. _Támadó vs. Védő_, vagy _Roham vs. Teljes Védekezés_).
- Minden más kombináció engedélyezett, amennyiben az eredő VÉ módosítás nem lépi át a `-12/+12`-es határt.

<br />

---
## Egyszerűsítés: Kizáró listák

A helyzetenkénti "Kizárja" listák helyére egyetlen elv kerülhet: egyszerre csak egy harcpozíció lehet aktív (lovas, földön fekve, belharc stb.).

<br />

---
## Vajákos-készítmény-generátor

Pilot STUDY: Vajákos-készítmény-generátor: [STUDY.vajakos.keszitmeny.generator](STUDY.vajakos.keszitmeny.generator)

❓Kérdés: Legyen ez egy közös vajákos-alkímia-készítmény generátor❓
- Vannak készítmények, amikbe mindkettő kellhet
- Talán egyszerű, mint 2 külön generátor

<br />

---
## Alkimista készítmény generátor

Kitalálni. A Vajákos-készítmény-generátor mintájára.

<br />

---
## Egyszerűsítések

Nézd át fejezetenként: milyen túlbonyolító kivételszabályok vannak, amik törölhetőek lennének?
Apróságokra gondolok, nem koncepcionális dolgokra.

<br />

---
## [Feature tesztek](feature.teszt)

Elvégezni.

<br />

---
## Méreglista

Létrehozni konkrét mérgeket.

Kapcsolódik: [Méreggenerátor](LATER#méreggenerátor-39) (LATER), preset mérgek: `md/148_peldamergek.md`.

---
