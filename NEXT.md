# Következő lépések a fejlesztésben

→ [Hosszútávú tervek](#hossz%C3%BAt%C3%A1v%C3%BA-terv) • [Karakteralkotó ods tennivalók](TODO.karakteralkoto.ods.md)

→ [MÁGIA NEXT](NEXT.magia)

<br />

---
## [Vezető fortélyok](ADR.csoportos.kepzettsegproba#fizikai-k%C3%A9pzetts%C3%A9gek-csoportos-pr%C3%B3ba-lehet%C5%91s%C3%A9g%C3%A9vel)

- létrehozni őket
  - [lista](ADR.csoportos.kepzettsegproba#fizikai-k%C3%A9pzetts%C3%A9gek-csoportos-pr%C3%B3ba-lehet%C5%91s%C3%A9g%C3%A9vel)
  - nem kell, hogy egy fejezetben legyenek
  - a harciak mehetnek a harciak alá (ezáltal automatiksan primer képzettségek lesznek)
- Taktika fortélyok átalakítása, törlése (2 maradt)
    - Taktika: Íjász
    - Taktika: Testőrség
- Kapcsolódó képzettségeknél linkek: "Kapcsolódik: Vezető: xyz"
- Csoportosan végezhető képzettségeket listába (fizikai, szellemi). Esetleg külön jelölő szimbólumot nekik.
- Karakteralkotó ods hozzáigazítása
- Kiterjesztés ábra hozzáigazítása

<br />

---
## Hadászat fortély

Normál kiterjesztésben ott legyenek a "Vezető: xyz" fortélyok, ez NEM a csoportos képzettségpróba kapcsolat!!

<br />

---
## [Harc alakzatban](https://github.com/kaktusztea/szilankrpg/blob/master/md/065_03_harc_alakzatban.md)

#### (Lég)Lovas alakzat és a gyalogos alakzat

A közöttük levő különbséget kidolgozni

sima harcmodor + (lég)lovas harcmodor együtt
- mindkettő bónusza számít?
- ugyanúgy kell kiszámolni mindkettőt?

#### Milyen taktikákat lehessen használni az alakzat ellen? 

Végigmenni rajta, amit én gondoltam, az jó.

<br />

---
## Új harci helyzet: Támadás levegőből

Előny-1: Támadó Dobásra

A roham (zuhanás), az ezen felül van.

<br />

---
## Harci helyzetek

Átalakítani őket előny/hátrány modellre.

<br />

---
## [Nem harci sebződések](TODO.harcrendszer#nem-harci-sebz%C5%91d%C3%A9sek)

Jó, ahogy van, már csak a zuhanás kellett. Mehet élesbe.

Ha van más ötlet, akkor bíerni.

<br />

---
## [Képzettségpróba](https://github.com/kaktusztea/szilankrpg/blob/master/md/036_kepzettsegproba.md) skála probléma

21 fölé is lehet tenni próbát. Utána egy elválasztó vonalat, de lehessen.

- AuraErő számításnál bejátszik (Aurafejlesztés képzettségpróba).
- Méregkeverésnél is van 30-ig

Nem baj, hogy `21` fölé megy, ilyenkor keressünk csökkentgetős módszereket, ha ilyen helyzetbe kerülünk. Pl. Szakrális emberáldozat csökkenti a próba nehézségét.

<br />

---
## [Kultúrkör](https://github.com/kaktusztea/szilankrpg/blob/master/md/hatterek.kiemelt/kulturkor.md)

- [Kultúrkör lista](https://github.com/kaktusztea/szilankrpg/blob/master/md/fortelyok.kiemelt/kulturkor.md#kult%C3%BArk%C3%B6r-lista-draft): kidolgozni/befejezni
- Miki pdf átnézése, onnan szedni a listát!

<br />


---
### Orwella érintése

- Karma Háttér ?
- Varázslat / varázsklat hatása ?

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
  - [Maradék problémák](TODO.harcrendszer.md) kivasalása (nincs sok)
  - [Lovas Manőverek](TODO.manoverek.md#lovas-léglovas-manőverek) befejezése
  - [Lovas Fegyverek](https://github.com/kaktusztea/szilankrpg/blob/master/md/068_08_lovas_fegyverek.md) hiányzó értékeinek kidolgozása
- `6.` Mágia
  - [Misztikus fortélyok](https://github.com/kaktusztea/szilankrpg/blob/master/md/045_misztikus_magia_fortelyok.md) kidolgozása (hiányos: 🔺)
  - [Mágia célzás](https://github.com/kaktusztea/szilankrpg/wiki/STUDY.magikus.celzas)
  - Mágia kezdeményezés, Rizikó-dobás véglegesítése
  - Legalább 1 arkánum kidolgozása tesztelés céljából
