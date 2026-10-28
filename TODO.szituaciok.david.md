# Dávid - Szituációk (36)

> Előzetes elemzés annotációk (Kiro, 2026-10-28). Besorolás minden elemhez:
> - **[A] Megvalósítva** - már létezik Szituációként / manőverként / képzettségben
> - **[B] Túl specifikus** - nem kell saját Szituáció, egyszeri ad-hoc KM-próba
> - **[C] Képzettség-bővítés** - egy meglévő képzettség leírása / Helyzetfüggő módosítója fedi (vagy 1 sorral fedné), NEM új Szituáció
> - **[D] Új Szituáció érdemes** - valódi többelemű, visszatérő helyzet, sorvezető kell
>
> Összegzés: **[D] mindössze 2 db** (Szándék/állapot felmérése; Hirtelen elrejtőzés). A többi vagy kész, vagy
> túl specifikus, vagy egy képzettség 1 módosító sorával / leírás-bővítésével megoldható. Keep it simple.

## Szociális/általános (8)

Állapot felmérés: másik elfszabású/ állat szándékának felmérése
- full éber a városőr, vagy félig alszik
- **[D] Új Szituáció érdemes.** Ez a legértékesebb új elem: Emberismeret + Észlelés ellenpróba,
  élőlény-típus szerint (elfszabású / állat / bestia). Javasolt név: "Szándék és állapot felmérése".
  Vonjuk össze ide a "Felém rohanó kutya" és a Harc-blokk "harcoló felek felismerése" eseteit is
  (egy Szituáció, több példával). A kézben tartott fegyver / harci felkészültség felmérése marad a
  meglévő `harci_jartassag_felmerese.md`-ben; ez az általánosabb, nem-harci testvére.

Felém rohanó kutya
- Támad vagy játszani akar, vagy van mögöttem egy macska, és afelé rohan?
- **[D→összevonás]** A fenti "Szándék és állapot felmérése" Szituáció egyik példája. Önállóan nem kell.

Étel
- ~~Különösen finom étel készítése  🔆 Kézművesség képzettség + "Kézműves: Szakács" fortély kiegészítéssel~~
- ~~Fogyasztásra alkalmas étel készítése minimális alapanyagokból~~


Ivóverseny, egymás asztal alá ivása
- **[B] Túl specifikus.** Edzettség (vagy Önuralom) ellenpróba, nincs mögötte képzettség-rendszer. KM-döntés.

Pia bírása hányás nélkül
- nesércsmeg
- **[B] Túl specifikus.** Egyszeri Edzettség/Önuralom próba. Ugyanaz a tő, mint az ivóverseny. Nem kell elem.

KÉSZ méreg
- oda nem illő íz észrevevése ételben, italban
- **[C] Képzettség-bővítés.** A `mérgek` képzettség leírása már tartalmazza a "mérgek felismerése"-t.
  A passzív íz-/szag-észrevétel ide tartozik (esetleg Észlelés/Érzékenység helyettesítéssel). Max 1 módosító
  vagy dobás_komment sor a `mergek.yaml`-ba. Nem kell Szituáció.

Kártya/hamiskártya
- akár csak a játékos csal, akár az ellenfele, akár mindketten - a lényeg, hogy a játékosnak a dobálásból ne legyen egyértelmű, hogy csal-e a másik
- **[C] Képzettség-bővítés.** A `szerencsejáték` képzettség leírása már említi a csalást. A "nem egyértelmű,
  csal-e a másik" mechanikához elég egy `dobás_komment` megjegyzés: a csalás-észlelés rejtett ellenpróba, a KM
  dob a játékos helyett. Nem kell Szituáció.

<br />

---
## Tudás (3)

Pénz, egyszerű tárgyak valódiságának ellenőrzése
- beleharapok az aranypénzbe, szóval bőven a művészetismeret alatt
- **[C] Képzettség-bővítés.** Ez az `értékbecslés` köre (nem Művészetismeret). A nyers "valódi-e" ellenőrzés
  alacsony nehézségű értékbecslés-próba, képzetlenül helyettesítő tulajdonságpróbával. Max 1 módosító. Nem Szituáció.

Rokon nyelv értelmezése
- tudok toroniul, csak értek valamit ebből a kyr mondatból
- **[C] Képzettség-bővítés.** A `nyelvtanulás` köre: rokon nyelv = részleges értés. Egy `dobás_komment` sor
  (rokon nyelvnél -X módosítóval dobható részleges megértés) elég. Nem kell Szituáció.

Képzetlen heraldika
- országok, fővárosok, fontos tartományok és szervezetek zászlóinak, szimbólumainak fellismerése
- **[C] Képzettség-bővítés.** A `lexikum` köre (földrajz/társadalom). Képzetlenül = helyettesítő Emlékezet/Intelligencia
  tulajdonságpróba alacsony nehézségen. A képzetlen-próba szabály általános, nem igényel új elemet.

<br />

---
## Fizikai (10)

Mászás kötéllel segítve
- felmászik vki előre, és ledob egy kötelet
- kötél/csáklya feldobása a fal mellett
- **[A] Megvalósítva.** A `mászás` képzettség Helyzetfüggő módosítói már tartalmazzák: "Lengő kötél +3",
  "Stabil kötél +6", "Mászókampók +3". Kész, nem kell semmi.

Rossz mászó, úszó segítése
- az ork harcos és az elf íjász segít átmászni a túlsúlyos törp varázslónak a kétméteres falon
- **[C] Képzettség-bővítés (+ általános szabály).** Hiányzik egy "társ felülről húz / segít +X" módosító sor a
  `mászás`-hoz (az úszós megfelelő az Úszás fortélyhoz). Általánosabban: a "más segítése fizikai próbánál" egy
  általános képzettségpróba-szabály lehetne (ki dob, mekkora bónuszt ad a segítő) - 1 bekezdés a próba-fejezetben,
  nem Szituáció.

Mászás rozzant létrán, átkelés rozzant hídon
- **[B/C] Túl specifikus.** Mászás vagy Akrobatika egy "rozzant/instabil felület -X" módosítóval. Rokon a
  "Vékony jégen járás"-sal. Nem kell saját Szituáció.

Vékony jégen/üvegen járás, mászás
- **[B/C] Túl specifikus.** Akrobatika/egyensúly egy "instabil/törékeny felület" módosítóval (rokon a Kötéltánccal).
  Nem kell saját Szituáció.

Lóról, kocsiról lerántás
- **[A] Megvalósítva.** Harci oldalról: `lóhátról_lerántás` manőver (gyalogos lovas ellen). Esés-oldalról:
  `hatasrol_leeses.md` Szituáció (Akrobatika/Lovaglás). Kész.

Kocsiból kiesés, kiugrás
- **[B] Túl specifikus.** Akrobatika egy módosítóval. Nem kell külön Szituáció (lásd alább a mozgó jármű-csokrot).

Mozgó ló/kocsi között átugrás
- **[B] Túl specifikus.** Akrobatika egy módosítóval. A "kocsiból kiesés / csónakba beugrás / jármű közt átugrás"
  mind ugyanaz a tő: mozgó/instabil felületen Akrobatika. Egy általános módosító-kategória fedi, nem 3-4 Szituáció.

A szakadékba zuhanó társam után vetődöm, hogy elkapjam
- **[B] Túl specifikus.** Drámai, de egyszeri Akrobatika/Gyorsaság + Erő próba. KM-döntés. Nem kell elem.

Imbolygó csónakba beugrás, nem kiesés, akár harc benne
- **[B] Túl specifikus.** Akrobatika (be/nem kiesés) + a benti harc a meglévő harci helyzet-módosítókkal
  (instabil talaj). Nem kell saját Szituáció - lásd a mozgó jármű-csokrot.

Tűz eloltása, égő házból kirohanás/átrohanás
- **[B] Túl specifikus.** Edzettség/Önuralom próba + Égés státusz, KM-kezelés. Nem kell saját elem (ha az Égés
  státusz paraméterei rendben, az fedi).

<br />

---
## Lovaglás alesetei (3)

Lovaglás ismeretlen lovon, vadlovon, nem lovaglásra idomított lovon
- **[A] Megvalósítva.** A `lovaglás` képzettség Helyzetfüggő módosítója már tartalmazza: "Vad hátas -3"
  (szemben a "Betört hátas 0"-val). Kész.

Harc nem harcra idomított lovon
- az sztem nagyon nehéz, mert megijed és elmenekül
- **[B/C] Túl specifikus.** Lovaglás + a lovas harc szabályok köre; a "nem harci hátas" lehet egy Lovaglás
  módosító vagy KM-szabta Nehézség. Nem kell saját Szituáció.

Megijedt ló megnyugtatása
- ha rajta ülsz
- a földről, lovaglás ismeretlen állaton
- **[A/C] Nagyrészt megvalósítva.** Lovaglás + `allat_bestia_idomitasa.md` Szituáció fedi. A "rajta ülve vs
  földről" különbség max egy módosító a Lovaglásban. Önálló új Szituáció nem indokolt.

<br />

---
## Harc (9)

megfélemlítés fegyverbemutatóval
- fél kézzel pörgetem a háromkezes pallosom
- **[C] Képzettség-bővítés.** A `befolyasolas_modszerei.md` Szituáció már tárgyalja a Megfélemlítést. A
  "fegyverbemutató" egy színező módosító (pl. Szerepjátékos módosító / lenyűgöző felszerelés). Nem kell új elem.

megfélemlítés gyilkolással
- goblin2 szemébe nézek rezzenetlenül, miközben goblin1 mellkasából kihúzom a kardom
- **[C] Képzettség-bővítés.** Ugyanúgy a Befolyásolás/Megfélemlítés köre, erős szituációs bónusszal (friss
  gyilkosság szemtanúja). Színező módosító, nem önálló Szituáció.

harcoló felek felismerése
- benyitok a kocsmába, megy a bunyó. mit látok? random emberek verekszenek/van két harcoló csapat/a piros sapkás matrózok verekszenek a helyi tímárcéh tagjaival, és látom azt is, hogy kik a vezetőik
- **[D→összevonás]** A "Szándék és állapot felmérése" új Szituáció egyik példája (Észlelés + Emberismeret:
  felek, csapatok, vezérek beazonosítása). Nem külön elem.

Fedező tűz biztosítása
- nem tudom, hogy a félautomata fegyverek előtt volt-e ilyen, de el tudom képzelni. szóval íjjal gyorsan, nem jól célozva lövöldözök, hogy a másik ne bújjon ki a fedezékből
- **[B] Túl specifikus.** Távharci taktikai eset (gyors, pontatlan sorozatlövés, hogy az ellenfél fedezékben
  maradjon). Inkább taktika/harci helyzet, mint Szituáció, és elég ritka. Nem javasolt önálló elem.

Terelés
- lőfegyverrel
- közelharcban
- **[A] Megvalósítva.** Van `terelés` manőver (közelharc, Harcmodor 6). A távolsági/lőfegyveres terelés a
  "Fedező tűz"-höz hasonló taktikai eset - KM-kezelés. Közelharcra kész.

Ablakon kidobás
- felökleléssel/akár többen felkapjuk az ellenfelet, és kidobjuk az ablakon
- **[A/B] Nagyrészt megvalósítva.** A földrevitel/felöklelés-jellegű hatás a meglévő manőverek (`földrevitel`,
  `pajzzsal_felöklelés`, belharcos `átdobás`) köre; a "kidobás az ablakon" ezek következménye + KM-narráció.
  Nem kell saját Szituáció.

Harc fegyver megszerzéséért
- nagyon kell nekem az a +3-as kigyókard
- **[A] Megvalósítva.** Kiverni az ellenfél kezéből: `lefegyverzés` manőver (+ `lánccsapda` / `fegyvertörés`
  eszköztár). A fegyver kicsavarása / felkapása: `feszítés_leszorítás` + belharc + KM-narráció. A "nagyon kell
  a kard" motiváció, nem szabály-helyzet. Nem kell új Szituáció.

Fegyverrántás alesete
- elrejtett fegyver előrántása/gyors elővétele
- már maga a fegyver elrejtése (a ruhám alá, a hátamra kötöm a tőrt) is lehet egy szituáció
- **[A/C] Megvalósítva + bővítés.** Az előrántás a `fegyverrantas.md` Szituációban van (4 aleset, köztük
  "Meglepetésből, vagy észrevétlen fegyverrántás"). A fegyver elrejtése az `álcázás_álruha` / `lopakodás_rejtőzés`
  köre - max 1 utalás/módosító ott. Nem kell új Szituáció.

Vízben
- fojtogatás
- 2 karakter víz alatt harcol, és próbálják megfojtani egymást
- **[A] Megvalósítva.** `viz_alatt_birni.md` Szituáció (Úszás fortély, levegő-visszatartás) + a fojtogatás a
  belharcos manőverek köre (`feszítés_leszorítás` → fulladás a víz alatti szabállyal). Kész.

<br />

---
## Észlelés/lopózás/rejtőzés (3)

Lélegzet, hang visszatartása
- elbújtam a szekrénybe, a másik oldalt valaki nagyon fülel
- **[C] Képzettség-bővítés.** `lopakodás_rejtőzés` + Önuralom köre. A már rejtőzködés közbeni "ne adj hangot"
  egy módosító vagy a leírás 1 mondatos bővítése. Nem kell saját Szituáció.

Hirtelen elrejtőzés
- futnak a városőrök a tolvaj után, befordulnak a sarkon, de mintha a föld nyelte volna el
- **[D] Új Szituáció érdemes (vagy alfejezet).** Üldözés közbeni hirtelen eltűnés: Lopakodás/rejtőzés + Észlelés
  ellenpróba, időkényszer és környezeti (fedezék, tömeg, sarok) módosítóval. Javaslat: NE külön fájl, hanem a
  meglévő `lopakodas_rejtozes_es_eszlelese.md` egy alfejezete ("Hirtelen eltűnés üldözés közben"), mert ugyanaz a
  mechanika, csak időkényszerrel.

Sérülés tűrése
- ninja a zabos zsákba van bújva, a szamuráj a biztonság kedvéért beleszúr karddal
- görögök a lóban
- **[A] Megvalósítva.** `Fájdalomtűrés` képzettség + Önuralom (meg nem moccanás szúrás közben). A mechanika él.
  Nem kell saját Szituáció.

---
