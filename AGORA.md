# Agóra

🟡Márk 🟣Freevo 🔵Miki 🔴Attila ⚫Dávid 🟢Bálint

<br />

## Táp szitu edge case

- Nagy pajzs mint elsődleges fegyver (k.va nagy VÉ)
- Belharci helyzet (csak 0 pengés fegyverek számítanak)
- Belharcos - 2.fok (fortély)

Megoldás esetleg: Belharc max kis pajzzsal lehet...?

<br />

---
### Páncél SFÉ

Hangolni ezeket.

| Vért kategória | Fizikai SFÉ | Energia SFÉ | Típus (Bónuszokhoz)     |
| -------------- | :---------: | :---------: | ----------------------- |
| Posztó / Bunda |      4      |      4      | Lánc alatti, Bőr alatti |
| Fegyverkabát   |      6      |      8      | Lánc alatti, Bőr alatti |
| Bőrpáncél      |      8      |     14      | Lánc alatti             |
| Lánc / Sodrony |     10      |     10      | Fém, lánc               |
| Pikkelyvért    |     15      |     10      | Fém, merev              |
| Lemezpáncél    |     20      |      8      | Fém, merev              |

## [Természetes páncél](https://github.com/kaktusztea/szilankrpg/blob/master/md/fortelyok.harci/termeszetes_pancel.md) fortély

SFÉ értékek beálítása.

Valami olyan volt, hogy egyszerre nem lehet természetes páncél + páncél mint tárgy az Idea/Aura valami miatt.

| Vért kategória  | Fizikai SFÉ | Energia SFÉ | Típus (Bónuszokhoz)     |
| --------------- | :---------: | :---------: | ----------------------- |
| Természetes I   |     ⭕2      |      ⭕      | Lánc alatti, Bőr alatti |
| Természetes II  |     ⭕6      |      ⭕      | Lánc alatti, Bőr alatti |
| Természetes III |     ⭕9      |      ⭕      | Lánc alatti             |

<br />

---
## [Fortélyok képzettség követelményei ](ADR.fortelyok.es.kepzettsegek.kovetelmenyei)

Lásd ott.

<br />

---
## Általános fortély lista, amik tápolnak

#### 1. Hany db van/legyen?

#### 2. Legyen még plusz?? Sok legyen?

- Taktika fejlesztő fortélyok
    - Taktikafókusz: Lefegyverzés
    - Taktikafókusz: Nyúlcipő
    - Taktikafókusz: ...
- Harci helyzet fejlesztő fortélyok
- Manőver fejlesztő fortélyok
    - Manőverfókusz: foo

<br />

---
## [Harci taktikák](https://github.com/kaktusztea/szilankrpg/blob/master/md/065_02_harci_taktikak.md)

A leírásukban megadott kombinálási engedélyek/tiltások jók így?

<br />


---
## 🟡Márk: [Fajok, lények ÉP kategóriái, tartományok](ADR.faj.kepessegek.modellezese#fajok-l%C3%A9nyek-%C3%A9p-kateg%C3%B3ri%C3%A1i-tartom%C3%A1nyok)

- Kidolgozni, majd integrálni a rendszerbe.
- [Nagy méretű lény](https://github.com/kaktusztea/szilankrpg/blob/master/md/fortelyok.kiemelt/nagy_meretu_leny.md) fortély
  - primer fortély legyen?
  - Adjon `VÉ` csökkentés extrát is? 🟢Bálint: `+1 VÉ csökkentés / fok`
- Legyen **Fajgenerátor**!

<br />

---
## 🟡Márk: Legyen bestiagenerátor

- Legyen ott is KP költés. Tehát karaktert alkotva készítsük el, passzoljon a rendszerbe.
- Bestia fortélyok vagy bestia mágia képességek, amik KP-ba kerülnek

<br />

---
## [Harci láz fortély](https://github.com/kaktusztea/szilankrpg/blob/master/md/kepzettsegek.primer/harci/harci_laz.md)

Bónuszait hangolni.

Új: "Harci taktikák, manőverek tiltottak"  -- ez OK?

<br />

---
## Fárasztás taktika

```
🟡 Márk:   3 VÉ csökkentés
🟢 Bálint: 2 VÉ csökkentés
```

Ehhez illeszteni kell az [Alakzatharc VÉ csökkentéseit](https://github.com/kaktusztea/szilankrpg/blob/master/md/065_03_harc_alakzatban.md) is!

<br />

---
## 🟢Bálint: Vértek hatása [Felszerelésre](https://github.com/kaktusztea/szilankrpg/blob/master/md/010_03_06_felszereles.md)

🔵Agóra: ezt még kidolgozni közösen.

Már megvan az `MGT` hatása harcértékre (Harckeret, TÉ(merevvértnél)), ez e mellé jönne.

```
1 pont: Könnyűvért 50%+ fedésben
2 pont: Merevvért 50%+ fedésben
```

🟡Márk: 2 db bünti kategória, amik kalandozás közben jönnek elő.

#### `1.` Félvért, közepes pajzs, stb. cipelni. Kíséret nélkül:

```
+ Státusz: Fizikai (1)
+ 1/2 távot tudsz megtenni naponta
  Ez hátráltatja a csapatot.
```

#### `2.` Teljes vért, Nagy pajzs

Cipeléséhez segédló, kíséret, esetleg szekér kell. Ezek nélkül (ha folyton rajtad van) rohadt kimerítő. Hatása:

```
+ Státusz: Fizikai (2)
+ 1/4 távot tudsz megtenni naponta.
  Ez hátráltatja a csapatot.
+ lovat is csesztetik a nagy tárgyak, macera a karbantartás.
  Alacsony MGT szupervértekre IS vonatkozik!
```

#### `3.` Mágikus könnyítések magasabb szinteken: mágikus pajzs, ami harcon kívül át tud alakulni valami apró tárggyá.

<br />

---
## Képzettség review ( [Proton Sheets táblázat](https://drive.proton.me/urls/482GP9KW3M#qUAqJDjQ7Ckz) )

Képzettségeket közösen végigellenőrizni. Következő:
- Primer: [Észlelés](https://github.com/kaktusztea/szilankrpg/blob/master/md/kepzettsegek.primer/altalanos/eszleles.md)
- Szekunder: [Alkímia](https://github.com/kaktusztea/szilankrpg/blob/master/md/kepzettsegek.szekunder/alkimia.md)

<br />

---
##  [Méregrendszer](TODO.meregrendszer)

Most `85 %` körül van, a kérdéses részeit befejezni.
