# Következő lépések a fejlesztésben

→ [Hosszútávú tervek](#hossz%C3%BAt%C3%A1v%C3%BA-terv) • [Karakteralkotó ods tennivalók](TODO.ISSUE.karakteralkoto.ods)

→ [MÁGIA NEXT](NEXT.magia)

<br />

---
## Harckeret növelés fortély függőségei

- Karakteralkotó: egyes harcmodorok Harckeret értékénèl a "Harckeret növelés" fortély bónusza beszámíthat de van ahol nem, vagy eltérő mértékben - a harcmodor-szint követelmények miatt.
- Megoldás-1: HM értékhez kötni?
- Megoldás-2: Gyorsaság értékhez kötni?
- Megoldás-3: Ne legyen követelmény egyáltalán? Ez eléggé leegyszerűsíti a dolgot. Mondjuk alacsony szinten gond, ha felveszi mind a 3 fokot...? Lehet, hogy nem - ő dönt, hogy mire költi a KP erőforrásait.

<br />

---
## Ábrák frissítése

Kép frissítése:
- md/images/03_eletero_lord_gustav_small.png
  - `K` helyett `F` a rubrikákban
- md/images/06_keretek.sebesseg
  - Harckeret képlet frissít

<br />

---
## ÉP, FP fejezetek dedup

Ezek össze-vissza hivatkoznak egymásra. Dedup:
- https://github.com/kaktusztea/km100/blob/master/md/017_01_ep_kt.md
- https://github.com/kaktusztea/km100/blob/master/md/061_01_eletero_pont.md
- https://github.com/kaktusztea/km100/blob/master/md/061_02_faradsag_pont.md

<br />

---
## Alakzatharc, Harci alakzatok

[STUDY: Harci alakzatok](STUDY.harci.alakzatok)

<br />

---
## Következő képzettség: [Akrobatika](https://github.com/kaktusztea/km100/blob/master/md/kepzettsegek.primer.altalanos/akrobatika.md)

Kidolgozni

<br />

---
## FP példák

[Bővebben](TODO.ISSUE.harcrendszer#k%C3%A1bulat-%C3%A9p-alkalmaz%C3%A1s-p%C3%A9lda---aktualiz%C3%A1lni)

<br />

---
## Maradék nyitott Manőver témákat lezárni

[Bővebben](TODO.ISSUE.manoverek)

<br />

---
## [Lovasharc](https://github.com/kaktusztea/km100/wiki/STUDY.lovasharc)

Maradék hiányzó részeket kidolgozni.

<br />

---
## Táp kategóriák - Hangolás

**Mozgó cél mestere**: 3 fokúvá tenni. Minden fok 1x-et csökkent. A 3.fok 2-t (-4x össz)

<br />

---
## Táp kategóriák 4-es felbontásba alakítása

[Bővebben](https://github.com/kaktusztea/km100/wiki/AGORA#t%C3%A1p-kateg%C3%B3ri%C3%A1kba-sorolni-minden-ismeretet)

<br />

---
## [ADR.jatekstilus](ADR.jatekstilus)

Megírni, a konklúziókat beírni a doksiba.

<br />

---
## [Képzettségek halmazolása: Gyógyítás, Vajákosság, Alkímia, Méregkeverés](https://github.com/kaktusztea/km100/wiki/ADR.kepzettsegek.halmazolasa_gyogyitas.vajakossag.alkimia.meregkeveres)

Aktualizálni. Hogyan építsük ezt be a doksiba?

<br />

---
---
## Hosszútávú terv

- `1.` Szöveggondozás
  - Átolvasni a kész fejezeteket
- `2.` Karakteralkotás manual step-by-step
  - Honnan válassz képzettségeket, fortélyt, stb. Vagy elég a "karakteralkotás" fejezet?
- `3.` [Képzettségek](https://github.com/kaktusztea/km100/blob/master/md/031_kepzettseglista.md) kidolgozása egyenként
  - Követelmények (legyenek Tulajdonságok és enyhék)
  - Biztos tudás
  - Próbák
  - Bónuszok
  - Fortélyok (mint kiterjesztés és mint bónusz)
- `4.`[Fortélyok](https://github.com/kaktusztea/km100/blob/master/md/040_fortelyok.md)
  - hiányos fortélyok befejezése (🔺 jelölővel)
  - [ADR: Fortélyok táp-kategóriáinak](ADR.fortelyok.tap.kategoriai) meghatározása
- `5.` Harcrendszer
  - [maradék problémák](TODO.ISSUE.harcrendszer) kivasalása (nincs sok)
  - [Manőverek](https://github.com/kaktusztea/km100/blob/master/md/066_00_manoverek.md) befejezése
  - [Fegyverek](https://github.com/kaktusztea/km100/blob/master/md/068_00_fegyverek.md) hiányzó értékeinek kidolgozása: már csak a lovas fegyverek vannak hátra
  - [Vértek](TODO.ISSUE.vertek.pancelok) MGT, SFÉ véglegesítése, [Pajzsok](STUDY.pajzsok.pajzshasznalat) értékeinek véglegesítése
- `6.` Mágia
  - [Mágia célzás](https://github.com/kaktusztea/km100/wiki/STUDY.magikus.celzas)
  - Mágia kezdeményezés, Rizikó-dobás véglegesítése
  - Legalább 1 arkánum kidolgozása tesztelés céljából
