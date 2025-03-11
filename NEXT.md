# Következő lépések a fejlesztésben

→ [Hosszútávú tervek](#hossz%C3%BAt%C3%A1v%C3%BA-terv) • [Karakteralkotó ods tennivalók](TODO.ISSUE.karakteralkoto.ods)

→ [MÁGIA NEXT](NEXT.magia)

<br />

---
## [Harci láz fortély](https://github.com/kaktusztea/szilankrpg/blob/master/md/fortelyok.harci/harci_laz.md)

Újragondolni a bónuszokat. Nagyon sok számolást igényelnek.

Adjon Előny-1, Előny-2 bónuszt harci dologkra és Hátrány-1, Hátrány-2 büntit amire kell.

```
1.fok még csak ME, Tulajdonság előnyöket
2.fok: Előny-1 harcra (támadás, sebzés), Hátrány-1 VÉ, ME dobásra: Előny-1
3.fok: Előny-2 harcra (támadás, sebzés), Hátrány-2 VÉ, ME dobásra: Előny-2
```

<br />

---
## [Alakzatharc ADR](ADR.alakzatharc)

- hozzáigazítása [Kooperáció csoportos fizikai](https://github.com/kaktusztea/szilankrpg/blob/master/md/037_kepzettsegproba_kooperacio.md#%EF%B8%8F-1-csoportos-fizikai-pr%C3%B3bat%C3%A9tel) modellhez
- Új fortélyok: Támadó alakzat, Védekező alakzat (még csak ADR-ben! Meg kell beszélni)
- [Alakzatharc fortély](https://github.com/kaktusztea/szilankrpg/blob/master/md/fortelyok.harci/alakzatharc.md) hozzáigazítása
- Alakzatharc ADR átvezetése éles doksiba (Ha már átbeszéltük)

<br />

---
## re-tag new commits

- Minden detached tag-et áttenni a master branch-en levő azonos commitra
- [retag_szilank.py](https://github.com/kaktusztea/szilankrpg/blob/master/code/retag_szilank.py)
- zero tag: 0.4.2.7 (64708f01acdf89de31ed68a71304809dee2ba12a)
- First detached tag: 0.4.2.9 (b42590dcd6227bec99a07341c358aec16a67934d)

<br />

---
## FP példák

[Bővebben](TODO.ISSUE.harcrendszer#fp-alkalmaz%C3%A1s-p%C3%A9ld%C3%A1k)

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

Csak a létszám és a csapattagok Támadó, Védekező ismerete számít.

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
## Modellezni, hogy mi lenne, ha csak 7 TSz lenne

Mindent osztunk/szorzunk 3-mal (limitek, Szabad Fortélyok, stb).

Hátrány: az 1.TSz megint túl erős lenne, nehezebb lesz a sima bokorugrókat modellezni.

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
