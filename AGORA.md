# Agóra

Komment jelölők: 🟡Márk 🟣Freevo 🔵Miki 🔴Attila ⚫Dávid 🟢Bálint

---
## ADR: FP dokumentálása - 🟣 Freevo 📍

- [ADR: FP](ADR.FP) (ide kell beírni)
- [Éles doksi anyag itt](https://github.com/kaktusztea/szilankrpg/blob/master/md/061_02_faradsag_pont.md) (inputnak)

<br />

---
## → [MONITOR](MONITOR) 📍

Bálint megcsinált, megoldott kérdéses eseteket - csekkoljuk, hogy mindenki szerint jó megoldás -e.

<br />

---
---
## Érintő taktika

Jó így...?

```
KÉ:0, TÉ:0, VÉ:-10
```

✅ **Kezdeményező taktikával** együtt

✅ **Kiváró taktikával** együtt

❌ Más taktikával együtt

Ha csak meg akarunk érinteni valakit harc közben, az könnyebb, mint puszta kézzel sérülést okozó támadást végbevinni. Az Érintő támadásnál a Puszta kéz harcértékei ezért a fentiek. Tehát a támadásra kisebb a büntetés, a védekezés viszont nem változik.

<br />

---
## Új harci taktika

Kevesebb támadás hatására nincs TÉ levonás a második+ támadásokra. Átgondolni, modellezni.

`2 támadás` feláldozásáért cserébe nincs `TÉ-20` bünti a többi támadásra.

<br />

---
## Harc alakzatban 

`1.` [Személyek száma utáni VÉ bónusz](https://github.com/kaktusztea/szilankrpg/blob/master/md/065_03_harc_alakzatban.md#szem%C3%A9lyek-sz%C3%A1ma-ut%C3%A1ni-v%C3%A9-b%C3%B3nusz): jó ez a mérték?

```
+3 VÉ / fő
 Max 30 (3 x 10)
```

`2.` [Alakzat vs alakzat](https://github.com/kaktusztea/szilankrpg/blob/master/md/065_03_harc_alakzatban.md#alakzat-vs-alakzat)
- Hogy menjen a Kezdeményezés? Milyen értékkel?
- max alakzat létszám, amit még kezelünk mennyi legyen? Most 20.
- Meg lehessen lepni az alakzatot? Ha igen, akkor legyen Csoportos szellemi Észlelés próba?

<br />

---
---
## MGT és a fizikai tulajdonság- és képzettség próbadobások

MGT értéket adhat
- Vértek
- Pajzsok
- Nagy fegyverek

### Páncél MGT

```
1 MGT → -1 KÉ, TÉ

Vértviselet fortély
 1.fok: -15 MGT (könnyűvértre)
 2.fok: -30 MGT
 3.fok: -35 MGT
```

Képzettségpróbáknál is csökkenjen a büntetés, a [Vértviselet](https://github.com/kaktusztea/szilankrpg/blob/master/md/fortelyok.harci/vertviselet.md) fortély fokjai által?

### [Felszerelés MGT](https://github.com/kaktusztea/szilankrpg/blob/master/md/012_kalandozok_elotortenet_szemelyiseg_felszereles.md)

Minden túlcsorduló pont, amely a ****Felszerelés keretet**** negatívba viszi, pontonként `+3 MGT` hatást okoz, amelyre nem vonatkozik a Vértviselet fortély mérséklő hatása.

### [Pajzs MGT](https://github.com/kaktusztea/szilankrpg/blob/master/md/064_02_09_pajzsok_pajzshasznalat.md)

Az ****MGT**** jellegű büntetéseket beépítettük a Pajzshasználat `TÉ` levonásaiba - így nem igényelnek játék közbeni számítást.

<br />

---
### 1️⃣ Mozgást igénylő Képzettségpróbák

#### Vértek fejezetből

```
1 MGT → -1/5 mozgást igénylő képzettségpróbákra (lefele kerekítve)
  → MGT értékét NEM csökkenti a Vértviselet fortély!
```

#### Pajzs hatása fizikai képzettségpróbára

A kézben tartott pajzs hátrányokat okozhat az egyes Képzettségpróbáknál - méretétől függően. Ezt [Státuszként](082_statuszok.md#%EF%B8%8F-pajzs-akad%C3%A1lyoztat%C3%A1sa-1-2) kezeljük.

`Hátrány-1;2`: amennyiben az adott szituáció megkívánja, KM dönt.

<br />

---
### 2️⃣ Mozgást igénylő Tulajdonságpróbák

#### Vértek fejezetből

```
Tulajdonságpróbákra alapból nem jár MGT-ből származó büntetés,
  de helyzet-függően a KM adhat
```

#### Pajzs hatása fizikai Tulajdonságpróbákra

A kézben tartott pajzs hátrányokat okozhat az egyes Tulajdonságpróbáknál - méretétől függően. Ezt [Státuszként](082_statuszok.md#%EF%B8%8F-pajzs-akad%C3%A1lyoztat%C3%A1sa-1-2) kezeljük.

`Hátrány-1;2`: amennyiben az adott szituáció megkívánja, KM dönt.


####  `MODELL-B` dobásmód MGT értékétől függően

- `0-10`: nincs bünti
- `11-20`: `Hátrány-1` próbákra
- `21-30`: `Hátrány-2` próbákra
- `31-40` : nem dobhat (`Hátrány-3`)
- `41-50` : dobás levonódik (`Hátrány-4`)
- `51+` : nagyobb dobás levonódik (`Hátrány-5`)

<br />

---
## [Lándzsa, Lovas kopják harcértékeit meghatározni](https://github.com/kaktusztea/szilankrpg/blob/master/md/068_08_lovas_fegyverek.md)


- Lándzsa (spear)
- Lovas kopják (lance)
  - 2 fajta kopja legyen: sima, nehézlovas
  - általában eltört/beletört találatkor

<br />

---
## [Ostorharcos fegyverek](https://github.com/kaktusztea/szilankrpg/blob/master/md/068_006_ostorharc_fegyverek.md) harcértékei

Meghatározni őket.

<br />

---
---
# Fortélyok📍

## [Harcos elme](https://github.com/kaktusztea/szilankrpg/blob/master/md/fortelyok.harci/harcos_elme.md) - 4.fok

Jó így?

Követelmény:
- Önuralom: `+4`
- Összpontosítás - `12.szint`
- Harcmodor - `12.szint`

Plusz:
- Minden körben [Összpontosítás](https://github.com/kaktusztea/szilankrpg/blob/master/md/kepzettsegek.primer.misztikus/osszpontositas.md) képzettségpróba: (`15 + ellenfelek száma`). Ha a követelmények nem adottak, vagy a próba sikertelen, akkor csak a `3. fok` hatásait kapja meg a karakter.

<br />

---
## Harci akrobatika

Harci akrobatika mehessen szálfegyverrel is? Szerintem igen, de csak könnyű páncélban (max 10?? MGT).

De pl. alabárddal már ne? Azt nagyon nehéz. Valami egyszerű általános szabályt hozni.

<br />

---
## [Éneklés](https://github.com/kaktusztea/szilankrpg/blob/master/md/fortelyok.szabad/enekles.md) Szabad Fortély

Befolyásolást is terjessze ki? (énekkel elbájolni)

Ellene: **Emberismeret + Éneklés**? Vagy ez ne adjon? Az éneklés ismerete nem ad segítséget egy igéző ének ellen..

<br />

---
## Állatcsoport Szabad Fortélyok

Már voltak, de törölve lettek. Miért történt ez? Túl kicsi terület fedtek le..?

<br />

---
## Módosítók konvertálása Hatásokká

Meghatározni egy elvet, hogy hol van Előny-Hátrány és hol bónusz/levonás.

Bálint: esetleg ami harci, ott Előny-Hátrány, mert ott lehet a Harci taktikákkal plusz/mínuszt adni. Ami nem harci, ott lehet plusz/mínusz.

- [Hidegvér fortély](https://github.com/kaktusztea/szilankrpg/blob/master/md/fortelyok.altalanos/hidegver.md)
  - Pluszok helyett legyenek inkább `Előny+1` jellegű hatások?
  - Úgy felvenné bárki?
- [Képzett célzás fortély](https://github.com/kaktusztea/szilankrpg/blob/master/md/fortelyok.tavharc/kepzett_celzas.md)
  - Pluszok helyett legyenek inkább `Előny+1` jellegű hatások?
  - Úgy felvenné bárki?
- [Lovas íjászat fortély](https://github.com/kaktusztea/szilankrpg/blob/master/md/fortelyok.tavharc/lovas_ijaszat.md)
  - Mínuszok helyett legyenek inkább `Hátrány-1` jellegű hatások?

<br />

---
---
## Karakteralkotás:  Tulajdonságok `+4/+5` foka

[Kidolgozni őket](https://github.com/kaktusztea/szilankrpg/blob/master/md/014_01_tulajdonsagok.md)

<br />

---
---
## Harcrendszer: Hárítófegyverek

Kapcsolódó fortély: [Hárítófegyver-használat](https://github.com/kaktusztea/szilankrpg/blob/master/md/fortelyok.harci/haritofegyver_hasznalat.md)

Az alábbi fegyverek nincsenek benn még fegyver-táblázatokban.

- Alkarvédő
  - közelharci fegyverek ellen `VÉ:+10`, egykezes, pengefegyverek ellen `VÉ:+5`. Ennél nagyobb fegyverek ellen nem véd. (Ha mindkét karon van, akkor is csak a fenti harcértékek az irányadóak, további bónusz nem jár)
    
- Köpeny
  - ⭕TODO
    
- Csatakesztyű
  - ⭕TODO
    
- Tonfa
  - értékeit lásd a „Közelharci fegyverek harcértékei” fejezetben
  - spec: ⭕TODO
    
- Fejvadászkard
  - értékeit lásd a „Közelharci fegyverek harcértékei” fejezetben
  - spec: ⭕TODO

<br />

---
## Harcrendszer: SFÉ, Páncél struktúrák

[Hangolni az értékeket](https://github.com/kaktusztea/szilankrpg/blob/master/md/069_02_SFE.md#1-p%C3%A1nc%C3%A9l-strukt%C3%BAr%C3%A1k)

<br />

---
## Harcrendszer: Átnézni az összes fegyver harcértéket együtt

Jók -e az aktuális értékek.

<br />

---
---
# Képzettségek 📍

## Képzettségpróba

Számítson, ha biztos tudásból van meg?

Számítson, hogy mennyivel lett meg, vagy mennyivel lett rontva?

Példa:
- `[1;2]` - mérsékelt sikertelenség
- `>2` - kudarc

<br />

---
###  [Lopakodás/rejtőzés](https://github.com/kaktusztea/szilankrpg/blob/master/md/kepzettsegek.primer.altalanos/lopakodas_rejtozes.md) képzettség felülvizsgálata

- Biztos tudás (TODO)
- Látás és Hallás észlelést külön vegyük? 2 próba 2 célszámmal??

### [Akrobatika](https://github.com/kaktusztea/szilankrpg/blob/master/md/kepzettsegek.primer.altalanos/akrobatika.md) képzettség felülvizsgálata

Átnézni

<br />

---
## Ősi nyelv ismerete képzettség

[Márk játszótere itt: STUDY.osi.nyelv.ismerete](STUDY.osi.nyelv.ismerete)

Eléggé összefolyik most a "Tradíció - ősi faj" (pl. [Dzsenn](https://github.com/kaktusztea/szilankrpg/blob/master/md/053_02_dzsenn_tradicio.md)) és az "Ősi nyelv ismerete". Ezt tisztázni.

A "Faj - Dzsenn" Tradíció automatice ad varázslás Tradíciót...?? Miért?

→ [Elemi sík nyelve fortély](https://github.com/kaktusztea/szilankrpg/blob/master/md/fortelyok.misztikus/elemi_sik_nyelve.md) vs Ősi nyelv ismerete??

<br />

---
---
# Méregrendszer

## Mérgek hatása

- Másodlagos hatás: A mérgeknek lehet ún. **Másodlagos hatása**, amely a sikeres próba esetén következik be. Ennek hatása legfeljebb a rendes hatásnál 1-el ⭕(2-vel???)⭕ alacsonyabb kategóriájú lehet. (Pl. Halál→Életveszély(⭕vagy Bódulat⭕)). Mi legyen az alap?
- Hatás időtartama: ??
- Fájdalom mértéke (a fájdalmat okozó mérgeknél): ??
- Milyen képzettség és milyen képzettségpróba kell
  - Mérgezés gyógyításához
  - Mérgezés felismeréséhez

### "Alvás": melyik "Hatás" kategóriába tartozzon?

Most a legenyhébben van (1), de lehet, hogy nehezebb alvást előidézni, mint pl. bódulatot...?

<br />

---
## [Fáradtság Pont](https://github.com/kaktusztea/szilankrpg/blob/master/md/061_02_faradsag_pont.md) mint hatás

Sok méregnek `FP` hatása lehet. Ezt is belevenni a modellbe.

<br />

---
## [Hatás súlyossága](https://github.com/kaktusztea/szilankrpg/blob/master/md/151_meregkeveres_szabalyai.md#2-hat%C3%A1sa-s%C3%BAlyoss%C3%A1ga) táblázat

Jók az értékek a táblázatban?

<br />

---
---
# Hátterek 📍

## Potenciális új Karma-Háttér ötletek

Ezeket átnézni.

### 🟡 Orwella érintése

- Karma Háttér legyen, vagy varázslat , esetleg varázslat hatása?
- látszik az Aurán

### 🟡 Szolgalelkű

Nagyhatalmú emberek mellett érzed jól magad. Állandó késztetést érzel a seggnyalásra.

A "nagy emberek" Befolyásolás képzettségpróbájuk ellen `Hátrány-1` büntetésed van.

### 🟡 Bölcs Tanító

Több karaktert segítettél fejlődni, tanítottál vagy mentoráltál hosszabb időn keresztül.

Hatás:
- Pro: A tanítványaid tisztelnek, és hajlandóak segíteni neked. Bölcsességed miatt könnyebben nyersz elismerést és bizalmat.
- Kontra: Ha egy tanítványod elárul vagy kudarcot vall, az a te hírnevedet is csorbítja.

---
### 🟡 Árnyjáró

Hosszú időt töltöttél rejtőzködve, árnyékban tevékenykedve, észrevétlenül mozogva.

Hatás:
- Pro: Könnyebben rejtőzködsz és lopakodsz, az árnyékok szinte a szövetségeseiddé válnak.
- Kontra: Az emberek nehezen bíznak meg benned, és gyakran gyanakodva tekintenek rád.

---
### 🟡 Áldott

Egy isteni entitás vagy szent hely áldását kaptad meg valamilyen hőstettedért.

Hatás:
- Pro: Bizonyos helyzetekben természetfeletti szerencséd van, vagy kisebb csodák történnek körülötted.
- Kontra: Az áldás elveszhet, ha méltatlanná válsz rá.

---
### 🟡 Kalandor

Számos különböző helyet bejártál, és kalandok során bizonyítottad rátermettségedet.

Hatás:
- Pro: Könnyebben alkalmazkodsz új helyzetekhez és környezetekhez.
- Kontra: Gyakran vonzod a bajt, és mások is hajlamosak kihasználni a tapasztalataidat.

---
### 🟡 Átokhordozó

Egy erős átok sújtott, amelyet valamilyen tetteddel érdemeltél ki.

Hatás:
- Pro: Az átok különleges képességeket is adhat, például immunitást bizonyos hatásokkal szemben.
- Kontra: Az átok folyamatosan negatív hatással van rád, például balszerencsét hoz vagy gyengíti az aurádat.

---
### 🟡 Természet Gyermeke

Hosszú időt töltöttél a vadonban, és szoros kapcsolatot alakítottál ki a természettel.

Hatás:
- Pro: Könnyebben boldogulsz a természetben, és az állatok barátságosabbak veled.
- Kontra: A városi környezetben nehezebben alkalmazkodsz, és az emberek furcsának találhatnak.

Ezek az ötletek a játék világához és hangulatához igazíthatók, hogy még jobban illeszkedjenek a történethez és a karakterekhez.

<br />

---
---
## Tradíciók vs Faj Tradíciók 📍

Csak Faji Tradíció mellé lehet felvenni még egy másik Tradíciót?

→ [Karakter pontok (KP) elosztása](https://github.com/kaktusztea/szilankrpg/blob/0.4.3.3/md/010_karakteralkotas.md#karakter-pontok-kp-eloszt%C3%A1sa) fejezet

<br />

---
---
# Szituációk📍

## [Álcázás/álruha](https://github.com/kaktusztea/szilankrpg/blob/master/md/kepzettsegek.szekunder/alcazas_alruha.md) vs. Észlelés VAGY Emberismeret??

- Álcázás/álruha véglegesítése
- Szituációk kidolgozása
