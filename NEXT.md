## Vajákos-készítmény-generátor

[STUDY.vajakos.keszitmeny.generator](STUDY.vajakos.keszitmeny.generator)

<br />

---
## Alkimista készítmény generátor

Kitalálni. A Vajákos-készítmény-generátor mintájára.

<br />

---
## Fortély kiterjesztés: statikus bónusz vagy E/H

Most E/H, de a statikus bónuszt beszéltük meg. Viszont: lehet, hogy mégis maradjunk az E/H metódusnál.

- `revert 17d7a1fe`
- webapp alatt is
- Még 1x átgondolni
- Hány 2 fokú fortély terjeszt ki most? `7 db`.

```
1. statikus bónusz:
   letilt; -3;+2
      --- ezt beszéltük meg, de billegősen
2. E/H
   letilt, Hátrány-2; semmi; Előny+1
      --- most ezen vagyunk, webapp is
```

<br />

---
## Review: Freevo ADR

[ADR.bonusz.maximalizalas](ADR.bonusz.maximalizalas)

 Mi legyen a negatív buffokkal? Ott is legyen "cap"? `-6` esetleg.

<br />

---
## Hangolás: [Státuszok, Hatások](https://github.com/kaktusztea/szilankrpg/blob/master/md/080_hatasok_es_statuszok.md) tesztelése

- webapp
  - tartalmi konzisztencia check: md szabálykönyv  vs.  data-layer & code
  - webapp működés stressz teszt -- edge case hibák felfedezése
  - Playwright végignyomogatás
- Kellően gyors harcban?
- Mennyire molyolós?
- Mi van ha több Státusz egyszerre súlyt valakit?

## Elemzés eredménye

Végigmentem a 080/081/082 fejezeteken, a `hatasok.yaml` / `statuszok.yaml` fájlokon és az engine-en. A meglévő 723 teszt zöld. Írtam egy saját stressz-tesztet is: státusz-kombinációkat futtat végig képzettségenként és harci dobásonként. Ebből jött ki a legtöbb hiba. Semmit nem módosítottam a repókban. A Playwrightot nem futtattam, arról lent kérdezek.

## Kritikus webapp-hibák

1. **A Tulajdonságpróba figyelmen kívül hagyja a státuszokat.** A `TulajdonsagProbaPopup` nem kapja meg az `aktív_státuszok`-at. Emiatt Tulajdonságpróbán nem hat:
    - a Sérült (1)/(2) Hátránya,
    - az Ájulás, a Sokk és a Haldoklás automatikus kudarca,
    - az Átkozott/Áldott Tulajdonság,
    - a Késztetés (2)/(3), a Trauma és a Zavar Gyorsaság/Ügyesség Hátránya.
2. **Ha egy státusz ugyanazon a célon Előnyt és Hátrányt is ad, a kettő kioltja egymást.** A szűkítés csak `megjegyzés`-ben van, ezt az engine nem nézi.
    - Hangulat (2) és (4): 0 minden képzettségre.
    - Hangulat (3): -1 mindenre.
    - Eszmélet (1)/(2): Fájdalomtűrésre 0. A szabálykönyv szerint az Előny csak áfiumtól vagy fejbekólintástól jár.
3. **Ami "adott képzettségre" szól, az mindenre hat.**
    - Áldott Képzettség (2): +2 minden képzettségre.
    - Átkozott Képzettség és Átkozott Viselkedés: minden képzettségre hat.
    - A választóban nem lehet megadni, melyik képzettségről van szó.
4. **A Fizikai (3) "nem-harci" Hátrány-2-je harci képzettségre is hat** (pl. Harcmodor).
5. **A tiltó hatásokat semmi nem kezeli.** A harcképtelenség, a mozgás-, varázslás-, pszi- és beszédtiltás csak kiírva jelenik meg. Ájultan, Bénultan vagy Sokkban is lehet Támadó dobást dobni. A Teljes Védekezéshez már van tiltó popup (`TaktikaTiltvaInfoPopup`), ez a minta átvehető.

## Kisebb webapp-hibák és edge case-ek

- Az Érzékvesztés ugyanarra az érzékre kétszer is felvehető (Látás (1) és Látás (2) egyszerre). Az eredmény -3, amit az engine -2-re vág.
- A `useAkadalyStatusz` az Akadály-fok változásakor felülírja a kézzel felvett, magasabb Fizikai fokot. Fizikai (3) mellé Akadály (1) érkezik, és Fizikai (1) marad. A kódkomment ezt elfogadott hiányosságként jelöli. A szabálykönyv szerint viszont a legnagyobb számít.
- A fok sorról-sorra léptetésére (`AktivStatuszok` sorra kattintás) nincs visszavonás, a törlésre van.
- A `fizikai_próba` célba az Alvilági csoport is beletartozik. A szabálykönyvben a Fizikai képzettségek csak a fizikai csoportot jelentik.
- Az Automatikus kudarc KÉ-ága ("utolsónak kezdeményezel") sehol nincs megvalósítva.

## Szabálykönyv és data layer eltérései

|Hely|md|YAML|
|---|---|---|
|Eszmélet (1)|"Nincs (at-will) varázslás, kivéve papok"|a megjegyzés a (2)-nél van, az (1)-nél nincs korlátozás|
|Félelem|"Csak mágia vagy démonok hatására" a (3)-nál áll|a (2)-nél|
|Szellemi (1)|Észlelés képzettségpróba|`érzék_próba` (az eredmény ugyanaz, de az `alcél` lenne a pontos)|
|Szellemi (2)/(3)|"Lassabb gondolkodás"|hiányzik|
|Fizikai (2)|nincs "Kapcsolódik"|Szívósság-hivatkozás|
|Érzékvesztés|082: csak Tulajdonságpróba. 081: Tulajdonság- és Képzettségpróba|csak az Észlelés képzettség|
|hatasok.yaml Előny/Hátrány|-|"Védekezésnél: támadó Hátrány-1", ennek nincs md forrása|

**Hiányok magában a szabálykönyvben:**

- Sehol nincs definiálva, mi számít Szellemi, Szociális, "nem-harci", "kreatív" vagy "koncentrációt igénylő" képzettségnek. A webapp saját besorolást használ.
- A Vérzés és az Antyssjárás elvesztése hatást egyetlen 082-es státusz sem használja.
- A "Lassabb gondolkodás" és a "Védő taktika kötelező" nincs a hatások között.
- A 030_07 "összes" listájából hiányzik a Fizikai (3).

## Játéktervezési kérdéseid

**Kellően gyors harcban?** Harcban igen. A ±2-es korlát miatt a kocka legfeljebb 3k lesz, a tiltó hatások pedig egyértelműek. A harcban számító célok kevesek: KÉ, TÉ, támadásszám, VÉ-szorzó, mozgás.

**Mennyire molyolós?** Harcon kívül nagyon. A 082 kb. 19 különböző célkategóriát használ, például Fizikai/Szellemi/Szociális képzettség, Gyorsaság+Ügyesség, Akaraterő, Önuralom/Érzékenység, kreatív, koncentráció, nem-harci. Minden dobásnál végig kell nézni az összes aktív státuszt, hogy melyik illik rá. Ráadásul ezeknek a fele nincs definiálva. A legolcsóbb javítás egy rögzített kategórialista a 081-ben: a webapp csoport-besorolását kellene szabállyá emelni.

**Mi van, ha egyszerre több státusz sújt valakit?**

- **A Hátrány gyorsan eléri a plafont.** Egy Sérült (2) egyedül -2-t ad mindenre, így a további Hátrány-státuszok a kockán már semmit nem változtatnak. Innentől csak a tiltások és a támadáskorlát számít. Ez gyors, de ott a kérdés: fontos-e, hogy a második státusz is érezhető legyen?
- **Nincs leírva, hogyan kell összegezni.** -1 -2 +2 összeadva, majd korlátozva: -1 (az engine így számol). Ha előbb az oldalakat korlátozzuk és utána adjuk össze: 0. Ezt a 081-ben ki kellene mondani.
- **Ellentmondó kötelező taktikák.** A Félelem (1) Védő taktikát ír elő, az Indulat (1) maximális Támadót. A Védő a Támadóval nem kombinálható, ez holtpont. A Félelem (2) Teljes Védekezése és az Indulat között ugyanez a helyzet. Kell egy elsőbbségi szabály, pl. hogy a Félelem erősebb.
- **Rögzített értékek a skálázható Védő taktikánál.** A Félelem (1) fixen VÉ +3 / TÉ -6-ot ír, pedig a Védő taktika Harcmodor-szinttel tovább skálázható.
- **Feleslegesen ismételt hatás.** A Teljes Védekezés mellett a "Többszörös támadás elvesztése" felesleges, mert úgysem lehet támadni.
- **Az automatikus kudarc és az Előny viszonya.** Hogy a kudarc legyőzi az Előnyt, az csak hallgatólagos szabály. Az engine így számol, a szabálykönyvben nincs leírva.

## Döntésre vár

1. **Playwright végignyomogatás:** költséges, ezért csak jóváhagyásra indítom. Szerintem a fenti hibákat a unit-szint már elkapta. A böngészős kör a javítások után érne a legtöbbet.
2. **Javítási terv, jóváhagyásra:**
    - **A) Data layer:** `alcél` a képzettség- és tulajdonság-specifikus hatásokra. A szituációs Előnyök/Hátrányok `szöveges` módra vagy feltételesre (Hangulat, Fájdalomtűrés, Fizikai (3) nem-harci). Az Eszmélet és a Félelem megjegyzéseinek javítása.
    - **B) Engine:** státuszok a Tulajdonságpróbán, a Harcképtelenség tiltsa a Támadó dobást, az Érzékvesztés ugyanarra az érzékre ne legyen kétszer felvehető.
    - **C) Szabálykönyv:** az összegzési szabály, a taktika-elsőbbség, a kategórialista. Ezekhez a te döntésed kell.

<br />

---
## Hangolás: Fegyver értékek

DEVSTATE elem: "Fegyverek: hangolás és utómunka"

### Fegyver extrákat kiosztani több fegyverre - ha indokolt

- Manőver Áttörés alkalmas
  - Megkapják fegyverek
    - közepes pajzs
    - nagy pajzs
    - ⭕ És még?
- Manőver Csonkolás alkalmas
  - Megkapják fegyverek:
    - ⭕ ???
- - név: Manőver Lovas megakasztása
  - Megkapják fegyverek:
    - Pika
    - ⭕ ???
- Manőver Mesterjel alkalmas
  - Megkapják fegyverek:
    - Tőrkard
    - ⭕ ???
- Manőver Távoltartás alkalmas
  - Megkapják fegyverek:
    - Pika
    - ⭕ ???

### Sebzés mátrixot balanszolni

Mert eléggé egyenlőtlen

### Fegyverek összevonása

`1` manifesztum alatt több név. Pl. "Hosszúkard" alá
  - hosszúkard
  - mesterkard

### ❗Összehasonlítás

 A régi fegyver v1 értékekkel.

<br />

---
## [Feature tesztek](feature.teszt)

Elvégezni.

<br />

---
## Példamérgek

Létrehozni őket.

---
