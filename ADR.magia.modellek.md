## Tervezésnapló: Mágia modellek

Jó lenne megújítani, kalandosabbá, kiszámíthatatlanná, hangulatosabbá tenni a mágiát. Eltávolodni a pontköltéses modelltől.

Lásd még: [ADR.tradiciok.kepzettseg.vagy.50kp](ADR.tradiciok.kepzettseg.vagy.50kp)

---
## Megoldási modellek

- ✅MODELL-A
  - Ezt választottuk, mert nem akartunk a Mana Ponttal szenvedni
  - Jó, mert nem 1, max 2 varázslat ellövése, aztán a varázslónak annyi.
  - Mágia ellenállás átütésére nem kell minden Manát ellőni.
  - Rossz, mert a "sorozatlövés" kiküszöbölése és a [mágikus fáradás](ADR.magika.erossege.es.kimerules.md) még nem megoldott.
- ❌MODELL-B
  - Ismert modell, megszokott környezet előnyei és hátrányai

<br />

---
## ⚜️`MODELL-A`

A mágia tradíciók sima Primer képzettségek. A Szférák/Arkánumok is Primer képzettségek.

- Mana pont nincs.
- Formuláknak van
  - Komplexitása
  - Erőssége

Mágikus akarat vs. Mágiaellenállás: [Átütés vs Aura](https://github.com/kaktusztea/szilankrpg/blob/master/md/103_aura_magia_akarata_magiaellenallas.md)

<br />

---
## ⚜️~~`MODELL-B`~~: Mana pont és tsai

### Mágia alapok

- Mágia tradíciók: 50KP ; Követelményeik vannak.
- 1 Mana pont = 3KP
- Max „vehető” mana = ???? x 10)
  - ha szétválasztjuk a max manát, a max egyszerre felhasználható manától, akkor nem biztos, hogy kell ez a limit
- Mágiaiskolák: átlagos képzettségek
  - A mágiaiskolák első 3 szinten csak elméleti tudást adnak, az alájuk tartozó varázslatokat csak a képzettség 4.szintjétől alkalmazhatja a mágiatudó!
  - Az egyes kiemelt szinteknek követelményei vannak, mint a „sima” képzettségeknél. Ezek iskolánként eltérőek. (🔆A mágiaiskolák követelményei magasabbak, keményebbek legyenek, mint a Pszí iskoláké. Főleg Tudományos képzettségek legyenek követelmények!🔆)
  - A mágiaiskolák egyes kiemelt szinjei (jellemzően magasabb szinteken) adjanak kis extrákat. Például pár MP-ért vizualizálni a varázslatot (pl.: betegség varázslat közben kis döglegyek képe kőröz az áldozat körül)
    - 🔆Kérdés: a megjelent mellékeffekt a varázsló, vagy az áldozat képzeletvilágától függjön?
  - 🔆Egyes mágiaiskolák bizonyos mozaikjai magas nehézségűek legyenek alaperősítésen is. Így egy iskola alacsony szinten való megtanulásával csak annak egyszerűbb formuláit lehet megcsinálni.

### Mana-sík

Az Asztrál és Mentálsík mellett legyen egy Mana-sík, ahol a lények „Manateste” van (Codexben ilyen az „Erők síkja”). Aki ért a varázsláshoz, vagy fogékony, annak fejlettebb, aktív a Manateste, képes manát befogadni, sűríteni, tanulással a benne tárolt manát formázni (varázsolni). A M* varázshasználói ebből a szempontból a codexes „Belső erős” varázslóknak felelnek meg, de a varázslással nem csökken mágiaellenállásuk, mint ott.

Alapból a varázslás a manatestben tárolt manából történik, melyet az elme erejével formáz varázslatba a mágiahasználó.


### Összevont mágiaiskola modell

Nem több, csak 1 Tűzmàgia iskola lesz, minden Tradíció azt használja, viszont nem minden tradíció ismer minden formulát belőle.

Az egyes formuláknál oszlopok (tradíciók), ahova az van beírva, mennyi a "delta" az alapállapothoz képest. Pl. Fénycsóva (Fénymágia): Bárd +3 szint delta.
Több sor van 1 formulához: a különböző bonyolultságú fajtáihoz x. szinthez rendelve.
Ezt tologatják a delták.

### ⚡Példa

- Mágiaiskola: Tűzmágia
- Formula: "Fényből - hő / "Hőből fény"

| Formula                   | Magas | Vulgár | Ordani tűz | Bármágia | Sámán | Ork énekmondói | Rituális |
| ------------------------- |:-----:|:------:|:----------:|:--------:|:-----:|:--------------:|:--------:|
| Fényből - hő / Hőből fény |  +5   |   +4   |     +0     |    +3    |   -   |       -        |    -     |

<br />

| **Próba nehézsége** | **Hatás/Bónusz**                                                            |
|:-------------------:|:--------------------------------------------------------------------------- |
|       6.szint       | Az átalakítás hatásfoka 20%                                                 |
|       9.szint       | Az átalakítás hatásfoka 40%                                                 |
|       12.szint      | Az átalakítás hatásfoka 60%                                                 |
|      15.szint       | Az átalakítás hatásfoka 80%<br />Az energiából XY Mp-ot képes visszanyerni  |
|      18.szint       | Az átalakítás hatásfoka 100%<br />Az energiából ZY Mp-ot képes visszanyerni |
|      21.szint       | Az átalakítás hatásfoka 100%<br />Az energiából ZY Mp-ot képes visszanyerni |

Az ordani tűzvarázsló hogy 40%-on át tudjon alakítani hőt és fényt oda-vissza, az egy 6. szintű próba. Ugyanez egy  Bárd számára (6+3)=9. szintű nehézség.

Vagy fordítva, ha úgy akarjuk: a fentiek nem feltételek, hanem biztos tudás (ez még nem eldöntött):
- Az ordani tűzvarázsló 6. szinten éri el, hogy biztos tudásból az átalakítás hatásfoka 40% legyen.
- A bár csak (6+3)=9. szinten éri ezt el biztos tudásból.

| **Képzettség** | **Követelmény** | **Biztos tudás Bónusz, Megjegyzés**                                                      |
|:-------------- |:---------------:|:--------------------------------------------------------------------------- |
| 1.szint        |       xx        | 1-3.szintig csak elméleti ismeret.                                          |
| 4.szint        |       xx        | Az átalakítás hatásfoka 20%                                                 |
| 6.szint        |       xx        | Az átalakítás hatásfoka 40%                                                 |
| 9.szint        |       xx        | Az átalakítás hatásfoka 70%                                                 |
| 12.szint       |       xx        | Az átalakítás hatásfoka 100%<br />Az energiából XY Mp-ot képes visszanyerni |
| 15.szint       |       xx        | Az átalakítás hatásfoka 100%<br />Az energiából ZY Mp-ot képes visszanyerni |


### Maximum és Felvonható manapont fogalma

- Max mana: maximum manatestbe befogadható manapont mennyiség
- Felvonható mana: egy varázslatba max ennyi manapontot képes egyszerre befektetni\
(legyen mondjuk a manaigény (vagy max mana?) fele, vagy 2/3-a)\
(Így magas szinten több erős varázslatot is ellőhet.)
- Emiatt talán nincs is szükség a max 10MP/szint korlátra
- Spéci pszí diszciplína: +x Ψp-ért +10% lehet az egyben felvonható mana

### Mana vissza/kinyerés, manaholt területek

- A manatestbe a manakinyerési módszerekkel lehet visszagyűjteni a manát az Energiagyűjtés diszciplína segítségével.
  - Kérdés: tradíciónként legyenek eltérő manakinyerési módok, vagy ez legyen egységes?
- Manaholt területen: a varázsló nem képes Manát begyűjteni a manatestbe semmilyen energiagyűjtési móddal, viszont varázsolni továbbra is tud. Esetleg kerülhetnének kicsit többe is a varázslatok, mert a holt terület a manasíkon – mint vákuum az űrben – plusz mennyiséget „szippant” a manatestből, mikor abból kiáramlik a formázandó mana. (+20% Mana Pont költség). A varázsló ilyenkor úgy érzi, mintha lassan szipolyoznák, ugyanaz a varázslat többet „lop” tőle, mint máskor. Esetleg percenként varázslás nélkül is elveszíthetne 1MP-ot (szivárgás), ha nem koncentrál rá folyamatosan (akkor megszűnik a szivárgás), de az hosszú távon kimerítő.
  - Lehetnének lakói is a manasíknak, hasonlóan a Codexhez.
- Managazdag terület: adott idő alatt több mana jön vissza az energiagyűjtési módszerekkel.
  - Legyen azért limit. Legfeljebb ⭕`3x`-os (??) sebességgel térjenek vissza a Mana Pontok.

### Külső mana használata (manahálóból)

Legyen lehetőség a külső (nem manatestben tárolt) manából direktben is varázsolni. Ebben még nincs végleges megállapodás, hogy hogyan legyen. Kézenfekvő lenne a Metamágia alá betenni egy ilyen mozaikot, amit hozzá kell fűzni a varázslathoz), de az már így is baromi erős. Esetleg külön tanulandó, Metamágia alá felvehető mágikus fortély...  (mint a tápos pszí diszciplínáknál).
Mindenesetre külön mozaik, amit hozzá kell fűzni a varázslathoz.

- Úgy kell belőni, hogy manaigénye (ha lesz egyáltalán) ne tegye értelmetlenné a használatát.
- Manaholt területen hatástalan
- Megduplázza a varázslás időtartamát
- A mágiaiskolák képzettségpróbáinak célszáma ⭕X-el emelkedik.
-  Meg kell határozni, hogy a varázslat manaigényének max mekkora részét lehessen külső forrásból fedezni

---
