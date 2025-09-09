# Következő lépések a fejlesztésben

<br />

---
## Mágikus célzás, mágikus lövedék

Erre most a [Mágikus célzás](https://github.com/kaktusztea/szilankrpg/blob/master/md/kepzettsegek.primer.harci/magikus_celzas.md) harcmodor használandó

→ [STUDY.magikus.celzas](STUDY.magikus.celzas.md)

**Kérdés-1**: a CHM-mel növelt `CÉ` értéke simán ehhez is hozzáadható legyen?

**Kérdés-2**: Mesterfegyver fortélyt fel lehessen venni a "Mágikus lövedék" fegyverre?

```
Mágikus lövedék I (fortély nélkül)
 CÉ:+1
 Osztó: 1

Mágikus lövedék II
 CÉ:+2
 Osztó: 2

Mágikus lövedék III
 CÉ:+4
 Osztó: 3

Mágikus lövedék IV
 CÉ:+6
 Osztó: 4
```


---
## Fajok

- Faj template-ek létrehozása
- Faj Tradíciók (Szellemi) részei beolvasztása
- TODO: [ADR: Faj képességek](ADR.faj.kepessegek.modellezese)

<br />

---
## Karakteralkotó ods

[csinálható elemek kidolgozása](TODO.karakteralkoto.ods#csin%C3%A1lhat%C3%B3)

<br />

---
## tag feldolgozás probléma

Csak az első tag-párat dolgozza fel egy file-ban.

```
<!-- tag: md_table_tavfegyver_start -->

<!-- tag: md_table_tavfegyver_end -->
```

[Példa](https://github.com/kaktusztea/szilankrpg/blob/master/md/068_08_lofegyverek.md)

<br />

---
## code block automatic process to json

- https://github.com/kaktusztea/szilankrpg/blob/master/md/030_05_kepzettsegszintek_kp_igenye.md
  - Régi táblázat pattern
    - data/patterns/kepzettseg_kp_pattern.json
    - ezt törölni, vagy átnevezni és átírni a tartalmát, hogy passzoljon az újhoz
  - Új script és tag:
    - script: code/codeblock_to_json__kp_igeny.py
    - tag: md_codeblock_kepzettsegkp_start
    - tag: md_codeblock_kepzettsegkp_end
- https://github.com/kaktusztea/szilankrpg/blob/master/md/062_02_harcmodor_kepzettsegek_es_bonuszaik.md
  - Régi táblázat pattern
    - data/patterns/harcmodor_kepzettseg_bonuszok_pattern.json
    - ezt törölni, vagy átnevezni és átírni a tartalmát, hogy passzoljon az újhoz
  - Új script és tag:
    - Ezt is a codeblock_to_json__kp_igeny.py scriptre konvertálni
    - tag: md_codeblock_harcmodor_kepzettseg_bonuszok_start
    - tag: md_codeblock_harcmodor_kepzettseg_bonuszok_end
