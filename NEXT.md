# Következő lépések a fejlesztésben

→ [Hosszútávú tervek](#hossz%C3%BAt%C3%A1v%C3%BA-terv) • [Karakteralkotó ods tennivalók](TODO.ISSUE.karakteralkoto.ods)

## Papi Gyógyítás varázslat

[link](https://github.com/kaktusztea/km100/wiki/STUDY.pap.varazslatok#gy%C3%B3gy%C3%ADt%C3%A1s)

---
## STUDY oldal minden Szférának, Arkánumnak

RAW mágia oldalt szétszórni közéjük "RAW" fejezetbe

---
## Game sheets

Nyomtatható.

ÉP táblázat, VÉ mező

---
## Dzsenn tradíció

Ha van Magasmágia Tradíciója IS, akkor megkapja a "Dzsenn Tradíció" szintjével egyező Mentálmágiát.


---
## Pap varázslatok feldolgozása

A [DRAFT varázslatokat](STUDY.pap.varazslatok) feldolgozni és felvinni a doksiba.


---
## Irányelvek manifesztum oldal

Old School Gaming vs/and Modern gaming.

[Milyen játékstílust akarunk](https://github.com/kaktusztea/km100/wiki/AGORA#milyen-j%C3%A1t%C3%A9kst%C3%ADlust-akarunk)

---
## Tervezésnapló bevezetése

[Template ADR](https://github.com/adr/madr/blob/develop/template/adr-template.md)

Az ADR-ek röviden a "miért-napló"-k. Amikor egy terméket, projektet tervezünk meg, csomó döntést meghozunk, sokszor A, B, C, D opciók között választva.

Elsősorban ilyen, architekturális szintű, de néha részletesebb, implementációs szintű döntéseket is meghozunk, mint hogy pl. "úgy döntöttünk, hogy az adatokat JSON-ben tároljuk el, mert nem fogjuk soha queryzni őket".

Egy ADR az lényegében egy szabályos formátumnak megfelelően kitöltött, szabadszöveges dokumentum: Cím, Résztvevők, Dátum, Státusz, Kontextus és Probléma felvetése, Felmerült lehetőségek, Döntés, Következmények. 

Alatta esetleg ki lehet fejteni a Felmerült lehetőségek pro és kontráit, hogy később is érthető legyen, miért született az a döntés, ami. 

Továbbá mivel ledokumentáljátok a Következményeket is, ezeket is észben lehet tartani a későbbiekben. A Következmények alatt olyanra kell gondolni, hogy "most az olcsóbb megoldást választottuk, de folyamatosan figyelni kell a rendszer terhelését, hogy jól skálázódik-e", Ezekhez lehet embert rendelni, akinek a felelőssége az action itemet ticketesíteni, trackelni, végigcsinálni, ownolni, akármi.

A Státusz azt írja le, hogy meg lett-e már hozva a döntés, vagy még csak a probléma van felvetve, esetleg azt hogy a döntést felülírta-e egy újabb ADR.

---
## [Manőverek](https://github.com/kaktusztea/km100/blob/master/md/060_14_manoverek.md)

Átnézni őket, ami hiányos befejezni. Nyitott problémák: [TODO.ISSUE.manoverek](https://github.com/kaktusztea/km100/wiki/TODO.ISSUE.manoverek)

A Manővereket az ingame segédletbe beírni

---
## Belharci szituáció

[Sok nyitott kérdés van, véigmenni rajtuk](https://github.com/kaktusztea/km100/blob/master/md/060_11_harci_taktikak.md#belharc-belharci-szitu%C3%A1ci%C3%B3)

---
## [Elemi Mágia](https://github.com/kaktusztea/km100/blob/master/md/magia.arkanumok/elemi_magia.md) adaptálása Varázskerethez

Hogy legyen egy példa Arkánum, amivel tudunk tesztelni. Félig megvan. Rendesen átformázni.

Őselem idézése - Komplexitás
- lövedék gyorsításokat enyhíteni (3-6-9... helyett 2-4-6...).
- Áttenni a mágikus célzás alá?

---
## Varázslások száma beír

→ [Link](STUDY.magia.alapszabalyok#var%C3%A1zsl%C3%A1sok-sz%C3%A1ma)

---
## [Mágia célzása](STUDY.magia.celzasa)

Befejezni, beírni.

---
## Képzettség template átalakítása

A heading egyel kijjebb lesz.


---
## Harci fortélyokon végigmenni

→ [Link](https://github.com/kaktusztea/km100/blob/master/md/034_harci_fortelyok.md)\
→ Csinálni a [TODO/ISSUE](https://github.com/kaktusztea/km100/wiki/TODO.ISSUE.fortelyok) alá mindegyik nyitott fortélynak egy rekordot.

---
## [Lovasharc](https://github.com/kaktusztea/km100/wiki/STUDY.lovasharc)

Maradék hiányzó részt kidolgozni.

---
## Szöveggondozás

Átolvasni a kész fejezeteket

---
## Mágia todos, raw rendszerezni ezek alá

- Mágiaelmélet
- Mágia alapszabályai
- Aura
- Mágia fortélyok
- Mágia Tradíciók dolgai
- Mágiaiskolák dolgai
- Általános mágia ötletek

---
## Képzettség: következő 2

- [Fájdalomtűrés](https://github.com/kaktusztea/km100/blob/master/md/kepzettsegek/fajdalomtures.md)
- [Mászás](https://github.com/kaktusztea/km100/blob/master/md/kepzettsegek/maszas.md)

---
## Metamágia formuláinak kidolgozása

→ [link](STUDY.magia.metamagia)

---
## km100 github organize

Actions - markdown linter csere újra


<br />
<br />

---
---
## Hosszútávú terv
- `0.` Karakteralkotás manual step-by-step
  - Honnan válassz képzettségeket, fortélyt, stb. Vagy elég a "karakteralkotás" fejezet?
- `1.` [Képzettségek](https://github.com/kaktusztea/km100/blob/master/md/021_kepzettseglista.md) kidolgozása egyenként
  - Követelmények (legyenek Tulajdonságok és enyhék)
  - Biztos tudás
  - Próbák
  - Szabad hátterek (mint kiterjesztés)
  - Fortélyok (mint kiterjesztés és mint bónusz)
- `2.`[Fortélyok](https://github.com/kaktusztea/km100/blob/master/md/030_fortelyok.md)
  - hiányos fortélyok befejezése (🔺 jelölővel)
  - [STUDY: Fortélyok táp-kategóriái](STUDY.Fortelyok.Tap.kategoriai) meghatározása
  - [fortély tápkategóriák (Bálint, Márk)](https://github.com/kaktusztea/km100/tree/master/work/fortelyok_tap_kategorizalas/) befejezése, a két doksi kimenetétből egy táp-listát csinálni a fejlesztői wiki alá. Az odt doksiban egy csomó már meg van jelölve színkóddal (sorok, oszlopok). Zöld, ami OK (asszem). Ezt használni, folytatni!
- `3.` Harcrendszer
  - [maradék problémák](TODO.ISSUE.harcrendszer) kivasalása (nincs sok)
  - [Manőverek](https://github.com/kaktusztea/km100/blob/master/md/065_05_manoverek.md) befejezése (nincs sok)
  - [Fegyverek](https://github.com/kaktusztea/km100/blob/master/md/067_fegyverek.md) hiányzó értékeinek kidolgozása
  - [Vértek](TODO.ISSUE.vertek.pancelok) MGT, SFÉ véglegesítése, [Pajzsok](STUDY.pajzsok.pajzshasznalat) értékeinek véglegesítése
- `4` Mágia
  - [Mágiarendszer szférák, iskolák (arkánumok)](STUDY.magia.szferak.iskolak) véglegesítése
  - Mágia célzás, kezdeményezés, Rizikó-dobás véglegesítése
  - Legalább 1 arkánum kidolgozása tesztelés céljából
