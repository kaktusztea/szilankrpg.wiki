**v26.16 - "[xyz](changelog)"**

**![](https://raw.githubusercontent.com/kaktusztea/szilankrpg/master/md/images/github.logo.small.png) [Commit diff](https://github.com/kaktusztea/szilankrpg/compare/26.14..26.16)**

### Slan: a régi struktúra eltávolítva

- Slan fajok és kultúra
- Slan hátterek
- Slan fortélyok

### Páncélrendszer

- Páncéldobás mechanika eltávolítva
- SFÉ mostantól mindig érvényesül (nem feltételes)
- Fedetlen terület célzásához [Precíz támadás manőver](https://github.com/kaktusztea/szilankrpg/blob/master/md/066_05_altalanos_manoverek.md#prec%C3%ADz-t%C3%A1mad%C3%A1s) szükséges

### Harcértékek módosítása

- TÉ konstans: `7` → `10`
- VÉ konstans: `24` → `30`
- `MP` javadalmazás: `x2`
- `1 MP = +1 bónusz` (nem `+2`).

### Új Fortélyok

- [Apró méretű lény](https://github.com/kaktusztea/szilankrpg/blob/master/md/fortelyok.kiemelt/apro_meretu_leny.md) (1)
- [Nagy méretű lény](https://github.com/kaktusztea/szilankrpg/blob/master/md/fortelyok.kiemelt/nagy_meretu_leny.md) (3)
- [Természetes páncél](https://github.com/kaktusztea/szilankrpg/blob/master/md/fortelyok.harci/termeszetes_pancel.md) (3)

### [Támadás erőből](https://github.com/kaktusztea/szilankrpg/blob/master/md/065_02_harci_taktikak.md#t%C3%A1mad%C3%A1s-er%C5%91b%C5%91l-taktika) taktika

- Max: `TÉ:-2, SP:+2`
- [Támadás erőből](https://github.com/kaktusztea/szilankrpg/blob/master/md/fortelyok.harci/tamadas_erobol.md) fortély segítségével növelhető tovább a max limit:
  - `1. fok`: max `TÉ:-3, SP:+3`
  - `2. fok`: max `TÉ:-4, SP:+4`

### Harci képzettségek

- [Harci láz](https://github.com/kaktusztea/szilankrpg/blob/master/md/kepzettsegek.primer.harci/harci_laz.md): Mostantól Primer harci képzettség, nem fortély

### Faj misztériumok, Arkánumok

- Új: [Ember-Slan háttér](https://github.com/kaktusztea/szilankrpg/blob/master/md/hatterek.faji/ember_slan.md)
- Új: [Ember-Slan faj misztérium](https://github.com/kaktusztea/szilankrpg/blob/master/md/kepzettsegek.faj.miszterium/faj_miszterium_ember_slan.md)
- Faj arkánumok placeholder oldalak: [magia.faj.arkanumok](https://github.com/kaktusztea/szilankrpg/tree/master/md/magia.faj.arkanumok)

### Dokumentumok

- [Karakteralkotó v9.3.1](https://github.com/kaktusztea/szilankrpg/blob/master/md/szabalyrendszer.md)
  - Új fortély: Természetes páncél
  - Új Kiemelt fortély: Apró méretű lény
  - Új Kiemelt fortély: Nagy méretű lény
  - Harckeret növelés: +1 KÉ / fok
- GitHub Actions workflow: Python version: `3.14.4`
