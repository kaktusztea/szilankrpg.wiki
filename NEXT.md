# Következő lépések a fejlesztésben

→ [Hosszútávú tervek](#hossz%C3%BAt%C3%A1v%C3%BA-terv)

---
## KP/Szint, Primer KP limit tesztelése

Ez most a legfontosabb.

Alacsony szinten túl sok a KP, magas szinten kevés (ha 15. szint a max)

KP Alap + (Szint x (KP/Szint + Szint))   - hibás képlet!! Nem exponenciális, minden KP-t megkap.
- nehéz képletbe foglalni
- minden szinten kapja meg pluszban az adott szint értékét?


---
## Fegyverek - KF: frissíteni a definíciót

Van ahol ki kell egészíteni: "Tradíció: fejvadász: 6.szint"

Érintett fegyverek:
- fejvadász kard
- pugoss
- lagoss
- sequor
- mara sequor
- kígyókard

---
## Szálfegyveres közrefogása

Szálfegyverest ha közrefogják z 1 pengével kisebb fegyverű ellenfelek, akkor már ők is nagykockával csökkentenek VÉ-t.

---
## Íjak erőbónuszai

- Rövid íj: Erőbónusz max: `+2`
- Hosszú íj: Erőbónusz max: `+3`

Beírni
- éles anyag fegyverek fejezetbe
- karakteralkotó fegyvertáblázat megjegyzés mezőbe

---
## Fegyverek harcértékeit véglegesíteni

→ [Link](https://github.com/kaktusztea/km100/blob/master/md/067_fegyverek.md)

---
## Manőverek

Átnézni őket, ami hiányos befejezni. Nyitott problémák:

→ [Link](https://github.com/kaktusztea/km100/wiki/TODO.ISSUE.manoverek)
→ Az ingame segédletbe beírni őket

---
## Lista Tulajdonságokról

Melyik milyen bónuszt ad.

---
## Általános fortélyokon végigmenni

→ [Link](https://github.com/kaktusztea/km100/blob/master/md/033_altalanos_fortelyok.md)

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
## Mágia célzása

→ [befejezni, beírni](STUDY.magia.celzasa)


---
## Karakteralkotás manual step-by-step.

Honnan válassz képzettségeket, fortélyt, stb. Vagy elég a "karakteralkotás" fejezet?

---
## Képzettségeken végigmenni és kidolgozni

- [Fájdalomtűrés](https://github.com/kaktusztea/km100/blob/master/md/kepzettsegek/fajdalomtures.md)
- [Mászás](https://github.com/kaktusztea/km100/blob/master/md/kepzettsegek/maszas.md)

---
## Metamágia formuláinak kidolgozása

→ [link](STUDY.magia.metamagia)

---
## Fortély tápkategóriák

- [STUDY: Fortélyok táp-kategóriái](STUDY.Fortelyok.Tap.kategoriai)
- [fortély tápkategóriák (Bálint, Márk)](https://github.com/kaktusztea/km100/tree/master/work/fortelyok_tap_kategorizalas/) befejezése, a két doksi kimenetétből egy táp-listát csinálni a fejlesztői wiki alá. Az odt doksiban egy csomó már meg van jelölve színkóddal (sorok, oszlopok). Zöld, ami OK (asszem). Ezt használni, folytatni!


---
---
## Hosszútávú terv
- `1.` [Képzettségek](https://github.com/kaktusztea/km100/blob/master/md/021_kepzettseglista.md) kidolgozása egyenként
  - Követelmények (legyenek Tulajdonságok és enyhék)
  - Biztos tudás
  - Próbák
  - Bónusz hátterek
- `2.`[Fortélyok](https://github.com/kaktusztea/km100/blob/master/md/030_fortelyok.md)
  - hiányos fortélyok befejezése (🔺 jelölővel)
  - [Fortély táp-kategóriák](#fort%C3%A9ly-t%C3%A1pkateg%C3%B3ri%C3%A1k) meghatározása
- `3.` Harcrendszer
  - [maradék problémák](TODO.ISSUE.harcrendszer) kivasalása (nincs sok)
  - [Manőverek](https://github.com/kaktusztea/km100/blob/master/md/065_05_manoverek.md) befejezése (nincs sok)
  - [Fegyverek](https://github.com/kaktusztea/km100/blob/master/md/067_fegyverek.md) hiányzó értékeinek kidolgozása
  - [Vértek](TODO.ISSUE.vertek.pancelok) MGT, SFÉ véglegesítése, [Pajzsok](STUDY.pajzsok.pajzshasznalat) értékeinek véglegesítése
- `4` Mágia
  - [Mágiarendszer szférák, iskolák (arkánumok)](STUDY.magia.szferak.iskolak) véglegesítése
  - Mágia célzás, kezdeményezés, Rizikó-dobás véglegesítése
  - Legalább 1 arkánum kidolgozása tesztelés céljából
