# ⚜️ Fő backlog

<br />

## [Új Szituációk](https://github.com/kaktusztea/szilankrpg/blob/master/md/150_szituaciok.md)

- [Dávid szituációi](TODO.szituaciok.david)
- Új: Pajzs ártalmatlanítása: leírni, hivatkozni
  - beledobálás (dárda, dobófejsze)
  - leverni a VÉ-jét (Pajzsrongálás fegyver-extra fegyverrel)
- Történelemismeret
- Humán ismeret próbák
- Mérgezés (példák már vannak)

data layer: képzettségek kapcsolódó Szituációk -- link lista update

<br />

---
## Assist


Társ segítése próbában: egy karakter végzi a próbát, egy másik segít neki (a segítő nem a próba alanya).\
NEM azonos a csoportos próbával (ott mindenki ugyanazt csinálja).

### Mechanika: statikus bónusz

- Tulajdonságpróba: `+1` a dobásra
- Képzettségpróba: `+3` a dobásra
  - "Helyzetfüggő módosító" sorként, de NEM minden képzettségnél
  - Csak annál a képzettségnél kerül be, ahol a személyes segítségnek van értelme

### Feltétel

- Segítőnek: meg kell dobnia ugyanazt a próbát `+3` bónusszal (könnyebb).
- Ha sikerül a próba, akkor él a bónuszt a társad dobására.
- az egyes kepzettségeket megjelölni h lehet eájuk assist-ot adni
- ha többen segítenek, akkor ez halmozódhat. Max `+2/+6`

### ✅ Hol van értelme

Fizikai / manuális, ahol a társ tart, húz, fedez, világít:
- Akrobatika
- Mászás
- Lopakodás/rejtőzés
- Csapdaállítás
- Zárnyitás
- Hajózás
- Lovaglás
- Léglovaglás

‼️Lehet, hogy elég csak a fizikai próbáknál. A többi lehet Csoportos próba‼️

Műhely / labor / asszisztencia:
- Kézművesség
- Alkímia
- Vajákosság
- Orvoslás
- Természetjárás
- Értékbecslés

Fellépés
- Előadóművészet
- Álcázás/álruha


### 📖 Elhatárolás a csoportos próbától

- ahol a képzettségnek van csoportos (Vezető fortélyos) formája is (pl. Mászás, Lopakodás, Orvoslás, Lovaglás), ott a két mechanika MÁS szituáció. A leírásban el kell határolni.
- csoportos = mindenki csinálja
- assist = egy csinálja, más segíti

### ❌ Kihagyva (csoportos szellemi próba MAX már fedi)

- Lexikum, Kvantikum
- Észlelés, Nyomozás
- Emberismeret, Lopás

### ❌ Kihagyva (kompetitív / ellenpróbás)

- Befolyásolás, Szerencsejáték
- Etikett, Nyelvtanulás, Városi jártasság)
- Művészetismeret, Képzőművészet

<br /> <br />

---
---
# ⚜️ Hangolások

## [Státuszok, Hatások](https://github.com/kaktusztea/szilankrpg/blob/master/md/080_hatasok_es_statuszok.md) tesztelése

- webapp
  - tartalmi konzisztencia check md vs data-layer vs code
  - webapp működés stressz teszt -- edge case hibák felfedezése
  - Playwright végignyomogatás
- Kellően gyors harcban?
- Mennyire molyolós?
- Mi van ha több Státusz egyszerre súlyt valakit?

<br />

---
## Fegyver értékek hangolása

### Fegyver extrákat kiosztani több fegyverre - ha indokolt

- Manőver Áttörés alkalmas
  - Megkapják fegyverek
    - közepes pajzs
    - nagy pajzs
    - ⭕ És még?
- Manőver Csonkolás alkalmas
  - Megkapják fegyverek:
    - ⭕ ???
- - név: Manőver Lovas megakasztása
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
## [Feature tesztek](feature.teszt)

Elvégezni.

<br />

---
## Példamérgek

Létrehozni őket.

---
