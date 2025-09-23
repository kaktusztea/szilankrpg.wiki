**v25.39** - "[xyz](xyz)"

![](https://raw.githubusercontent.com/kaktusztea/szilankrpg/master/md/images/github.logo.small.png) [Commit diff](https://github.com/kaktusztea/szilankrpg/compare/25.38..25.39)

- Zúzás harcmodor átnevezve: Aprítás
- Zúzó fegyverek átnvezve: Aprító fegyverek
- [Gyors lövés](https://github.com/kaktusztea/szilankrpg/blob/master/md/fortelyok.tavharc/gyors_loves.md)  egyértelműsítés: csak íjjal
- Új fortély: [Gyors hajítás](https://github.com/kaktusztea/szilankrpg/blob/master/md/fortelyok.tavharc/gyors_hajitas.md)
- Új fortély: [Közeli mágikus lövés](https://github.com/kaktusztea/szilankrpg/blob/master/md/fortelyok.misztikus/kozeli_magikus_loves.md)
- Új fortély: [Mozgó cél mestere mágiához](https://github.com/kaktusztea/szilankrpg/blob/master/md/fortelyok.misztikus/mozgo_cel_mestere_magiahoz.md)
- Könnyűvértek helyett Hajlékonyvértek; Nehézvértek helyett Merevvértek
- [Merevvértviselet](https://github.com/kaktusztea/szilankrpg/blob/master/md/fortelyok.harci/merevvertviselet.md)
  - "Nehézvértviselet" volt korábban. Átnevezve.
  - megszűnt a képzetlen fegyverhasználat büntetése `0.fokon` - elég lesz a masszív `TÉ` levonás, mint büntetés (azonos `MGT` értékével).
  - `3.fok`: `15`-öt enyhít a `TÉ` büntetésen, nem `12`-t, mint korábban
  - Merevvértek `MGT`-vel azonos `TÉ` büntetése van, tehát a pluszos `Erő` Tulajdonság azt is csökkenti
- Harci akrobatika `TÉ/VÉ` bónusz: csak hajlékonyvértekben, maximum `MGT:10` értékű vértben
- [Szándékkos kitérés lövés elől](https://github.com/kaktusztea/szilankrpg/blob/master/md/075_tavharc_taktikak.md#sz%C3%A1nd%C3%A9kos-kit%C3%A9r%C3%A9s-l%C3%B6v%C3%A9s-el%C5%91l) egyértelműsítése
- [Faj Hátterek újraformázva](https://github.com/kaktusztea/szilankrpg/blob/master/md/021_faj_hatterek.md)  - [Kevert fajú](https://github.com/kaktusztea/szilankrpg/blob/master/md/hatterek.faji/kevert_faju.md) háttér létrehozva
- Faj misztérium képzettségek 
  - [skeletonok létrehozva](https://github.com/kaktusztea/szilankrpg/blob/master/md/030_01_kepzettseglista.md#faj-miszt%C3%A9riumok-%F0%9F%85%BF%EF%B8%8F)
  - Draft anyagok beemelve a faj misztérium képzettségek alá
  - Amund és Dzsenn Szellemi Tradíciók megszűntek, beolvadtak a "Faj misztérium: (adott faj)" képzettségek alá
- code változások
  - [MdToJsonConverter.py](https://github.com/kaktusztea/szilankrpg/blob/master/code/lib/MdToJsonConverter.py) és [generate.markdown.py](https://github.com/kaktusztea/szilankrpg/blob/master/code/generate.markdown.py) frissítve: nem áll meg az első section beolvasása után
  - [process_kp_igeny.py](https://github.com/kaktusztea/szilankrpg/blob/master/code/process_kp_igeny.py) + [GitHub Action](https://github.com/kaktusztea/szilankrpg/actions/workflows/update_kp_igeny.yaml)
  - [process_fegyverek.py](https://github.com/kaktusztea/szilankrpg/blob/master/code/process_fegyverek.py) + [GitHub Action](https://github.com/kaktusztea/szilankrpg/actions/workflows/update_kp_igeny.yaml)
  - [process_harcmodor_kepzettseg_bonuszok.py](https://github.com/kaktusztea/szilankrpg/blob/master/code/process_harcmodor_kepzettseg_bonuszok.py) + [GitHub Action](https://github.com/kaktusztea/szilankrpg/actions/workflows/update_harcmodor_kepzettseg_bonuszok.yaml)
- [Karakteralkotó v9.0.2](https://github.com/kaktusztea/szilankrpg/blob/master/md/start.md#karakteralkot%C3%B3)
  - Könnyűvértek helyett Hajlékonyvértek; Nehézvértek helyett Merevvértek
  - Nehézvértviselet fortély átnevezve: Merevvértviselet
  - Harci akrobatika csak hajlékonyvértben ÉS maximum MGT:10 vért értéknél használható
  - Zúzás harcmodor átnevezve: Aprítás
  - Faj Hátterek és Faj misztérium képzettségek összekapcsolva, áthelyezve az Alapértékek oldalra
  - Hajító/Lőfegyver `CÉ` értékek hangolása (`Mf` fortély bónuszaival arányosítva)
  - `CÉ Alap: -15` (`-10` helyett)
  * Mozgás Szorzó értékek mind `1` ponttal csökkentek