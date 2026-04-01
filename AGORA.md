# Agóra

🟡Márk 🟣Freevo 🔵Miki 🔴Attila ⚫Dávid 🟢Bálint

<br />

---
## Slan

- [Faj misztérium: Ember-Slan](STUDY.faj.miszterium.ember.slan)
- [Faj varázslatok: Ember-Slan](STUDY.faj.varazslatok.ember.slan)

<br />

## Faj-misztérium: Kyr

- [Faj misztérium: Kyr](STUDY.faj.miszterium.kyr)
- [Faj varázslatok: Kyr](STUDY.faj.varazslatok.kyr)

<br />

## Orgyilkos mágia

- [Mágiatradíció: Orgyilkos](STUDY.magiatradicio.orgyilkos)
- [Varázslatok: Orgyilkos](STUDY.varazslatok.orgyilkos)

<br />

---
## 🟡Márk: Fegyvergenerátor

Ne random legyenek a fegyverek értékei, hanem generáljuk őket, mint a vérteket. Karakteralkotóban külön fül.

### Paraméterek

- fegyverhossz kategória: `1-7`
- lándzsahegy átlag
  - SP: +3
- lándzsahegy széles
  - SP: +4
- lándzsahegy keskeny
  - SP: +2
  - Átütés: 4
- buzogányfej
   - eltolja a TÉ/VÉ-t valamennyire
- pontos
   - Pontra támadás manőverre: +2
   - Csak Szúró lehet
   - Negatívum: ⭕
   - Ár: +20x
- pengeformájú
  - Szúró/Vágó tulajdonságot kap
  -  `+1 TÉ/VÉ/SP` ⭕ SP lehet h független lesz
- másfélkezes
  - SP:-2 ha 1 kézzel forgatva
- kétkezes
  - SP:-4 ha 1 kézzel forgatva
- sebzés típusa (Sz, V, Z)
- SP
- átütés értéke - ez összevonható más fegyver sebzés extrákkal?
- íves
  - `SP:+2` páncéltalan ellen
- kampós (igen/nem)
- szálfegyver nyél
  - fanyél (igen/nem) - könnyű, de törhető
  - vasalás a faszáron (igen/nem) - kicsi harcértéket csökkent
  - tömör: harcértéket csökkent
- övön hordható (igen/nem)
- többféle fej tehető rá: `-2 TÉ / plusz fej`
- melyik manőverhez ad pluszt
- utazásnál akadályoztat `[1,2]`
  - ostromfegyverek (pika, stb)
  - teljes vért
  - nagy pajzs


 [fegyver minősége (ideája)](https://github.com/kaktusztea/szilankrpg/blob/master/md/068_01_14_fegyverek_minosege_ideaja.md#-m%C3%A1gikus-fegyverek-%C3%A9s-a-fegyver-ide%C3%A1ja)

### Mechanika

- minden fegyvert ezzel készítünk, így a harcértékeik konzisztensek lesznek
- de `1` db egyedi fegyvert készíthetsz is magadnak a Karakteralkotóban
- minden spécinek
  - A.) legyen fonákja is
  - B.) esetleg egy spéci pontot növeljen és minden ilyen pont csökkent valamit

### Lándzsa

- van kéthegyű
- macera vinni

### Különleges fegyver

- megszűnnek. Igazából magas Ideájú (nagyon jó minőségű) fegyverek
- Slan, Fejvadász, Amund és Dzsenn KF jelölők eltávolítása a [Kardvívó fegyverek](https://github.com/kaktusztea/szilankrpg/blob/master/md/068_03_kardvivo_fegyverek.md) oldalon. A3, D6, stb.

<br />

---
## Fogalmak tisztázása szabványosítása @🟣Freevo

**Kérdés-1**: jók -e ezek az elnevezések?

- Szituáció: [Hátbaszúrás - harcon kívül](https://github.com/kaktusztea/szilankrpg/blob/master/md/szituaciok/hatbaszuras_harcon_kivul.md)
- Szituáció: [Hátbaszúrás - harcolót](https://github.com/kaktusztea/szilankrpg/blob/master/md/szituaciok/hatbaszuras_harcolot.md)
- Harci helyzet: [Észrevétlen támadás](https://github.com/kaktusztea/szilankrpg/blob/master/md/065_01_03_harci_poziciok.md#%C3%A9szrev%C3%A9tlen-t%C3%A1mad%C3%A1s) - ez adja spéci VÉ értéket és SP bónuszt
- Harci helyzet: [Hátulról támadás](https://github.com/kaktusztea/szilankrpg/blob/master/md/065_01_03_harci_poziciok.md#h%C3%A1tulr%C3%B3l-t%C3%A1mad%C3%A1s) - nem meglepetés szituban
- Fortély: [Harci anatómia](https://github.com/kaktusztea/szilankrpg/blob/master/md/fortelyok.harci/harci_anatomia.md) - SP bónuszt ad "Észrevétlen támadás" harci helyzetben

**Kérdés-2**:\
🟡Márk: legyen egy **új Fortély: Hátbaszúrás(**?), ami hátbaszúrásnál TÉ dobás Előnyt ad:

```
TÉ dobás bónusz
1.fok: Előny+1 Észrevétlennél
2.fok: Előny+2 Észrevétlennél
       Előny+1 Meglepetésnél
```

🟢Bálint: nem elég, hogy a **Harci anatómia** fortély SP bónuszt ad "**Észrevétlen támadás**" helyzetben és "**Pontra támadás**" manővernél? "**Észrevétlen támadás**" esetben amúgy is csak a mozgás jellege adja a `VÉ`-t.

<br />

---

## 🟢Bálint: Új Fárasztás modell @🟣Freevo

🔵Agóra: legyen ez, a mértéke még kérdéses.

- Csak Alappenge és Pengeelőny helyzetet különböztetünk meg
- Nem is kell támadást dobni❗❗
- A `k20T` dobást nem is nézzük, semmi más bónusz nincs ❌

```
Max 5 VÉ csökkentés 🟡Márk
3 VÉ: Fárasztás taktika
  +1: Fárasztás fortély
  +1: Pengeelőnyben
```

```
Max 4 VÉ csökkentés 🟢Bálint
2 VÉ: Fárasztás taktika   (Alappenge  + 1 (k20T helyett))
  +1: Fárasztás fortély
  +1: Pengeelőnyben
```

Fárasztás fortély követelmény: Harcmodor ⭕9.szint??

<br />

---
## 🟢Bálint: Fárasztás blokkolása harci taktika

```
🔆MODELL-A
-1 támadás

1 ellenfél simán csökkent csak VÉ-t rajtad,
  nem érvényes a Fárasztás taktikája
```

```
🔆MODELL-B
-5 TÉ

1 ellenfél simán csökkent csak VÉ-t rajtad,
  nem érvényes a Fárasztás taktikája
```

```
🔆MODELL-C
-1 támadás

1 ellenfél 1 támadása nem csökkent rajtad VÉ-t.
```

```
🔆MODELL-D
-5 TÉ

1 ellenfél 1 támadása nem csökkent rajtad VÉ-t.
```

<br />

---
## 🟢Bálint: `1 db` vért SFÉ lenne @🟣Freevo

🟡Márk: Tetszik, még nézzük át közösen.

✅A Fegyvereknek (!) lenne sebzésbónuszuk.

❌ A `[Hátrány-2; Előny+2]` skálán mozgás NEM jó, mert lassít és már amúgy is mozgunk a Támadódobás `16-19; 20` értékei, vagy Harci Szituációk hatására.

### Fegyver sebzés típusok

```
⭕Hangolni még
Zúzó:  +3 SP _fém_ vértek ellen
Szúró: +2 SP láncing és alatta
Vágó:  +1 SP vért nélkül és bőrvért alatt
Vágó+Íves: +2 SP vért nélküli ellen
```

| Vért kategória | Fizikai SFÉ | Energia SFÉ | Típus (Bónuszokhoz)     |
| -------------- | :---------: | :---------: | ----------------------- |
| Posztó / Bunda |      4      |      4      | Lánc alatti, Bőr alatti |
| Fegyverkabát   |      6      |      8      | Lánc alatti, Bőr alatti |
| Bőrpáncél      |      8      |     14      | Lánc alatti             |
| Lánc / Sodrony |     10      |     10      | Fém és Lánc             |
| Pikkelyvért    |     15      |     10      | Fém                     |
| Lemezpáncél    |     20      |      8      | Fém                     |

### Energia sebzés SFÉ külön

Mágikus lövedék típusok ellen.

### 🔆 Becsült sebesség-növekedés, kognitív teher csökkenés játék alatt

`1.` **Kommunikációs „ping-pong” csökkenése:** Az eredeti rendszerben a védekezőnek meg kell várnia a sebzés típusának közlését, mielőtt egyáltalán elkezdené keresni az értéket a lapján. Az új rendszerben a védekező már a k10-es dobás pillanatában tudja, mi a fix száma, amit le fog vonni, függetlenül attól, mivel ütik meg.

`2.` **Karakterlap keresési ideje:** Egy 4 oszlopos táblázat (Szúró, Vágó, Zúzó, Energia) pásztázása helyett a szem azonnal rátapad az egyetlen „Fizikai SFÉ” értékre. Ez hitenként 1-2 másodperc nyereség, ami egy 4 fős csapat és sok ellenfél esetén körönként fél-egy percet jelenthet.

`3.` **KM tehermentesítése:** A KM-nek (aki gyakran több különböző NJK-t kezel) nem kell fejben tartania vagy jegyzetelnie a szörnyek `3-4`-féle `SFÉ`-jét, elég egyetlen számot felírnia a neveik mellé (pl. Ork: 10/12).

`4.`**Páncéltípus megállapítása:** A támadó feladata némileg nőtt, hogy a harc elején meg kell kérdeznie a vért kategóriáját.

`5.` Játékon kívül. A Páncél generálása is egyszerűsödik.

<br />

---
## 🟢Bálint: Vértek hatása [Felszerelésre](https://github.com/kaktusztea/szilankrpg/blob/master/md/010_03_06_felszereles.md) @🟣Freevo

🔵Agóra: ezt még kidolgozni közösen.

```
1 pont: Könnyűvért 50%+ fedésben
2 pont: Merevvért 50%+ fedésben
```

🟡Márk: 2 db bünti kategória, amik kalandozás közben jönnek elő.

Teljes vért, Nagy pajzs: cipeléséhez segédló, kíséret, esetleg szekér kell. Ezek nélkül (ha folyton rajtad van) rohadt kimerítő. Hatása:

```
Státusz: Fizikai (2)
+ 1/4 távot tudsz megtenni naponta.
  Ez hátráltatja a csapatot.
+ lovat is csesztetik a nagy tárgyak, macera a karbantartás.
  Alacsony MGT szupervértekre IS vonatkozik!
```

Félvért, közepes pajzs, stb. cipelni. Kíséret nélkül:
```
Státusz: Fizikai (1)
+ 1/2 távot tudsz megtenni naponta
  Ez hátráltatja a csapatot.
```

Mágikus könnyítések magasabb szinteken: mágikus pajzs, ami harcon kívül át tud alakulni valami apró tárggyá.

<br />

---
## Fogalmak egységesítése

"Pengeméret-különbség" és "Fegyverméret-különbség" fogalmak mind használva vannak. Egységesíteni. Melyik legyen? A "pengeméret" gizdább + a hosszra utal és gondolati mankót is ad, míg a "fegyverméret"-nél ez nem  egyértelmű.

<br />

---
## [Plusz támadás taktika](https://github.com/kaktusztea/szilankrpg/blob/master/md/065_02_harci_taktikak.md#plusz-t%C3%A1mad%C3%A1s-taktika) + [Forgószél támadás manőver](https://github.com/kaktusztea/szilankrpg/blob/master/md/066_05_altalanos_manoverek.md#forg%C3%B3sz%C3%A9l-t%C3%A1mad%C3%A1s)

Együtt alkalmazható legyen? Elvileg igen, hiszen minden Manőver `1 db` támadást használ fel.

[Forgószél támadás manőver](https://github.com/kaktusztea/szilankrpg/blob/master/md/066_05_altalanos_manoverek.md#forg%C3%B3sz%C3%A9l-t%C3%A1mad%C3%A1s) megkötései jelenleg:
- VÉ csökkentés: az így végrehajtott támadások **NEM** okoznak `VÉ` csökkentést.
- Körönként maximum `1x` alkalmazható

<br />

---
## 🟡Márk: Fájdalomtűrés megszűnjön? @🟣Freevo

Helyette maradjon az [Összpontosítás](https://github.com/kaktusztea/szilankrpg/blob/master/md/kepzettsegek.primer.misztikus/osszpontositas.md) csak és az vegye át az ex-Fájdalomtűrés szerepét IS.

🟢Bálint: tök másra vannak. A Fájdalomtűrés kell az átlag harcosnak is. Az Összpontosítás leginkább mágikus, pszionikus necces helyzetekben. kell. Egy gyökér harcos ne tudja már a másodikat is - csak mert bírni akarja a fájdalmat (és csökkenteni a TÉ levonást).

<br />

---
## 🟡Márk: felesleges a max HM érték. Legyen unlimited @🟣Freevo

AI teszt harc ezek között:
- `1.` karakter: Hegy Max HM értékkel + harci fortélyokkal
- `2.` karakter: Hegy unlimited Max HM-mel, ezáltal kevesebb fortéllyal

🟢Bálint: csináltam tesztharcot és brutális harcérték különbségek képződtek. Nem volt értelme már fortélyt felvenni, a sima harcérték túlsúly elsöpört mindent.

<br />

---
## 🟡Márk: Taktikák, amiket talán fortélyhoz kéne kötni @🟣Freevo

Ezen fortélyok hiányában ne is lehessen megpróbálni az adott Harci taktikát.

```
- Plusz támadás taktika   - Harckeret növelés fortély ✅
- Sűrű taktika            - Daráló fortély  vagy  egy új fortély ❓
- Támadás erőből          - Támadás erőből fortély ✅
- Visszafogott taktika    - Harci anatómia fortély ❓
```

<br />

---
## [Harckeret növelés](https://github.com/kaktusztea/szilankrpg/blob/master/md/fortelyok.harci/harckeret_noveles.md) @🟣Freevo

- 🟡Márk: nevezzük át "Gyorsabb támadás"-ra
- 🟡Márk: Legyenek új bónuszai
  - 1. fokon:
  - `+1` Harckeret (eddig csak ezt adta)
  - `+1 KÉ` ❗új
  - Használhatod a [Plusz támadás](https://github.com/kaktusztea/szilankrpg/blob/master/md/065_02_harci_taktikak.md#plusz-t%C3%A1mad%C3%A1s-taktika) harci taktikát ❗új

🟢Bálint: nekem túl sok, kombinált, különböző dolgot ad, szerintem maradjon, ahogy van. Nem valid a kritika, hogy tömbösítve érdemes csak felvenni, hiszen különböző fegyverrel máskor-máskor jön el a plusz támadás. Az átnevezésnek nem vagyok ellene, de a "Gyorsabb támadás" nem jó szerintem.

<br />

---
## 🟡Márk: [Kétkezesség](https://github.com/kaktusztea/szilankrpg/blob/master/md/fortelyok.harci/ketkezesseg.md) adjon még más bónuszt is @🟣Freevo

Adjon `+1 KÉ` is fixen.

🟢Bálint: Mindig vagy csak Kétkezes harcban? Amúgy ez megint a bónuszok halmozása. Nem hiszem, hogy ez kéne.

<br />

---

## 🟢Bálint: Célszám és Nehézség fogalmak @🟣Freevo

Mindkét fogalom használva van doksi-szerte, de ugyanazt jelentik. Egyértelműsítéseni kéne és csak fixen `1`-et használni.

Melyiket?

<br />

---
## [Harci fortélyok](https://github.com/kaktusztea/szilankrpg/blob/master/md/044_harci_fortelyok.md) követelményei @🟣Freevo

Más fortélyoknak eltöröltük a követelményeit, de ezek nem kihúzhatóak. Gáz lenne, ha rögtön fel lehetne venni magasabb szinteken. Mi legyen?

🔵Agóra után (Márk, Bálint):
- Harci fortélyoknak CSAK Harcmodor követelmény-szintjei legyenek.
- ⭕Na de melyik...? Ha bármelyik megvan, már felveheti? És utána bármelyikkel használhatja? És ha nem, akkor nyilván kell(ene) tartani, hogy melyikkel tudja használni és melyikkel nem.

🟡Márk:
- Legyenek Mesterfegyver fortélyok - a harci fortély alkategóriájaként
- Ezeknek Mf követelménye legyen - fegyver specifikusak

#### Mf kapcsolódó fortélyok

- Daráló (Mf 2. fok)
- Lövés hátasról: Lovaglás + Mf + Lovas harc fortélyok

#### Primer fortélyok - nem Harcmodor képzettséggel

- Elpusztíthatatlan: Fájdalomtűrés képzettség
- [Harci akrobatika](https://github.com/kaktusztea/szilankrpg/blob/master/md/fortelyok.harci/harci_akrobatika.md) - **Akrobatika** képzettség
- Harci anatómia: Harcmodor + Összpontosítás képzettség
- Harcos elme: Összpontosítás képzettség
- Kínokozás: Harci anatómia fortély - 1. fok
- Kitartott célzás: Távolsági harcmodor + Összpontosítás képzettség
- Kitérés lövés elől: Összpontosítás képzettség
- Lovas harc:  Lovaglás képzettség
- [Léglovas harc](https://github.com/kaktusztea/szilankrpg/blob/master/md/fortelyok.harci/leglovas_harc.md) - Léglovaglás képzettség
- Testőr: Összpontosítás képzettség
- Vakharc: Összpontosítás képzettség
- Vezető: Alakzatparancsnok / Lovaskapitány / Léglovaskapitány: Befolyásolás képzettség
- Vezető: Fejvadász strategis: Lopakodás/rejtőzés + Fejvadász Tradíció⭕
- Vezető: Testőrparancsnok: Észlelés + Befolyásolás képzettség

<br />

---
## Fegyver: Alabárd

Átbeszélni. Fontos lenne, hogy ne ultimate fegyver legyen - akkor se, ha ez a valósághűség rovására megy.

Most 2 fajta van:
- Alabárd S+V
- Alabárd Z  (ehelyett Z/S??)

<br />

---
## Lándzsa pajzzsal

Legyen(ek) új speciális fegyver(ek), mert két kézzel jobb a lándzsa harcértéke.

Plusz vissza kéne fogni, hogy a "Lándzsa + Nagy pajzs" kombó ne legyen mindent verő. Esetleg pont a Felszerelés MGT-vel tartsuk kordában valahogy? Nagy pajzsot szekéren lehet csak szállítani.

- Lándzsa két kézzel: legjobb harértékek
- Sajnos van széleshegyű, meg keskeny hegyű, ez duplázná a lenti kombó számot...

✅ Agóra:
- Új fegyver: "Lándzsa + kis pajzs": alacsonyabb harcérték és SP  (de ugye a pajzs VÉ-t ad)
- Új fegyver: "Lándzsa + közepes pajzs": még alacsonyabb harcérték és SP
- Új fegyver: "Lándzsa + nagy pajzs": legalacsonyabb harcérték és SP  ÉS a nagy pajzs logisztika

<br />

---
## Fegyver: Lándzsa

Ne legyen olyan, hogy egyik vége keskenyhegyű, a másik vastaghegyű. Akkor se, ha ez amúgy lehetséges lenne. Ez sima túltápolás.

Fémből készült lándzsa (hogy ne legyen könnyebb a fegyvertörés manőver ellene): nehezebb sokkal (szarabb harcértékek) és `+1` Felszerelés pontot foglaljon, mint a sima.

<br />

---
## Képzettség review ( [Proton Sheets táblázat](https://drive.proton.me/urls/482GP9KW3M#qUAqJDjQ7Ckz) )

Képzettségeket közösen végigellenőrizni. Következő:
- Primer: [Észlelés](https://github.com/kaktusztea/szilankrpg/blob/master/md/kepzettsegek.primer.altalanos/eszleles.md)
- Szekunder: [Alkímia](https://github.com/kaktusztea/szilankrpg/blob/master/md/kepzettsegek.szekunder/alkimia.md)

<br />

---
##  [Méregrendszer](TODO.meregrendszer)

Most `85 %` körül van, a kérdéses részeit befejezni.

<br />

---
## [Harci taktikák](https://github.com/kaktusztea/szilankrpg/blob/master/md/065_02_harci_taktikak.md)

A leírásukban megadott kombinálási engedélyek/tiltások jók így?

<br />

---
## Fegyverek harcértékei ( [Proton Sheets táblázat](https://drive.proton.me/urls/TZZ6S0HQ90#FZRMdEkpkxw4) )

Átnézni őket.

Input: Elmélkedés Ynev fegyvereiről és páncéljairól: `https://lfg.hu/118700/`

---