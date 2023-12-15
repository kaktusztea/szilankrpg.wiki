```diff
- Codex Grimoire elolvasása előtte
```
---
⭕ Migrálni: [RAW Mágia](./RAW.magia) elemeit az alábbi munkaoldalak alá
- Mágia alapok Study oldala (ez az oldal)
- Metamágia Study oldala
- Egyes mágiatradíciók Study oldala

---
⭕Migrálni odt:
- [Mágiarendszer - általános odt](https://github.com/kaktusztea/km100/blob/master/archive/odt.dok/07_km100_magia/km100_magia_v0.4.7.odt?raw=true)
- [Magasmágia - main odt](https://github.com/kaktusztea/km100/blob/master/archive/odt.dok/07_km100_magia/magasmagia/km100_magasmagia_v0.0.3.odt?raw=true)


---
## Alapszabályok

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


---
Az alábbi tényezőket kell kitalálni és egymáshoz illeszteni:

- Tradíciók
  - Magasmágia
  - Vulgármágia
  - Ordani (godoni?) Tűzmágia
  - Bárdmágia
  - Sámánmágia
  - Ork Énekmondói mágia
  - Rituális mágia
  - Papi mágia
- Varázslás menete tradícióktól függően
- Aura, mágikus akarat, mágiaellenállás ([STUDY](./STUDY.magia.Aura))
- Aura és varázslás viszonya
  - szellemkéz, aurában kiterjesztés: mely tradícióknál? Vagy mindnél?
- Aura és Pszí viszonya
- Mana pont
- Papi varázslás
- Metamágia Tradíciónként (vagy legyen egyetemes?)

---
## MODELL-A - mágiaiskolákra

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


---
## MODELL-B

xyz