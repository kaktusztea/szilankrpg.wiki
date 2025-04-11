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
## Helyesírás ellenőrzés

Ez még nem aktív, de ezt a python libraryt érdemes majd használni.

- Hunspell: https://github.com/nytud/hunspellpy
- aff, dic files (nem tudom, kell -e): [innen](http://hlt.sztaki.hu/resources/hunspell/Hungarian/)
```
import hunspellpy.hunspellpy as hunspell
h = hunspell.HunspellPy()
h.spell('működik')    # Returns if word spelleed correctly or not?
(((True)))
```

