Az alábbi eszközök felügyelik, biztosítják a dokumentáció jó állapotát.

## Orphan nodes

Obsidian editor Dataview, ami ellenőrzi, hogy vannak -e gazdátlan, nem linkelt oldalak.

https://github.com/kaktusztea/km100/blob/master/md/views/note_health.md

<br />

## Broken markdown links checks

Ezt egy Github Workflow Action ellenőrzi minden `git push` alkalmával: az `md` könyvtár összes ".md" állományát vizsgálja át a [Linkspector](https://github.com/UmbrellaDocs/linkspector) nevű Github project segítségével. Az anchor linkeket is ellenőrzi.

- Action: https://github.com/kaktusztea/km100/actions/workflows/linkspector.yml
- Config: https://github.com/kaktusztea/km100/blob/master/.linkspector.yml

<br />

## Helyesírás ellenőrzés

TBD
