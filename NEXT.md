# ⚜️ Fő backlog

<br />

## [Új Szituációk](https://github.com/kaktusztea/szilankrpg/blob/master/md/150_szituaciok.md)

- Új: Pajzs ártalmatlanítása: leírni, hivatkozni
  - beledobálás (dárda, dobófejsze)
  - leverni a VÉ-jét (Pajzsrongálás fegyver-extra fegyverrel)
- [Dávid szituációi](TODO.szituaciok.david): mik azok, amik már meg lettek valósítva valahol és mik azok, amik talán túl specifikusak és nem is kell rájuk saját Szituáció?
- Történelemismeret
- Humán ismeret próbák
- Mérgezés (példák már vannak)

data layer: képzettségek kapcsolódó Szituációk -- link lista update

<br />

---
## Assist

Társ segítése próbában: egy karakter végzi a próbát, egy másik segít neki (a segítő nem a próba alanya). NEM azonos a csoportos próbával (ott mindenki ugyanazt csinálja).

### Mechanika: statikus bónusz

- Tulajdonságpróba: `+1` a dobásra
- Képzettségpróba: `+3` a dobásra
  - "Helyzetfüggő módosító" sorként, de NEM minden képzettségnél (opt-in).
  - Csak ott kerül be, ahol a segítség értelmes (lásd lent).

### Hol van értelme (opt-in) - KAP assist-sort

Fizikai / manuális, ahol a társ tart, húz, fedez, világít:
- Akrobatika, Mászás, Lopakodás/rejtőzés
- Csapdaállítás, Zárnyitás

Műhely / labor / asszisztencia:
- Kézművesség, Alkímia, Vajákosság, Orvoslás
- Hajózás, Lovaglás, Léglovaglás, Természetjárás
- Értékbecslés

Elhatárolás a csoportos próbától: ahol a képzettségnek van csoportos (Vezető fortélyos) formája is (pl. Mászás, Lopakodás, Orvoslás, Lovaglás), ott a két mechanika MÁS szituáció - csoportos = mindenki csinálja; assist = egy csinálja, más segíti. A leírásban el kell határolni.

### Kihagyva (a csoportos szellemi próba MAX már fedi - dupla-fedés lenne)

- Tudás-összedugós: Lexikum, Kvantikum, Észlelés, Nyomozás, Emberismeret, Lopás

### Kihagyva (kompetitív / ellenpróbás - segítő nonszensz)

- Befolyásolás, Szerencsejáték

### Nyitott

- Vegyes/passzív képzettségek külön nem lettek besorolva
-  Etikett, Nyelvtanulás, Művészetismeret, Képzőművészet, Előadóművészet, Álcázás/álruha, Városi jártasság) - alapból nem kapnak assist-sort, de egyedi döntés jöhet.
- Segítő feltétele (legyen-e min. 1 szint a képzettségben?) - eldöntendő.
- Halmozódás (több segítő) - alapból nem halmozódik, eldöntendő.
- Harcban a segítő akció-költsége - eldöntendő.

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
