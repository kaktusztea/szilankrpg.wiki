# Later


## Képzettség sablon

- Táblázatlanítással hogy nézne ki?
- Pl. Kétkezes harc

---
## km20 teszt
- k100 helyett k20 dobás harcnál
- Kipróbálni egy új branch-en
- Mínusz 80 esetleg 100 VÉ?
- Mf: leoszt 3-mal (nem 5-tel)!
- Támadás: k20
- VÉ csökk??

---
## nem encode-olt anchor linkek (in-document)

- python script: [ekezet_encode.py](https://github.com/kaktusztea/km100/blob/master/code/ekezet_encode.py)
- regexp még nem jó
```
grep -RE '(\#[a-z].+á[a-z].+\))'         á/é/ö/ü/ó/ő/ú/ű

(\#[a-z].+\))
```

---
## yaml, react, online karaktergenerálás

Jövőbeli (eltolt) feature

A másik vonal a yaml és json formátumban való tárolás: képzettségek, fortélyok, fegyverek, karaktersablon (csak nem kalkulált értékek).
Felhasználásuk:
1. Dinamikus markdown generálás a yaml sablonokból (képzettségek, fortélyok) commit hook-ként localban, vagy manuálisan futtatva.
2. Flask+Jinja alapú karakteralkotó felület, kalkulált értékekkel együtt exportálható karakterlap formátum.

- Itt tartok: Megvan a fortely.yaml skeleton és a template is, valamint a Jinja konvertáló python script is.\
Működik a Fortélyok yaml-be konvertálása és generálása, csak nagyon lassú az egyes yaml alapú fortély file-ok elkészítése, folyton sémát is kell módosítani.\
Jelenleg ennél a fortélynál tartok: `Forgószél támadás`.

---
## Manifestos - elolvasni

### OSR gaming
https://drive.google.com/file/d/1NSchdyNRE-7L-ujmJ-r7JuDkqsgNQIJP/view?usp=sharing

### Principia Apocrypha
https://drive.google.com/file/d/1aMYKImjTJYW9fgu_xzeuagBDxsI59eFM/view?usp=sharing
