# Later

<br />

## [Feature tesztek](feature.teszt)

Elvégezni.

<br />

## [STUDY.szabalykonyv_todo_audit](STUDY.szabalykonyv_todo_audit)

Pótolni a hiányzó részeket.

<br />

---
## Webapp: Fegyvergenerátor egyedi fegyverre

Rejtett screen, ami a Szilánk menüből érhető el.

Karakter-adatmodell (nagyobb, önálló feature):

Karakter-séma custom fegyver támogatás. A karakter.yaml fegyverek[].alap még mindig csak katalógus-lookup kulcs (# lookup kulcs → fegyverek.json - a komment is elavult, fegyverek_v2.json-ra kéne). Nincs custom mező, tehát a Fegyvergenerátorral gyártott egyedi fegyvert a karakter nem tud tárolni. Nyitott tervezési kérdés is tartozik hozzá (build-time vs runtime kiszámítás).

<br />

## [Karakteralkotás manual step-by-step](TODO.karakteralkotas.manual)

Elkészíteni.

<br />

---
## [webapp data layer egyszerüsítések](ADR.webapp.datalayer.egyszerusitesek)

Átnézni. Óvatosan, mert sok helyen elvészhet a mechanika alkalmazási lánc!

<br />

---

## engine_spec.md egyesített md fájlba

A full egyesített 1 file md végére be lehetne illeszteni az engine_spec fajlt?

<br />

---
## Kaland mesélő NotebookLM

Notebooklm-nek beadni a mentett karakter json fajl es meseltetni egy kalandot.

<br />

---
## Új fejezet: FAQ

Megválaszolunk kérdéseket.

### "A Hatodik érzék az vaaan?"

Elmagyarázzuk, hogy ha igen, akkor milyen formában (mágia lett), vagy ha nem, akkor miért.

### "Ne keresd" diszciplínák

Kidobott pszí diszciplínák listája. ÉS indoklás, hogy miért.

<br />

---
## Szilánk logó

Kör, amiből 9 apró szilánk válik ki a kör kerületén

<br />

---
## [Kezdeményezés mobilapp](ADR.kezdemenyezes.gyorsitas.mobilapp)

Implementálni.

---
## [ADR.jatekstilus](ADR.jatekstilus)

Megírni, a konklúziókat beírni a doksiba.

<br />

---
## Modellezni, hogy mi lenne, ha csak 7 TSz lenne

Mindent osztunk/szorzunk 3-mal (limitek, Szabad Fortélyok, stb).

Hátrány: az 1.TSz megint túl erős lenne, nehezebb lesz a sima bokorugrókat modellezni.

<br />

---
## Képzettség sablon

- Táblázatlanítással hogy nézne ki?
- Pl. Kétkezes harc

<br />

---
## [Bestiárium](STUDY.bestiarium)

Belekezdeni.

<br />

---
## nem encode-olt anchor linkek (in-document)

- python script: [ekezet_encode.py](https://github.com/kaktusztea/szilankrpg/blob/master/code/encode/ekezet_encode.py)
- regexp még nem jó
```
grep -RE '(\#[a-z].+á[a-z].+\))'         á/é/ö/ü/ó/ő/ú/ű

(\#[a-z].+\))
```

<br />

---
## yaml, react, online karaktergenerálás

Jövőbeli (eltolt) feature

A másik vonal a yaml és json formátumban való tárolás: képzettségek, fortélyok, fegyverek, karaktersablon (csak nem kalkulált értékek).
Felhasználásuk:
1. Dinamikus markdown generálás a yaml sablonokból (képzettségek, fortélyok) commit hook-ként localban, vagy manuálisan futtatva.
2. Flask+Jinja alapú karakteralkotó felület, kalkulált értékekkel együtt exportálható karakterlap formátum.

Képzettség adatlap yaml követelmények: ne tegyünk különbséget a tulajdonságok, fortélyok, stb között, dobjuk be őket 1 nagy "üstbe". Így nem kell követelmény típusokat meghatározni

- Itt tartok: Megvan a fortely.yaml skeleton és a template is, valamint a Jinja konvertáló python script is.\
Működik a Fortélyok yaml-be konvertálása és generálása, csak nagyon lassú az egyes yaml alapú fortély file-ok elkészítése, folyton sémát is kell módosítani.\
Jelenleg ennél a fortélynál tartok: `Forgószél támadás`.

<br />

---
## MAGUS alternatív rendszerek fórumban topikot nyitni

`https://lfg.hu/forum/forum/326-alternativ-rendszerek/`

---
