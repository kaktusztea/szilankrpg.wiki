# Agóra

🟡Márk 🟣Freevo 🔵Miki 🔴Attila ⚫Dávid 🟢Bálint

<br />

---
## VÉ csökkentés K20T dobás

🟡Márk II: 🟢Bálint: OK

```
k20
- páratlan: 0
- páros:    1
- 10,20:    2
```


---
ÚJRA kelljen dobni, tehát NE a támadó dobás `k20` értéke számítson, mert az eltorzítja az esélyeket.\
Azonos ellenfeleknél a nem-találtnál szinte mindig alacsony, tehát `0` értéket ad.

- `1.` "Közös kocka" verzió: ugyanazt a k20-at nézzük, amit már eldobtunk a támadáshoz.
- `2.` "Független kocka" verzió: dobunk egy külön k20-at csak erre a célra.

🟢Bálint: legyen újradobás

🟡Márk: nem támogatom az újradobást

🟣Freevo: OK


#### Csúnya mellékhatása a "közös kocka" verziónak

Ha a védekező VÉ-je nem sokkal magasabb, mint a támadó TÉ-je (mondjuk a különbség 10 alatt van) — tehát a támadó amúgy is gyakran talál —, akkor minden olyan dobás, ami elhibázik, automatikusan alacsony szám kell legyen (mert ha magas számot dobott volna, az már találat lett volna, nem tévesztés). Alacsony szám → a k20T tízes-osztóértéke mindig 0. Tehát ilyenkor a "milyen közel volt" bónusz soha nem jelenik meg — pontosan akkor esik ki, amikor a harc a legfeszesebb, a védekező már bajban van, a VÉ már leesett.

#### Ennek két gyakorlati következménye van

`1.` A kifárasztás lelassul, épp amikor a legjobban kellene. A doksi szándéka az, hogy "a csökkenő VÉ gyorsítja a harc végét" — de a közös kocka verzióval ez épp az ellenkezőjét csinálja: minél lejjebb van a VÉ, annál kevésbé kap extra fáradást a tévesztésekből.

`2.` A harc statisztikailag kicsit tovább tart, és a VÉ-erózió kiszámíthatóbb, mert a k20T gyakorlatilag megszűnik ott, ahol a legjobban számítana.

Torzíthatja az eredményt: minden olyan fegyver-párosítás, ahol nagy a VÉ-különbség (pl. egy nagyon jó VÉ-jű, nehéz páncélos "tank" ellen), más eredményt fog adni a két olvasattal.

<br />

---
## [Nagy méretű lény](https://github.com/kaktusztea/szilankrpg/blob/master/md/fortelyok.kiemelt/nagy_meretu_leny.md) fortély

🔵 Agóra: várjunk a Bestagenerátorra

Primer fortély legyen?  Igen/Nem

- 🟢Bálint: igen, mert ÉP bónuszt ad
- 🟡Márk: Bestiárium témakörébe tartozó kérdés, a bestia fortélyokon egyben dolgozzunk. Addig az óriások nem játszható fajba tartoznak
- 🟣Freevo: ??

Adjon `VÉ` csökkentés extrát is?

- 🟢Bálint: `+1 VÉ csökkentés / fok`
- 🟡Márk: nagyobb témakör, alaposabb átgondolást igényelnek a bestiák
- 🟣Freevo: ??

<br />

---
## [Természetes páncél](https://github.com/kaktusztea/szilankrpg/blob/master/md/fortelyok.harci/termeszetes_pancel.md) fortély + sima páncél kombó

🔵 Agóra:
- Páncél hozzáadódik.

```
Fizikai/Energia
1.fok: +2 SFÉ (Faj Háttér: sáskaharcos)
2.fok: +4 SFÉ
3.fok: +6 SFÉ (Faj Háttér: gyíklény)
```

Összevetésként: [Páncél struktúra SFÉ](https://github.com/kaktusztea/szilankrpg/blob/master/md/069_02_SFE.md#1-p%C3%A1nc%C3%A9l-strukt%C3%BAra-sf%C3%A9)

🟢Bálint: kiegészíteni lehessen páncél-darabokkal a természetes páncélt. Így a páncélos SFÉ ugyanannyi lesz, mint egy sima puszta bőrű embernél. Annyi a bónusz így, hogy **páncél nélkül** is lenne SFÉ-je, meg "réseken beszúrás" esetén is.

🟡Márk: az idea az Aranyharanggal kapcsolatban merült fel. Itt nagyon erőltetett és visszatetsző lenne a használata. Egyszerűen összeadódik a természetes páncél a vérttel. Igen, ez egy erős kombó, de játszható fajoknál nem olyan erős a természetes páncél, hogy game breaker legyen. A krokodilok hátbőre is maxiumum egy erős bőrvértnek felel meg, az ennél erősebb lények már Bestiáriumba valók.

🟣Freevo: ??

<br />

----
## Képzettségpróba mentődobás

🟡Márk: ??

🟣Freevo: ??

Olyan rontás után, ami végzetes lenne, lehetne mentődobást tenni.

### Aktuális

Eddig nem volt mentdobás, csak egy speciális eset a Mászás képzettség leírásában, ami full kilógott:

```
-3 büntivel újradobás
   rontás esetén (ami végzetes leesést okozna)
```

### Terv Mentődobásra

Olyan rontott képzettségpróba esetén lehetne mentődobást tenni, ami végzetes hatásokkal járna (pl. rontott Mászás a szikla felénél).

```
Dobásmódosító: -3
```

#### Vállalásba a Tulajdonság pontok bevethetőek Mentődobásnál

- [Vállalás](https://github.com/kaktusztea/szilankrpg/blob/master/md/030_06_01_kepzettsegproba.md#v%C3%A1llal%C3%A1s-%C3%A9s-kritikus-hiba) (`1/2/3`) értékébe beforgatható lenne egy konkrét **Tulajdonság** pontjainak `0` feletti része.
  - Minden pont `1` vállalás-kritikus-rontás pontot semlegesít.
- Nem kötelező az összes pontot felhasználni.
- KM mondja meg, hogy melyik Tulajdonság használható.
- Az alapos pihenésig a "bevetett" Tulajdonság stabilan lecsökken.


🔵Agóra: OK.
- Vállalás választható (1-3)
- Ki kell maxolni a 0 feletti részt. Pl. Vállalás: +3, Erő:+4
  - Ekkor 0-ra csökken a Vállalás kockázat
  - ÉS Erő: 0-ra csökken. Igen, a 3 feletti rész "pocsékba megy

### Példa mentődobásra: Mászás képzettség

Szitu: Rontott Mászás képzettségpróba a szikla felénél (végzetes lenne). Ciki a helyzet, jön a Mentődobás.
- Dobásmódosító: `-3` (az első próba rontása miatt)
- Vállalás: a játékos bevállalja egészen a lehetséges Vállalás-maximumig: `+3`
  - Ez "kinullázza" a `-3` alap büntetést
  - ekkor `1,2,3` értékek okoznának végzetes hibát a Vállalás-dobáson
- Erő: `+2`  → a játékos beveti mind a `2` pontot
  - **Erő** értéke ez után: `+0`-ra csökken - pihenésig.
- Mentő Képzettségdobás jön
  - Siker: esetén hurrá
  - Sikertelen esetén: most már valóságos végzetes hiba.
- Vállalás dobás jön (`k6`)
  - független a képzettség dobás eredményétől
  - `1`: végzetes hiba
  - `2,3`: a bevetett `2` Erő pont mérséklése miatt ezeknél nincs végzetes hiba (amúgy lenne)

### Kérdés

⭕ Csak fizikaiak,, vagy szellemi Tulajdonságok is beforgathatóak legyenek?

🔵Agóra: Szellemit is

<br />

---
## 🟢Bálint: Vértek hatása [Felszerelésre](https://github.com/kaktusztea/szilankrpg/blob/master/md/010_03_06_felszereles.md)

🔵Agóra: OK.

Már megvan az `MGT` hatása harcértékre (Harckeret, TÉ(merevvértnél)), ez e mellé jönne.

```
1 pont: Könnyűvért 50%+ fedésben
2 pont: Merevvért 50%+ fedésben
```

🟡Márk: 2 db bünti kategória, amik kalandozás közben jönnek elő.

#### `1.` Félvért, közepes pajzs, stb. cipelni. Kíséret nélkül:

```
+ Státusz: Fizikai (1)
+ 1/2 távot tudsz megtenni naponta
  Ez hátráltatja a csapatot.
```

#### `2.` Teljes vért, Nagy pajzs

Cipeléséhez segédló, kíséret, esetleg szekér kell. Ezek nélkül (ha folyton rajtad van) rohadt kimerítő. Hatása:

```
+ Státusz: Fizikai (2)
+ 1/4 távot tudsz megtenni naponta.
  Ez hátráltatja a csapatot.
+ lovat is csesztetik a nagy tárgyak, macera a karbantartás.
  Alacsony MGT szupervértekre IS vonatkozik!
```

#### `3.` Mágikus könnyítések magasabb szinteken: mágikus pajzs, ami harcon kívül át tud alakulni valami apró tárggyá.

<br />

---
##  [Méregrendszer](TODO.meregrendszer)

Most `85 %` körül van, a kérdéses részeit befejezni.

<br />

---
## Képzettség review ( [Proton Sheets táblázat](https://drive.proton.me/urls/482GP9KW3M#qUAqJDjQ7Ckz) )

Képzettségeket közösen végigellenőrizni. Következő:
- Primer: [Észlelés](https://github.com/kaktusztea/szilankrpg/blob/master/md/kepzettsegek.primer/altalanos/eszleles.md)
- Szekunder: [Alkímia](https://github.com/kaktusztea/szilankrpg/blob/master/md/kepzettsegek.szekunder/alkimia.md)

---
## Slan és fejvadász

- [Slan és fejvadász integrációja](AGORA.magia#slan)
- [Diszciplínák](STUDY.pszi.diszciplinak)

---
