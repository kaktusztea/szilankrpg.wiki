v26.34 - "[changelog](changelog)"

![](https://raw.githubusercontent.com/kaktusztea/szilankrpg/master/md/images/github.logo.small.png) [Commit diff](https://github.com/kaktusztea/szilankrpg/compare/26.32..26.34)

## [Szilánk webapp](https://kaktusztea.github.io/szilankrpg/)

### Próbadobások (új rendszer)

- Képzettségpróba dobás - A Játék módban képzettségekre kattintva dobhatsz próbát (k10). Tartalmazza:
  - Összetett próba (több képzettség egyben)
  - Vállalás (célszám emelése bónuszért)
  - Ellenpróba
  - Képzettség-helyettesítés (más képzettséggel helyettesíthetsz)
  - Kiemelt siker / kiemelt kudarc megjelenítése
  - Biztos tudás kezelése (ha a karakter szintje eléri, nem kell dobni)
  - Manuális dobás lehetőség (saját kockát használhatsz)

- Tulajdonságpróba dobás - Tulajdonságokra kattintva dobhatsz próbát (k6), Extrák menüvel
- Reset gomb mindkét próba ablakban

### Harci dobások

- Támadó dobás popup - Automatikusan számolt bónuszokkal (fortélyok, taktikák, helyzetek), manuális dobás
  lehetőséggel, reset gombbal
- Sebzésdobás popup - SP lebontás részletezve, statikus bónusz megjelenítés, másodlagos sebzés opció, újradobás gomb
- CÉ (Célzó) dobás - Távharc fülön célzó dobás (Előny/Hátrány kockákkal), találat után automatikus SP dobás
- Manőver dobás - Manőver Pont felhasználás és dobás megvalósítva (aktív és passzív oldalról)
- Átütés megjelenítése - Támadó dobás eredményénél látható az átütés értéke

### Harci funkciók

- Harc fül átrendezve - Jobb áttekinthetőség
- SFÉ infó popup - Páncél részletek megtekinthetők kattintásra
- Harckeret lebontás infó - Megmutatja miből áll össze a támadások száma
- Skálázható taktikák - Támadó, Védő, Kezdeményező, Támadás erőből taktikák fokozatosan erősödnek (max 3 fok,
  Harcmodor szinttől akár 6-ig)
- Taktika-kötött fortélyok megjelenítése - A taktikákhoz kapcsolódó fortélyok láthatók
- Harci helyzetek CÉ módosítókkal - Negatív harci helyzetek (pl. Lövés reflexből) célzóértéket is befolyásolnak
- Lövéskitérés: Mágiatáv - Mágikus távfegyverekre is működik a kitérés

### Karakter kezelés

- Karakter verziók (checkpoint) - Elmentheted a karaktered aktuális állapotát, később visszatöltheted
- Jegyzet + Napló + Verziók összevonva - Egy közös overlay-be került a három funkció
- Előtörténet mező - Becenév, vallás, életkor és biográfiai szöveg rögzíthető
- Egyedi Szabad fortély - Saját szabad fortélyt vehetsz fel, kiterjesztés választható

### Szilánk menü

- Segédlet PDF - Közvetlenül elérhető a Szilánk menüből
- Linkek és segédlet - Szabályrendszer link és gyors-elérés a menüből

### Egyéb

- Játék/Szerkesztő mód gomb villantás (figyelemfelhívás váltáskor)
- Kiemelt harci fortélyok szinkronban a Harcértékek füllel
- Misztikus Tradíció picker javítva

<br />

---
## [Szabályrendszer](https://github.com/kaktusztea/szilankrpg/blob/master/md/szabalyrendszer.md)

### Harci taktikák

- Skálázható taktikák bevezetése: A Támadó, Védő, Kezdeményező és Támadás erőből taktikák egységesen max 3 fokig
skálázódnak. Harcmodor képzettség magasabb szintjein (6., 9., 12. szint) a felső korlát +4, +5, +6-ra nőhet.
- Kezdeményező taktika: Max 3 fokra szűkítve (KÉ:+1..+3, VÉ:-1..-3), és a sikeres visszatámadás bónusza TÉ:+3-ra nőtt
(volt TÉ:+2).
- Védő taktika: Max 3 fokra szűkítve (VÉ:+1..+3, TÉ:-2..-6), korábbi 4. fok eltávolítva.

### Harci helyzetek

- Negatív helyzetek CÉ módosítóval: Csúszós talaj, Elvesztett egyensúly, Gyengébb kéz, Ég a ruha, Lángol a ruha: a Hátrány immár TÉ/CÉ dobásra egyaránt vonatkozik (korábban csak TÉ-re).
- Lövés reflexből → Hátrány modell: A korábbi fix CÉ:-7 levonás helyett Hátrány-1 CÉ dobásra. A „Lövés reflexből
fejlesztése" fortély bónusza, hogy a fenti hátrány teljesen megszűnik.
- Harci helyzetek kizárásainak bővítése: Meglepetés/Hátbatámadás: kizárja Belharci helyzet, Elvesztett egyensúly, Harci szekér is. Részleges fedezék: kizárja Belharci helyzet.

### Manőverek

- Max 1 manőver/kör: Körönként maximum 1 db manőver alkalmazható (új szabály).

### Fortélyok

- "Támadás erőből" fortély törölve
- Lövés hatásról: Követelményei egyszerűsödtek
- Színjátszás: Nyelvismeret (Udvari) követelmény eltávolítva.
- Hangutánzás: Mindkét fok leírása pontosítva: állatok hangjának utánzása is benne foglaltatik (nem csak emberi hang).
- Helyismeret: Terület definíció pontosítva: falvaknál egy uradalom, város/városállam, nagyvárosnak egy kerülete
(korábban: „városnyi terület").

### Sebesülés

- S kategória kezdete egyértelműsítve - Az adott S kategória akkor "kezdődik meg", amikor az első rubrikát bejelöljük benne.

### Képzettségpróba

- Összetett próba „Lépcsőzetes Célszámok" módszere törölve (egyszerűsítés)

### Leíró hátterek

- Új hátterek: "Identitáskrízis", "Hitehagyott"
