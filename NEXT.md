# Következő lépések a fejlesztésben

- Fajok → ingyenes Háttér fortélyokba (karakteralkotás md-ből)
  - Dávid doksi check
    - törpe úszás, futás, gyaloglás sebessége: -2 a Gyorsaságpróbákra (ne % legyen, mint most)
  - fajok lehetséges érzék listája
  - max 1 Érzék fortélyt KELL felvenniük
  - ajánlott képzettségek
    - törpe: Keresés, Építészet
    - ork: Természetjárás
    - elf: Természetjárás, Lovaglás
  - karakteralkotás doksiba: a fajok mostani helyére egy utalást, linket a Háttér fortélyos doksi "Fajok" bekezdésére

- Érzék fortélyok
  - Az 09 Érzékelés/Észlelés doksit is update-elni. Csak Érzékelés képzettségpróba lesz, megszűntek a származtatott Érzékek. Az már rég nem így hívott "Intuíció" Tulajdonságot is átírni "**Érzékenység**"-re.
  - Ultralátás - 3 fokú
  - Infralátás - 2 fokú
    - Márk:
      - _1. fok: valami derengél, de kell észlelés próba a tájékozódáshoz és a harchoz. Ha van Vakharca is, akkor már nem kell észlelés próba a harchoz.
      - _2. fok: lát a sötétben mint a Predátor. A távolság "használhatóságát" továbbra is az észlelés képzettség határozza meg (összefolynak a hőfoltok). Illetve a Sasszem/Elf szem is befolyásolja, ezért látnak az elfek a legtávolabb infrában"
    - Dávid: "Olvasni, tárgyak színét megnézni nem lehet, de normálisan tájékozódni akár épületekben, föld alatt, vaksötét éjszakában igen? Azt látom infrával, hogy meleg-e a leves és hideg-e a sör? Működik egyszerre a normál látással, vagy az elnyomja úgy, ahogy egy hangos, éles hang elnyom egy mély, halk zörejt?
Szabályokra lefordítva: infrával lehet közelharcolni levonás nélkül vaksötétben normál emberek ellen? (szerintem lehessen) Élőholtak, krokodilok, szobahőmérsékletű gólemek ellen mondjuk Harc félhomályban levonásokkal? Célzó/dobófegyverrel lehet az infralátás határáig levonás nélkül lőni? Segít kiszúrni nappal az erdőben elrejtőzött, zöld ruhás haramiákat a testhőjük?"
  - Elfszem - 1 fokú
  - Kutya hallású - 1 fokú
  - Orkszaglású - 1 fokú
  - Föld alatt tájékozódás - 1 fokú (2??)
  - "Szuper tapintás" - ingyenes "háttér" fortély
  - "Szuper ízlelés"  - ingyenes "háttér" fortély


- Aura ötletek SN-ből Aura STUDY-ba

- Dzsenn pszí STUDY-ba (SN-ből)

- Maximum szint: 12 (alacsonyabb nem lehet, mert a mágikus/harci képzettség limit: szint+3)

---

## ISSUE doksik feldolgozása

- szétosztani a TODO és STUDY doksikba
- egy 4. szekció a TODO, ISSUE, STUDY mellé: INPUT (nyers ötletek) (?)

---


Jelenleg épp az odt-ből markdownba konvertálás történik. Az "md" alkönyvtárban gyűlik az új, már konvertált struktúra.

- Itt tartok: 1.3 Fegyverek (Harcrendszer doksiból)

- ❗pancelok_draft.odt  - csekkolni, hogy szinkronban van -e a Harcrendszer doksiban levővel. Ha igen, végleg archiválni, vagy törölni.❗

---

## Merre tovább a képzettségrendszer struktúrálással?

- ❗Az egyes képzettséget md oldalát kidolgozni egyenként.❗

Ezeket meg kéne írni, de van -e értelmük egyáltalán?

022_01_harci_kepzettsegek_intro.md
...


> 1. Maradjon, ahogy van

> 2. Szétvágni kategória-csoportok szerint (világi, harci, stb) és külön alkönyvtárba tenni őket.

A közös kepzettseglista.md file-t is szétvágni?

- Egybenhagyni előny: Azért jó egyben látni, nem kell (?) keresgélni annyit
- Szétvágva előny: könnyebben kezelhető

A 2. esetben használnánk ezeket az intró doksikat:

022_01_harci_kepzettsegek_intro.md, stb.

---

## Fortélyok
- Kevesebb kategória (vagy több kategória egy doksiban)?
  - Karmák, Háttér fortélyok
  - Általános, Alvilági, Fizikai fortélyok (legyen csak mint "Általános"?)
  - Harci fortélyok, Íjász/hajítás fortélyok, Lovas fortélyok
  - Mágikus fortélyok
  - Titkos fortélyok
- migrálni a fortély doksit md formátumba (folyamatban)
- [fortély tápkategóriák (Bálint, Márk)](https://github.com/kaktusztea/km100/tree/master/archive/odt.dok/03_km100_fortelyok/tap_kategorizalas) befejezése, a két doksi kimenetétből egy táp-listát csinálni a fejlesztői wiki alá
  - Az odt doksiban egy csomó már meg van jelölve színkóddal (sorok, oszlopok). Zöld, ami OK (asszem). Ezt használni, folytatni!

---

## Konvertálás utáni fontos lépések

- A 🗡️ karakterrel jelölt elemek általában linkek lehetnek az adott harci helyzetre, taktikára, manőverre, fortélyra. Megcsinálni ezeket a linkeket.

---

# Jövőbeli (eltolt) feature

A másik vonal a yaml és json formátumban való tárolás: képzettségek, fortélyok, fegyverek, karaktersablon (csak nem kalkulált értékek).
Felhasználásuk:
1. Dinamikus markdown generálás a yaml sablonokból (képzettségek, fortélyok) commit hook-ként localban, vagy manuálisan futtatva.
2. Flask+Jinja alapú karakteralkotó felület, kalkulált értékekkel együtt exportálható karakterlap formátum.

- Itt tartok: Megvan a fortely.yaml skeleton és a template is, valamint a Jinja konvertáló python script is.\
Működik a Fortélyok yaml-be konvertálása és generálása, csak nagyon lassú az egyes yaml alapú fortély file-ok elkészítése, folyton sémát is kell módosítani.\
Jelenleg ennél a fortélynál tartok: `Forgószél támadás`.