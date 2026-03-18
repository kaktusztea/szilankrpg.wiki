# Agóra

🟡Márk 🟣Freevo 🔵Miki 🔴Attila ⚫Dávid 🟢Bálint

<br />

## A második, harmadik+ CÉ dobásnál is legyen levonás?

Ha már `2+` alkalommal tudsz lőni/hajítani egy körben, a plusz lövések itt is `-4`-gyel menjenek, mint a `TÉ`-nél?


🔵Agóra: ne (mert VÉ-t sem csökkent)

<br />

---
## Plusz támadás taktika + Forgószél támadás manőver

Együtt alkalmazható legyen? Elvileg igen, hiszen minden Manőver 1 db támadást használ fel.

<br />

---
## Sikertelen Manőver is okozzon VÉ csökkentést, ugye?

Mint egy sima sikertelen támadás. Vagy ne..?

🔵Agóra: okozzon ez is.

<br />

---
## [Tettetés](https://github.com/kaktusztea/szilankrpg/blob/master/md/065_02_harci_taktikak.md#tettet%C3%A9s) - új Harci Taktika

🔵Agóra:

Sebzés esetén dönthetsz úgy, hogy nem sebzel. "Mellé csaptál".

Harc legelején lehet csak és akkor kell dobni egy képzettségpróbát.
Tudod -e a mozgásodat úgy változtatni, hogy bénábbnak nézz ki:

```
Harcmodor képzettség + Ügyesség
           vs 15
```

KM: "Mennyi a VÉ-d? OK, akkor VÉ csökkentés."

Játékosnak feltűnhet, hogy béna, de mégis betalál. Ekkor neki (JK) kell rájönnie és tennie aktívan egy [Harci jártasság felmérését](https://github.com/kaktusztea/szilankrpg/blob/master/md/szituaciok/harci_jartassag_felmerese.md) (nem foglal Akciót).

<br />

---
## [Észrevétlen támadásnál](https://github.com/kaktusztea/szilankrpg/blob/master/md/065_01_03_harci_poziciok.md#%C3%A9szrev%C3%A9tlen-t%C3%A1mad%C3%A1s) obszcén mértékű túlütés lenne

Mivel olyankor a `VÉ` csak a [mozgástól függ](https://github.com/kaktusztea/szilankrpg/blob/master/md/062_01_ke_te_ve_ce.md#v%C3%A9d%C5%91-%C3%A9rt%C3%A9k-v%C3%A9---mozg%C3%A1s-jellege-%C3%A9s-m%C3%A9rete-szerint).

Mégis kéne egy max limit az extra sebzésre túlütésből.

🔵Agóra: Észrevétlen támadásnál: fix extra sebzés: `+5`, Harci anatómia fortély: `+2/fok`.

<br />

---
## 🟢Bálint: Új Fárasztás modell

Probléma: A Fárasztás módosítók számítása bottleneck. Macerás és lassít - főleg ha van Fárasztás fortély is.

Javaslat: egyszerűsítsünk, ne számítson, hogy találat lett -e volna, hiszen amúgy sem úgy harcolsz, hogy betalálj.

Ekkor nem lesz 2 fajta érték. Fárasztás taktikánál mindig úgy fárasztasz, mintha pengeelőnyben lennél. Akkor is, ha Alappengén vagy és akkor is ha tényleg Pengeelőnyben.

### MODELL-A

 Csak Alappengén és Pengeelőnyben továbbra is. Itt nem is szükséges támadást dobni❗

🔵Agóra: legyen MODELL-A

A `k20T` dobást nem is nézzük, semmi más bónusz nincs.

```
-3 VÉ: Fárasztás taktika
-4 VÉ: Fárasztás taktika + fortély 1.fok

+1: Pengeelőnyben
```

Fárasztás fortély: legyen magas követelménye (Harcmodor ⭕9.szint??)

### MODELL-B
#### Fárasztás taktika

```
2 + k20T

mindig, tehát nem adódik hozzá
más pl. Pengeelőny sem már
```

#### Fárasztás fortély

Legyen `1` helyett `2` fokú - főleg, hogy ez a konkrét taktika amúgy is egy kiemelt, hatékony és gyakran alkalmazott megoldás.

```
1.fok: +1
2.fok: +2
```

<br />

---
## 🟢Bálint: Fárasztás blokkolása harci taktika

```
🔆MODELL-A
-1 támadás

1 ellenfél simén csökkent csak VÉ-t rajtad,
  nem érvényes a Fárasztás taktikája
```

```
🔆MODELL-B
-5 TÉ

1 ellenfél simén csökkent csak VÉ-t rajtad,
  nem érvényes a Fárasztás taktikája
```

<br />

---
## 🟢Bálint: `1 db` vért SFÉ lenne

A Fegyvereknek (!) lenne sebzésbónuszuk. Az `[Hátrány-2; Előny+2]` skálán mozgás NEM jó, mert a lassít és már mozgunk amúgy is a Támadódobás `16-19; 20`, vagy Harci Szituációk hatására.

### Fegyver sebzés típusok

```
⭕Hangolni még
Zúzó:  +3 SP _fém_ vértek ellen
Szúró: +2 SP láncing és alatta
Vágó:  +1 SP vért nélkül és bőrvért alatt
```

| Vért kategória     | **Fizikai SFÉ** | **Energia SFÉ** | Típus (Bónuszokhoz)     |
| ------------------ | :-------------: | :-------------: | ----------------------- |
| **Posztó / Bunda** |      **2**      |        4        | Lánc alatti, Bőr alatti |
| **Fegyverkabát**   |      **3**      |        5        | Lánc alatti, Bőr alatti |
| **Bőrpáncél**      |      **7**      |       10        | Lánc alatti             |
| **Brigantin**      |     **11**      |       14        | Lánc alatti             |
| **Lánc / Sodrony** |     **10**      |        8        | **Fém** és **Lánc**     |
| **Pikkelyvért**    |     **12**      |       11        | **Fém**                 |
| **Lemezpáncél**    |     **15**      |        8        | **Fém**                 |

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
## 🟢Bálint: Vértek hatása [Felszerelésre](https://github.com/kaktusztea/szilankrpg/blob/master/md/010_03_06_felszereles.md)

```
1 pont: Könnyűvért 50%+ fedésben
2 pont: Merevvért 50%+ fedésben
```

🟡Márk: 2 db bünti kategória. Kalandozás közben

Teljes vért, Nagy pajzs cipelni. Segédló, kíséret kell, szekér. Kíséret nélkül:
- Státusz: Fizikai (2)
- `1/4` távot tudsz megtenni naponta
- lovat is csesztetik a nagy tárgyak, macera a karbantartás. A szupervértekre is vonatkozik.

Félvért, közepes pajzs, stb. cipelni. Kíséret nélkül:
- Státusz: Fizikai (1)
- `1/2` távot tudsz megtenni naponta

🔵Agóra: ezt még kidolgozni közösen.

Mágikus pajzs: átalakuló tárgy.

<br />

---
## Fogalmak egységesítése

"Pengeméret-különbség" és "Fegyverméret-különbség" fogalmak mind használva vannak. Egységesíteni. Melyik legyen? A "pengeméret" gizdább + a hosszra utal és gondolati mankót is ad, míg a "fegyverméret"-nél ez nem  egyértelmű.

<br />

---
## 🟡Márk: Fájdalomtűrés megszűnjön? @🟣Freevo

Helyette maradjon az [Összpontosítás](https://github.com/kaktusztea/szilankrpg/blob/master/md/kepzettsegek.primer.misztikus/osszpontositas.md) csak és az vegye át az ex-Fájdalomtűrés szerepét IS.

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

🟢Bálint: nekem túl sok, kombinált, különböző dolgot ad, szerintem maradjon, ahogy van. Nem valid a kritika, hogy tömbösítve érdemes csak felvenni, hiszen különböző fegyverrel máskor-máskor jön el a plusz támadás.

<br />

---
## 🟡Márk: Kétkezesség adjon még más bónuszt is @🟣Freevo

Adjon `+1 KÉ` is fixen.

<br />

---

## 🟢Bálint: Célszám és Nehézség fogalmak @🟣Freevo

Mindkét fogalom használva van, de ugyanazt jelentik. Egyértelműsítéseni kéne és csak fixen `1`-et használni.

Melyiket?

<br />

---
## [Harci fortélyok](https://github.com/kaktusztea/szilankrpg/blob/master/md/044_harci_fortelyok.md) követelményei

Más fortélyoknak eltöröltük a követelményeit, de ezek nem kihúzhatóak. Gáz lenne, ha rögtön fel lehetne venni magasabb szinteken. Mi legyen?

Pl: [Léglovas harc](https://github.com/kaktusztea/szilankrpg/blob/master/md/fortelyok.harci/leglovas_harc.md)

Vagy legyen "lebutítva"/ egyszerűsítve?\
Tehát mondjuk `1` db képzettség `X.szint` követelmény lehet csak minden foknál, VAGY semmi.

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
## Slan

- **[ADR: Slan világkép](ADR.slan.vilagkep)**
  - [ADR: Slan MODELL-A](ADR.slan.modell.a)
  - [ADR: Slan MODELL-B](ADR.slan.modell.b)
  - [ADR: Slan MODELL-C](ADR.slan.modell.c)
  - [ADR: Slan MODELL-D](ADR.slan.modell.d)
- [ADR: Slan Chi harc](ADR.slan.chi.harc)
- [STUDY: Slan diszciplínák](STUDY.slan.diszciplinak)
- [STUDY: Slan taktikák](STUDY.slan.taktikak)
- [STUDY: Fejvadász Tradíció](STUDY.fejvadasz.tradicio)

Különleges fegyver: Majd ha tisztáztuk a Fejvadász, Slan és Fajok témákat. Amund és Dzsenn KF jelölők eltávolítása a [Kardvívó fegyverek](https://github.com/kaktusztea/szilankrpg/blob/master/md/068_03_kardvivo_fegyverek.md) oldalon. A3, D6, stb.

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