# Következő lépések a fejlesztésben

→ [Hosszútávú tervek](#hossz%C3%BAt%C3%A1v%C3%BA-terv) • [Karakteralkotó ods tennivalók](TODO.ISSUE.karakteralkoto.ods)

→ [MÁGIA NEXT](NEXT.magia)

<br />

---
## Dedup VÉ csökkentés oldalak

- [063_03_vedo_ertek_csokkentese.md](https://github.com/kaktusztea/szilankrpg/blob/master/md/063_03_vedo_ertek_csokkentese.md)
- [064_02_04_vedo_ertek_csokkentese.md](https://github.com/kaktusztea/szilankrpg/blob/master/md/064_02_04_vedo_ertek_csokkentese.md)

<br />

---
## [Alakzatharc ADR](ADR.alakzatharc)

- hozzáigazítása [Kooperáció csoportos fizikai](https://github.com/kaktusztea/szilankrpg/blob/master/md/037_kepzettsegproba_kooperacio.md#%EF%B8%8F-1-csoportos-fizikai-pr%C3%B3bat%C3%A9tel) modellhez
- Új fortélyok: Támadó alakzat, Védekező alakzat
- [Alakzatharc fortély](https://github.com/kaktusztea/szilankrpg/blob/master/md/fortelyok.harci/alakzatharc.md) hozzáigazítása
- Alakzatharc ADR átvezetése éles doksiba

<br />

---
## Támadás TÉ bünti csökkentő fortély

Új fortély, ami csökkenti a plusz támadások `TÉ:-10` büntijét.

```
1.fok: TÉ:-9
2.fok: TÉ:-7
3.fok: TÉ:-5
```

<br />

---
## re-tag new commits

- Minden detached tag-et áttenni a master branch-en levő azonos commitra
- [retag_szilank.py](https://github.com/kaktusztea/szilankrpg/blob/master/code/retag_szilank.py)
- zero tag: 0.4.2.7 (64708f01acdf89de31ed68a71304809dee2ba12a)
- First detached tag: 0.4.2.9 (64708f01acdf89de31ed68a71304809dee2ba12a)
- First detached commit: 64708f01acdf89de31ed68a71304809dee2ba12a

<br />

---
## Esés magasból szituáció

Vannak még problémák a képlettel..

[Bővebben](TODO.ISSUE.szituaciok#es%C3%A9s-magasb%C3%B3l)

<br />

---
## FP példák

[Bővebben](TODO.ISSUE.harcrendszer#fp-alkalmaz%C3%A1s-p%C3%A9ld%C3%A1k)

<br />

---
## Modellezni, hogy mi lenne, ha csak 7 TSz lenne

Mindent osztunk/szorzunk 3-mal (limitek, Szabad Fortélyok, stb).

Hátrány: az 1.TSz megint túl erős lenne, nehezebb lesz a sima bokorugrókat modellezni.

<br />

---
## Maradék nyitott Manőver témákat lezárni

[Bővebben](TODO.ISSUE.manoverek)

<br />

---
## [ADR.jatekstilus](ADR.jatekstilus)

Megírni, a konklúziókat beírni a doksiba.

<br />

---
## Példa alakzatok

Alakzatharchoz csinálni néhányat, ha megvan a végső modell.

Lehet, hogy nem is kell végül.

- átlag városőrök
- kis falanx
- 3 fős skirmisher alakulat (2 lándzsa, 1 nagy kard)
- Panthal massza

<br />

---
## [Nem harci sebződések](TODO.ISSUE.harcrendszer#nem-harci-sebz%C5%91d%C3%A9sek)

Kidolgozni.

<br />

---
## Taktika + Hadászat

Kidolgozni a Taktika fortélyok bónuszait, előnyeit.

<br />

---
---
## Hosszútávú terv

- `1.` Szöveggondozás
  - Átolvasni a kész fejezeteket
- `2.` Karakteralkotás manual step-by-step
  - Honnan válassz képzettségeket, fortélyt, stb. Vagy elég a "karakteralkotás" fejezet?
- `3.` [Képzettségek](https://github.com/kaktusztea/szilankrpg/blob/master/md/031_kepzettseglista.md) kidolgozása egyenként
  - Követelmények (legyenek Tulajdonságok és enyhék)
  - Biztos tudás
  - Próbák
  - Bónuszok
  - Fortélyok (mint kiterjesztés és mint bónusz)
- `4.`[Fortélyok](https://github.com/kaktusztea/szilankrpg/blob/master/md/040_fortelyok.md)
  - hiányos fortélyok befejezése (🔺 jelölővel)
  - [ADR: Fortélyok táp-kategóriáinak](ADR.fortelyok.tap.kategoriai) meghatározása
- `5.` Harcrendszer
  - [maradék problémák](TODO.ISSUE.harcrendszer) kivasalása (nincs sok)
  - [Manőverek](https://github.com/kaktusztea/szilankrpg/blob/master/md/066_00_manoverek.md) befejezése
  - [Fegyverek](https://github.com/kaktusztea/szilankrpg/blob/master/md/068_00_fegyverek.md) hiányzó értékeinek kidolgozása: már csak a lovas fegyverek vannak hátra
  - [Vértek](TODO.ISSUE.vertek.pancelok) MGT, SFÉ véglegesítése, [Pajzsok](STUDY.pajzsok.pajzshasznalat) értékeinek véglegesítése
- `6.` Mágia
  - [Mágia célzás](https://github.com/kaktusztea/szilankrpg/wiki/STUDY.magikus.celzas)
  - Mágia kezdeményezés, Rizikó-dobás véglegesítése
  - Legalább 1 arkánum kidolgozása tesztelés céljából
