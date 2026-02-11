# AGÓRA - Mágia átbeszélendők személyesen

🟡Márk 🟣Freevo 🔵Miki 🔴Attila ⚫Dávid 🟢Bálint

<br />

---

<br />

# → [Aktuális full mágia mechanika modell](STUDY.magia.mechanika.full) ⚜️

<br />

---
## Harcon kívül hogy legyenek a slotok használata?

- Hogy legyen a kimerülés?
- Hogy legyen a regeneráció?

<br />

---
## At-Will neve

Szabad varázslat

<br />

---
## Tradíciók egyedivé tétele, differenciálása

### Max E és Slot szám alapon

⚡ Példa-1

```
Max E: Tradíció szint-2
Slots: E, E-1, At-will
```

⚡ Példa-2

```
Max E: Tradició szint+1
Slots: E ... E-3, At-Will
```

⚡ Példa-3

```
Max E: Tradíció+2
Slots:
Max E: 1 db
1 E: 1 db
```

### Fáradás varázslástól

Legyen Tradíció, ahol egy slot ellövése FP-t okoz

<br />

---
## Túl sok Szabad varázslat használata

Random ötlet.

Ha sokat lődözöl Szabad varázslatokat, a KM mondhatja h bejön egy új slot: `E-3 (1db)`

<br />

---
## Kezdeményezés varázsláskor

### A nem At-Will rekeszeknél differenciáljunk? ⭕VITA

```
Max E:   Hátrány-2 KÉ dobás
Max E-1: Hátrány-1 KÉ dobás
```

### Harcos vs Varázshasználó

Ha a távolság a harcos és mágiatudó között
- `Max Mozgás` hatókörön belül: sima `KÉ` vs `KÉ`
- `Max Mozgás x 2` hatókörön belül
  - `Hátrány-1` KÉ dobásra harcosnak  VAGY
  - Roham és max `1` db támadás (??)
- Ha ezen kívül, akkor a varázslóé a Kezdeményezés és az ő varázslata hat előbb

<br />

---
## [Mágiaellenállás](ADR.aura.szamitasa.magiaellenallas) bónusz- ⭕VITA⭕

Beszámítson a támadó által használt Arkánum szintje a védekező oldalon? Lehet h túl táp lenne..? ⭕

Példa: Asztrálmágiában járatos karaktert levarázsolni nehezebb Asztrál mágiával.

<br />

---
## [Mágia slot regeneráció](ADR.magia.erosseg.tulvallalasos.kimerules.modell#m%C3%A1gia-slot-regener%C3%A1ci%C3%B3-vita) ⭕VITA

Melyik legyen?

<br />

---
## Fizikai ellenállás átalakítással szemben ⭕VITA

Az Asztrál/Mentálnál ez durvább hatású, ezért:

Ha a mágiatudó közvetlenül a célpont testét szeretné átalakítani, akkor nagyobb fába vágta a fejszéjét, mint akár egy sima asztrális befolyásolással. Az ilyen mágia ellen a (fizikai) Mágiaellenáláshoz bónusz járul:

A.) Edzettség mint extra ME

```
Mágiellenállás extra
 fizikai behatás ellen

+2x Edzettség
```

Ha az Edzettség értéke negatív, akkor értéke ebben az esetben `0`-nak számít.

B.) ⭕VAGY LEGYEN FIX ÉRTÉK?⭕

<br />

---
## Összhangok hatása Erősségre

[link](STUDY.magikus.komponensek.osszhangok)

Az alapkoncepció megvan az oldal legelején, de csomó kérdéses téma van még lejjebb.

<br />

---
## [Mágia időtartam kitolása](ADR.magia.idotartam.kitolasa)

Hangolni a táblázatot.

<br />

---
## Manaháló

Nem állandó, vannak manában gazdag, szegény és holt területek.

```
holt terület
-3E
..
+3E
```

<br />

---
## Pszí ⭕VITA

- [Pszí modell](ADR.pszi.modell)
- [Diszciplínák](STUDY.pszi.diszciplinak)

🟢Bálint:
- szűnjön meg a Pszí-használat és a Pszí-alkalmazás.
- maradjon 2 diszciplína, de önnálló képzettségekként:
  - Telepátia, Telekinézis
  - Ne legyen Aurahangolás képzettséggel kapcsolatuk (?)
  - Legyen valami követelmény, hogy ne vehesse fel egy sudribunkó kimaxolva?

<br />

---
## Mágia metódus: Formázás

Ezt esetleg szét lehetne bontani (tűz/víz/szél/föld)?

Vegyük számba, hogy milyen direktben sebző Arkánumok vannak.
