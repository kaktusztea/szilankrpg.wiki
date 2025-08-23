# Következő lépések a fejlesztésben

<br />

---
## Képzettségpróba

Számítson, ha **biztos tudásból** van meg?  ⚜️ Ne.

⚜️ Ha `6` vagy annál több különbséggel (2 tudás fok) elcseszted, akkor nagyon elcseszted.

⚜️ Ha `6` vagy annál több különbséggel (2 tudás fok) sikeres, akkor nagyon nagy siker. KM meséli le.

🟣 [@Freevo](https://github.com/FrivalszkyP): mit gondolsz?

<br />

---
## Új harci taktika

⚜️ `-1` támadásért cserébe `1 db` levonós támadás már nem levonós lesz.

<br />

---
## [Éneklés](https://github.com/kaktusztea/szilankrpg/blob/master/md/fortelyok.szabad/enekles.md) Szabad Fortély

Befolyásolást is terjessze ki? (énekkel elbájolni)

Ellene: **Emberismeret + Éneklés**? Vagy ez ne adjon? Az éneklés ismerete nem ad segítséget egy igéző ének ellen..

⚜️ Csak mágikus esetben.

⚜️ Hagyományos esetben az ének csak szórakoztat.

⚜️ (Előadóművészet + Csábítás) -nak az éneklés csak a "közvetítő közege".

⚜️ Előadóművészet magas szintje (12+) szellemi/érzelmi Státuszokat okozhat

<br />

---
## Módosítók vs Hatások

Elv:
- a Státusz jellegű dolgok (Státuszok, Harci helyzetek) esetén használjuk az Előny/Hátrány modellt.
- A többi esetben (fortély bónusza) pedig plusz/mínusz kontansokat.

<br />

---
## Lovas fegyverek fejezet bővítése

- Lovas fegyverekhez beírni h hogyan megy a kard, stb. forgatása lovon.
- Kopjával egymás mögött vonalban levő ellenfeleket lehet támadni

<br />


---
## [ADR: Faji képzettségek](ADR.faji.kepzettsegek.md)

Rendszerezni a modelleket. Most csak be van hányva oda minden.

Kapcsolódik: [Karakter pontok (KP) elosztása](https://github.com/kaktusztea/szilankrpg/blob/0.4.3.3/md/010_karakteralkotas.md#karakter-pontok-kp-eloszt%C3%A1sa) fejezet

<br />

---
## Gyűjtő oldal: Státuszok hatása Tulajdonságpróbákra, Képzettségpróbákra

Van már?

- Milyen Státuszok milyen hatással vannak a Tulajdonságpróbákra, Képzettségpróbákra.
- Szellemi és fizikai külön legyen?
- Szociális képzettségpróbákra (13 van)

Módosító körülmények
- Eszmélet: Bódultság Státusz: Hátrány-1 képzettségpróbára
- Eszmélet: Kábultság Státusz: Hátrány-2 képzettségpróbára

Ez kell minden képzettségnél vagy csak hivatkozni a gyüjtő oldalra?

<br />

---
## Harcmodor

- https://github.com/kaktusztea/szilankrpg/blob/master/md/kepzettsegek.primer.harci/harcmodor.md
- yaml-el szinkronizálni

<br />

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
## [Képzett célzás](https://github.com/kaktusztea/szilankrpg/blob/master/md/fortelyok.tavharc/kepzett_celzas.md) fortély

- `MODELL-A`: `1` célzással eltöltött kör után `+20 CÉ` módosítót kapsz. Nem additív.  (aktuális modell)
- `MODELL-B`: Szorzót csökkentse inkább

<br />

---
## Új Státusz: Lefagyasztott / lassított?

- Lefagyasztott (1)
  - Mozgás - lassulás
  - Hátrány-1 támadó dobás

Lefagyasztott (2)
  - Mozgás - lassulás
  - Hátrány-2 támadó dobás

<br />

---
## `4` képzettség: előadóművészet, etikett, képzőművészet, művészetismeret

Mindegyiknél szerepel ez:

"[Kultúrkör](../fortelyok.kiemelt/kulturkor.md): Ha érintett az adott kultúrkör. Enélkül érvényes a levonás mindegyik meglevő művészeti ágra."

Ez a `-3` levonás?

<br />

---
## [TODO elemek újabb összegyűjtése](MONITOR#todo-elemek-work-port%C3%A1lra)

NEXT, AGÓRA alá a TODO és ⭕ elemeket (grep)

<br />

---
## [Álcázás/álruha](https://github.com/kaktusztea/szilankrpg/blob/master/md/kepzettsegek.szekunder/alcazas_alruha.md)  szituáció

Kidolgozni.

Álcázás/álruha vs. Észlelés
  VAGY
Álcázás/álruha vs. Emberismeret??

- Álcázás/álruha véglegesítése
- Szituációk kidolgozása

⚜️ Észlelés



---
## Szituáció: Meglepetésből pontra támadás max TÉ taktikával

Meglepetés + Pontra támadás manőver + Maximális Támadó taktika (`TÉ:+15, VÉ:-30`)

- Tesztelni, majd leírni.
- tesztelni a kumulatív bónuszokat
- Manőver - Végrehajtás fázis
  - jár a Meglepetés bónusza: `Előny+1` Támadó dobásra
  - plusz a szokásos `TÉ:+20`, ami ennél a fázisnál jár (Manőver függő)
- Manőver - Ellenpróba fázis
  - Nehézség: `-3`
    - Ez lehet, hogy túl sok bónusz és hagyjuk ki?
    - Esetleg ez is `Előny+1` dobással menjen inkább?
  - lehet `MP`-t is beletenni

<br />

---
# [Képzettségek kidolgozása](TODO.kepzettsegek) 📍

<br />

## [Ősi nyelv ismerete](https://github.com/kaktusztea/szilankrpg/blob/master/md/kepzettsegek.primer.misztikus/osi_nyelv_ismerete.md)

Márk játszótere itt: [STUDY: Ősi nyelv ismerete](STUDY.osi.nyelv.ismerete)

Eléggé összefolyik most a "Tradíció - ősi faj" (pl. [Dzsenn](https://github.com/kaktusztea/szilankrpg/blob/master/md/053_02_dzsenn_tradicio.md)) és az "Ősi nyelv ismerete". Ezt tisztázni. ⚜️Márk szerint ezen túl vagyunk.

A "Faj - Dzsenn" Tradíció automatice ad varázslás Tradíciót...?? Miért?

→ [Elemi sík nyelve fortély](https://github.com/kaktusztea/szilankrpg/blob/master/md/fortelyok.misztikus/elemi_sik_nyelve.md) vs Ősi nyelv ismerete??

---
## [Akrobatika](https://github.com/kaktusztea/szilankrpg/blob/master/md/kepzettsegek.primer.altalanos/akrobatika.md)

- A képzettség felülvizsgálata, átnézni
- Harci akrobatika mehessen szálfegyverrel is? Szerintem igen, de csak könnyű páncélban (max 10?? MGT).De pl. alabárddal már ne? Azt nagyon nehéz. Valami egyszerű általános szabályt hozni.

---
###  [Lopakodás/rejtőzés](https://github.com/kaktusztea/szilankrpg/blob/master/md/kepzettsegek.primer.altalanos/lopakodas_rejtozes.md) képzettség felülvizsgálata

- Biztos tudás (TODO)
- Látás és Hallás észlelést külön vegyük? 2 próba 2 célszámmal??

<br />