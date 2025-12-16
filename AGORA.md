# Agóra

🟡Márk 🟣Freevo 🔵Miki 🔴Attila ⚫Dávid 🟢Bálint

## [Kocsihajtás fortély](https://github.com/kaktusztea/szilankrpg/blob/master/md/fortelyok.altalanos/kocsihajtas.md)

Hackathon:
- `1.fok`: `TÉ/VÉ: +4`, Lovasszekér, ökrösszekér, postakocsi elvezetése
    - Lovaglás/Léglovaglás - `3.szint`
- `2.fok`: `TÉ/VÉ: +8`, Harci szekerek, nagy fogatok kezelése
    - Lovaglás/Léglovaglás - `6.szint`
- `3.fok`: `TÉ/VÉ: +12`, Harci szekerek, nagy fogatok kezelése
    - Lovaglás/Léglovaglás - `9.szint`

<br />

---
## Fortélyoknak ne legyenek Tulajdonság követelményei

Hackathon:
- Márk szerint NE legyenek
- Bálint: meggyőzött
- Freevo: OK

TODO: minden fortélynál törölni a Tulajdonság követelményeket.

---
## Követelmény

"🔒 **Követelmény**" helyett csak: "🔒"

<br />

---
## Térkép olvasása

Erre jutottunk: [Lexikum](https://github.com/kaktusztea/szilankrpg/blob/master/md/kepzettsegek.szekunder/lexikum.md) képzettséggel lehet **olvasni** a térképet.

Kérdés: Kell -e hozzá a [Térképészet Szabad Fortély](https://github.com/kaktusztea/szilankrpg/blob/master/md/fortelyok.szabad/terkepeszet.md) (kiterjesztésként), vagy olvasásra elég simán a képzettség?

✅ IGEN. A bonyolultabb téréképeknél. Az egyszerűbbnél is kell, de annyira alacsony a célszám, hogy nem is kell dobni.

<br />

---
## Nyílpuska újratöltés ideje; harc nyílpuskával

`1.` Tisztázni a tám/kört

Most van extra magas Sebesség értéke a lőfegyvereknek: lásd [Lövész lőfegyverek](https://github.com/kaktusztea/szilankrpg/blob/master/md/068_08_lofegyverek.md#l%C3%B6v%C3%A9sz-l%C5%91fegyverek)

Ha lőtt, utána a köv. körben újra lőhet `1`-et? Ha eléri a Sebesség értéket, már többször is?

<br />

`2.` [Gyors újratöltés fortély](https://github.com/kaktusztea/szilankrpg/blob/master/md/fortelyok.tavharc/gyors_ujratoltes.md): itt ellentmondásos a bónusz leírása, mert azt írja, hogy
- Alapeset: "Kézi- vagy Könnyű nyílpuskával körönként maximum egyszer lehet támadni."
- `1.fok`
  - Kézi- vagy Könnyű nyílpuskád **Sebesség** értéket kap, melynek nagysága `8`.
  - Így lehetséges lesz nyílpuskával egy körben többször is támadni, de legfeljebb `3x`.

<br />

`3.` Alábbi Harci szituáció tisztázása
- lövök egyet a nyílpuskával
- eldobom, kardot rántok és harcolok
- ilyenkor ez hogy menjen? (támadások száma, támadási sorrend)

Bálint: szerintem az lenne a cél, hogy körönként mindenképp max `1x` lehessen lőni nyílpuskával és csak az újratöltéssel lehet foglalkozni a lövésen kívül. Ekkor "Mozgás - lecövekelt" Hatás éri (erre kéne külön Státusz is, nem? A Hatásokat nem osztjuk, csak Státuszokat).

✅ Minden 2. körben tudsz lőni. Ha van Gyors újratöltés, akkor
- körönként 1x tud lőni már
- nem kap Sebesség értéket
- Követelmény: Lövészet: `8.szint`

✅ Gyors újratöltést fortélyt átírni a fentiek szerint

<br />

---
## [Területlövés](https://github.com/kaktusztea/szilankrpg/blob/master/md/077_teruletloves.md) review

Új képlet.

<br />

---
## Belharcos manőverek

[Ellenpróba módosítói Belharcos Manőverek esetén](https://github.com/kaktusztea/szilankrpg/blob/master/md/066_06_belharcos_manoverek.md#ellenpr%C3%B3ba-m%C3%B3dos%C3%ADt%C3%B3i-belharcos-man%C5%91verek-eset%C3%A9n): legyen bónusz a fortély fokai után?

Ha igen, akkor emeljünk a Manőverek Nehézség célszámain?

✅  Emeljünk a Nehézségeket: 2-vel

Ha már `1` méret kategória van két karakter között, akkor a kisebb már nem tud Belhatcos manővereket alkalmazni  nagyobbon.

#### ✅ Méretek

- 065_01_07_lenyek.md
- Jellemzően fajokat osztályozunk méret kategóriákba. Legyen "Kicsi" is.
- "Kicsi": Gnóm, Goblin, Kineta
- Normál méret: ember, khál,

<br />

---
### ✅ Új játszható faj: Kineta

Lásd M.

---
## Fortély review, táp-kategóriák ( [Proton Sheets táblázat](https://drive.proton.me/urls/ZS995K1VSC#MJzSvg1wxz3k) )

Már csak a Harci fortélyok vannak hátra.

<br />

---
## Képzettség review (  [Proton Sheets táblázat](https://drive.proton.me/urls/PG22KJBNG4#fRaotOA3jfKc) )

Képzettségeket közösen végigellenőrizni. Következő: [Észlelés](https://github.com/kaktusztea/km100/blob/master/md/kepzettsegek.primer.altalanos/eszleles.md)

Daráló
- `1. fok`:
    - `1db` támadásra `-3`, a többi marad `-4`
    - Köv: Mf 2
    - Kétkezes harcban csak akkor tudod használni, de csak ha mindkét fegyverre megvan az Mf-2
- `2.fok"
    - Köv: Mf 3
    - minden plusz támadásra `-3`
    - Kétkezes harcban csak akkor tudod használni, de csak ha mindkét fegyverre megvan az Mf-3. Ha nincs, akkor csak az alacsonyabb fok érvényesül

<br />

---
## Faj képességek modellezése

### → [Faj képességek ADR dokumentum](ADR.faj.kepessegek.modellezese)

### → [Faj-Hátterek](https://github.com/kaktusztea/szilankrpg/blob/master/md/021_faj_hatterek.md#faj-h%C3%A1tterek) főfejezet

### → [Faj-misztérium képzettségek](https://github.com/kaktusztea/szilankrpg/blob/master/md/030_01_kepzettseglista.md#faj-miszt%C3%A9riumok-%F0%9F%85%BF%EF%B8%8F) főfejezet

<br />

---
## [Harci taktikák](https://github.com/kaktusztea/szilankrpg/blob/master/md/065_02_harci_taktikak.md)

A leírásukban megadott kombinálási engedélyek/tiltások jók így?

<br />

---
## Fegyverek harcértékei ( [Proton Sheets táblázat](https://drive.proton.me/urls/TZZ6S0HQ90#FZRMdEkpkxw4) )

Átnézni őket.