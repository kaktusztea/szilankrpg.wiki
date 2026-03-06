# Agóra

🟡Márk 🟣Freevo 🔵Miki 🔴Attila ⚫Dávid 🟢Bálint

<br />

---
## Manőver - Megakasztás fázis

Ez is okozzon VÉ csökkentést sikertelenség esetén?

🟢 Agóra: Ne.

<br />

---
## Karakteralkotóban Pajzs VÉ adódjon hozzá a VÉ értékekhez?

Azért kérdezem, mert csak akkor van értelme, ha a játékos tudja manipulálni a karakterlapot, mert ha pl. nem veszi fel a pajzsot, vagy leteszi, akkor nem valós értéket mutat a táblázat.

🟢 Agóra: Legyen egy boolean 0/1 vagy checkbox, mint a "Páncél viselve".

<br />

---
## Edge case: Elpuszíthatatlan fortély

Adott egy karakter:
- [Elpusztíthatatlan](https://github.com/kaktusztea/szilankrpg/blob/master/md/fortelyok.harci/elpusztithatatlan.md) fortély: `2.fok`
- Már van korábbi sérülés, amiből `ÉP` és `FP`-t is elszenvedett már
- Aktuális Sebesülés: `1 ÉP` lenne.

Ilyenkor mi legyen? Mert ugye az új `ÉP` sebek felülírják a meglevő `FP`-ket, viszont itt rögtön `FP`-vé változik.

🟢Agóra: `1 ÉP` mindenképp menjen be. Ott még nem muxik a fortély. 3 ÉP-től megy,.

<br />

---
## [Harci fortélyok](https://github.com/kaktusztea/szilankrpg/blob/master/md/044_harci_fortelyok.md) követelményei

Más fortélyoknak eltöröltük a követelményeit, de ezek nem kihúzhatóak. Gáz lenne, ha rögtön fel lehetne venni magasabb szinteken. Mi legyen?

Pl: [Léglovas harc](https://github.com/kaktusztea/szilankrpg/blob/master/md/fortelyok.harci/leglovas_harc.md)

<br />

---
## Képzettség review ( [Proton Sheets táblázat](https://drive.proton.me/urls/482GP9KW3M#qUAqJDjQ7Ckz) )

Képzettségeket közösen végigellenőrizni. Következő:
- Primer: [Észlelés](https://github.com/kaktusztea/szilankrpg/blob/master/md/kepzettsegek.primer.altalanos/eszleles.md)
- Szekunder: [Alkímia](https://github.com/kaktusztea/szilankrpg/blob/master/md/kepzettsegek.szekunder/alkimia.md)

<br />

---
##  [Méregrendszer](TODO.meregrendszer)

Most `85 %` körül van, a kérdéses részeit befejezni.

<br />

---
## Slan

- **[ADR: Slan világkép](ADR.slan.vilagkep)**
  - [ADR: Slan MODELL-A](ADR.slan.modell.a)
  - [ADR: Slan MODELL-B](ADR.slan.modell.b)
  - [ADR: Slan MODELL-C](ADR.slan.modell.c)
- [ADR: Slan Chi harc](ADR.slan.chi.harc)
- [STUDY: Slan diszciplínák](STUDY.slan.diszciplinak)
- [STUDY: Slan taktikák](STUDY.slan.taktikak)
- [STUDY: Fejvadász Tradíció](STUDY.fejvadasz.tradicio)

Különleges fegyver: Majd ha tisztáztuk a Fejvadász, Slan és Fajok témákat. Amund és Dzsenn KF jelölők eltávolítása a [Kardvívó fegyverek](https://github.com/kaktusztea/szilankrpg/blob/master/md/068_03_kardvivo_fegyverek.md) oldalon. A3, D6, stb.

<br />

---
## [Harci taktikák](https://github.com/kaktusztea/szilankrpg/blob/master/md/065_02_harci_taktikak.md)

A leírásukban megadott kombinálási engedélyek/tiltások jók így?

<br />

---
## Fegyverek harcértékei ( [Proton Sheets táblázat](https://drive.proton.me/urls/TZZ6S0HQ90#FZRMdEkpkxw4) )

Átnézni őket.

---