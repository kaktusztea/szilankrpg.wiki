# Következő lépések a fejlesztésben

<br />

## Cselekedetek 1 körben

🟢 Agóra: csak 1 Akció lesz.
- [063_01_harci_kor](https://github.com/kaktusztea/szilankrpg/blob/master/md/063_01_harci_kor.md)
- [063_02_akcio_fogalma](https://github.com/kaktusztea/szilankrpg/blob/master/md/063_02_akcio_fogalma.md)
- [063_03_mozgas_harc_kozben](https://github.com/kaktusztea/szilankrpg/blob/master/md/063_03_mozgas_harc_kozben.md): extra mozgás a körben  - aktualizálni

⭕TODO: Átírni az Akció oldalakat. Már ne az legyen a top level, hanem a KÖR. Aminek része 1 Akció.

Egy körben ezeket teheted meg
- Szabad cselekvések
- Mozgás
- `1 db` Akció

`1.` Szabad cselekvések

Ezek nem igényelnek semmit.
- Beszólni egyet, kiáltani
- Koncentrálást fenntartani

`2.` Mozgás

```
Max Mozgás egy körben =
   (5 + Gyorsaság) méter
```

A Mozgás alá tartzonak ezek a cselekedetek is:
- Ajtót kinyitni
- Fedezékbe ugrani

`3.` Mindenkinek `1db` Akciója van körönként
- Leadom összes támadásom. Nem váltható át `1-1` támadás semmi másra.
- Leadom az 1 db varázslatom.
- Képzettség használat

Maga az `1 db` Akció átváltható: +1 extra Max Mozgásra (ez már megvan)

<br />

---
## [Fegyverrántás váratlanul](https://github.com/kaktusztea/szilankrpg/blob/master/md/065_01_02_fegyverrantas_varatlanul.md)

Hozzáigazítani a fenti "Akció" átdolgozáshoz.

Módosítandó szöveg: "Fegyverrántás: ha nem sikerül, 1 akcióért akkor is előhúzhatod"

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
## [Kitérés lövés elől](](https://github.com/kaktusztea/szilankrpg/blob/master/md/075_tavharc_taktikak.md#sz%C3%A1nd%C3%A9kos-kit%C3%A9r%C3%A9s-l%C3%B6v%C3%A9s-el%C5%91l)

"Korlátozottan alkalmas fegyverek" - új apró táblázat Nehézség értékeinek interpolálása az előtte, utána levők közé paszírozva.

<br />

---
## Lándzsa pajzzsal??

Legyen új fegyver
- Két kézzel jobb a lándzsa harcértéke
- lándzsa + pajzs: alacsonyabb harcérték és SP  (de a pajzs VÉ ad)
- lándzsa kis pajzzsal
- lándzsa közepes pajzzsal

<br />

------
## Felmérés

Harci jártasság felmérése

Nehézségek
`1.` Legnehezebb: harc előtt
`2.` 1 kör harc után alacsonyabb
`3.` 2 kör harc után még alacsonyabb
...

- Harcmodor képzettségpróba kell hozzá. (Legmagasabb Harcmodorod + Érzékenység) értékkel dobsz

Mit tudhatok meg:
- Mennyire képzett a másik?
- Jobb/gyengébb nálam?
- Ki a gyenge láncszem a másik csapatban?
- Sebesült -e
- adott fegyverben járatos -e (neked is járatosnak kell lenned benne)
- fortélyok meglétének felmérésére is vonatkozik (van -e pajzshasználat fortélya, mekkora)

<br />

------
## Harci tettetés

- Harcmodor képzettségpróba kell hozzá.  (Aktuális Harcmodorod + Ügyesség) értékkel dobsz
- Alacsonyabb harcértékekkel harcolsz, mint a valós, hogy átverd ellenfeled
- Megadod, mennyivel legyen alacsonyabb TÉ/VÉ értéked.
- TÉ/VÉ értéke együtt csökkenthető `5`-ös lépésekkel.

<br />

---
## 069_03_MGT

Átnevezni: Vért/páncél MGT. Az összefoglaló MGT oldal legyen a toplevel - ne pedig ez.

---
## Fogalmak egységesítése

"Pengeméret-különbség" és "Fegyverméret-különbség" fogalmak mind használva vannak. Egységesíteni.

<br />

---
## Célszám és Nehézség

A két fogalom egyértelműsítése és fix használata.

<br />

---
## Szöveggondozás és "Nyesegetés"

Next: [Harc alakzatban](https://github.com/kaktusztea/szilankrpg/blob/master/md/065_03_harc_alakzatban.md)

- Átolvasni a kész fejezeteket: fogalmazás, helyesírás, tördelés, formázás.
- Alaprendszer általános átnézése.
- Túlbonyolított részek összegyűjtése: mi blokkolja a gördülékenységet, a játék sebességét? Ami blokkol, azt egyszerűsítéseni.

<br />

---
## Főoldal átrendezése 🕓

Tradíciókat (5. fejezet) a Mágia alá áttenni?

Még ne, várjuk meg a Slan és Fejvadász Tradíciók sorsát.

---
## [Lopás/kirablás szituáció](https://github.com/kaktusztea/szilankrpg/blob/master/md/szituaciok/lopas_kirablas.md)

Ellenpróbássá alakítani.

A Lopás képzettség leírásánál levő "Próba" szekciót is ellenpróbássá alakítani.

Van olyan próba egyáltalán, amikor nem ellenpróbás a szitu? Szerintem nincs.

<br />

---
## json data

Nincsenek már követelmények, lehet egyszerűsíteni!

<br />

---
## [Karakteralkotó ods](TODO.karakteralkoto.ods)

Implementálni a csinálható részeket.

---
