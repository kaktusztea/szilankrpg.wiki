# Dávid - Szituációk (36)

Előzetes elemzés annotációk (Kiro, 2026-10-28). Besorolás minden elemhez:
- **[A] Megvalósítva** - már létezik Szituációként / manőverként / képzettségben
- **[B] Túl specifikus** - nem kell saját Szituáció, egyszeri ad-hoc KM-próba
- **[C] Képzettség-bővítés** - egy meglévő képzettség leírása / Helyzetfüggő módosítója fedi (vagy 1 sorral fedné), NEM új Szituáció
- **[D] Új Szituáció érdemes** - valódi többelemű, visszatérő helyzet, sorvezető kell

**Csoportosítás (`###` fejlécek):** a hasonló tövű rekordok beszédes csoport-cím alá kerültek, hogy a 150-es Szituáció-oldalon egy-egy link egyértelmű legyen a kereső számára:
- **Szándék és állapot felmérése** (új Szituáció) - személy/állat/harcoló felek szándéka. [D]
- **Mozgó vagy ingatag felületen mozgás és egyensúly** - csónak/kocsi/létra/jég/ló. Közös Akrobatika-módosító. [B/C]
- **Tárgy, jelkép valódiságának és eredetének felismerése** - pénz/heraldika, képzetlen próba. [C]
- **Megfélemlítés tettel és felszereléssel** → meglévő `befolyasolas_modszerei.md`. [C]
- **Rejtve maradás és hirtelen eltűnés** → meglévő `lopakodas_rejtozes_es_eszlelese.md`. [C/D]

---
## Kész Szituációk

- ✅ [Étel](https://github.com/kaktusztea/szilankrpg/blob/master/md/szituaciok/etelt_kesziteni.md)
- ✅ [Piálás](https://github.com/kaktusztea/szilankrpg/blob/master/md/szituaciok/pialas.md)






### Csoport: Szándék és állapot felmérése

> **[D] Új Szituáció érdemes.** Beszédes cím a 150-es oldalra: **Szándék és állapot felmérése**.
> Közös mechanika: Észlelés + Emberismeret/Állatismeret - személy, állat vagy harcoló felek szándékának,
> állapotának beazonosítása. Ide tartozik a Harc szekció "Harcoló felek felismerése" rekordja is.

#### Állapot felmérés: másik elfszabású

- full éber a városőr, vagy félig alszik
- keménykedni/verekedni akar az asztaltársaság

#### Állat szándékának felmérése

- Felém rohanó kutya támad vagy játszani akar, vagy van mögöttem egy macska, és afelé rohan?
- Medve a csak bóklászik, vagy a kicsinyeit védi

#### Méreg felismerése

- hivatkozni a [Méregérzékelés oldalra](https://github.com/kaktusztea/szilankrpg/blob/master/md/145_meregerzekeles.md)
- ❌ Nem kell Szituáció

#### Kártya/hamiskártya

- akár csak a játékos csal, akár az ellenfele, akár mindketten - a lényeg, hogy a játékosnak a dobálásból ne legyen egyértelmű, hogy csal-e a másik
- [Szerencsejáték képzettség](https://github.com/kaktusztea/szilankrpg/blob/master/md/kepzettsegek.szekunder/szerencsejatek.md) bővítése: csalás-észlelés rejtett ellenpróba, a KM dob a játékos helyett.
- ❌ Nem kell Szituáció, elég a képzettség

<br />

---
## Tudás (3)

### Csoport: Tárgy, jelkép valódiságának és eredetének felismerése

**[C] Meglévő képzettség + próba képzetlenül, NEM új Szituáció.** Beszédes cím a 150-es oldalra:\
**Tárgy, jelkép valódiságának és eredetének felismerése**. Közös tő: a megfelelő szaktudás-képzettség (Értékbecslés, Heraldika, stb.) alacsony Nehézségű próbája, képzetlenül is megkísérelhető. Rokon a meglévő `hamisitas_es_felismerese.md` Szituációval. Az alábbiak ugyanazt variálják - nem új Szituáció.

#### Pénz, egyszerű tárgyak valódiságának ellenőrzése

- beleharapok az aranypénzbe
- Értékbecslés képzettség + Intelligencia
  - "valódi-e" ellenőrzés: alacsony Nehézségű próba
  - Ha nincs, akkor [próba képzetlenül](https://github.com/kaktusztea/szilankrpg/blob/master/md/030_06_01_kepzettsegproba.md#pr%C3%B3ba-k%C3%A9pzetlen%C3%BCl)

#### Képzetlen heraldika

- országok, fővárosok, fontos tartományok és szervezetek zászlóinak, szimbólumainak felismerése
- Lexikum + Emlékezet -- Heraldika fortély kiterjesztéssel
- [próba képzetlenül](https://github.com/kaktusztea/szilankrpg/blob/master/md/030_06_01_kepzettsegproba.md#pr%C3%B3ba-k%C3%A9pzetlen%C3%BCl)
- ❌ NEM kell Szituáció, elég a képzettség

#### Rokon nyelv értelmezése

- tudok toroniul, csak értek valamit ebből a kyr mondatból
- Képzettség-bővítés: Nyelvtanulás
  - Helyzetfüggő módosító: "rokon nyelv"
    - részleges értés
    - módosító: `-6`
- ❌ NEM kell Szituáció, elég a képzettség

<br />

---
## Fizikai (10)

#### Mászás kötéllel segítve ❌

felmászik vki előre, és ledob egy kötelet\
❌ NEM kell Szituáció; Mászás képzettség módosítóval

#### Kötél/csáklya feldobása a fal mellett

- ⭕ ???

#### Rossz mászó, úszó segítése

- az ork harcos és az elf íjász segít átmászni a túlsúlyos törp varázslónak a kétméteres falon
- **[C] Képzettség-bővítés (+ általános szabály).** Hiányzik egy "társ felülről húz / segít +X" módosító sor a
  `mászás`-hoz (az úszós megfelelő az Úszás fortélyhoz). Általánosabban: a "más segítése fizikai próbánál" egy
  általános képzettségpróba-szabály lehetne (ki dob, mekkora bónuszt ad a segítő) - 1 bekezdés a próba-fejezetben,
  nem Szituáció.

#### Mászás rozzant létrán, átkelés rozzant hídon

- **[B/C] Túl specifikus.** Mászás vagy Akrobatika egy "rozzant/instabil felület -X" módosítóval. Rokon a
  "Vékony jégen járás"-sal. Nem kell saját Szituáció.

#### Lóról, kocsiról lerántás

- **[A] Megvalósítva.** Harci oldalról: `lóhátról_lerántás` manőver (gyalogos lovas ellen). Esés-oldalról:
  `hatasrol_leeses.md` Szituáció (Akrobatika/Lovaglás). Kész.

#### A szakadékba zuhanó társam után vetődöm, hogy elkapjam

- **[B] Túl specifikus.** Drámai, de egyszeri Akrobatika/Gyorsaság + Erő próba. KM-döntés. Nem kell elem.



---
### Csoport: Mozgó vagy ingatag felületen mozgás és egyensúly

> **[B/C] Közös módosító-kategória, NEM új Szituáció.** Beszédes cím a 150-es oldalra:
> **Mozgó vagy ingatag felületen mozgás és egyensúly**. Közös tő: Akrobatika/egyensúly próba egy
> "instabil/törékeny/mozgó felület" módosítóval (rokon a Kötéltánccal). Az alábbi rekordok mind ezt a
> tövet variálják - egy módosító-kategória fedi mindet, nem 4-5 külön Szituáció.

#### Vékony jégen/üvegen járás, mászás

- **[B/C] Túl specifikus.** Akrobatika/egyensúly egy "instabil/törékeny felület" módosítóval (rokon a Kötéltánccal).
  Nem kell saját Szituáció.

#### Kocsiból kiesés, kiugrás

- **[B] Túl specifikus.** Akrobatika egy módosítóval. Nem kell külön Szituáció.

#### Mozgó ló/kocsi között átugrás

- **[B] Túl specifikus.** Akrobatika egy módosítóval. A "kocsiból kiesés / csónakba beugrás / jármű közt átugrás"
  mind ugyanaz a tő: mozgó/instabil felületen Akrobatika.

#### Imbolygó csónakba beugrás, nem kiesés, akár harc benne

- **[B] Túl specifikus.** Akrobatika (be/nem kiesés) + a benti harc a meglévő harci helyzet-módosítókkal
  (instabil talaj). Nem kell saját Szituáció.

#### Tűz eloltása, égő házból kirohanás/átrohanás

- **[B] Túl specifikus.** Edzettség/Önuralom próba + Égés státusz, KM-kezelés. Nem kell saját elem (ha az Égés
  státusz paraméterei rendben, az fedi).

<br />

---
## Lovaglás alesetei (3)

#### Lovaglás ismeretlen lovon, vadlovon, nem lovaglásra idomított lovon

- **[A] Megvalósítva.** A `lovaglás` képzettség Helyzetfüggő módosítója már tartalmazza: "Vad hátas -3"
  (szemben a "Betört hátas 0"-val). Kész.

#### Harc nem harcra idomított lovon

- az sztem nagyon nehéz, mert megijed és elmenekül
- **[B/C] Túl specifikus.** Lovaglás + a lovas harc szabályok köre; a "nem harci hátas" lehet egy Lovaglás
  módosító vagy KM-szabta Nehézség. Nem kell saját Szituáció.

#### Megijedt ló megnyugtatása

- ha rajta ülsz
- a földről, lovaglás ismeretlen állaton
- **[A/C] Nagyrészt megvalósítva.** Lovaglás + `allat_bestia_idomitasa.md` Szituáció fedi. A "rajta ülve vs
  földről" különbség max egy módosító a Lovaglásban. Önálló új Szituáció nem indokolt.

<br />

---
## Harc (9)

### Csoport: Megfélemlítés tettel és felszereléssel → meglévő Szituáció

> **[C] Meglévő Szituáció alá sorolható.** A `befolyasolas_modszerei.md` (150-es oldalon: "Befolyásolás
> módszerei: Megfélemlítés, Csábítás, Átverés, hazudozás") már tárgyalja a Megfélemlítést. Az alábbiak
> színező szituációs bónuszok ugyanahhoz - nem új Szituáció, legfeljebb 1-1 módosító-sor ott.

#### Megfélemlítés fegyverbemutatóval

- fél kézzel pörgetem a háromkezes pallosom
- **[C] Képzettség-bővítés.** A `befolyasolas_modszerei.md` Szituáció már tárgyalja a Megfélemlítést. A
  "fegyverbemutató" egy színező módosító (pl. Szerepjátékos módosító / lenyűgöző felszerelés). Nem kell új elem.

#### Megfélemlítés gyilkolással

- goblin2 szemébe nézek rezzenetlenül, miközben goblin1 mellkasából kihúzom a kardom
- **[C] Képzettség-bővítés.** Ugyanúgy a Befolyásolás/Megfélemlítés köre, erős szituációs bónusszal (friss
  gyilkosság szemtanúja). Színező módosító, nem önálló Szituáció.

#### Harcoló felek felismerése

- benyitok a kocsmába, megy a bunyó. mit látok? random emberek verekszenek/van két harcoló csapat/a piros sapkás matrózok verekszenek a helyi tímárcéh tagjaival, és látom azt is, hogy kik a vezetőik
- **[D→összevonás]** A Szociális szekció "Csoport: Szándék és állapot felmérése" új Szituáció egyik példája
  (Észlelés + Emberismeret: felek, csapatok, vezérek beazonosítása). Oda tartozik, nem külön elem.

#### Fedező tűz biztosítása

- nem tudom, hogy a félautomata fegyverek előtt volt-e ilyen, de el tudom képzelni. szóval íjjal gyorsan, nem jól célozva lövöldözök, hogy a másik ne bújjon ki a fedezékből
- **[B] Túl specifikus.** Távharci taktikai eset (gyors, pontatlan sorozatlövés, hogy az ellenfél fedezékben
  maradjon). Inkább taktika/harci helyzet, mint Szituáció, és elég ritka. Nem javasolt önálló elem.

#### Terelés

- lőfegyverrel
- közelharcban
- **[A] Megvalósítva.** Van `terelés` manőver (közelharc, Harcmodor 6). A távolsági/lőfegyveres terelés a
  "Fedező tűz"-höz hasonló taktikai eset - KM-kezelés. Közelharcra kész.

#### Ablakon kidobás

- felökleléssel/akár többen felkapjuk az ellenfelet, és kidobjuk az ablakon
- **[A/B] Nagyrészt megvalósítva.** A földrevitel/felöklelés-jellegű hatás a meglévő manőverek (`földrevitel`,
  `pajzzsal_felöklelés`, belharcos `átdobás`) köre; a "kidobás az ablakon" ezek következménye + KM-narráció.
  Nem kell saját Szituáció.

#### Harc fegyver megszerzéséért

- nagyon kell nekem az a +3-as kigyókard
- **[A] Megvalósítva.** Kiverni az ellenfél kezéből: `lefegyverzés` manőver (+ `lánccsapda` / `fegyvertörés`
  eszköztár). A fegyver kicsavarása / felkapása: `feszítés_leszorítás` + belharc + KM-narráció. A "nagyon kell
  a kard" motiváció, nem szabály-helyzet. Nem kell új Szituáció.

#### Fegyverrántás alesete

- elrejtett fegyver előrántása/gyors elővétele
- már maga a fegyver elrejtése (a ruhám alá, a hátamra kötöm a tőrt) is lehet egy szituáció
- **[A/C] Megvalósítva + bővítés.** Az előrántás a `fegyverrantas.md` Szituációban van (4 aleset, köztük
  "Meglepetésből, vagy észrevétlen fegyverrántás"). A fegyver elrejtése az `álcázás_álruha` / `lopakodás_rejtőzés`
  köre - max 1 utalás/módosító ott. Nem kell új Szituáció.

#### Vízben

- fojtogatás
- 2 karakter víz alatt harcol, és próbálják megfojtani egymást
- **[A] Megvalósítva.** `viz_alatt_birni.md` Szituáció (Úszás fortély, levegő-visszatartás) + a fojtogatás a
  belharcos manőverek köre (`feszítés_leszorítás` → fulladás a víz alatti szabállyal). Kész.

<br />




---
## Észlelés/lopózás/rejtőzés (3)

### Csoport: Rejtve maradás és hirtelen eltűnés → meglévő Szituáció

> **[C/D] Meglévő Szituáció alá sorolható.** Beszédes cím a 150-es oldalra: **Rejtve maradás és hirtelen
> eltűnés**. Mindkét rekord a meglévő `lopakodas_rejtozes_es_eszlelese.md` (150-es oldalon: "Lopakodás/rejtőzés
> és észlelése") köre: Lopakodás/rejtőzés + Észlelés ellenpróba. Nem kell új fájl, a meglévő Szituáció
> bővítése (módosító + 1 alfejezet) fedi.

#### Lélegzet, hang visszatartása

- elbújtam a szekrénybe, a másik oldalt valaki nagyon fülel
- **[C] Képzettség-bővítés.** `lopakodás_rejtőzés` + Önuralom köre. A már rejtőzködés közbeni "ne adj hangot"
  egy módosító vagy a leírás 1 mondatos bővítése. Nem kell saját Szituáció.

#### Hirtelen elrejtőzés

- futnak a városőrök a tolvaj után, befordulnak a sarkon, de mintha a föld nyelte volna el
- **[D] Új Szituáció érdemes (vagy alfejezet).** Üldözés közbeni hirtelen eltűnés: Lopakodás/rejtőzés + Észlelés
  ellenpróba, időkényszer és környezeti (fedezék, tömeg, sarok) módosítóval. Javaslat: NE külön fájl, hanem a
  meglévő `lopakodas_rejtozes_es_eszlelese.md` egy alfejezete ("Hirtelen eltűnés üldözés közben"), mert ugyanaz a
  mechanika, csak időkényszerrel.

#### Sérülés tűrése

- ninja a zabos zsákba van bújva, a szamuráj a biztonság kedvéért beleszúr karddal
- görögök a lóban
- **[A] Megvalósítva.** `Fájdalomtűrés` képzettség + Önuralom (meg nem moccanás szúrás közben). A mechanika él.
  Nem kell saját Szituáció.

---
