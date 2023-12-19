# ISSUE

## Külső linkek mindegyik oldalon

Jelölése: ⭕link⭕

---
## HM

Harcérték Módosító (HM) fejezet / HM korlát alfejezet:
"szintenként legfeljebb 3-al több HM-et lehet költeni, mint a másikra!"
→ Ez aktuális?

- [Katarteralkotás: KP elosztása](https://github.com/kaktusztea/km100/blob/master/md/010_karakteralkotas.md#karakter-pontok-kp-eloszt%C3%A1sa)
  - ⭕max 5 HM/szint tehető egy harcértékre⭕. Ez aktuális?

---
## Mesterfegyver fortély bónuszai

→ [lásd a Harcrendszernél](./ISSUE.TODO.harcrendszer#mesterfegyver-fort%C3%A9ly-b%C3%B3nuszai)

```
KÉ:+2,  TÉ:+3,  VÉ:+3,  SP:+1
```

Jó így, ami fokonkért jár, vagy emeljünk rajta?


---
## Védő taktika + manőver táp

Probléma: átmegy full Védő taktikába (+20VÉ, -40 TÉ) és elkezd manővereket dobálni
- Megoldás 1: amennyivel mínuszba ment a VÉ-vel, annak a tizedével csökken a manőver dobás értéke
(-20 VÉ → -2 a manőverdobásra). Felfele kerekítve!
- 🟢Megoldás 2: Védő taktikában ne lehessen manőverezni csak Kibontakozást?? (én inkább ezt támogatnám)

---
## Harcmodorok elnevezése

Egyértelművé tenni, hogy ez fegyver-kategóriákkal való bánást jelenti

→ Lehet h Pusztítás helyett "Zúzófegyverek" és Közelharc helyett "Rövid fegyverek" kéne...?

Lándzsavívás helyett "Szálfegyverek"... Kardvívás helyett "Pengés fegyverek"?

---
## VÉ csökkentés

Hogy menjen?

### 0.) random ötlet gyorsításra

Mindig `5 VÉ` legyen konstans (nem kell kiskockát nézni, gyorsít); +/-1 (előnyös hátrányos)
   

### a.) VÉ csökkentés

**VÉ csökkentés** - HA MEGVAN A VÉGLEGES, AKKOR MÓDOSÍTANI ANNAK MEGFELELŐEN MINDENHOL A HARCRENDSZER DOKBAN!!

Hátrányos helyzetű: (3 lehetőség van)

### a.) megoldás verziói
- I. Nem csökkent VÉ-t
- II. fix 2 VÉ-t csökkent...?
- III. (Kiskocka/2) (fel vagy lefele kerekítve)
- Előnyös helyzetű: kiskockával csökkent VÉ-t
- +2 pengehossznál: nagykockával csökkent VÉ-t


### b.) Ugyanez, csak 1 kategóriával nagyobb csökkentés
- hátrányos helyzetű: kiskockával csökkent VÉ-t
- Előnyös helyzetű: nagykockával csökkent VÉ-t
- +2 pengehossznál: 2 kocka összegével csökkent VÉ-t
- De ez már brutális lenne. 2 kör és vége a harcnak.

Esetleg emelni az alap VÉ-t.. Az viszont az Első Vágás manőver és meglepetésből támadásokat rontaná le.


### c.) Mindenki **kiskockával** csökkent - **MOST EZT HASZNÁLJUK**

- Hátrányos helyzetű: -1 (-2)
- Előnyös helyzetű: +1 (+2)
- Fárasztás harci taktika: kiskockából nagykockát csinál (az alkalmazó 3 VÉ csökkenést szenved el)

---
## Túlütés, VÉ csökkentés

### a.) 2 sávos módszer - **MOST EZT HASZNÁLJUK**
- adunk +20 VÉ-t mindenkinek
- így a sima találat (TÉ dobás>=VÉ) rögtön sebző
- ami támadó dobás a VÉ alá megy, az mindig VÉ-t csökkent. Muszáj, mert egy pajzsos fickó VÉ-jét senki nem verné le soha...

### b.) 3 sávos módszer
- marad, ahogy most
- 20-al túl kell ütni a VÉ-t sebzéshez
- VÉ csökkentés csak akkor van, ha túldobta a támadó a VÉ-t.


---
## Sebzésnél mi legyen a VÉ csökkentéssel?

Ha mindent felfog a páncél, olyankor nincs VÉ csökk egyáltalán! 
- Beta megoldás 1: a VÉ csökkentés az SFÉ nélküli sebzéshez tartozó VÉ csökkentés legyen. Bonyolít...
- Beta megoldás 2: Sebző találat alapból 5 VÉ csökk mindig. Ehhez jön a sebzésből adódó VÉ csökk. Egyszerűbb, de kevébé realisztikus.

Támadás erőből nem éri meg, a többszörös túlütés van olyan jó.
- Beta megoldás: helyette legyen ez alapból egy harci taktika ("Támadás erőből") és lehessen fortéllyal rátápolni (??)

---
## Kezdeményezés

→ Most akkor vonjuk be a harci dominanciát, vagy csak a "ki üt előbb"-et jelentse?
→ A "Terelés" miatt fontos, ami most (még teljesen kidolgozatlan) manőver

---
## Fegyverek forgatási módja

Szűnjön meg teljesen a fegyvereknél a "**Forgatási mód**" (egykezes, kétkezes)? 

Végülis már nem kell semmire. (talán ahhoz, hogy lehet -e pajzzsal együtt használni)

Fegyvereknek a Harc doksiban is külön oszlop: harcmodor (hogy szinkronban legyen a karakteralkotó táblázatával)

→ Forgatási mód pedig megszűnik..?

---
## Pajzsok

→ Véglegesítés, MGT tisztázása
→ Ha csak pajzs van a kézben, milyen értékekkel harcol és mi a pajzs KÉ,TÉ értéke (és a harcmodor)?
→ Nagy pajzs mellé max rövidkard méretű fegyvert lehet használni

---
## Lovas harc
   
Ötlet: teljesen alap harcértékek (harcmodor is beszámít pl. kardvívás) PLUSZ hozzáadódnak a Lovaglás képzettségből bónuszok, mintha HARCMODOR lenne!! Tehát 3.szintű lovaglással ugyanannyi a harcértéke, mint ló nélkül. Ez OK is szerintem. A fölött viszont jönnek a pluszok. Mert hát egy képzett lovas ellen k. szar harcolni.

---
## 00-ás dobás
`PROB_HARC_#50`

- tuti találat is legyen? Vagy CSAK 3 SP?
  - Beta megoldás: Szerintem legyen tuti találat.

- ellenfél vért SFÉ nem számít?
	- Aranyharang?
	- Elemi Erő aura? (már be van írva, nem...?)

- támadó +5 SP bónuszt adhat sebzéséhez.

---

## Testrészre támadás
`PROB_HARC_#59`

A Harci anatómia erre is adjon valamilyen bónuszt...? Szerintem ne..

---
## Nem harci sebződések
`PROB_HARC_#57.`

- [link](https://github.com/kaktusztea/km100/blob/master/md/054_01_02_harc_menete_reszletes.md#zuhan%C3%A1s-meg%C3%A9g%C3%A9s-z%C3%BAz%C3%B3d%C3%A1s-var%C3%A1zslatok-sebz%C3%A9se)

Pl. zuhanás, megégés, zúzódás, varázslatok sebzése. Ezeket hogy dobjuk?\
Ezeknek is meghatározzunk sebzést, mint a fegyvereknek (+`x+k20`)?

---
## Példák sebzésre
- [Egy harmadik, páncélos példa (páncéldobással!)](https://github.com/kaktusztea/km100/blob/master/md/054_01_02_harc_menete_reszletes.md#p%C3%A9ld%C3%A1k-sebz%C3%A9sre)

---
## Támadó taktika

Alkalmazható legyen Meglepetés szituációban?
(Észrevétlen támadásnál nem alkalmazható)

---
## Fárasztás taktika

→ [Fárasztás](./ISSUE.TODO.fortelyok#fort%C3%A9lyok-doksiban-f%C3%A1raszt%C3%A1s-elavult) fortély issue

A **Fárasztás** harci taktikánál ugye csökkenti a használóra érvényes sebzést a **Harcos elme** fortély?  Vagy csak akkor csökkentse, ha megvan a **Fárasztás** fortély is?

- [Bónuszok?](https://github.com/kaktusztea/km100/blob/master/md/055_02_harci_taktikak.md#%C3%B6sszefoglal%C3%B3)
  - ⭕VÉ csökkentésre: +2
  - Sebzés helyett: további +10VÉ csökkentés, saját VÉ is csökken 3-mal.⭕

---
## Harci taktikák tisztázása

- Visszafogott csapás / Harc az ellenfél elfogásáért
  - Bónuszt ad: Harci anatómia fortély
- Mögékerülés, Rávetődés, Nyakba ugrás hátulról

- Csoportos fejezés

- Hátulról leütésnél:
	- a FT próba nehézsége inkább legyen pont akkora legyen, amekkora az okozott ÉP seb.
	- Mi legyen az Erőbónusszal? Hozzáadódjon? Egyéb bónuszok nem adódnak hozzá.

---
## Kobratánc fortélyhoz

- max `6 ÉP`-s seb...?
- `TÉ:+15`, (`VÉ:+10`)

---
---
# TODO

## Harci alakzatok összegyűjtése, kidolgozása

Alakzatharc fortélyhoz

---
---
## Harci helyzetek

Az alábbiak még nem kidolgozottak. Ha készek beilleszteni [ide](https://github.com/kaktusztea/km100/blob/master/md/055_01_harci_helyzetek.md).

---
### Rávetődés hátulról

- Követelmény: Meglepetés, vagy Észrevétlen támadás kell hozzá (Sikeres Lopakodás)
- Megérzés (az áldozat jogosult rá):
  - Észlelés + Érzékenység vs. Lopakodás/rejtőzés ✅
- Ha sikeres a lopakodás, akkor mozgás-függő Ugrás próba?
- Ha sikertelen, akkor vétés mértékétől függő módosítók?
- ⭕Olyan, mint egy sikeres Manőver Előkészítés, ami után lehet dobni a Végrehajtást, azaz:
  - ⭕Sima sikeres támadás +20 TÉ-vel. ⭕De az már túl könnyű! Mert a meglepetés is pluszt ad (+20 TÉ)!⭕

- Mi a hatás? Ledönti a földre? A hátára mászik? Ezt tisztázni

---
### Harc félhomályban

⭕TODO

- [link](https://github.com/kaktusztea/km100/blob/master/md/055_01_02_harci_helyzetek.md)

---
### A védekező takarásban

⭕TODO

- [link](https://github.com/kaktusztea/km100/blob/master/md/055_01_02_harci_helyzetek.md)

---
### Lóról leesés

Ide, vagy ne ide?\
⭕TODO

---
### Megrendült

- [Milyen értékek legyenek?](https://github.com/kaktusztea/km100/blob/master/md/055_01_02_harci_helyzetek.md#megrend%C3%BClt)
 - Az oldal tetején levő táblázatban ott van

---
### Mögékerülés

```diff
- PROB_HARC_#51.
```

⭕ Belharc?

Többen harcolnak egy ellenféllel. A társ hogyan fér hozzá az ellenfélhez, hogyan tud hátába kerülni** ⭕Mögékerülés (Manőver???)⭕

	- Ha Manőver, a KM ne mondja el rögtön, hogy sikerült-e a próba. ⭕Csak a kör ??? végén.⭕
	- ⭕Mennyi időbe telik a mögékerülés????⭕
	- Csak Manőver-próbából áll

```diff
- Hogyan férhet hozzá egy karakter a társ által takart ellenfélhez?
	- Nyílt terepen?
	- És folyósón?
- Hogyan tud a hátába kerülni?
    
- Folyton forognak az ellenfelek nem könnyű mögé kerülni főleg ha vigyáz rá az ellen, hogy a hátába kerüljenek (bár szerintem alapból vigyáz rá mindenki)
```    

```diff
- Mással harcoló ellenfél hátába kerülni nem is olyan könnyű, hiszen a harc csupa forgás, nem egy helyben folyik. Ki tudja, hogy pár pillanattal később is arra mutatja -e a hátát, mint most.

- Ráadásul minden harcos igyekszik védeni a hátát, így amennyiben látja a további támadókat, nem fordít hátat nekik.

- A fenti okok miatt a Mögékerülésre nem adunk konkrét szabályt, döntsön a véletlen! Dobjunk k10-el minden körben!

- Ha az ellenfél tudja, hogy hol vagyunk, akkor a 9-es és 10-es dobás esetén kerül olyan pozícióba, hogy épp a hátát mutatja nekünk. Ekkor leadhatunk rá 1, azaz egy támadást a körben hátulról.

- Ha nem tud róla, akkor 6-10-es dobás esetén ismétlődnek meg a fentiek.
```

---
## Emberméret-módosító fegyveres harcban
`TODO_HARC_#10.`

Kidolgozni a méretek különbözőségét.

---
## Átlagemberek szintje, értékei
`TODO_HARC_#18.`

- Harcértékeket be kellene lőni.
- Közemberek harcértékei : Példákat írni majd (városőr, paraszt, veterán katona, stb)

---
## Megterheltség, kimerültség
`TODO_HARC_#20.`

- Kidolgozni
- A "Tartós Kimerültség" tartós VÉ csökkenést okozhasson esetleg

---
## Védő Érték regenerálódása, tartós VÉ csökkenés
`TODO_HARC_#60.`

→ [Védő Érték regenerálódása fejezet](https://github.com/kaktusztea/km100/blob/master/md/054_01_02_harc_menete_reszletes.md#v%C3%A9d%C5%91-%C3%A9rt%C3%A9k-regener%C3%A1l%C3%B3d%C3%A1sa)

🔆Először el kell dönteni, hogy mennyire heroikus/realisztikus világképet akarunk! A pár ÉP-vel tengődő harcos képes legyen-e számottevő harci teljesítményt nyújtani, vagy már egy goblin is könnyen levágja?

⭕Az egyszerűbb (1 kör nyugi) lesz valszeg, de az edzettséget is bele kéne valahogy venni!⭕

Nem mindegy, hogy a harc során kifáradt küzdő mennyi idő múlva nyeri vissza Védő Értékét. Ez leginkább attól függ, mekkora az Edzettség Tulajdonsága.


```
 A kör pihenéssel töltött idő alatt:
 VÉ regenerálódás = 50 + (Edzettség x 10)
```

- Ha a harc nem ért véget, de épp csak méregetik egymást az ellenfelek, akkor egy kicsi visszatérhetne... Mondjuk a -30-on felüli rész...? De ez megint nem jó, mert az Edzettségtől nagyon függ!!

### A sebesülésből adódó VÉ levonások

- pihenéssel NEM regenerálódnak!
- Tartós VÉ csökkenés:
	- a.) 3 x ÉP veszteség: legegyszerűbb harc után kihúzni minden VÉ csökkentést, majd a teljes értékből levonni az aktuális ÉP veszteség háromszorosát. Ez jelképezi, hogy a sérülés korlátozza a karaktert.
	- b.) Mi lenne, ha ugyanannyi lenne a tartós VÉ levonás, mint a TÉ levonások?! Az lehet h kevés...

- Ne feledkezzünk el az Sebesülés-kategóriák (S1,S2,S3,S4) által okozott TÉ levonásokról sem! Azok is megmaradnak.

### Győzelmi szabály

Ha a karakter végzett egy ellenfelével (úgy hiszi, legyőzte), akkor Védő Értékéhez visszatér +10 pont. (a siker hatása a szervezetre + heroizmus).
⭕Ide kitalálni valamit a goblin-mészárlással VÉ-visszanyerést folytató idióták ellen..⭕

---
## Külső linkek

- https://github.com/kaktusztea/km100/blob/master/md/051_eletero.md#fejbe-v%C3%A1g%C3%A1s

---
## Kábulat ÉP alkalmazás példa - akutalizálni

[link](https://github.com/kaktusztea/km100/blob/master/md/051_eletero.md#-p%C3%A9lda-k%C3%A1bulat-%C3%A9p-alkalmaz%C3%A1s%C3%A1ra)

---
## Fájdalomtűrés harc közben

- [Harcos elme fortély hatása](https://github.com/kaktusztea/km100/blob/master/md/051_eletero.md#f%C3%A1jdalomt%C5%B1r%C3%A9s-harc-k%C3%B6zben)

---
## S4 kategóriás fájdalomtűrés - Harci láz ad bónuszt?

- [link](https://github.com/kaktusztea/km100/blob/master/md/051_eletero.md#s4-kateg%C3%B3ri%C3%A1s-f%C3%A1jdalomt%C5%B1r%C3%A9s)
- [link2](https://github.com/kaktusztea/km100/wiki/ISSUE.TODO.fortelyok#harci-láz)

---
### Harcértékek elemei oldal

- [Harci Tulajdonságok](https://github.com/kaktusztea/km100/blob/master/md/052_01_harcertekek_elemei.md#harci-tulajdons%C3%A1gok) link
- [Harcmodor képzettségek](https://github.com/kaktusztea/km100/blob/master/md/052_01_harcertekek_elemei.md#harcmodor-k%C3%A9pzetts%C3%A9gek)
  - "Közelharc: közelharci ⭕**(legfeljebb 0,5 penge hosszú)**⭕ fegyverek"

---
### A harc menete

- [Támadások sorrendje](https://github.com/kaktusztea/km100/blob/master/md/054_01_02_harc_menete_reszletes.md#a-harc-menete--r%C3%A9szletes-le%C3%ADr%C3%A1s)
  - "A támadások leadása: sorban – felváltva! – mindenki leadja a támadásait, aztán, akinek marad, az leadja a 'maradékot'"
- [Harci kör hány szegmens](https://github.com/kaktusztea/km100/blob/master/md/054_01_02_harc_menete_reszletes.md#harci-k%C3%B6r)
- [VÉ csökk páncél esetén](https://github.com/kaktusztea/km100/blob/master/md/054_01_02_harc_menete_reszletes.md#sebz%C3%A9s)
  - "Ha levédi a páncél az SP-t, akkor nincs VÉ csökkenés, míg ha nincs sebzés, akkor van... Erre kitalálni valami nem bonyolított megoldást."
- [Élőholtak VÉ regenerálódása](https://github.com/kaktusztea/km100/blob/master/md/054_01_02_harc_menete_reszletes.md#%C3%A9l%C5%91holtak-sebz%C3%A9se)
- [Védő érték regenerálódása](https://github.com/kaktusztea/km100/blob/master/md/054_01_02_harc_menete_reszletes.md#v%C3%A9d%C5%91-%C3%A9rt%C3%A9k-regener%C3%A1l%C3%B3d%C3%A1sa)

---
### Belharci szituáció

Tisztázni a kérdéses részeket ([link](https://github.com/kaktusztea/km100/blob/master/md/055_02_harci_taktikak.md#belharc-belharci-szitu%C3%A1ci%C3%B3))

