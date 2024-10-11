## Mágikus Komponensek

### Kérdések

- Biztos tudásnak is legyenek szintjei
  - anyagi komponenesek használatával már nem kell dobni
  - X szinttel később már nem kell anyagi konponenes sem.
  - Még x szinttel később már tisztán gondolattal is megy, nem kellenek varázsszavak.
  - Ebbe a számításba a csak tisztán a képzettség számít bele, a tulajdonság nem. Így lehet hasznosabbá tenni magas szinten a gyenge varázslatokat. Itt nagymesterekről van szó, akik kezdő varázslatokat használnak.
- Komponensek kötelezőek legyenek, vagy csak könnyítést adjanak a varázsláshoz?
- Melyik Tradícióknál legyen? Melyik operál vele a legyjobban?
  - Vulgármágia
  - Sámánmágiánál
  - Papi mágia
  - Magasmágiánál is?
- Tradíció szint emelkedésével kevesebb komponens kell?
- Bónuszok
  - Lehessen halmozni a bónuszokat?
  - Az egyes bónuszoknál a range [1-3] legyen, vagy változó? Mennyire ritka, stb.
    - Első teszt során: max 3 bónuszt lehet összeszedni összesen.
  - Mennyi legyen a max bónusz?
  - Legyen max arány (hard limit) ? Pl. 6-ös Erősségű varázslatnak max az 50%-át (3) lehet megspórolni?
  - Összeadódjanak a Komponens bónuszok és a csoportos varázslás bónuszai? - Igen, de legyen hard limit (?)
- Mire járjon a bónusz?
  - a.) Komplexitást könnyítse ??
  - b.) Erősséget könnyítse ??
  - c.) mindkettőt   - ez lenne egyelőre?

---
## TODO-2

Komponenses részek a Metamágiában: [link](https://github.com/kaktusztea/km100/wiki/STUDY.magia.metamagia#var%C3%A1zsl%C3%A1si-komponens-hi%C3%A1nya)
- egyesíteni a munkadoksival
- menjen minden a Metamágiába, vagy külön. Inkább külön, mert minden Tradíciónak külön metamágiája van.

---
## TODO-3

- Az Ereklyék aktiválási követelményét is totál lefedi ez. Megírni. 

---
### Példák
- Erő megnöveléséhez medvekarom, stb.
- Fizikai átváltoztatáshoz kell az áldozat egy személyes tárgya, vagy hajszála, stb.

---
### Jelleg szerint
- együttállás (ideiglenes, alkalmi)
- elhasználás / feláldozás (pecsét, ami megsemmisül; érzelmet feláldoz)
- folyamatos (pl. egy ereklye kisugárzása)

---
### Hatás szerint
- könnyít (bónusz)
- követelmény (e nélkül nem megy)

TODO: hogy jelenítsük meg az adatlapon?

---
### Adatmező
Minden varázslatnál lenne ilyen adatmező. Példa:
```
- Komponens/Összhang {bónusz/követelmény}: "együttállás: túlvilági lény jelenléte"
                       ((jelleg)): (Komponens kategória) (alkategória)
```

---
### Fizikai-természetes kategóriához
Szerek, mérgek kikeverése - követelmények közé valahogy ezt a hármas szintezést
- tábori felszerelés
- saját labor
- egyetemi labor (csúcs)


---
### Komponens kategóriák

- fizikai
  - természetes: békaháj (1), denevérháj, medvekarom, medvekoponya (2), unikornisszarv (3), ásványok, arany, ezüst
  - mágikus: mithrill, varázstárgyak, ritka ereklye
- szimpatikus: legyen szimpatikus-híd, ami X Erősségű mágiát át tud vinni (CX)
  - fizikai: áldozat egy személyes tárgya, áldozat egy testrésze (haj, stb), testvér, iker
  - elvont: szerelem, gyűlölet mint szimpatikus híd (ez jellemzően papi mágia legyen)
    - Mit lehet min keresztül. Pl. asztrál/mentál hatást szerelmen keresztül. Betegséget, életerő manipuláció véren keresztül.
- természeti jelenség: vihar, aszály
  - A
  - B
  - Példák:
    - Viharban nehezebb asztrális nyugalmat, de könnyebb felkorbácsolni.
    - Viharban könnyebb villámmágiát.
- őselem sűrű jelenléte: nagy mocsár (víz), vulkán (tűz)
  - A
  - B
  - Példák:
    - Őselemekhez érzelmek hozzáfűzése: esőben szomorúságot könnyebb; tűznél haragot könnyebb
- csillag együttállás
  - történelmi esemény: államalapításkor aktuális csillagállással azonos együttállás
  - misztikus együttállás
- evilági lény
  - jelenléte: szellemlény, uralkodó ház tagja, főpap
  - áldozása: emberáldozat, állatáldozat, természetszellem
- túlvilági lény
  - jelenléte: élőhalott szellem, démon
  - áldozása: élőhalott szellem, démon
- érzelem, hangulat:
  - megléte: nem tűnik el
  - feláldozása: aktuális érzelem szerelem/harag, stb. érzése, ami a varázslat alkalmazásakor eltűnik az alkalmazóból, vagy a közreműködő célpontból
    - Példa-1: feláldozza a gátlásait:
      - gonoszabbá teszi magát a varázsló
      - ideiglenes
      - nincs gátlás, DE Önuralom -1
    - Példa-2: Dreina pap tárgyalás előtt feláldozza az érzelmeit
      - Fogékonyság: -1/-2,....
      - FONTOS: NE a CÉL==ESZKÖZ. Hátrányt adjon.
    - Példa-3: Életerő áldozása
    - Példa-4: Vidámság áldozása
- fontos történelmi helyszín
  - Példa: a legvidámabb esküvő volt itt 1000 éve - itt könnyebb gyógyítani, pozitív asztrális varázslatok
- esemény:
  - gyerek születése
  - házasság
  - bosszú beteljesülének pillanata
  - fontos művészeti műtárgy befejezése
  - koronázás
  - megvilágosodás
  - orgazmus
  - kivégzés: életerő manipulációra bónusz
  - halál: az alkalmazó maradék életerejét mágiává formázza
  - születés: gyógyítás könnyebb


**Márk**: Vannak komponensek, amik mindig jelen vannak. Igazából minden varázslatnak a részei, csak fel sem tűnik. Ilyen például a levegő, vagy az élőlények jelenléte. El lehet gondolkozni azon, ha kivesszük ezeket a komponenseket, akkor mi történik. Ez lehet negatív, de akár pozitív hatás is a varázsló szempontjából. Az értelmes lények hiánya/nagy száma is lehet komponens. Azaz a végtelen erdőben máshogy működnek egyes varázslatok, mint Erion belvárosában

---
---
## TODO: kiválogatni, beolvasztani ezeket

### 11. **Szimbolikus tárgyak és szimbólumok**
- 11.a. Szimbólumok: Egyedi rúnák, pecsétek, szent jelek.
- 11.b. Tárgyak: Szent relikviák, ősi pecsétgyűrűk, mágikus pecsétek, totemek.

12. **Életenergia és lelki összhangok**
- 12.a. Életenergia: A varázsló vagy célpont életereje, fiatalság, vitalitás.
- 12.b. Lélek: Lélek töredéke, régi inkarnáció emléke, szellemi kapcsolat valakivel vagy valamivel.

### 13. **Idő és időszak**
- 13.a. Napszak: Napkelte, napnyugta, éjfél, delelő.
- 13.b. Évszak: Tavasz, nyár, ősz, tél, a természet ciklusai.
- 13.c. Holdciklus: Újhold, telihold, napfogyatkozás, holdfogyatkozás.

### 14. **Földrajzi összhangok**
- 14.a. Helyszínek: Szent hegy, mély szakadék, óceán mélye, barlang.
- 14.b. Speciális földrajzi formák: Monolitok, geológiai formációk, óriási fák, szent ligetek.

### 15. **Fizikai állapot és test**
- 15.a. Állapot: Fáradtság, álmatlanság, sebzettség.
- 15.b. Testi változások: Tetoválások, sebhelyek, transzformáció.

### 16. **Kulturális és vallási elem**
- 16.a. Kulturális: Hagyományok, szokások, tabuk.
- 16.b. Vallási: Szent szövegek, imák, szertartások.

### 17. **Hang és rezgés**
- 17.a. Hang:** Ének, mantra, énekes szólamok.
- 17.b. Rezgés:** Zenei hangszerek, hangvillák, kristályok rezonanciája.

### 18. **Álombeli és tudatalatti összhangok**
- 18.a. Álom: Álombeli helyszínek, álmokban megjelenő lények.
- 18.b. Tudatalatti: Mély félelmek, vágyak, rejtett gondolatok.

### 19. **Színek és fények**
- 19.a. Színek: Specifikus színek, szivárvány.
- 19.b. Fény: Gyertyafény, napfény, holdfény.



