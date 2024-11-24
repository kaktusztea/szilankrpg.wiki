# Következő lépések a fejlesztésben

→ [Hosszútávú tervek](#hossz%C3%BAt%C3%A1v%C3%BA-terv) • [Karakteralkotó ods tennivalók](TODO.ISSUE.karakteralkoto.ods)

→ [MÁGIA NEXT](NEXT.magia)

<br />


---
## Screenshot a kiterjesztett fortélyokról Karakteralkotóból.
Betenni a doksiba. 


---
## [Forgószél támadás](https://github.com/kaktusztea/km100/blob/master/md/fortelyok.harci/forgoszel_tamadas.md)

Elég táp, hangolni!

MODELL-A
- legyen inkább Manőver?
- Nehézség: 7 + ellenfél, ellenfél Manőver Alap: a legmagasabb ellenfélé számít


MODELL-B
- NE LEGYEN BONYOLULT ÉS SOK HA-AKKOR SZABÁLY!
- max annyi ellenfélre lehessen egy csapással támadni, mint a karakter akt. tám/kör értéke
- ez elhasználja az össz tám/kört!
- plusz ellenfelenként -10 TÉ🟡(?), tehát 2 ellenfél ellen még nincs levonás, 3 ellen -10TÉ, 4 ellen -20TÉ (persze ha van ennyi támadása). Ez lehet h bonyolít és nem is éri meg felvenni akkor már.

---
## Al-főfejezetek alján a "Nyitóoldal" link a start.md oldalon ennek az aloldalnak az anchor linkjére mutasson.
Pl. 063_00_harc_menete


---
## Képzettség kiterjesztés
vannak fortélyok, amelyek vonatkoznak az összes többire a kiterjesztés listában. Tehát képesek letiltani, vagy büntetni mindegyiket hiányuk esetén.

Például: Kultúrkör, Helyismeret. Ezeket hogy kezeljük külön? Elég a __ jel?

Lehet, hogy ez már így is van?

Egyértelműsíteni, hogy az Erős kiterjesztések között ÉS kapcsolat van.


---
## Harci fortélyokon végigmenni

→ [Link](https://github.com/kaktusztea/km100/blob/master/md/042_harci_fortelyok.md)\
→ Csinálni a [TODO/ISSUE](https://github.com/kaktusztea/km100/wiki/TODO.ISSUE.fortelyok) alá mindegyik nyitott fortélynak egy rekordot.

---
## Példák írása

### 1️⃣ Kábulat ÉP alkalmazás példa

⭕TODO: Aktualizálni a kész Orvtámadáshoz (amikor kész lesz). Nem lesz Orvtámadás fortély. Csak észrevétlen támadás van.⭕

[link](TODO.ISSUE.harcrendszer#k%C3%A1bulat-%C3%A9p-alkalmaz%C3%A1s-p%C3%A9lda---aktualiz%C3%A1lni)

### 2️⃣ [Példák sebzésre](https://github.com/kaktusztea/km100/blob/master/md/064_02_07_sebzes.md#p%C3%A9ld%C3%A1k-sebz%C3%A9sre)

TODO: Egy harmadik, páncélos példa (páncéldobással!)

### 4️⃣ Képzettség fortély-kiterjesztéseihez példákat

További példákat írni - összetettet is [itt](https://github.com/kaktusztea/km100/blob/master/md/037_kepzettsegek_fortelyok_kapcsolata.md).

### 5️⃣ Átlagemberek szintje, harcértékei

[TODO.ISSUE.harcrendszer](TODO.ISSUE.harcrendszer#%C3%A1tlagemberek-szintje-%C3%A9rt%C3%A9kei)

### 6️⃣ Példák sebzésre

[link](TODO.ISSUE.harcrendszer#p%C3%A9ld%C3%A1k-sebz%C3%A9sre)


---
## [Szituációk](https://github.com/kaktusztea/km100/blob/master/md/150_szituaciok.md) aloldalak frissítése

- a meglevőket frissíteni
- újakat kitalálni
- linkek rájuk a kapcsolódó képzettségek/fortélyok oldalain

Új Szituációk
- Nyomozás (csak az ellenpróbás szituk?)
- Zárnyitás (link a képzettségre? Vagy nem is kell?)
- Varázslás és mágiaellenállás
- Passzív mágiaérzékelés

---
## [Lovasharc](https://github.com/kaktusztea/km100/wiki/STUDY.lovasharc)

Maradék hiányzó részt kidolgozni.

---
## Képzettség template átalakítása

A heading egyel kijjebb lesz.

<br />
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
  - [fortély tápkategóriák doksik (Bálint, Márk)](https://github.com/kaktusztea/km100/tree/master/work/fortelyok_tap_kategorizalas/) befejezése, a két doksi kimenetétből egy táp-listát csinálni a fejlesztői wiki alá. Az odt doksiban egy csomó már meg van jelölve színkóddal (sorok, oszlopok). Zöld, ami OK (asszem). Ezt használni, folytatni!
- `5.` Harcrendszer
  - [maradék problémák](TODO.ISSUE.harcrendszer) kivasalása (nincs sok)
  - ✅ [Manőverek](https://github.com/kaktusztea/km100/blob/master/md/065_00_manoverek.md) befejezése
  - [Fegyverek](https://github.com/kaktusztea/km100/blob/master/md/067_fegyverek.md) hiányzó értékeinek kidolgozása: már csak a lovas fegyverek vannak hátra
  - [Vértek](TODO.ISSUE.vertek.pancelok) MGT, SFÉ véglegesítése, [Pajzsok](STUDY.pajzsok.pajzshasznalat) értékeinek véglegesítése
- `6` Mágia
  - [Mágia célzás](https://github.com/kaktusztea/km100/wiki/STUDY.magikus.celzas)
  - Mágia kezdeményezés, Rizikó-dobás véglegesítése
  - Legalább 1 arkánum kidolgozása tesztelés céljából
