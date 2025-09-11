## Tervezésnapló: Faj képességek modellezése
**2025-08-23**

Komment jelölők: 🟡Márk 🟣Freevo 🔵Miki 🔴Attila ⚫Dávid 🟢Bálint

<br />

Hogyan modellezzük a fajok egyedi képességeit, egyedi jellemzőit?

A jelenlegi `MODELL-B` Faj-Háttérbe tette az első 2 kategóriát lefedő lehetőségeket.
A harmadik (misztikus képességek) túl táp volt ehhez, ezért tettük be [Szellemi tradíciók](https://github.com/kaktusztea/szilankrpg/blob/25.33/md/053_00_szellemi_tradiciok.md) alá.

<br />

---
## ⚜️`MODELL-A`: Faj-képzettségek

### Faji képzettség template

- Sima képzettség lenne minden fajhoz: "Faj képzettségek". Például: "Faj: Ember" képzettség.
- A fajokkal kapcsolatos [Szellemi Tradíciók](https://github.com/kaktusztea/szilankrpg/blob/25.33/md/053_00_szellemi_tradiciok.md) ebbe a template-be olvas be (amund, dzsenn).
- Faj Hátterek megmaradnak

Ez a Faj-képzettség minden fajnál egy mágikus [Arkánum](https://github.com/kaktusztea/szilankrpg/blob/25.33/md/107_magikus_szferak_arkanumok.md)-jelleget jelent. Ez az **amundnál** nyilván az Asztrámágiát jelenti, de ez lehet szimbolikusabb is, nem jár feltétlenül varázsképességgel, csak valami fél-misztikus cuccal mondjuk ember esetén.

Három ismeret-kategória van minden fajnál
- `1.` Egyes Tulajdonság határok eltérése a standard `[-5;+5]` tartománytól
- `2.` Egyes spéci Érzék-fortélyok felvehetősége (Infralátás, Ultralátás, Barlangi tájékozódás)
- `3.` Faji  Arkánum (pl. Amund Asztrál). Lehet különféle fajoknak ugyanaz az Arkánumuk, de más képességekkel.
  - ez adja a misztikus képességeket. Például nem kell hozzá varázstradíció hogy psziből (is) használhatja a Mentálmágiát a dzsenn.
  - lehetnek követelményei: pl. pszí dzsennél
  -  gyakorlatilag egy gyengébb mágiaiskola. Minden fajhoz 1 Arkánum van kötve
    - Pl. Amund: gyengébb Amund-Asztrál mágiaiskola
    - Pl. Dzsenn: gyengébb Dzsenn-Mentál mágiaiskola
- `4`. Faji fortély
  - Khál: "Természetes fegyver"
  - Ember: 2 ÉP / óra gyógyulás
- 🟣Freevo: legyenek tiltások is, limitek, nehézségek
  - pl. elf nekromanciát nehezebben tanulja
  - ember mindent ugyanúgy tud
  - kulturális korlátok: x arkánumot nem tanítanak


### Fajok spécijei

Elf
- Könnyűléptű
- Bár elsőre a természet adná magát, de az elfeknek az idővel is sajátos kapcsolata van. A faji arkánumuk lehetne az időmágia.

Ember
- TODO: egy újfajta érzék fortélyokat kitalálni
- adaptív faj, mindent meg tud tanulni
- Nagyon alkalmazkodó faj, gyorsabban gyógyulnak, mint a többiek. A bónusz mértéke a "Faj: Ember" képzettségtől függ?
- gyorsabb gyógyulás
- jobb ellenálló képesség betegségekkel szemben (ez a való világban is kialakult Európában, mert itt volt a legtöbb nagy népsűrűségű és rettenetesen szutykos város)

Törpe
- Természetes anyagok mágiája

Gnómok
- Természetes anyagok mágiája: mozgatás varázsjelek (Jelmágia módszerrel), vagy Teremtés arkánuma (ősibb nép, mint az elfek)

Ork
- Természetes fegyver
- Nekromancia arkánuma, hogy kicselezzék Orwella átkát

Dzsenn
- Mentálmágia, mint speciális pszionikus képesség. Ez NEM a Magasmágia Mentálmágiája, vagy a Vulgármágia Mentálmágiája, hanem egy egyedi "dzsenn" Mentálmágia Arkánum.
- Egyedi, "dzsennes" formulák vannak alatta, mint minden tradíció esetén. Legyen gyengébb (talán), vagy szűkebb scope.
- Lélek szférát használnak a dzsenn papok (?ez hogy jön ide?)

Vérfarkasok, vértigrisek, stb.
- Valamelyik fajnak lehetne az arkánuma az alakváltás (természetes anyagok mágiája)
- Erre a legalkalmasabb az Anatyda lenne, mert ők alapból ember kinézetű alakváltók, az egész kontinensen jelen vannak, de azért nincsenek túl sokan

"Kevert fajú": új Faj Háttér (félelf, dzsad)
- érzék fortélyokat felvehet - OK
- tulajdonság limit - OK
- ők NEM tudnak faj Arkánumot tanulni! Így le tudjuk tápolni őket kicsit.
- a legtöbb lény Yn3ven ilyen

Kalandozók (Szilánkkal)
- választhatnak, hogy biológiailag félelf, de felveszi az Elf képzettséget.

<br />

---
## Fejlett-látás, Fejlett-hallás, Fejlett-szaglás fortélyok

Csak egyes fajok vehessék fel, ember ne?

Kevert fajúaknál lehet, de van fonákja ✅

🟣**Freevo**: Sztem jó a mostani "Faj-háttér" követelmény, nem változtatnék rajta semmit. Esetleg annyival kiegészíteném, hogy mi lenne, ha csinálnánk egy "kevert faj" hátteret, ami a játékos által kusztomizálható. Szóval magyarul nem dolgozzuk ki külön az összes lehetséges fajkombinációt, pl. dzsenn-ember, amund-elf, mittudomén, hanem azt mondjuk, hogy van egy "kevert faj háttér", amihez lehet választani 1 db olyan fortélyt, aminek alapból faji követelménye van. Ebbe a logikába bekavar ugye a félelf és a kyr-vérű, de mondhatjuk azt, hogy a szabályok értelmében ezek önálló fajnak számítanak, viszont egy félelf és egy sima ember keveréke már (ugyan genetikailag teljesen embernek számít, de) felvehet egyetlenegy fejlett érzékszervet, mondjuk egy "Fejlett látás"-t VAGY egy "Fejlett hallás"-t, de slussz-passz semmi mást. Ezt azért vezetném be, mert alapvetően az a Szilánk szemlélete, hogy mi odaadjuk a játékosnak az összes alkatrészt, és szerelje össze magának a karakterét azokból. Szóval én megteremteném a lehetőségét ennek a fajta faj-kusztomizációnak is, pont ugyanazért, amiért a kasztokat se nevezzük kasztoknak. Szóval lényeg hogy a klasszikus M.Ó.K.U.S. kasztbeli megkötéseit is kidobtuk, akkor hasonlóképp kidobhatjuk a faji megkötéseket is, de azért észszerű keretek között. 

<br />

### Fajok összegyűjtése

🟡Márk: A Bestiáriumban vannak olyan fajok, amelyek az új faji template segítségével játszható fajjá alakíthatóak, ezáltal bővítve a játékosok opcióit. Próbálok párat kigyűjteni, \*-gal jelölve a reálisabban JK-vá emelhető fajokat:
- Anatyda\*
- Buzzgoblin
- Dvorgaz
- Erdőpille
- Feenhar\*
- Gépszolga
- Gliád
- Gyíklény\*
- Hómanó
- Homoki elf
- Ilflind
- Illouquid
- Kineta\*
- Kobold
- Mutáns ork\*
- Ogár
- Sáskaharcos
- Tűzkobold
- Zagnol\*

Továbbá vissza lehet emelni a Wier fajt a játékba, a tápjaik jól lekezelhetőek az új template segítségével. Továbbá a félelf megszűnik önálló fajnak lenni, a dzsadokkal együtt immár a "kevert fajúak" közé tartozik. Az udvari ork szerintem maradjon külön faj, önálló faji tradícióval. Az arkánum akár megegyezhet az orkokéval, csak "más varázslatok vannak benne". Bár én még arkánumból is másikat adnék nekik szívem szerint.

Tudom extrém, de a Gépszolgához illene a Teremtés titkos arkánuma. És ezen logikát követve lehet a gnómokhoz is.

<br />

---
## ⚜️`MODELL-B`:  Faj Hátterek + spéci Faj Szellemi-tradíciók (aktuális modell)

A karakter faját a választott [Faj háttere](https://github.com/kaktusztea/szilankrpg/blob/25.33/md/021_faj_hatterek.md) adja. Ez lehetőséget ad spéci fortélyok felvételére, mint az Infralátás, Barlangi tájékozódás, Fejlett szaglás, stb. Illetve egyes Tulajdonság határok eltérhetnek a standard `[-5;+5]` tartománytól

E mellett vannak spéci, táposabb, mágikus hatásokat tudó fajok, mint a dzsenn, vagy amund
- nekik is van Faj hátterük ([amund](https://github.com/kaktusztea/szilankrpg/blob/25.33/md/hatterek.faji/amund.md), [dzsenn](https://github.com/kaktusztea/szilankrpg/blob/25.33/md/hatterek.faji/dzsenn.md))
- plusz a spécijeiket [Szellemi tradíció képzettségekkel](https://github.com/kaktusztea/szilankrpg/blob/25.33/md/053_00_szellemi_tradiciok.md) modellezzük.

Az ok, amiért ezt bevezettük: ahol valamilyen mágikus hatást tud a faj kifejteni a spécijeivel, ott csinálunk neki külön Szellemi tradíciót.
