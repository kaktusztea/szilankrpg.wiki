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
## [Érintő taktika](https://github.com/kaktusztea/szilankrpg/blob/master/md/065_02_harci_taktikak.md#%C3%A9rint%C5%91-taktika-)

Jó így...?

```
KÉ:0, TÉ:0, VÉ:-10
```

✅ **Kezdeményező taktikával** együtt

✅ **Kiváró taktikával** együtt

❌ Más taktikával együtt

Ha csak meg akarunk érinteni valakit harc közben, az könnyebb, mint puszta kézzel sérülést okozó támadást végbevinni. Az Érintő támadásnál a Puszta kéz harcértékei ezért a fentiek. Tehát a támadásra kisebb a büntetés, a védekezés viszont nem változik.


⚜️
- nem csak kézzel, hanem bármivel
- Nincs sebzés
- `TÉ:+10`

<br />

---
## [Zavar (3) Sokk](https://github.com/kaktusztea/szilankrpg/blob/master/md/082_statuszok.md#%EF%B8%8F-zavar-3-sokk)

A kijövős próbát milyen gyakran kelljen/lehet dobni?

⚜️
- Összpontosítás próba ekkor:
    - mikor bekapja a sokkot
    - utána mikor nyugi lesz (VÉ visszanyerés)
    - rontás esetén utána `20-Önuralom` perc után enyhül 2-esre automatikusan, ami 2 kör után enyhül 1-esre
- Kihozni belőle
    - (Emberismeret + Érzékenység) próba vs 12 (Nehéz ellen) - kihozza Zavar (2)-be, ami 2 kör alatt elmúlik
    - Mágiával kihozni (1, 2, 3 szintet enyhít)

<br />

---
## Új harci taktika

Kevesebb támadás hatására nincs TÉ levonás a második+ támadásokra.

#### ⚜️ AGÓRA

`-1` támadásért cserébe `1 db` levonós támadás már nem levonós lesz.

<br />

---
## Harc alakzatban 

`1.` [Személyek száma utáni VÉ bónusz](https://github.com/kaktusztea/szilankrpg/blob/master/md/065_03_harc_alakzatban.md#szem%C3%A9lyek-sz%C3%A1ma-ut%C3%A1ni-v%C3%A9-b%C3%B3nusz): jó ez a mérték?

```
+3 VÉ / fő
 Max 30 (3 x 10)
```

⚜️ Egyelőre legyen ez. MONITOR

`2.` [Alakzat vs alakzat](https://github.com/kaktusztea/szilankrpg/blob/master/md/065_03_harc_alakzatban.md#alakzat-vs-alakzat)
- Hogy menjen a Kezdeményezés? Milyen értékkel?
    - ⚜️ Menjen ugyanúgy ,mint a TÉ számítás (Alakzatharc képzettség bónusszal)
- max alakzat létszám, amit még kezelünk mennyi legyen? Most 20. ⚜️OK
- Meg lehessen lepni az alakzatot? Ha igen, akkor legyen Csoportos szellemi Észlelés próba? ⚜️ Igen, pont így.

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
 1.fok: -15 MGT
 2.fok: -30 MGT
 3.fok: -35 MGT
```

⚜️ `1.fok`: könnyűvértre - ne, csak erre. Törölni.


Képzettségpróbáknál is csökkenjen a büntetés, a [Vértviselet](https://github.com/kaktusztea/szilankrpg/blob/master/md/fortelyok.harci/vertviselet.md) fortély fokjai által?

⚜️ Igen.


### [Felszerelés MGT](https://github.com/kaktusztea/szilankrpg/blob/master/md/012_kalandozok_elotortenet_szemelyiseg_felszereles.md)

Minden túlcsorduló pont, amely a ****Felszerelés keretet**** negatívba viszi, pontonként `+3 MGT` hatást okoz, amelyre nem vonatkozik a Vértviselet fortély mérséklő hatása.
⚜️ OK

### [Pajzs MGT](https://github.com/kaktusztea/szilankrpg/blob/master/md/064_02_09_pajzsok_pajzshasznalat.md)

Az ****MGT**** jellegű büntetéseket beépítettük a Pajzshasználat `TÉ` levonásaiba - így nem igényelnek játék közbeni számítást.

⚜️ OK

<br />

---
### 1️⃣ Mozgást igénylő Képzettségpróbák

#### Vértek fejezetből

```
1 MGT → -1/5 mozgást igénylő képzettségpróbákra (lefele kerekítve)
  → MGT értékét NEM csökkenti a Vértviselet fortély!
```

⚜️ Ez Sztornó! Helyette Előny/Hátrány.

#### Pajzs hatása fizikai képzettségpróbára

A kézben tartott pajzs hátrányokat okozhat az egyes Képzettségpróbáknál - méretétől függően. Ezt [Státuszként](082_statuszok.md#%EF%B8%8F-pajzs-akad%C3%A1lyoztat%C3%A1sa-1-2) kezeljük.

`Hátrány-1;2`: amennyiben az adott szituáció megkívánja, KM dönt.

⚜️ OK

<br />

---
### 2️⃣ Mozgást igénylő Tulajdonságpróbák

#### Vértek fejezetből

```
Tulajdonságpróbákra alapból nem jár MGT-ből származó büntetés,
  de helyzet-függően a KM adhat 
```

⚜️ Hátrány-1,2-vel.

#### Pajzs hatása fizikai Tulajdonságpróbákra

A kézben tartott pajzs hátrányokat okozhat az egyes Tulajdonságpróbáknál - méretétől függően. Ezt [Státuszként](082_statuszok.md#%EF%B8%8F-pajzs-akad%C3%A1lyoztat%C3%A1sa-1-2) kezeljük.

`Hátrány-1;2`: amennyiben az adott szituáció megkívánja, KM dönt.

⚜️ OK


####  `MODELL-B` dobásmód MGT értékétől függően

- `0-10`: nincs bünti
- `11-20`: `Hátrány-1` próbákra
- `21-30`: `Hátrány-2` próbákra
- `31-40` : nem dobhat (`Hátrány-3`)
- `41-50` : dobás levonódik (`Hátrány-4`)
- `51+` : nagyobb dobás levonódik (`Hátrány-5`)

#### ⚜️ AGÓRA
Legyen ez! MODELL-B.


<br />

---
## Minden típusú Befolyásolás ellenszere az Emberismeret legyen?

Szóval ez legyen az ultimate "mágiaellenállás" az összes Befolyásolás ellen?

⚜️ Igen, de a Szabad Fortély kiterjesztések büntije itt is számít.

<br />

---
## Státuszok: Hátrány megszűntetése

⚜️ Nem kell, KM dönt a kiváltó ok ismerete alapján.

<br />

---
---
# Fortélyok📍

## [Harcos elme](https://github.com/kaktusztea/szilankrpg/blob/master/md/fortelyok.harci/harcos_elme.md) - 4.fok

Jó így? Márk szerint nem, Bálint szerint igen. Freevo?

Minden körben [Összpontosítás](https://github.com/kaktusztea/szilankrpg/blob/master/md/kepzettsegek.primer.misztikus/osszpontositas.md) képzettségpróba: (`15 + ellenfelek száma`). Ha a követelmények nem adottak, vagy a próba sikertelen, akkor csak a `3. fok` hatásait kapja meg a karakter.

<br />

---
## [Akrobatika](https://github.com/kaktusztea/szilankrpg/blob/master/md/kepzettsegek.primer.altalanos/akrobatika.md)

- A képzettség felülvizsgálata, átnézni
- Harci akrobatika mehessen szálfegyverrel is? Szerintem igen, de csak könnyű páncélban (max 10?? MGT).De pl. alabárddal már ne? Azt nagyon nehéz. Valami egyszerű általános szabályt hozni.

<br />

---
## [Éneklés](https://github.com/kaktusztea/szilankrpg/blob/master/md/fortelyok.szabad/enekles.md) Szabad Fortély

Befolyásolást is terjessze ki? (énekkel elbájolni)

Ellene: **Emberismeret + Éneklés**? Vagy ez ne adjon? Az éneklés ismerete nem ad segítséget egy igéző ének ellen..

⚜️ Csak mágikus esetben.

⚜️ Hagyományos esetben az ének 

⚜️ (Előadóművészet + Csábítás) -nak az éneklés csak a "közvetítő közege".

⚜️ Előadóművészet magas szintje (12+) szellemi/érzelmi Státuszokat okozhat

<br />

---
## Módosítók konvertálása Hatásokká

Meghatározni egy elvet, hogy hol van Előny-Hátrány és hol bónusz/levonás.

Bálint: esetleg ami harci, ott Előny-Hátrány, mert ott lehet a Harci taktikákkal plusz/mínuszt adni. Ami nem harci, ott lehet Előny-Hátrány.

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

[Kidolgozni őket](https://github.com/kaktusztea/szilankrpg/blob/master/md/014_01_tulajdonsagok.md). Többen együtt.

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

Számítson, ha biztos tudásból van meg?  ⚜️ Ne.

⚜️ Ha `6` vagy annál több különbséggel elcseszted, akkor nagyon elcseszted.

⚜️ Ha `6` vagy annál több különbséggel sikeres, akkor nagyon nagy siker. KM meséli le.


<br />

---
###  [Lopakodás/rejtőzés](https://github.com/kaktusztea/szilankrpg/blob/master/md/kepzettsegek.primer.altalanos/lopakodas_rejtozes.md) képzettség felülvizsgálata

- Biztos tudás (TODO)
- Látás és Hallás észlelést külön vegyük? 2 próba 2 célszámmal??

<br />

---
## Tradíciók vs Faj Tradíciók 📍

Csak Faji Tradíció mellé lehet felvenni még egy másik Tradíciót?

→ [Karakter pontok (KP) elosztása](https://github.com/kaktusztea/szilankrpg/blob/0.4.3.3/md/010_karakteralkotas.md#karakter-pontok-kp-eloszt%C3%A1sa) fejezet

<br />

---
## Ősi nyelv ismerete képzettség

[Márk játszótere itt: STUDY.osi.nyelv.ismerete](STUDY.osi.nyelv.ismerete)

Eléggé összefolyik most a "Tradíció - ősi faj" (pl. [Dzsenn](https://github.com/kaktusztea/szilankrpg/blob/master/md/053_02_dzsenn_tradicio.md)) és az "Ősi nyelv ismerete". Ezt tisztázni. ⚜️Márk szerint ezen túl vagyunk.

A "Faj - Dzsenn" Tradíció automatice ad varázslás Tradíciót...?? Miért?

→ [Elemi sík nyelve fortély](https://github.com/kaktusztea/szilankrpg/blob/master/md/fortelyok.misztikus/elemi_sik_nyelve.md) vs Ősi nyelv ismerete??

<br />

---
---
# Hátterek 📍

## Potenciális új Karma-Háttér ötletek

Ezeket átnézni.

### 🟡 Orwella érintése

- Karma Háttér legyen, vagy varázslat , esetleg varázslat hatása?
- látszik az Aurán

---
### 🟡 Bölcs Tanító ⚜️OK

Több karaktert segítettél fejlődni, tanítottál vagy mentoráltál hosszabb időn keresztül.

Hatás:
- Pro: A tanítványaid tisztelnek, és hajlandóak segíteni neked. Bölcsességed miatt könnyebben nyersz elismerést és bizalmat.
- Kontra: Ha egy tanítványod elárul vagy kudarcot vall, az a te hírnevedet is csorbítja.

---
### 🟡 Árnyjáró ⚜️OK

Hosszú időt töltöttél rejtőzködve, árnyékban tevékenykedve, észrevétlenül mozogva.

Hatás:
- Pro: Könnyebben rejtőzködsz és lopakodsz, az árnyékok szinte a szövetségeseiddé válnak.  Lopakodás/rejtőzés sötétben: `+3`
- Kontra: Az emberek nehezen bíznak meg benned, és gyakran gyanakodva tekintenek rád. Befolyásolás próbád (pozitív): `-3`  (amivel pozitív érzést érnél el, pl. bizalom)

---
### 🟡 Áldott ⚜️OK

Egy isteni entitás vagy szent hely áldását kaptad meg valamilyen hőstettedért.

Hatás:
- Pro: Bizonyos helyzetekben természetfeletti szerencséd van, vagy kisebb csodák történnek körülötted.
- Kontra: Az áldás elveszhet, ha méltatlanná válsz rá.

---
### 🟡 Áldáshordozó (?) ⚜️OK

Egy nagy erejű entitás hatásait hordozod, ami járhat pozitív (főleg) és  egatív hatásokkal.
Az áldás/lény nem ellened jött létre, nem kifejezetten számodra szól.

---
### 🟡 Világlátott ⚜️OK

Számos különböző helyet bejártál, és kalandok során bizonyítottad rátermettségedet.

Hatás: Könnyebben alkalmazkodsz új helyzetekhez és környezetekhez. KM figyelmét felhívhatod rá. Nincs rá mechanika.

---
### 🟡 Átkozott ⚜️OK

Meg lettél átkozva.

---
### 🟡 Átokhordozó (?) ⚜️OK

Egy nagy erejű entitás hatásait hordozod, ami járhat pozitív és (főleg) negatív hatásokkal.
Az átok/lény nem ellened jött létre, nem kifejezetten ellened szól.

Pl. Aquir ereklye, amitől nem tudsz megszabadulni.

---
### 🟡 Természet Gyermeke ⚜️OK

Hosszú időt töltöttél a vadonban, és szoros kapcsolatot alakítottál ki a természettel. Nem tájegységhez kötött (!)

Hatás:
- Pro: Könnyebben boldogulsz a természetben: szerencséd van, és az állatok barátságosabbak veled.
- Kontra: A városi környezetben nehezebben alkalmazkodsz, és az emberek furcsának találhatnak.

<br />

---
---
# Szituációk📍

## [Álcázás/álruha](https://github.com/kaktusztea/szilankrpg/blob/master/md/kepzettsegek.szekunder/alcazas_alruha.md) vs. Észlelés VAGY Emberismeret??

- Álcázás/álruha véglegesítése
- Szituációk kidolgozása

⚜️ Észlelés
