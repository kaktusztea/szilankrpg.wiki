# Következő lépések a fejlesztésben

→ [Hosszútávú tervek](#hossz%C3%BAt%C3%A1v%C3%BA-terv) • [Karakteralkotó ods tennivalók](TODO.karakteralkoto.ods.md)

→ [MÁGIA NEXT](NEXT.magia)

<br />

---
## Statisztika generálás

Eloszlás fv rajzolása
- [Előny/Hátrány](https://github.com/kaktusztea/szilankrpg/blob/master/code/elony_hatrany_eloszlasok.py) megvan
- régit rajzolni: `TÉ:-10,-20,-30`

Találati esély statisztikákat összehasonlítani
- Előny-Hátrány modellel
- régi `TÉ:-10,-20,-30` modellel

<br />

---
## Új Hatás-rendszerre adaptálás

- Hátralevő adaptálandó harci fortélyok
  - Belharc
  - Kétkezes harc
- [Páros, kétkezes hajítás](https://github.com/kaktusztea/szilankrpg/blob/master/md/073_tavharc_taktikak.md#p%C3%A1ros-k%C3%A9tkezes-haj%C3%ADt%C3%A1s)

<br />

---
## [Harc alakzatban](https://github.com/kaktusztea/szilankrpg/blob/master/md/065_03_harc_alakzatban.md): (Lég)Lovas alakzat és a gyalogos alakzatnál

A közöttük levő különbséget kidolgozni

sima harcmodor + (lég)lovas harcmodor együtt
- mindkettő bónusza számít?
- ugyanúgy kell kiszámolni mindkettőt?

<br />

---
## TODO elemek WORK portálra

Végignézni a doksit és minden TODO bejegyzésből csinálni új elemet.

```
cd md
git --no-pager grep TODO | grep -Ev 'magi|misztik|slan|pszi|diszciplin|template|kepzettsegek|https://'
git --no-pager grep ⭕  | grep -Ev 'TODO|magi|misztik|slan|pszi|diszciplin|template|kepzettsegek|https://'
```

A még nem bekötött TODO elemeknél ⭕⭕ (dupla) jelölést alkalmazni az éles doksiban!

<br />

---
---
## Hosszútávú terv

- `1.` Szöveggondozás: átolvasni a kész fejezeteket
- `2.` Karakteralkotás manual step-by-step: honnan válassz képzettségeket, fortélyt, stb. Vagy elég a "karakteralkotás" fejezet?
- `3.` [Képzettségek](https://github.com/kaktusztea/szilankrpg/blob/master/md/031_kepzettseglista.md) kidolgozása - [template](https://github.com/kaktusztea/szilankrpg/blob/master/md/template/kepzettseg_template.md) segítségével
- `4.`[Fortélyok táp-kategóriáinak](https://github.com/kaktusztea/szilankrpg/blob/master/md/040_fortelyok.md) meghatározása
- `5.` Harcrendszer
  - [Maradék problémák](TODO.harcrendszer.md) kivasalása (nincs sok)
  - [Lovas Manőverek](TODO.manoverek.md#lovas-léglovas-manőverek) befejezése
  - [Lovas Fegyverek](https://github.com/kaktusztea/szilankrpg/blob/master/md/068_08_lovas_fegyverek.md) hiányzó értékeinek kidolgozása
- `6.` Mágia
  - [Misztikus fortélyok](https://github.com/kaktusztea/szilankrpg/blob/master/md/045_misztikus_magia_fortelyok.md) kidolgozása (hiányos: 🔺)
  - [Mágia célzás](https://github.com/kaktusztea/szilankrpg/wiki/STUDY.magikus.celzas)
  - Mágia kezdeményezés, Rizikó-dobás véglegesítése
  - Legalább 1 arkánum kidolgozása tesztelés céljából
