## Új Flag?

Legyen olyan flag, hogy egyes Manővereknél az Ellenpróba fázisánál
- automatikusan felugorjon a Helyzetfüggő módosító ablak
- Példa: "Precíz támadás"

<br />

-----
## "Tőr, páncélszúró"

Mi legyen vele Precíz támadás Manővernél?

Forrás: DEVSTATE, fegyverhangolás A) 4.

Ötlet: Precíz támadás - pontra:
- `+3` Helyzetfüggő módosító
- `100 %` páncélfedésnél is használahtó

Ötlet-2:
- Ma `Átütés 0`, pedig a páncél réseinek áttörésére készült.
- Javaslat:
  - aktor `pengehegy-tőr` → `pengehegy-kard` (`TÉ3 VÉ3 SP+4 Át0` → `TÉ3 VÉ3 SP+5 Át1`)
  - opcionálisan + `pontos` extra (Precíz támadás).
- Ütközés: a [068_02](https://github.com/kaktusztea/szilankrpg/blob/master/md/068_02_kozelharci_fegyverek.md) leírása szerint "rések közt beszúr", a [069_04](https://github.com/kaktusztea/szilankrpg/blob/master/md/069_04_vedett_terulet.md) szerint viszont `100%`-os lefedettségnél a páncél résein át nem lehet beszúrni. Melyik legyen a szabály?

<br />

---

## Manőver: Kéztörés, Lábtörés

**Kéztörés, Lábtörés (és Végtag csonkolása) → Státusz.** Az elejét hagytuk el.
Az irány (egy Státusz Kéz/Láb alkategóriával) megvan, de négy kérdés nyitott:

- a Láb pontos hatásai (Mozgás - feleződik, TÉ hátrány, földre kerül-e);
- a törés és a csonkolás egy Státusz legyen megjegyzéssel, vagy két fok.

#### Ötletem

```
Kéztörés
  a) Semmi
  b) Harci helyzet: Gyengébb kéz

Lábtörés
  Mozgás - feleződik (de ez Hatás és ide Státusz kell)
```

<br />

---
## Manőverek és Státuszok

### Vannak még Manőverek, amik Státuszokat, vagy Harci helyzeteket kéne okozzanak?

`1.` Leütés hátulról: a szöveg "Bódultság státuszt" és "Ájulást" említ. Mindkettő létezik az eszmélet státuszban (fok 1 Bódultság, fok 3 Ájulás). Ezt kellene névvel és fokkal megadni.

⭕ Állapot: nyitott, nincs gépi hatása.

`2.` Leforgatás/Irányítás: a szöveg "Leszorított ellenfél" és "Leszorított állapot", pedig az új helyzetek neve
  Leszorítva - harcol és Leszorítva - tehetetlen. A +4 módosító sorának nincs feltétel-e, így nem kapcsol be magától, mint a többi helyzetfüggő sor.

⭕ Állapot: nyitott. A Belharci helyzet követelmény már gépi, a Leszorítva helyzetek nincsenek bekötve.

`4.` Földre vivő manőverek: Földrevitel, Lábkirántás szálfegyverrel, Pajzzsal felöklelés, Átdobás, Gáncsolás, Lóhátról lerántás. Mind "Földön fekve módosítók"-at említ, ez rendben van. A földön_fekve helyzetnek viszont nincs "Okozza / Megszűnteti" jegyzete, a Felállás földről sem hivatkozik rá.

🟡 Állapot: részben kész. A Földrevitel gépileg Földön fekvést ad, a Felállás földről gépileg követeli és leveszi. Nyitott: a többi földre vivő manőver gépi hatása, és a földön_fekve helyzet "Okozza / Megszűnteti" jegyzete.

`5.` Lánccsapda: a szöveg Helyhez kötve-t ír, és a helyzetben az "Okozza" jegyzet is megvan. Ez rendben van. A foglyul ejtett fegyver állapotára viszont nincs helyzet. A Lefegyverzés +5 sora ezt kézzel kapcsolja.

⭕ Állapot: nyitott.

<br />

---
## Headless sim

A szimulátort érintő tételek: motor-hiányok (a szituáció-receptek ma kézi pótlást írnak elő), nyitott KM-kérdés, szituációk, a popupok és a sim közös kockázása.

### Hajítás alkalmatlan fegyverrel - fortély nélkül

Forrás: `work/headless-sim-terv.md` "Harci motor-hiányok" 4. (kész terv, jóváhagyásra vár).

Ma a hajítás alkalmatlan fegyverrel / nem dobásra készített tárggyal fortély nélkül nem választható (a webappban sem).

Terv (engine, webapp is):

- `getAlkalmatlanInfo`: a lista a fortély elemein túl a karakter közelharci fegyvereit is adja (ismétlés és saját távfegyver-adattal rendelkezők, pl. Tőr, nélkül), az Alkalmi tárgy mindig választható.
- A büntetés a meglévő harci helyzetből jön, a fortély enyhít.
- Távharc fül: a csoport címe és a lista bővül, új képernyő nincs.

<br />

### Pajzsrongáló / Pajzsbénító

Forrás: `work/headless-sim-terv.md` "Harci motor-hiányok" 5. (terv, előtte KM-döntések kellenek).

- Karakter: új `pajzs.vé_levonás` (alap 0), a pajzs VÉ-jéből levonódik (min 0).
- Pajzsrongáló: ha a cél pajzsot használ, és a k20 11-20: a pajzs VÉ -1 (véglegesen).
- Pajzsbénító: lövés "pajzsba", találatnál nincs seb, a pajzs VÉ -3 / -5 + Blokkolt helyzet.

<br />

### Vakharc - nyitott KM-kérdés

Forrás: `work/headless-sim-terv.md` "Harci motor-hiányok" 1. (a kód kész, ez maradt).

- Teljes Láthatatlan ellenfél félhomályban: megmarad-e a bónusza? Javaslat: igen, a Vakharc Hátrány-1 mellett.

<br />

### Szituációk: gépi próbák és KM-átnézés

Forrás: DEVSTATE, Headless sim.

- `data/sources/szituaciok.yaml`: 33 / 47 szituációnak van gépi próbája, a harci / távharc szituációknak lépés-receptje. 14 hiányzik.
- KM-átnézés kell: a módosítók iránya (dobásra vagy célszámra hat) és a csoportok.

<br />

### Technikai adósság: kockadobás a popupokban

Forrás: DEVSTATE, Headless sim.

- A harci popupok még maguk dobnak kockával. Cél: ESLint-tiltás a `rollElőnyHátrány*` hívásra a `components/` alatt. A szabály-összerakás már közös (`tamadas-allapot.ts`), a Manőver / KÉ / CÉ popup dobás-logikája még a komponensben van.
- A próba-popup dobás-sorrendje (`useProbaDobas` + Vállalás k6) és a sim `próbaDobás`-a párhuzamos: a szabály közös (`proba-common`), a kocka-sorrend nem. Ha a popup kockázása változik, a sim-et is igazítani kell.

<br />

### Csapatharc-validálás (sim)

Forrás: DEVSTATE, Headless sim, "Heterogén csapatok - maradék".

- A Közrefogás ma pozíció nélküli közelítés ("2+ ellenfél támadta", `harc.ts közrefogott`). Ellenőrizni, mennyire tér el a valós helyzettől.
- A beépített `taktikai_ai` célválasztása a Python-port, nincs saját közrefogó taktika (a külső irányító dönt).
- Csapatharc összevetése a Python szimulátor csapatos forgatókönyveivel (az F4e csak párbajt mért).

Kapcsolódik: [Agentic teszt](#agentic-teszt-lejátszatni-sok-játékot), [Harc teszt vezetővel](feature.teszt#harc-teszt-vezetővel) (feature.teszt)

<br />

---
## Manőver popup: kódba írt konstansok

Forrás: DEVSTATE, Good to have.

A `ManoverDobasPopup.tsx` `VÉGREHAJTÁS_KOCKA` (20), `ELLENPRÓBA_KOCKA` (10), `ELLENPRÓBA_NORMÁL_HIÁNY_EH` (-2) konstansai → `konstansok.yaml` (`manőver` blokk) + séma. Javaslat: refactorlog `2026-11-27.md` "Nem része".

<br />

---
## Szabályok specben

Minden webapp mechanika, ami nem tehető a rules.json-ba vagy máshova a data layerben, legyen meta-kóddal dokumentálva a engine_spec-ben. A cél: ha valaki újra fel akarja használni a motort, megtehesse.

---
## Egyszerűsítések

Nézd át fejezetenként: milyen túlbonyolító kivételszabályok vannak, amik törölhetőek lennének?

<br />

---
## Vajákos-készítmény-generátor

Pilot STUDY: Vajákos-készítmény-generátor: [STUDY.vajakos.keszitmeny.generator](STUDY.vajakos.keszitmeny.generator)

❓Kérdés: Legyen ez egy közös vajákos-alkímia-készítmény generátor❓
- Vannak készítmények, amikbe mindkettő kellhet
- Talán egyszerű, mint 2 külön generátor

<br />

---
## Alkimista készítmény generátor

Kitalálni. A Vajákos-készítmény-generátor mintájára.

<br />

---
## [Feature tesztek](feature.teszt)

Elvégezni.

<br />

---
## Méreglista

Létrehozni konkrét mérgeket.

Kapcsolódik: [Méreggenerátor](LATER#méreggenerátor-39) (LATER), preset mérgek: `md/148_peldamergek.md`.

---
