# Következő lépések a fejlesztésben

<br />

## Távharc

[Mozgás szorzókat](https://github.com/kaktusztea/szilankrpg/blob/master/md/073_tavharc_ve_szorzo.md#szorz%C3%B3---mozg%C3%A1s-m%C3%B3dos%C3%ADt%C3%B3-c%C3%A9lpont) mérsékelni `1`-gyel, hogy finomabb legyen a felbontás.

Ezt kompenzálandó: `CÉ` alapot csökkenteni `-10`-ről monduk `-15`, vagy `-20`-ra.

Probléma: a `0`, vagy mínuszos **Szorzó** probléma gyakoribb lesz nagy méretű lényeknél.

<br />

---
## Csatamágia célzás: Probléma Szorzókkal

→ [ADR.magikus.celzas](ADR.magikus.celzas.md)\
→ [Távolbahatás módja: Lövedék](https://github.com/kaktusztea/szilankrpg/blob/master/md/076_tavharc_csatamagia_eseten.md#ind%C3%ADt%C3%A1s-pontja)

Aurával kinyúlva máshonnan, vagy más szögből indítani:

```
Szorzó nehezítés

...

+1x / 5 méter távolság ↓
  → varázstudótól távolabbi pontból
    indított lövedék
```

Ezzel nem lehet trükközni esetleg így? Tesztelni.
- 15 méterre pont előre teszem az indítás pontját és alacsonyabb Célpont VÉ lesz, mintha simán lőnék?
- Ez Szorzót macerál, nem Osztót.

<br />

---
## Fajok

- Faj template-ek: a Faj Hátterek jók keretnek
- Faj Tradíciók (Szellemi) részeiből “Faj misztérium” képzettségeket csinálni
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
