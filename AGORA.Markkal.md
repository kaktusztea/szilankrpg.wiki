# AGÓRA Márkkal

## 0️⃣ Táp-kategóriákba sorolni minden ismeretet

- [Fortélyok táp-kategóriái - rendszer](ADR.fortelyok.tap.kategoriai)
- [Fortélyok táp-kategóriái - táblázat](ADR.fortelyok.tap.kategoriai.tablazat)

__
- Legyen inkább csak `4` fokú a táposság-skála? Adaptálni a táblázatot.
- A 4 fokú fortélyokat 3 fokúvá alakítani. A `4.fokot` spéci bónuszba lehetne áttenni.
  - "Harcos elme" az egyetlen `4 fokú`!
- Az `1.` táposság szint a Szabad Fortélyok jellemzője legyen
- A `2.`  táposság szint a normál fortélyok `1.foka`
- A `3.`  táposság szint a normál fortélyok `2.foka`
- A `4.`  táposság szint a normál fortélyok `3.foka`
- Képzettségekkel is össze kéne tudni vetni a fortély fokokat?

<br />

---
## 1️⃣ Gyors kezdeményezés (harci fortély) felülvizsgálata

[Bővebben itt](ADR.gyors.kezdemenyezes.fortely.md)

<br />

---
## 2️⃣ Feketemágia hatása Edzettségre
- Max felső limit Edzettségre? Ez egyszerű
- próbáljunk ne kivételszabályt csinálni

<br />

---
## 3️⃣ Tradíciók jellemzői

[link](STUDY.tradiciok.jellemzoi)

<br />

---
## 4️⃣ Tradíció szintekhez kötött kötelező, aztán elhagyható

- komponensek
- rítus
- beleélés

Tradíció szint ÉS Összpontosítás szintnek is??
Vagy csak Tradíció?
Lehet, hogy ez számokban külön nem jelenne meg, csak lore-ban.

Pl. Varázskeret 18-tól már nem kellenek komponensek?

Ez mondjuk jó motiváció, hogy a Tradíció szintet növeljük (növeli a Varázskeretet).

Nem jó, ha nagy bónuszokat adunk feljebb. Mert akkor nagyobb hatalmú varázslatokat tud ÉS többet, gyorsabban.

<br />

---
## 5️⃣ [Varázskeret](https://github.com/kaktusztea/km100/blob/master/md/063_07_tamadasok_szama_varazslaskor.md)

## ⚜️ 1. megbeszélés

Kör elején megkérdezni h "akar valaki" varázsolni?
- ha igen, akkor 
- amíg sorra nem kerül, addig mások láthatják a varázslat mellékhatását
- ha pl. utolsó a varázsló, addig el tudnak mozogni (5+gyorsaság) m távolságnyit
  - 🔺 ez jó
  - Pl. Kitörés így könnyebben elkerülhető. Könnyebb kitérés/elfutás

At-Will
- az 1. a körben hiába lóg át, akkor is rögtön létrejön
- a 2. varázslat nem mehet át a köv körbe, nem lehet 2-nak naggyal trükközni
- ha átlóg akkor is resetelődik a Varázskeret


## ⚜️ 2. megbeszélésre
- Mi lenne, ha max akkora varázslatot lehetne harcban ellőni, ami belefér a Varázskeretbe
- Át lehetne pakolni Aurafejlesztés képzettség pontokból Varázskeretbe. 1:1 ? 🔺B: ezt ne🔺

Most a max Varázskeret: 51 (21 + 15 + 15)


### Erős varázslat ellövésének módjai
1. nagyobb erősség
2. bevállalok +1 varázslási időt: +X Erősség

Ne legyen bonyolult és sok számolás.

<br />

---
## 6️⃣ Arkánum képzettségpróba

- Lehet h nem egy db Tulajdonsággal kéne dobni?? Vagy egyáltalán elhagyni a Tulajdonságot?
- Lehet, hogy az Erősség és Komplexitás közül a magasabbra kelljen csak próbát dobni?

<br />

---
## 7️⃣ Mágia Komplexitás ÉS Erősség dobálás

Ha biztos tudásból van, akkor nem is kell dobni.

Meghagyjuk így h mindkettőre kell dobni, ha bármelyik szempontból Rizikó varázslat?

Valami összevonós gyorsítás lehet h kéne. Összeadni őket...? De akkor elvész a szuper nehéz, kis energiaigényű varázslat bája.

<br />

---
## 8️⃣ Orvoslás == Gyógyítás Arkánum

Orvoslás képzettség  === Gyógyítás Arkánum  (nem kell tradíció hozzá)

Ugyanaz, ami most az Orvoslás, csak besoroljuk a szférák alá.

A Pap viszont az Életerő szférát veszi fel. Papi gyógyítás, ami sokkal hatékonyabb.

<br />

---
## 9️⃣ Tradíciók egymás mellett

- Papi tradíció mellé fel lehet venni Mágiatradíciót, de az Arkánumokat külön újra fel kell venni.
- Mágiatradícióból 1-et vehetsz fel (?)

<br />

---
## 🔟 Max HM

[ADR: HM](https://github.com/kaktusztea/km100/wiki/ADR.HM)

Aktuális: `MODELL-D`

Márknak van még egy `MODELL-E` javaslata.

<br />

---
## 1️⃣1️⃣ Mentálfonál kialakítása fortély

A mentálfonál a telepátiához szükséges, ha nincs látótávolságban a másik fél. Természetesen mind a két félnek fel kell vennie

🟢 Bálint: több fokú legyen
- `1. fok`: nagyon jól ismert másik fél kell, akivel már volt telepátia kapcsolat
- `2. fok`: tucatszor látott személy, akivel már volt telepátia kapcsolat
- `3. fok`: egyszer látott személy, akivel már volt telepátia kapcsolat

<br />

---
## 1️⃣2️⃣ Varázslók hatótávja

`Aurafejlesztés képzettség x3 méter`

- minden nem-pap
- ezen kívül nem tudsz varázsolni
- ezen belül nincs Mágia Akarata csökkenés (kinyúlsz az Aurával, de nem csökken az értéke)
- Gömbben kiterjesztett Aura: csökken az AuraErő ennyivel: (sugár `x3`) vagy `x2`?
- Sötétben Aura kinyúlás, másik Aura keresgélése: Észlelés próba
  - Misztikus fortély: messzebbre tudsz kinyúlni
    (szorzót növelje, vagy adjon fixen +métert??)

<br />

---
## 9️⃣9️⃣Vegyes kis kérdések

Sogron tüze melyik szféra? Anyag vagy Jelenségek?