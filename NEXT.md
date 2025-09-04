# Következő lépések a fejlesztésben

<br />

---
## MGT hatása Tulajdonságpróbákra

"fizikai képzettségpróbákra" rész valahol hiányzik

<br />

---
## Újragenerálni az ábrát

https://github.com/kaktusztea/szilankrpg/blob/master/md/030_08_02_fortelyok_kepzettsegkiterjesztes_listaja.md

<br />

---
## Táblázatokat bekezdéssé (perplexity)

- https://github.com/kaktusztea/szilankrpg/blob/master/md/068_01_fegyverek_altalanos_szabalyai.md
- https://github.com/kaktusztea/szilankrpg/blob/master/md/030_05_kepzettsegszintek_kp_igenye.md
  - Régi táblázat pattern
    - data/patterns/kepzettseg_kp_pattern.json
  - Új script és tag:
    - script: code/codeblock_to_json__kp_igeny.py
    - tag: md_codeblock_kepzettsegkp_start
    - tag: md_codeblock_kepzettsegkp_end
- https://github.com/kaktusztea/szilankrpg/blob/master/md/062_02_harcmodor_kepzettsegek_es_bonuszaik.md
  - Régi táblázat pattern
    - data/patterns/harcmodor_kepzettseg_bonuszok_pattern.json
  - Új script és tag:
    - Ezt is a codeblock_to_json__kp_igeny.py scriptre konvertálni
    - tag: md_codeblock_harcmodor_kepzettseg_bonuszok_start
    - tag: md_codeblock_harcmodor_kepzettseg_bonuszok_end

Tradíció képzettségek konverziója új képzettség template-ekre. Ezzel kezdve:
- https://github.com/kaktusztea/szilankrpg/blob/master/md/051_01_magasmagia.md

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