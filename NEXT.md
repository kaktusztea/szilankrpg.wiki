## Beszorítva harci helyzet

Fegyverviszony: Fegyverelőny megszűnjön?

```
Javasolt modell

Alap (változatlan, md/065_03_04):
- Fegyverhossz-kategóriák: 0 kés, 1 tőr, 2 rövid kard/buzogány, 3 hosszú kard/rapír,
  5 másfélkezes, 7 kétkezes kard, 9 lándzsa/alabárd, 12 pika/hosszú bot.
- Hossz-különbség >= 2 → a hosszabbnak Fegyverelőny, a rövidebbnek Fegyverhátrány; egyébként Fegyverazonosság.
- VÉ csökkentés elhibázott támadásnál: hátrány k20P, azonosság 1+k20P, előny 2+k20P.
- A viszony kölcsönös (az egyik előnye = a másik hátránya).
- Közrefogás: a közrefogott fél Fegyverelőnye → Fegyverazonosság.

Beszorítva (változatlan, md/065_03_03, Beszorítható extra):
- hossz < 5: nincs hatás
- hossz 5 (Beszorítható enyhén): fegyver TÉ/VÉ (alap + Mesterfegyver + Idea) feleződik
- hossz 7+ (Beszorítható nagyon): fegyver TÉ/VÉ: 0
- SP, sebesség, karakter saját harcérték-része nem változik

ÚJ szabály:
- Beszorítva a Beszorítható fegyver (hossz 5+) nem ad Fegyverelőnyt.
  Ha a beszorított fél a fegyverhossz alapján előnyben lenne → mindkét fél Fegyverazonosság.
- A beszorított fél hátránya NEM változik (ha a másiknál a hosszabb fegyver, az előnye megmarad,
  kivéve ha ő is beszorított és az ő fegyvere is Beszorítható).
- Rövid fegyverek (hossz < 5) viszonya beszorítva sem változik.
- Nincs átfordulás hátrányba: a rövidebb fegyveres nem kap Fegyverelőnyt.

Példák (A / B → eredmény):
- lándzsa (9) beszorítva vs tőr (1) szabad → azonosság / azonosság
- lándzsa (9) beszorítva vs másfélkezes (5) szabad → azonosság / azonosság
- tőr (1) beszorítva vs másfélkezes (5) szabad → hátrány / előny (változatlan)
- tőr (1) vs másfélkezes (5), mindkettő beszorítva → azonosság / azonosság
- rapír (3) vs tőr (1), mindkettő beszorítva → előny / hátrány (változatlan)
- kétkezes (7) vs másfélkezes (5), mindkettő beszorítva → azonosság / azonosság
- alabárd (9, TÉ 8/VÉ 10) beszorítva vs tőr (1, TÉ 3/VÉ 3) szabad:
  alabárd fegyver TÉ/VÉ 0/0, viszony azonosság/azonosság, mindkét fél VÉ csökkentése 1+k20P,
  az alabárd SP-je (+10) változatlan.

Elvetett modellek:
- "Beszorítva soha nincs Fegyverelőny": ütközik a "hossz < 5 → nincs hatás" szabállyal.
- "Beszorítva max hossz 3-nak számít": a beszorított lándzsa a tőr ellen így is előnyben maradna.
- D modell (hossz 5: Hátrány-1 TÉ dobásra, 7+: Hátrány-2): a VÉ teljesen megmarad, túl gyenge büntetés.

Nyitott kérdés:
- Beszorítva a "nagyon" fegyver SP-je is legyen-e 0 (most változatlan)?
```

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
## Egyszerűsítések

Nézd át fejezetenként: milyen túlbonyolító kivételszabályok vannak, amik törölhetőek lennének?

<br />

---
## Szabályok specben

Minden webapp mechanika, ami nem tehető a rules.json-ba vagy máshova a data layerben, legyen meta-kóddal dokumentálva a engine_spec-ben. A cél: ha valaki újra fel akarja használni a motort, megtehesse.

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
