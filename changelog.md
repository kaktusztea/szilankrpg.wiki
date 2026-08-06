v26.32 - "[changelog](changelog)"

![](https://raw.githubusercontent.com/kaktusztea/szilankrpg/master/md/images/github.logo.small.png) [Commit diff](https://github.com/kaktusztea/szilankrpg/compare/26.31..26.32)

## [Karakteralkotó webapp](https://kaktusztea.github.io/szilankrpg/)

- Új karakter jellemző: `JK` / `NJK`
- Beállítás menü megszűnt, helyette🧑 **Karakterek** menü
- **Karakterek** menü
  - minden karakterhez közvetlen gombok
  - 🔗 Link, 💾 Mentés fájlba, 📤 Megosztás, ⧉ Duplikálás, ✕ Törlés
  - Mentés, Full mentés spinner animáció
  - Csoportosítás: Játékos / Nem Játékos karakterek
- Új: **TÉ dobás funkció**
  - Játék módban a fegyvertábla TÉ oszlopára (vagy a „TÉ" fejlécre) kattintva. Aktív fegyverrel.
  - Támadó dobás popup (`TÉ + k20`)
- Új **Lövéskitérés** kalkulátor (Távharc fül)
  - Fegyverkategória és távolság alapján Akrobatika célszám számítás
  - dobás dedikált gombbal
- Fortélyok fül
  - Szabad fortélyoknál az „ingyenes" kvóta kijelzése
  - Kiterjesztés-hiány figyelmeztetés: ha egy fortély képzettségeket terjeszt ki, de nincs egy darab ilyen sem felvéve, akkor a sor piros jelzést kap, Játék módban lenyílik az info panel
- Rengeteg bugfix
  - Kétkezes harc lehetséges 2 db ugyanolyan  a típusú fegyverrel
  - Mágiatáv "fegyverek" CÉ kalkulációjának javítása
  - Hiányos fortély leírások pótlása
- Refactor, unit-tests

## Szabályváltozások

- Leíró hátterek
  - új jellemek: Kapzsi, Kényes, Nagyvonalú, Piperkőc, Pojáca, Zsugori
  - Fóbia kategória: Kígyóiszonyos, Pókiszonyos, Tériszonyos (korábban a Jellem alatt voltak)
