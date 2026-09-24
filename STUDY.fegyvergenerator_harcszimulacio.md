# Fegyvergenerátor — Kör-alapú harci szimuláció (első hangolási kör)

> Kapcsolódik: [Fegyvergenerátor](STUDY.fegyvergenerator_v2) · [Fegyvergenerátor — Tőrkard példa](STUDY.fegyvergenerator_summa)
>
> Script: `code/balance/fegyvergenerator_harcszimulator.py` · Futtatás: `python3 code/balance/fegyvergenerator_harcszimulator.py`

## Javítási kör (2026-09-24, a script-doksi konzisztencia-ellenőrzése után)

Az első verzió és a `harcszimulacio.spec.md` szisztematikus összevetése 4 valós eltérést talált, mindet javítottuk:

1. **Merevvértviselet 3.fok VÉ+3 bónusz hiányzott** (§10.1, §3.10) — merev páncél (pikkely/lemez) + ≥70% lefedettség esetén a fortély 3.fokja +3 VÉ-t ad, ez korábban nem volt implementálva. A `Profil` bővítve `pancel_sisak`/`pancel_vegtagvedettseg` mezőkkel a lefedettség-számításhoz.
2. **Merev-páncél detektálás hardcode-olt, hibára hajlamos kifejezés volt** (`and`/`or` keverve zárójel nélkül) — most a `konstansok.json → páncél_struktúrák[].merev` explicit mezőjéből jön.
3. **Roham/Öngyilkos roham "ha betalál, a büntetés megszűnik" kivétel hiányzott** (§7 taktika-tábla) — most a találat pillanatában (nem csak a kör végén) lejár a taktika, hogy a rohamozó saját VÉ-je már a védő azonnali visszatámadásakor se legyen büntetve.
4. **Páncél-inkonzisztencia a forgatókönyvekben** — a `pancel_oszaly` paraméter (ami a sebzésjelleg×páncél mátrixot választja) korábban NEM állította át a karakter tényleges `Profil.pancel_struktura`/SFÉ/MGT mezőit, ezért minden "páncél variáns" teszt valójában a karakter alap (lánc/sodrony) MGT/SFÉ-jével futott, csak a támadó SP-bónusza változott. Új `pancel_profil_mezok()` helper biztosítja az összhangot.

A 4. javítás jelentősen megnövelte a "merev páncél" szituáció harchosszát (5,25 → 11,54 kör), ami várt és helyes: két, valóban lemez/pikkely páncélt viselő fél között a magas MGT/SFÉ miatt a harckeret és az áthatoló sebzés is lecsökken.

## Cél

A `fegyvergenerator_balansz.py` statikus metrikái (egy csapás sebzése páncélonként, tempó-arány) nem mutatják meg, hogy egy fegyver **valódi, kör-alapú harcban** hogyan teljesít — a harckeret, a támadásszám, a VÉ-erózió és a túlerő-dinamika csak kör-motorban látszik. Ez a szkript a `harcszimulacio.spec.md` §3-§6 formuláit implementálja a fegyvergenerátor fegyvereire.

## Metodológia

- **Karakter-profil**: minden teszt azonos "referencia" profillal megy mindkét oldalon (TSz 10, Erő/Edzettség/Ügyesség/Gyorsaság 3, HM_TÉ 15/HM_VÉ 13, harcmodor szint 8, Fájdalomtűrés 7, Mesterfegyver 2.fok, Merevvértviselet 3.fok) — **csak a fegyver változik**. Ez izolálja a fegyver hatását a karakter-építéstől.
- **"Gyengébb ellenfél" (pribék)**: TSz 5, alacsonyabb tulajdonságok, harcmodor szint 5, Fájdalomtűrés/Mesterfegyver nélkül — a `harcszimulacio.spec.md` REF-D mintája.
- **1:1 összevetés**: minden fegyvert egy FIX referencia-fegyver ("Kard, hosszú") ellen mérünk, nem N² páros-mátrixot (66 fegyvernél az utóbbi ~2145 pár lenne, feleslegesen sok).
- **Célválasztás politika**: "legveszélyesebb gyenge" — élő, harcképes ellenfelek közül a legkisebb hátralévő ÉP-vel/VÉ-vel rendelkezőt célozza (nem vaktában, nem a legerősebbet).
- **k20T forrás** (`harcszimulacio.spec.md` §13.1, nyitott kérdés): **közös kocka** — a sikertelen támadás VÉ-csökkentésének extra tagja a már eldobott támadó-dobás k20-ából jön, nem külön dobásból. *(Döntés: 2026-09-24. Hatása: ha a VÉ-különbség kicsi a felek közt, ez a tag gyakran nullázódik — lásd a script docstringjét. Ha a fegyverek sorrendje gyanúsan érzékeny erre, újra kell futtatni `K20T_FUGGETLEN = True`-val.)*
- **Sebzésjelleg×páncél mátrix**: a fegyvergenerátor SAJÁT mátrixa (`sebzesjelleg_pancel_matrix.yaml`, 5 sebzésjelleg × 5 páncélosztály), NEM a régi szabálykönyv flat Z/S/V bónusza — a generátor fegyvereit a saját WORK-paramétereik feltételezte mátrixszal kell mérni.
- **Manőverek**: kihagyva a base-line forgatókönyvekből (a spec §13.8 explicit óva int ettől hangolási tesztekben — a varianciájuk nagyobb, mint a mérendő különbség). A motorban elő van készítve az opt-in bekötés, de jelenleg nincs konkrét manőver-forgatókönyv futtatva.
- **Self-test**: a szkript minden futásnál előbb 5 motor-validáló állítást futtat (tükör-harc ~50%, 1:3 azonos erő → magányos veszít, hős dominál gyengébb ellen, monoton csökkenő túlerő-görbe, jobb SP-jű fegyver győz azonos gyengébb ellen) — ha ezek buknak, a forgatókönyvek nem futnak le.

## Eredmények

### 1:1, minden fegyver a referencia ("Kard, hosszú") ellen — lánc páncél

800 futás/fegyver. A táblázat a legjobb és legrosszabb végleteket mutatja (a teljes 66 soros lista a script kimenetében).

| Fegyver | Győzelem | Megjegyzés |
|---|---|---|
| Pika, keskeny/széles hegyű | **100%** | 2 kezes, hosszú lándzsa — extrém dominancia |
| Lándzsa, keskeny/átlagos/széles | 98–99% | ua. családba tartozó |
| Kard, Slan csatakard / kétkezes | 98% | nagy pengéjű, kétkezes |
| Alabárd | 98% | 3 aktoros, "nem ultimate" volt a szándék (lásd v2.md) |
| Kard, lovag | 57% | a Mesterfegyver 2.fok + Merevvértviselet a spec REF-A-ját tükrözi |
| Kard, hosszú (tükör) | 52% | önmagával ~50%, ahogy elvárt |
| Kard, rapír / hiequar | 31–33% | könnyebb kardvívó fegyverek |
| Tőr, Kés, Dzsambia | 0–5% | rövid, egykezes, kis SP |
| Kő, Puszta kéz, Vasököl | 0% | leggyengébb csoport, várt |

**⚠ Balansz-figyelmeztetés**: a Pika/Lándzsa/kétkezes-kard csoport 95–100%-os dominanciája **gyanúsan magas** — a statikus tempó-teszt (`fegyvergenerator_balansz.py`) ezt nem mutatta ilyen élesen, mert az csak az "egy csapás/Sebesség" arányt nézi, nem a `harckeret`/támadásszám és a VÉ-erózió teljes interakcióját. **Ez az első hangolási kör konkrét teendője**: a hosszú fegyverek TÉ/VÉ bázisértéke (`fegyverhossz` tábla) vagy Sebesség-büntetése valószínűleg finomhangolást igényel, mielőtt a generátor mérvadóvá válik. (A javítási kör — Merevvértviselet VÉ+3, konzisztens páncél-mezők — nem változtatta meg ezt a mintát, csak a "Kard, lovag" sorát mozdította feljebb, 50%→57%-ra, a Mesterfegyver+Merevvértviselet kombináció miatt.)

### Túlerő: Hős ("Kard, hosszú") N gyengébb (pribék) ellen — bőr páncél

400 futás/létszám.

| Felállás | Hős győz | Átlag hossz |
|---|---|---|
| 1:1 | 100% | 2,0 kör |
| 1:2 | 100% | 3,9 kör |
| 1:3 | 100% | 5,9 kör |
| 1:4 | 68% | 7,3 kör |
| 1:5 | 3% | 5,1 kör |
| 1:8 | 0% | 2,7 kör |

A törés 3→5 pribék között éles, de ez **nem hiba** — a szabálykönyv szándékolt viselkedése (`harcszimulacio.spec.md` §12): a túlerő hatása pontosan az, hogy egyszerre több VÉ-koptatás és sebzés éri a magányos felet, körönként, kumulatívan. 4 fő pribék körül van a hős "töréspontja" ezzel a konkrét karakter-build/fegyver kombinációval.

### N:N azonos erő, azonos fegyver ("Kard, hosszú", lánc páncél)

400 futás/létszám. Minden létszámnál ~50/50 körül kell legyen (szimmetrikus csapatok) — ez teljesül (49–55%), tehát a csapat-logika (célválasztás, kezdeményezési sorrend) nem visz be torzítást a létszám növelésével.

| Felállás | A oldal győz | Átlag hossz |
|---|---|---|
| 1v1 | 54,5% | 6,2 kör |
| 2v2 | 51,2% | 7,8 kör |
| 3v3 | 52,8% | 8,7 kör |
| 4v4 | 49,5% | 9,4 kör |

### Szituáció-variánsok ("Kard, hosszú" tükör-harc, A-oldal variál)

600 futás/variáns. A `pancel_oszaly` most már a karakter TÉNYLEGES páncél-struktúráját (SFÉ+MGT) is beállítja, nem csak a sebzésjelleg-mátrixot (l. Javítási kör, 4. pont) — ezért a "merev páncél" sor harchossza (11,5 kör) most reálisan tükrözi, mit jelent, ha mindkét fél valóban lemez/pikkely páncélt visel.

| Variáns | A győz | Átlag hossz | Megjegyzés |
|---|---|---|---|
| Csupasz páncél | 50% | 2,8 kör | nincs SFÉ/MGT, gyors, nyers harc |
| Bőr páncél | 47% | 5,4 kör | |
| Lánc páncél | 52% | 6,1 kör | |
| Merev páncél (pikkely) | 50% | **11,5 kör** | magas MGT/SFÉ → lassú harckeret, nagy kopás, hosszú harc |
| A-nak Hátulról támadás | 77% | 4,6 kör | Előny+1 TÉ, pajzs-VÉ kiiktatva — erős, de nem túlzó bónusz |
| A-nak Beszorított ellenfél | 79% | 4,7 kör | Előny+1 TÉ — hasonló erejű, mint a Hátulról támadás |
| A Roham taktikával | 57% | 4,9 kör | 1 csere után lejár (§13.5, javítva) — trade-off, nem dominál |
| A Támadó(2) taktikával | 39% | 4,7 kör | a VÉ−4 büntetés ebben a modellben nagyobb súlyú, mint a TÉ+2 haszna |
| A Teljes Védekezés taktikával | 0% (18,2 kör) | | passzív taktika — sosem sebez, csak húzza az időt; 1:1 duel-re nem alkalmas, ahogy elvárt |

## Motor-implementációs megjegyzések

- A Roham/Öngyilkos roham taktikák "1. oda-vissza csapás után lejár, és ha betalál a VÉ-büntetés megszűnik" szabályát (§7, §13.5) a motor explicit kezeli: a `roham_elhasznalt` flag találatnál ÉS tévesztésnél is beáll; TALÁLATNÁL a taktika azonnal (nem csak a kör végén) visszaáll `None`-ra, hogy a rohamozó saját VÉ-je a védő azonnali visszatámadásakor se legyen büntetve. **Ezt a session során hibaként találtuk és két lépésben javítottuk** — előbb csak a kör végi lejárat hiányzott, utána a találat-azonnali lejárat is (a script-doksi konzisztencia-ellenőrzésekor).
- A Merevvértviselet 3.fok VÉ+3 bónusz (§10.1) most a `konstansok.json → páncél_struktúrák[].merev` explicit mezőjéből + a `Profil.pancel_sisak`/`pancel_vegtagvedettseg` lefedettség-számításból jön (korábban teljesen hiányzott a motorból).
- A `pancel_oszaly` paraméter (ami minden forgatókönyv-függvényben a sebzésjelleg×páncél mátrixot választja) most a `pancel_profil_mezok()` helperen keresztül a karakter Profil SFÉ/MGT/struktúra mezőit IS beállítja — korábban ez a kettő szétcsúszott (a mátrix-oldal váltott, a karakter MGT/SFÉ-je végig a lánc/sodrony alapértéken maradt).
- A pengeviszony (§5.2) számításához a fegyvergenerátor `fegyverhossz` kategória-indexét (0-12) egy **becsült** "Pengehossz" skálára (0/0.5/1/1.5/2/3/4/5) képezzük le — ennek nincs kanonikus 1:1 megfeleltetése, csak az elő/hátrány IRÁNYÁT adja helyesen, ne kezeld pontos fizikai mértékként.
- Pajzs, hárítófegyver, kétkezes harc jelenleg **nincs** modellezve (a Profil nem tartalmaz ilyen mezőket) — minden teszt egyfegyveres fogással megy.

## Nyitott teendők (második hangolási kör)

1. **Lándzsás/kétkezes fegyverek dominanciájának vizsgálata** — a fentebb jelzett 95-100%-os győzelmi arány valószínűleg a `fegyverhossz` tábla TÉ/VÉ bónuszainak (vagy a Sebesség-büntetés hiányának) hangolást igényel.
2. **k20T érzékenységi vizsgálat** — futtatni a teljes 1:1 mátrixot `K20T_FUGGETLEN = True`-val is, és összevetni, változik-e a fegyverek relatív sorrendje.
3. **Pajzs/kétkezes harc bevonása** a Profil/Harcos modellbe, ha a védekező fegyverek (Alkarvédő, Tonfa, stb.) balanszát is vizsgálni akarjuk.
4. **Konkrét manőverek** opt-in bekötése (pl. Precíz támadás a `pontos` extrával rendelkező fegyvereknél, Lefegyverzés a `lefegyverezhetobb` extránál) — jelenleg csak a taktika/helyzet tengelyt fedtük le, ahogy kérted.
