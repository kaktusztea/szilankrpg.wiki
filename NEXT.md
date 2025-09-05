# Következő lépések a fejlesztésben

<br />

---
## Újragenerálni az ábrát Mac alatt

Úgy szebb a screenshot

https://github.com/kaktusztea/szilankrpg/blob/master/md/030_08_02_fortelyok_kepzettsegkiterjesztes_listaja.md

<br />

## tables to code block

- https://github.com/kaktusztea/szilankrpg/blob/master/md/065_01_harci_helyzetek
- https://github.com/kaktusztea/szilankrpg/blob/master/md/065_02_harci_taktikak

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

<br />

---
## ⭕k20 ha a Kezdeményezés már egységes

```
cd md
git grep "⭕k20"
```

<br />

---
## `k20` távharc

Összehasonlító teszt a korábbi `k100` modell találati esélyeivel.