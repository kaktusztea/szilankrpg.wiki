# Következő lépések a fejlesztésben

→ [Hosszútávú tervek](#hossz%C3%BAt%C3%A1v%C3%BA-terv) • [Karakteralkotó ods tennivalók](TODO.karakteralkoto.ods.md)

→ [MÁGIA NEXT](NEXT.magia)

<br />

---
## [Harci helyzetek](https://github.com/kaktusztea/szilankrpg/blob/master/md/065_01_harci_helyzetek.md)

- [Harci helyzetek leftovers](TODO.hatasok.statuszok#harci-helyzetek)
- [Rosszullét](TODO.hatasok.statuszok#rosszull%C3%A9t-%C3%BAj-st%C3%A1tusz) (új Státusz)
- [Harci láz fortély hozzáigazítása](TODO.fortelyok#harci-l%C3%A1z)

<br />

---
## Harc sötétben

- Hol van ez a fejezet?
- Vakharc: átdolgozni az új Hatás rendszerre
- Félhomályban harci helyzet: `Vakharc - 1.fok` nulláza a `Hátrány-1` büntit

<br />

---
## "Varázslás képesség elvesztése" Hatás

Felbontani, skálázni

- (1) Kooperatív varázslásban képtelen részt venni
- (2) Nem megy a Rizikó varázslás
- (3) Nem megy at At-Will varázslás sem, Varázstárgy használata/aktiválása: ?

<br />

---
## Boszmester villám Hatások

Nagy Erősségnél okozhat Zavar(2,3) Státuszt is, Érzékvesztés Státuszt is akár.

<br />

---
## Kiterjesztés magyarázatába

Olyan, mint ahogy Tulajdonságot választunk a képzettségpróbánál.

Nagyon moduláris és rugalmas. Legyen KM opció is. Nem szigorúan kötött a meglevő kiterjesztéslista.

<br />

---
## [Harc alakzatban](https://github.com/kaktusztea/szilankrpg/blob/master/md/065_03_harc_alakzatban.md): (Lég)Lovas alakzat és a gyalogos alakzatnál

A közöttük levő különbséget kidolgozni

sima harcmodor + (lég)lovas harcmodor együtt
- mindkettő bónusza számít?
- ugyanúgy kell kiszámolni mindkettőt?

<br />

---
## [Kultúrkör](https://github.com/kaktusztea/szilankrpg/blob/master/md/hatterek.kiemelt/kulturkor.md)

- [Kultúrkör lista](https://github.com/kaktusztea/szilankrpg/blob/master/md/fortelyok.kiemelt/kulturkor.md#kult%C3%BArk%C3%B6r-lista-draft): kidolgozni/befejezni
- Miki pdf átnézése, onnan szedni a listát!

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
