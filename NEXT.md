# ⚜️ Fő backlog

<br />

## Webapp

- pajzs VÉ rongálódás modellezése
  - data layer sync: commit: e9fd7397, 88e67d22, 6a298b81
- Képzettségpróba ablak: `domináns_tulajdonságok` mező alapján tulajdonság-hátterének kiemelése
- [Méregkeverés képzettség yaml](https://github.com/kaktusztea/szilankrpg/blob/master/data/sources/kepzettsegek/primer/altalanos/mergek.yaml) frissítése


### Webapp: Akadály warning

✏️ menü -- Akadály
Fontos, hogy a  szabály szerint a büntetései CSAK 1 nap után hatnak!
Tehát kapcsoljuk ki az automatikus hatását! Legyen az Akadály menüben a "Forrás" felett egy "Úton vagy: igen/nem" on/off gomb. Ha "igen", akkor érvényesüljön a hátrány (a warning is csak ekkor jelenjen meg). Ha "nem", akkor ne.

<br />

---
## Fegyverek, amik megkapják fegyver-extraként

- fegyver_extra: pajzsrongáló (kézi)
  - romboló fegyverek (kivéve fa botok)
  - kard, kétkezes
  - Kard, Slan csatakard
  - Mara-sequor

- fegyver_extra: : pajzsrongáló (hajító)
  - Bárd, hajító
  - Dárda*
  - dobóháló

<br />

---
## Manőver Helyzetfüggő módosító ↔️ Fegyver Extra

- pontos: átnevezni: manőver_precíz_támadás_alkalmas


Lehetséges mappelhető manővetek listája:
- Áttörés
  - van Manővefókusz rá már
  - pajzsok kaphatnak ilyen (új fegyver-extra: manőver_áttörés_alkalmas) (aktív)
- Csonkolás
  - új fegyver-extra: "manőver_csonkolás_alkalmas" (aktív)
- Lovas, léglovas megakasztása
  - új: "lóakasztó" extra (aktív)
  - Pika?
- Mesterjel
  - Új fegyver-extra: "manőver_mesterjel_alkalmas" (aktív)
- Távoltartás
  - új fegyver-extra:: "manőver_távoltartó_alkalmas" extra (aktív)
  - Pika?

#### TODOS

- Szabálykönyvbe is bekötni a Helyzetfüggő módosítók alá a fegyver Extrákat, hogy ne duplikátumok legyenek! (lefegyverezhetobb)

#### Manőverfókusz fortélyok
- Áttörés
- Átsiklás
- Felállás földről
    - Fegyvertörés
- Földrevitel
- Kibontakozás
    - Lefegyverzés
- Leütés hátulról
- Mögékerülés
- Precíz támadás
- Terelés
#### Fegyver Extra - táp - aktív 🔆
- pontos  --- átnevezni: manőver_precíz_támadás_alkalmas
  - Precíz támadás
  - aktív
  - táp
- kampos_veggel_labkirantas
  - Lábkirántás szálfegyverrel
  - aktív
  - táp
#### Fegyver Extra - táp - passzív
- fegyvertores_immunis
  - Fegyvertörés
  - passzív
  - táp
- lefegyverzese_nehezebb
  - Lefegyverzés
  - passzív
  - táp
#### Fegyver Extra - bünti - passzív
- lefegyverezhetobb
  - Lefegyverzés/ Fegyvertörés
  - passzív
  - bünti
- fanyel_fegyvertores_konnyebb
  - Fegyvertörés
  - passzív
  - bünti

<br />

---
## Random esemény harc közben (`k20`: `1`)

- fegyver beakadhat a pajzsba
- fegyver beakadhat a páncélba

<br />

---
## Lóról hajítás/lövés módosító

A mozgás `2x`-be olvasztani. Beírni mellé.

<br />

---
## Páncél vs fizikai Tulajdonságpróba bünti

Mennyi legyen?
- Könnyűvért: `Hátrány-1`
- Merevvért: `Hátrány-2`

<br />

---
## Mérgek készítése

→ Méreggenerátor oldallá alakítani a Méregkeverés oldalt

→ Új példamérgek oldal

→  Méregkeverés Nehézség értékek\
Hangolni, hogy képzettségpróba limitekkel jól össze legyen lőve.

→ [Meglevő példamérgek frissítése](https://github.com/kaktusztea/szilankrpg/blob/master/md/148_peldamergek.md) (auto)

→ Új mérgek készítése (auto)

→ Inspiráció - példamérgek pdf:  `https://www.kalandozok.hu/magus/magusrpg/mergek/mergekgyujtemenye(urakilnakryd)magusrpg.pdf`

<br />

---
## [Új Szituációk](https://github.com/kaktusztea/szilankrpg/blob/master/md/150_szituaciok.md)

- Új: Pajzs ártalmatlanítása: leírni, hivatkozni
  - beledobálás (dárda, dobófejsze)
  - leverni a VÉ-jét (Pajzsrongálás fegyver-extra fegyverrel)
- [Dávid szituációi](TODO.szituaciok.david)
- Történelemismeret
- Humán ismeret próbák
- Mérgezés (példák már vannak)

<br /> <br />

---
---
# ⚜️ Hangolások

## [Státuszok, Hatások](https://github.com/kaktusztea/szilankrpg/blob/master/md/080_hatasok_es_statuszok.md) tesztelése

- Kellően gyors harcban?
- Mennyire molyolós?
- Mi van ha több Státusz egyszerre súlyt valakit?

<br />

---
## Fegyver értékek hangolása

- fegyver extrákat kiosztani több fegyverre - ha indokoltx
- Sebzés mátrixot balanszolni, mert eléggé egyenlőtlen.
- Fegyverek összevonása: 1 manifesztum alatt több név. Pl. "Hosszúkard" alá
  - hosszúkard
  - mesterkard

❗Összehasonlítás a régi fegyver v1 értékekkel.

<br />

---
## [Feature tesztek](feature.teszt)

Elvégezni.

---
