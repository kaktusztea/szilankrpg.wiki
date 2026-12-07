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

`5.` Lánccsapda: a szöveg Helyhez kötve-t ír, és a helyzetben az "Okozza" jegyzet is megvan. Ez rendben van. A foglyul ejtett fegyver állapotára viszont nincs helyzet. A Lefegyverzés +5 sora ezt kézzel kapcsolja.

⭕ Állapot: nyitott.

<br />

---
## Fegyver értékek

[Hangolás](feature.teszt#hangol%C3%A1s-fegyver-%C3%A9rt%C3%A9kek)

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
## Szabályok specben

Minden webapp mechanika, ami nem tehető a rules.json-ba vagy máshova a data layerben, legyen meta-kóddal dokumentálva a engine_spec-ben. A cél: ha valaki újra fel akarja használni a motort, megtehesse.

---
## Egyszerűsítések

Nézd át fejezetenként: milyen túlbonyolító kivételszabályok vannak, amik törölhetőek lennének?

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
