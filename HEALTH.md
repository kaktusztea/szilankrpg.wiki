Az alábbi eszközök felügyelik, biztosítják a dokumentáció jó állapotát.

## Orphan nodes

Obsidian editor Dataview, ami ellenőrzi, hogy vannak -e gazdátlan, nem linkelt oldalak.

https://github.com/kaktusztea/szilankrpg/blob/master/md/views/note_health.md

<br />

---
## Broken markdown links checks

Jelenleg megtalálja, de filterezni a találatokat. Nyitottam bug ticketet: [linkspector #85](https://github.com/UmbrellaDocs/linkspector/issues/85)

Ezt egy Github Workflow Action ellenőrzi minden `git push` alkalmával: az `md` könyvtár összes ".md" állományát vizsgálja át a [Linkspector](https://github.com/UmbrellaDocs/linkspector) nevű Github project segítségével. Az anchor linkeket is ellenőrzi.

- Action: https://github.com/kaktusztea/szilankrpg/actions/workflows/linkspector.yml
- Config: https://github.com/kaktusztea/szilankrpg/blob/master/.linkspector.yml

szilankrpg.wiki repót is kéne vizsgálni Linkspectorral. Nyitottam rá [issue ticketet](https://github.com/UmbrellaDocs/linkspector/issues/68).

<br />

---
## Helyesírás ellenőrzés v1

### Github Workflow: Spellcheck

https://github.com/kaktusztea/szilankrpg/actions/workflows/spellcheck.yml

<br />

**.github\spellcheck-config.yaml** 
```
name: Spell Check
on: [push]
jobs:
  hunspell:
    runs-on: ubuntu-latest
    steps:
      - name: Checkout code
        uses: actions/checkout@v4

      - name: Install Hunspell and Hungarian directionary
        run: |
          sudo apt-get update
          sudo apt-get install -y hunspell hunspell-hu

      - name: Running spellcheck with Hunspell
        uses: rojopolis/spellcheck-github-actions@0.49.0
        with:
          config_path: .github/spellcheck-config.yaml
          task_name: Markdown
```

**github\spellcheck-config.yaml** 
```
matrix:
- name: Markdown
  language: hu_HU
  spellcheck:
    - hunspell
  dictionary:
    encoding: utf-8
    words:
      - .github/unique_hun_words.txt
  pipeline:
  - pyspelling.filters.markdown:   # Markdown formázás eltávolítása
  - pyspelling.filters.html: 
  sources:
  - 'md/**/*.md'
  default_encoding: utf-8
```

### Lokális futtatás

```
- source venv
- pip install pyspelling
- pyspelling -c .github/spellcheck-config.yaml
```

<br />

---
---
## Helyesírás ellenőrzés v0

Ez még nem aktív, de ezt a python libraryt érdemes majd használni.

- Hunspell: https://github.com/nytud/hunspellpy
- aff, dic files (nem tudom, kell -e): [innen](http://hlt.sztaki.hu/resources/hunspell/Hungarian/)
```
import hunspellpy.hunspellpy as hunspell
h = hunspell.HunspellPy()
h.spell('működik')    # Returns if word spelleed correctly or not?
(((True)))
```
