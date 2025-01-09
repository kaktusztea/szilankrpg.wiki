# Agóra - átbeszélendők személyesen


---
## [Általános fortélyok](https://github.com/kaktusztea/km100/blob/master/md/043_altalanos_fortelyok.md)

A maradék nyitottat véglegesíteni.

- [Fejlett szaglás](https://github.com/kaktusztea/km100/blob/master/md/fortelyok.erzekek/fejlett_szaglas.md)
- [Infralátás](https://github.com/kaktusztea/km100/blob/master/md/fortelyok.erzekek/infralatas.md)
- [Ultralátás](https://github.com/kaktusztea/km100/blob/master/md/fortelyok.erzekek/ultralatas.md)
- [Történelemismeret](https://github.com/kaktusztea/km100/blob/master/md/fortelyok.altalanos/tortenelemismeret.md)

<br />

---
## Összetett képzettség ellenpróba

Az [Összetett képzettségpróba](https://github.com/kaktusztea/km100/blob/master/md/036_kepzettsegproba.md#%C3%B6sszetett-k%C3%A9pzetts%C3%A9gpr%C3%B3ba-m%C3%A1sodlagos-pr%C3%B3badob%C3%A1sok) jól meg van alkotva, de mi van, ha **ellenpróbára** kerül sor egy ilyen próba során?

Ilyenkor mindkét fél többször dobjon? Vagy csak az egyik?

Az esélyek eléggé elmásznak, ha nem egyenlő számban dobnak.

Példa: ügyész vs védőügyvéd záróbeszédei.

🟣 Freevo: Jó lenne több példa erre a fajta dologra. Pl egy lovas üldözés a sivatagon át az ilyennek számít? 

Két variációt tudok mondani, amiket más rendszerekből kölcsönözhetünk:

**1. variáció: Nyílt végű összetett próba**

Ld. GUMSHOE rendszer - Contest mechanika. Mindkét fél ugyanaz ellen a célszám ellen dob. Tehát mint a normál, komplex próbánál, a KM mond egy célszámot az első dobásra, és az azt követő dobások egy fokozattal könnyebbek. Viszont nem azt mondja a KM, hogy akkor még kettő másodlagos próbát kell dobni, hanem nyílt végű a másodlagos próbák száma. Az veszít, aki először elrontja. 

**2. variáció: Megnyert dobások száma**

Ld. FATE rendszer - Contest mechanika. Zárt végű a próbák száma, tehát a KM azt mondja, hogy akkor most 3 egymást követő próbadobásra van szüksége mindkét játékostól (de lehet 5, 7, 9 akármennyi, csak lehetőleg páratlan legyen). A játékosok egymás ellen dobnak, tehát nem fix a célszám. Minden ellendobásnál megjegyezzük (strigulázzuk), melyik játékos dobott nagyobbat, és a teljes próbatételt az nyeri, aki több ellendobást nyert meg.

<br />

---
## [Manőver Pont](https://github.com/kaktusztea/km100/blob/master/md/066_02_manover_pontok.md)

Utólag is bele lehessen tenni az Ellenpróbába, ha látszik, hogy nem sikerült, mint a narratív rendszerekben?

Ha igen, akkor lehessen tudni, hogy mennyivel nem lett meg? Tehát érdemes -e beletenni. Vagy legyen "vak" a játékos ilyenkor?

🟣 Freevo: én nem tenném lehetővé, hogy utólag is költeni lehessen. Viszont egy dolgot hadd tegyek hozzá: **ha nem lehet utólag is elkölteni, akkor viszont a Végrehajtás fázis ne előzze meg az Ellenpróba fázist. Mégpedig azért, mert épp az a lényeg, hogy a játékosnak előre kell, mindenféle előzetes tudás nélkül felmérnie, hogy érdemes-e belekenni a próbába pontokat. Ha előbb dobjuk ki a Végrehajtást, akkor ezzel "megúszhatja" a pontok költését.

🟢 Bálint: de lehet a Manőver legelején kérni, hogy mondja meg, tesz -e bele. Így maradhat a `V-E` sorrend.

<br />

---
## NJK Manőver Pont

[Részletek itt](ADR.njk.manover.pont)

<br />

---
## Fate point bevezetése

- Narratív erőforrás
- Esetleg Manőver Pont is ebbe olvadna bele? De ez nullázná a MP jól belőtt '0-4' skáláját! Szóval lehet, hogy mégis külön kéne. Viszont az még egy külön érték...
- Ha bevezetjük, akkor a [Szerencsés](https://github.com/kaktusztea/km100/blob/master/md/fortelyok.altalanos/szerencses.md) fortélyt törölnünk kell.

🟣 Freevo: korrekció: "fate" point, a rendszer nevéből. Én pont a manőver pont miatt nem vezetném be. A KM100 sztem a taktikai mivoltából fakadóan nem igényli azt, hogy narratív IS legyen. A FATE-ben ugye a narratív pontokkal a harcrendszer helyzeti előnyeit-hátrányait lehet szabad interpretációval lemodellezni. Azaz röviden: a FATE azt mondja, hogy nem kodifikálok minden létező szituációra szabályokat, helyzeti pluszokat-mínuszokat, hanem a km és a játékosok fantáziájára bízom, hogy milyen előnyökat-hátrányokat találnak ki, és csak az ehhez kapcsolódó pontrendszer-ökonómiát kodifikálom. Ezzel szemben a klasszikusabb, szimulációsabb RPG-k mindent részletesen kodifikálnak, és azt mondják, hogy ha olyan szituáció keletkezik, amire nincsenek szabályok, akkor arra ott a "GM fiat", azaz a KM hatásköre megmondani, mi a célszám/pluszmínusz/akármi. FONTOS: ezt nem úgy kell érteni, hogy a FATE rendszerében tetszőleges szituáció azt jelenti, hogy +2 pontot kapsz a dobásodra és slussz-passz, tök mindegy hogy alulról, hátulról, meglepetésből vagy hogyan támadtál. A FATE az "fiction-first" rendszer, és nem úgy kell kezelni, mint egy klasszikus RPG-t, ahol az a konfliktus célja, hogy 0 HP-ra üssük az ellenfelet, hanem az a cél, hogy érdekesen, filmszerűen oldjuk meg a jeleneteket, és a pontrendszer ennek gyakran félre is áll az útjából. Tudom, mi nem mindig így játszotuk :) de ez egy tanulási folyamat nekem is. 

Ha szeretnénk valamiféle narratív ízt vinni a km100-ba, akkor jól át kell gondolni, hogy mire terjedhet ki a hatásköre a narratív játékmechanikának. Én pl a harcrendszerbe egyáltalán nem engedném, hogy "beleszóljon", mert az nagyon tüchtig módon ki van találva, és van is benne mozgástér kreatívkodni a manőverekkel. De azt elképzelhetőnek tartom, hogy egyéb jellegű, tehát harcértékekre nem lefordítható jellegű deklarációkat tehessenek a játékosok. Ez alatt olyasmit értek, hogy mondjuk bevezetünk egy "kalandozópontot", TSZ-től függ, és arra jó, hogy a játékos azt mondhassa, hogy "mi van, ha ismerem ezt a fogadóst egy régi kalandból, ezért féláron adja nekem a szobát". Egy ilyen változat nem oltaná ki a manőverpontok jelentőségét, továbbá azt is lehet rá mondani, hogy a használata teljesen opcionális. Az asztalnak kell megállapodnia abban, hogy akarják-e használni a kampány során a "kalandozópontokat", vagy sem. 

Szerintem abból a szempontból jó lehet valamiféle narratív dolog, hogy ez jelképezheti azt, hogy Yneven a kalandozók tényleg különleges individuumok, akik a saját sorsuk kovácsai. Mivel ők nem vesznek részt a hagyományos értelmben vet lélekkörforgásban, kívül állnak az előre megírt sorson, ezért ők meg tudják változtatni a világ történelmének alakulását. Egy aprócska jelképe lehet ennek egy narratív pont. 

Ami még eszembe jutott, hogy esetleg a narratív pontok a hátterekhez kapcsolódhatnának, úgy mint a FATE-ben az aspektusok. Így az eddig főleg dekorációs jellegű (leíró, faji) hátterek valamiféle játékmechanikai potenciált kaphatnának. Ezt nem gondoltam át nagyon, de valami olyasmi lehetne, mint ahogy a FATE-ben az elköltött fate pontot meg kell magyarázni azzal, hogy melyik aspektust invokálod, úgy itt is lehetne az, hogy egy elkötött kalandozópont az egy hátteret "aktivál". Pl. törpe vagyok és éppen föld alatt vagyok, tehát megmondom, mennyi a pontos idő!

🟢 Bálint: ez nagyon tetszik!

<br />

---
## Képzettség vs Tulajdonság próbák, ellenpróbák

Almát a körtével. Hogy kezeljük az ilyen hibrid helyzeteket? Van egyáltalán ilyen?

🟣 Freevo: Milyen példák vannak erre? Nem lehet úgy kezelni, hogy "képzettség vs. képzetlenség" elleni próba? Azaz mindkét esetben ugyanarra a képzettségre kénytelen dobni mindkét játékos, csak az egyik játékos képzetlen, ezért az ellenfele +3-at kap? Még fizikai próbáknál is megkaphatná a +3-at, mert ha nincs meg a megfelelő technikája, akkor baszhatja. 

<br />

---
## [Összpontosítás](https://github.com/kaktusztea/km100/blob/master/md/kepzettsegek.primer.misztikus/osszpontositas.md) képzettség

Mire használjuk, hol?

Használatának generalizálása.

<br />

---
## Inventory rendszer

[Részletek itt](TODO.ISSUE.karakteralkotas#inventory-rendszer)

<br />

---
## Kalandozó képességek

[Részletek itt](TODO.ISSUE.karakteralkotas#kalandoz%C3%B3k-k%C3%BCl%C3%B6nleges-k%C3%A9pess%C3%A9gei)

<br />

---
## Harci fortélyok manőver unlock

[Részletek itt](TODO.ISSUE.harcrendszer#harci-fort%C3%A9lyok-man%C5%91ver-unlock)

<br />

---
## Status alignments

[Részletek itt](TODO.ISSUE.harcrendszer#status-alignments)

<br />

---
## Nyelvismeret hogy legyen?

[Részletek itt](ADR.nyelvismeret)

<br />

---
## [Akciók](https://github.com/kaktusztea/km100/blob/master/md/063_04_akcio_fogalma.md)

Hány Akciója van egy karakternek?

Fegyveresnek a fegyvertől függő támadás adja meg.

Varázslónak mi adja meg??

<br />

---
## Két új gyógyulós fortély

[Részletek itt](TODO.ISSUE.fortelyok#gy%C3%B3gyul%C3%B3s-fort%C3%A9lyok)

<br />

---
## Képzettségek felülvizsgálata

Jó -e így.

### Lopakodás/rejtőzés
- [képzettség](https://github.com/kaktusztea/km100/blob/master/md/kepzettsegek.primer.altalanos/lopakodas_rejtozes.md)
- [TODO](TODO.ISSUE.kepzettsegek#lopakod%C3%A1srejt%C5%91z%C3%A9s)

<br />

---
##  [Helyismeret](https://github.com/kaktusztea/km100/blob/master/md/fortelyok.kiemelt/helyismeret.md) Szabad fortély miket terjeszt ki?

Jelenleg 4 képzettséget. Kell -e több?

<br />

---
## "[Titkos szervezeti kultúra](https://github.com/kaktusztea/km100/blob/master/md/fortelyok.szabad/titkos_szervezeti_kultura.md)" Szabad Fortély
- Valami rendes név kéne neki
- Ezeket a képzettségeket terjeszti ki: Etikett, és még ... ??? Egy bandatagnak lehet ilyen, de Etikettje nem valószínű.

<br />

---
## Képzettség összhangok megmaradjanak?

A Szabad Fortélyokkal együtt lehet, hogy már túl komplex lenne a helyzet.

[link](TODO.ISSUE.kepzettsegek#k%C3%A9pzetts%C3%A9g-%C3%B6sszhangok-legyenek)

<br />

---
## [Képzettségpróba](https://github.com/kaktusztea/km100/blob/master/md/036_kepzettsegproba.md)

21 fölé is tenni próbát??

Általában legyen 21 felett próba?

Ez az AuraErő számításnál bejátszik (Aurafejlesztés képzettségpróba).

Méregkeverésnél is van 30-ig.

FONTOS: EZT NAGYON fontoljuk meg. Az elv a Nehézségek belövésénél ez volt: 15(max képzettség) +5 (alap max Tulajdonság) értékekkel rendelkező karakter 1-es k10 dobással, tehát BIZTOS TUDÁSBÓL pont meg tudja csinálni a legdurvább próbát. ha e fölé megyünk, az boríthatja ezt a belőtt skálát.

Ha fölé megyünk hogy tekintsünk azokra a Nehézségekre ha a 21 a legendás, szinte lehetetlen szint. Nincs hova fokozni.

<br />

---
## [Kultúrkör](https://github.com/kaktusztea/km100/blob/master/md/hatterek.kiemelt/kulturkor.md)

[Kultúrkörök lehetséges listája](https://github.com/kaktusztea/km100/blob/master/md/hatterek.kiemelt/kulturkor.md#kult%C3%BArk%C3%B6r-lista-draft): Kidolgozni/befejezni

A [Történelemismeret képzettség](https://github.com/kaktusztea/km100/blob/master/md/kepzettsegek.tudomanyos/tortenelemismeret.md) alól átmásoltam a [Kultúrkör lista](https://github.com/kaktusztea/km100/blob/master/md/hatterek.kiemelt/kulturkor.md#kult%C3%BArk%C3%B6r-lista-draft) alá a régiókat. Azokat szinkronba hozni a Kultúrkörökkel⭕ Mindkét helyen átírni, ha megvan.

<br />

---
## [Lándzsa, Lovas kopják harcértékei](https://github.com/kaktusztea/km100/blob/master/md/060_16_fegyverek.md#lovas-fegyverek-harc%C3%A9rt%C3%A9kei)

→ [Fegyverek](https://github.com/kaktusztea/km100/blob/master/md/067_fegyverek.md)\
→ [Lovas harc éles anyag](https://github.com/kaktusztea/km100/blob/master/md/066_harc_lohartol.md)\
→ [Lovas harc kidolgozandók](STUDY.lovasharc)

- Lándzsa (spear)
- Lovas kopják (lance)
  - 2 fajta kopja legyen: sima, nehézlovas
  - általában eltört/beletört találatkor

<br />

---
## [Pajzsok, pajzshasználat](STUDY.pajzsok.pajzshasznalat)

Maradék hiányzó részt kidolgozni.

<br />

---
## [Méregrendszer](https://github.com/kaktusztea/km100/blob/master/md/140_meregrendszer.md)

[Nyitott problémák - TODO/ISSUE](TODO.ISSUE.meregrendszer)

<br />

---
## Ősi nyelv ismerete képzettség

→ [STUDY oldal](STUDY.osi.nyelv.ismerete) (**M**)

Eléggé összefolyik most a "Tradíció - ősi faj" (pl. [Dzsenn](https://github.com/kaktusztea/km100/blob/master/md/053_02_dzsenn_tradicio.md)) és az "Ősi nyelv ismerete". Ezt tisztázni.

A "Faj - Dzsenn" Tradíció automatice ad varázslás Tradíciót...?? Miért?

→ [Elemi sík nyelve fortély](https://github.com/kaktusztea/km100/blob/master/md/fortelyok.misztikus/elemi_sik_nyelve.md) vs Ősi nyelv ismerete??

<br />

---
## Zuhanás, megégés, zúzódásból adódó sebesülések

Ez is `k20+X`. Kéne pár irányelv. Bővebben: [link](TODO.ISSUE.harcrendszer#nem-harci-sebz%C5%91d%C3%A9sek)

<br />

---
## Varázslók Mágikus Akarata

Varázslók is Tradícióra dobjanak AuraErő próbát, mint a Papok, ne Aurafejlesztésre.

🟡 Márk szerint ne, maradjon az Af.

<br />

---
## [Arkánumok](https://github.com/kaktusztea/km100/blob/master/md/096_magikus_szferak_arkanumok.md) vs [Tradíciók](https://github.com/kaktusztea/km100/blob/master/md/050_tradiciok.md)

Arkánumokat felbontani halmazokra. VAGY: összevonni formulákat egybe.

Az egyes halmazokra/formulákra táblázat: melyik mágia tradíció milyen Erősség/Komplexitás módosítóval tudja használni.

<br />

---
## Varázslás utáni kimerülés - Rizikó varázslatoknál

→ [link](STUDY.magia.alapszabalyok#var%C3%A1zsl%C3%A1s-ut%C3%A1ni-kimer%C3%BCl%C3%A9s---rizik%C3%B3-var%C3%A1zslatn%C3%A1l)

<br />

---
## Segítés és csapatmunka - ráér megbeszélni sok idő múlva

- Hogyan dobjunk, ha egy karakter besegít egy másiknak?
- Hogyan működjön, ha a csapat valamit közösen csinál? Pl. "group stealth"
- TODO: Nézni kell rá példákat más játékokból

🟢 Bálint: legalacsonyabb Lopakodásra dobunk (a partiból).

🟣 Freevo: szerintem itt három dolog keveredik és ez nagyon fontos. A segítés más, mint a csapatmunka, és más, mint a "csoportos próbatétel". Én nem kezelném egyben ezt a három dolgot, mert nagyon más vonzataik vannak.

- segítés: egy karakter, aki ért valamihez, segít egy másik karakternek, aki szintén ért az adott dologhoz
- csapatmunka (pl. építeni egy hatalmas csapdát, amihez kell mechanika, ácsolás, kovácsolás, tervezés, koordináció): egy komplex feladatot többen egyszerre végeztek el, felosztva azt részfeladatokra
- csoportos próbatétel (pl csoportos lopakodás): egymás megsegítése nélkül (vagy egymást csak korlátozottan segítve) mindannyiótoknak meg teljesíteni kell egy feladatot

Ezt a hármat sztem három különböző módon kell modellezni.

<br />

#### ⚜️ CASE-1: Ne basszuk el

Pl. csoportos Lopakodás.

**MODELL-A** (Dávid)

A legalacsonyabb értékekkel rendelkező dobjon.

**MODELL-B (Bálint)**

A legalacsonyabb értékekkel rendelkező dobjon **összetett próbát**:

- `1.dobás`: `X` nehézség
- `2-3-4 dobás`: `X-1` Nehézség
  - hogy hányszor kell pluszban dobni 1-el alacsonyabb Nehézségre, az arányos azzal, hogy mennyire sokan vannak a csoportban.
  - NEM 1:1 növekedés, hanem 3 főnél: +1 dobás, 6 főnél: +2, ...

<br />

#### ⚜️ CASE-2: Sikerüljön valaminek a megcsinálása, elkészítése

A legmagasabb értékekkel rendelkező dobjon és a segítség miatt csökken a végrehajtás ideje.
Pl. Térkép készítés.
