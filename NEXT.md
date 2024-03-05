# Következő lépések a fejlesztésben


---
## Cserélni a rossz linkeket

```
find . -type f -name "*.md" -print0 | xargs -0 sed -i '' -e 's/ISSUE.TODO/TODO.ISSUE/g'
```

---
## Képzettséglista sync

→ [021_kepzettseglista.md](https://github.com/kaktusztea/km100/blob/master/md/021_kepzettseglista.md) frissítése, szinkronba hozása az aktuális képzettség .md állományokkal

---
## Sebesüléshez kiegészítés

"Ha a KT túlcsordul az S4 végén, akkor "felülről" (S1 felöl átalakítja a KT-kat ÉP-vé)."

---
## Lovaglás képzettség 

A [Lovaglás](https://github.com/kaktusztea/km100/blob/master/md/kepzettsegek/lovaglas.md) képzettség "próbák" szekciója alatt még Léglovaglás részek vannak!


---
## Méregkeverés

→ [Méregrendszer](https://github.com/kaktusztea/km100/blob/master/md/130_meregrendszer.md) fejezet\
→ [Méregkeverés](https://github.com/kaktusztea/km100/blob/master/md/kepzettsegek/meregkeveres.md) képzettség

- Legyen "Méregkeverés követelménye" (oszlop) az egyes tételeknek mint most, vagy ne?
- méreg azonositása próba: Alkimia próba. Célszám: ???
- Próbák: méregérzékelés ⭕TODO⭕
  - Érzékenység-próba ?? Mi az alapeset?
  - Spec: szagtalan, stb.
- hány adagot tudjon kikeverni?
  - Méreg szinttel ellentétesen arányos legyen. ⭕TODO: képlet
- Ellenméreg: célszám a méreg szintje
  - alkímia, élettan az azonosításhoz
  - méregkeverés a kikeveréshez
  - vajákosság az alapanyagokhoz

---
## Mágia todos, raw rendszerezni ezek alá

- Mágiaelmélet
- Mágia alapszabályai
- Aura
- Mágia fortélyok
- Mágia Tradíciók dolgai
- Mágiaiskolák dolgai
- Általános mágia ötletek

---
## Mágia célzása

→ [befejezni, beírni](STUDY.magia.celzasa)


---
## Halmazos képzettségek megszüntetése

→ [Link](TODO.ISSUE.kepzettsegek#halmazos-k%C3%A9pzetts%C3%A9gek-list%C3%A1ja)

---
## Karakteralkotás manual step-by-step.

Honnan válassz képzettségeket, fortélyt, stb. Vagy elég a "karakteralkotás" fejezet?

---
## Képzettségeken végigmenni és kidolgozni

- [Fájdalomtűrés](https://github.com/kaktusztea/km100/blob/master/md/kepzettsegek/fajdalomtures.md)
- [Mászás](https://github.com/kaktusztea/km100/blob/master/md/kepzettsegek/maszas.md)

---
## Metamágia formuláinak kidolgozása

→ [link](STUDY.magia.metamagia)

---
## Fortély tápkategóriák

- [fortély tápkategóriák (Bálint, Márk)](https://github.com/kaktusztea/km100/tree/master/archive/odt.dok/03_km100_fortelyok/tap_kategorizalas) befejezése, a két doksi kimenetétből egy táp-listát csinálni a fejlesztői wiki alá. ([STUDY: Táp kategóriák](./STUDY.Fortelyok.Tap.kategoriai))
- Az odt doksiban egy csomó már meg van jelölve színkóddal (sorok, oszlopok). Zöld, ami OK (asszem). Ezt használni, folytatni!
- [STUDY: Fortélyok táp-kategóriái](./STUDY.Fortelyok.Tap.kategoriai)

---
## nem encode-olt anchor linkek (in-document)

- python script: [ekezet_encode.py](https://github.com/kaktusztea/km100/blob/master/code/ekezet_encode.py)
- regexp még nem jó
```
grep -RE '(\#[a-z].+á[a-z].+\))'         á/é/ö/ü/ó/ő/ú/ű

(\#[a-z].+\))
```

---
# Jövőbeli (eltolt) feature

A másik vonal a yaml és json formátumban való tárolás: képzettségek, fortélyok, fegyverek, karaktersablon (csak nem kalkulált értékek).
Felhasználásuk:
1. Dinamikus markdown generálás a yaml sablonokból (képzettségek, fortélyok) commit hook-ként localban, vagy manuálisan futtatva.
2. Flask+Jinja alapú karakteralkotó felület, kalkulált értékekkel együtt exportálható karakterlap formátum.

- Itt tartok: Megvan a fortely.yaml skeleton és a template is, valamint a Jinja konvertáló python script is.\
Működik a Fortélyok yaml-be konvertálása és generálása, csak nagyon lassú az egyes yaml alapú fortély file-ok elkészítése, folyton sémát is kell módosítani.\
Jelenleg ennél a fortélynál tartok: `Forgószél támadás`.

## Manifestos - elolvasni

### OSR gaming
https://drive.google.com/file/d/1NSchdyNRE-7L-ujmJ-r7JuDkqsgNQIJP/view?usp=sharing

### Principia Apocrypha
https://drive.google.com/file/d/1aMYKImjTJYW9fgu_xzeuagBDxsI59eFM/view?usp=sharing