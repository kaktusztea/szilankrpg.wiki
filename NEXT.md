# Következő lépések a fejlesztésben

→ [Hosszútávú tervek](#hossz%C3%BAt%C3%A1v%C3%BA-terv) • [Karakteralkotó ods tennivalók](TODO.ISSUE.karakteralkoto.ods)

→ [MÁGIA NEXT](NEXT.magia)

<br />


---
### 061_02_kabulat_ep

⭕TODO: Aktualizálni a kész Orvtámadáshoz (amikor kész lesz). Nem lesz Orvtámadás fortély. Csak észrevétlen támadás van.⭕

---
### 064_01_harc_menete_osszefoglalas

177 sor: **Megjegyzés**: a "Harci anatómia" ÉP bónusza csak akkor adható hozzá, ha az alap sebzés átment a páncélon! ⭕TODO⭕

---
### 064_02_07_sebzes

Példák sebzésre: - TODO: Egy harmadik, páncélos példa (páncéldobással!)



---
## Képzettség fortély-kiterjesztéseihez példákat

További példákat írni - összetettet is [itt](https://github.com/kaktusztea/km100/blob/master/md/037_kepzettsegek_fortelyok_kapcsolata.md).


<br />

## MGT átgondolása

Esetleg lehetne helyette valami egyszerűbb? A Vértviselet fortéllyal együtt újragondolni.

3-4 kategória max??

Báár, elég jól kidolgozott a mostani. 



---
## Agóra oldalak átnézése

- téma összevonások, egyértelműsítése, hogy mit kell megbeszélni
- amit lehet NEXT-be mozgatni

---
## Screenshot a kiterjesztett fortélyokról Karakteralkotóból.
Betenni a doksiba. 


---
## Egységesíteni a harci szituációk előny/hátrányát ha lehet

"1 előny", 1 hátrány"
- lehet h át kell pakolni a támadó vagy védő oldalra a módosítókat ... ?
- ez nem biztos h jó, mert az érintett, cselekvő kapja általában a módosítókat

```
+/-10 TÉ  ??
+/-10 VÉ ??
```

---
## [Akciók](https://github.com/kaktusztea/km100/blob/master/md/063_04_akcio_fogalma.md)

Hány Akciója van egy karakternek?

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
## Képzettség kiterjesztés
vannak fortélyok, amelyek vonatkoznak az összes többire a kiterjesztés listában. Tehát képesek letiltani, vagy büntetni mindegyiket hiányuk esetén.

Például: Kultúrkör, Helyismeret. Ezeket hogy kezeljük külön? Elég a __ jel?


---
## Harci fortélyokon végigmenni

→ [Link](https://github.com/kaktusztea/km100/blob/master/md/042_harci_fortelyok.md)\
→ Csinálni a [TODO/ISSUE](https://github.com/kaktusztea/km100/wiki/TODO.ISSUE.fortelyok) alá mindegyik nyitott fortélynak egy rekordot.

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
## Al-főfejezetek alján a "Nyitóoldal" link a start.md oldalon ennek az aloldalnak az anchor linkjére mutasson.
Pl. 063_00_harc_menete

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
