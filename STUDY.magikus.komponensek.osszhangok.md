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
  - Az egyes bónuszoknál a range `[1-3]` legyen, vagy változó? Mennyire ritka, stb.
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

### Fizikai

- természetes
  - békaháj (1)
  - denevérháj
  - medvekarom
  - medvekoponya (2)
  - unikornisszarv (3)
  - ásványok, arany, ezüst
 - mágikus
   - mithrill, lunír
   - varázstárgyak
   - ritka ereklye
   - mágikus pecsétek

---
### Szimpatikus komponens

⭕legyen szimpatikus-híd, ami X Erősségű mágiát át tud vinni (CX)⭕

- fizikai: áldozat egy személyes tárgya, áldozat egy testrésze (haj, stb), testvér, iker
- elvont: szerelem, gyűlölet mint szimpatikus híd (ez jellemzően papi mágia legyen)

⭕Mit lehet min keresztül.⭕ Pl. asztrál/mentál hatást szerelmen keresztül. Betegséget, életerő manipuláció véren keresztül.

---
### Természeti jelenség

Vihar, aszály, szivárvány, napfény, holdfény

  - A
  - B
  - Példák:
    - Viharban nehezebb asztrális nyugalmat, de könnyebb felkorbácsolni.
    - Viharban könnyebb villámmágiát.

---
### Idő, időszak
- Napszak: Napkelte, Dél, Napnyugta, Éjfél
- Évszak: Tavasz, Nyár, Ősz, Tél
- Holdciklus(ok): Újhold, telihold, napfogyatkozás, holdfogyatkozás


---
### Őselem sűrű jelenléte

Nagy mocsár (víz), vulkán (tűz)

- Őselemekhez érzelmek hozzáfűzése
  - esőben szomorúságot könnyebb
  - tűznél haragot könnyebb
- xyz


---
### Csillag együttállás

- történelmi esemény: államalapításkor aktuális csillagállással azonos együttállás
- misztikus együttállás

---
### Evilági lény

- jelenléte: szellemlény, uralkodó ház tagja, főpap
- áldozása: emberáldozat, állatáldozat, természetszellem

---
### Túlvilági lény

- jelenléte: élőhalott szellem, démon
- áldozása: élőhalott szellem, démon

---
### Álom

Álombeli helyszínek, álmokban megjelenő lények.

- megléte
- feláldozása

---
### Érzelem, hangulat

Szeretet, félelem, gyűlölet

Tudatalatti: mély félelmek, vágyak, rejtett gondolatok

- megléte: nem tűnik el
- feláldozása: aktuális érzelem szerelem/harag, stb. érzése, ami a varázslat alkalmazásakor eltűnik az alkalmazóból, vagy a közreműködő célpontból
  - Példa-1: feláldozza a gátlásait:
    - gonoszabbá teszi magát a varázsló
    - ideiglenes
    - nincs gátlás, DE Önuralom -1
  - Példa-2: Dreina pap tárgyalás előtt feláldozza az érzelmeit
    - Fogékonyság: -1/-2,....
    - FONTOS: NE a legyen `CÉL==ESZKÖZ`. Hanem hátrányt adjon.
  - Példa-3: Életerő áldozása
  - Példa-4: Vidámság áldozása

---
### Fontos helyszín

- történelmi: a legvidámabb esküvő volt itt 1000 éve - itt könnyebb gyógyítani, pozitív asztrális varázslatok
- földrajzi: Hegytető, monolitok, szakadék alja, óceán mélye, barlangi tó, ősöreg fák
- misztikus földrajzi: szent liget, szent fa

---
### Színek, fények

- konkrét fények
- gyertyafény

---
### Esemény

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
