# Következő lépések a fejlesztésben

→ [Hosszútávú tervek](#hossz%C3%BAt%C3%A1v%C3%BA-terv) • [Karakteralkotó ods tennivalók](TODO.ISSUE.karakteralkoto.ods)

→ [MÁGIA NEXT](NEXT.magia)

<br />

---
## Fortély táp kategóriák táblázat frissítése

Ha változnak a fortélyok, frissíteni a táp kategória táblázatot is.

<br />

---
## Hatások, Státuszok

Kidolgozni a hiányzókat
- [Hatások](https://github.com/kaktusztea/szilankrpg/blob/master/md/081_hatasok.md)
- [Státuszok](https://github.com/kaktusztea/szilankrpg/blob/master/md/082_statuszok.md)

<br />

---
## TODO elemek WORK portálra

Végignézni a doksit és minden TODO bejegyzésből csinálni új elemet.

```
cd md
git --no-pager grep TODO | grep -Ev 'magi|misztik|slan|pszi|diszciplin|template|kepzettsegek|https://'
git --no-pager grep ⭕  | grep -Ev 'TODO|magi|misztik|slan|pszi|diszciplin|template|kepzettsegek|https://'
```

<br />

---
---
## Hosszútávú terv

- `1.` Szöveggondozás: átolvasni a kész fejezeteket
- `2.` Karakteralkotás manual step-by-step: honnan válassz képzettségeket, fortélyt, stb. Vagy elég a "karakteralkotás" fejezet?
- `3.` [Képzettségek](https://github.com/kaktusztea/szilankrpg/blob/master/md/031_kepzettseglista.md) kidolgozása - [template](https://github.com/kaktusztea/szilankrpg/blob/master/md/template/kepzettseg_template.md) segítségével
- `4.`[Fortélyok táp-kategóriáinak](https://github.com/kaktusztea/szilankrpg/blob/master/md/040_fortelyok.md) meghatározása
- `5.` Harcrendszer
  - [Maradék problémák](TODO.ISSUE.harcrendszer) kivasalása (nincs sok)
  - [Lovas Manőverek](TODO.ISSUE.manoverek#lovas-l%C3%A9glovas-man%C5%91verek) befejezése
  - [Lovas Fegyverek](https://github.com/kaktusztea/szilankrpg/blob/master/md/068_08_lovas_fegyverek.md) hiányzó értékeinek kidolgozása
- `6.` Mágia
  - [Misztikus fortélyok](https://github.com/kaktusztea/szilankrpg/blob/master/md/045_misztikus_magia_fortelyok.md) kidolgozása (hiányos: 🔺)
  - [Mágia célzás](https://github.com/kaktusztea/szilankrpg/wiki/STUDY.magikus.celzas)
  - Mágia kezdeményezés, Rizikó-dobás véglegesítése
  - Legalább 1 arkánum kidolgozása tesztelés céljából
