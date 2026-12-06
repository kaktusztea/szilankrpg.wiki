## Új Flag?

Legyen olyan flag, hogy egyes Manővereknél az Ellenpróba fázisánál
- automatikusan felugorjon a Helyzetfüggő módosító ablak
- Példa: "Precíz támadás"

<br />

-----
## "Tőr, páncélszúró"

Mi legyen vele Precíz támadás Manővernél?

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

`2.` Leforgatás/Irányítás: a szöveg "Leszorított ellenfél" és "Leszorított állapot", pedig az új helyzetek neve
  Leszorítva - harcol és Leszorítva - tehetetlen. A +4 módosító sorának nincs feltétel-e, így nem kapcsol be magától, mint a többi helyzetfüggő sor.

`3.` Rávetődés hátulról (mindkét változat) és Mögékerülés: a szöveg szerint belharci szituáció és hátulról bónusz jár. A Rávetődések esetén a belharci_helyzet és a hátulról helyzetet kellene megnevezni. A Mögékerülésnél a Hátulról helyzet jár.

`4.` Földre vivő manőverek: Földrevitel, Lábkirántás szálfegyverrel, Pajzzsal felöklelés, Átdobás, Gáncsolás, Lóhátról lerántás. Mind "Földön fekve módosítók"-at említ, ez rendben van. A földön_fekve helyzetnek viszont nincs "Okozza / Megszűnteti" jegyzete, a Felállás földről sem hivatkozik rá.

`5.` Lánccsapda: a szöveg Helyhez kötve-t ír, és a helyzetben az "Okozza" jegyzet is megvan. Ez rendben van. A foglyul ejtett fegyver állapotára viszont nincs helyzet. A Lefegyverzés +5 sora ezt kézzel kapcsolja.

#### "Orvtámadás harci helyzet" és "Belharci helyzet" követelmények

Típus: "egyéb" jelenleg, tehát informatívak.\
Ha ezek helyzet-ellenőrzésre kapnának típust, gépileg is kiértékelhetők lennének. Ez a másik irány (manőver követeli a helyzetet), nem a most kérdezett.

Ezek már be lettek közben kötve?

<br />

---
## Hangolás: Fegyver értékek

DEVSTATE elem: "Fegyverek: hangolás és utómunka"

### Fegyver extrákat kiosztani több fegyverre - ha indokolt

Vegyél tapasztalatot a 16. századi középkori fegyverekből, klasszikus fantasy szerepjátékokból.
Ezek lenn még csak kezdeti javaslatok. Bővítsd, ha szükségesnek látod (nem muszáj).

- Manőver Áttörés alkalmas
  - Megkapják fegyverek
    - közepes pajzs
    - nagy pajzs
    - ⭕ És még?
- Manőver Csonkolás alkalmas
  - Megkapják fegyverek:
    - ⭕ ???
- Manőver Lovas megakasztása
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

---
