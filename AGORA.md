# Agóra

🟡Márk 🟣Freevo 🔵Miki 🔴Attila ⚫Dávid 🟢Bálint

<br />

## [Harci taktikák](https://github.com/kaktusztea/szilankrpg/blob/master/md/065_02_harci_taktikak.md)

A leírásukban megadott kombinálási engedélyek/tiltások jók így?

<br />

---
## [Plusz támadás taktika](https://github.com/kaktusztea/szilankrpg/blob/master/md/065_02_harci_taktikak.md#plusz-t%C3%A1mad%C3%A1s-taktika) + [Forgószél támadás manőver](https://github.com/kaktusztea/szilankrpg/blob/master/md/066_05_altalanos_manoverek.md#forg%C3%B3sz%C3%A9l-t%C3%A1mad%C3%A1s)

Együtt alkalmazható legyen? Elvileg igen, hiszen minden Manőver `1 db` támadást használ fel.

[Forgószél támadás manőver](https://github.com/kaktusztea/szilankrpg/blob/master/md/066_05_altalanos_manoverek.md#forg%C3%B3sz%C3%A9l-t%C3%A1mad%C3%A1s) megkötései jelenleg:
- VÉ csökkentés: az így végrehajtott támadások **NEM** okoznak `VÉ` csökkentést.
- Körönként maximum `1x` alkalmazható

<br />

---
## Primer és Szekunder "között" lakó képzettségek

🟡Márk: ezekre nem éri meg "rendes" KP-t költeni. Legyen KP, Szekunder KP, Szabad Fortélyok mellé még
- Összpontosítás
- Akrobatika
- Észlelés
- Nyomozás

🟢Bálint: nem így látom, ez "kill-only" gondolkodás. Egy kaland messze nem csak harcból áll.

<br />

---
## 🟢Bálint: Plusz támadás TÉ levonás kezelése

```
Aktuális

1. támadás: Max TÉ értékkel

Minden további: Max TÉ:-4 fix
  értékkel megy (nem kumulatív)
```

```
Ötlet

Ha legalább 2 támadásod van:
TÉ:-3 minden támadásra (1. támadásra is)
```

#### Mit érint?

**Sűrű taktika**
- Egy támadás beáldozásával egy másik (büntetett) támadást alap TÉ-vel dobjunk.
- Ha minden támadás `-Y`, akkor a sűrítés csak `+Y TÉ` nyereséget hoz a jelenlegi `+4` helyett.
🔵Agóra: szűnjön meg a Sűrű taktika

**Daráló fortély**
- `1.fok`: Több támadás módosító: `-(Y-1)`
- `2.fok`: Több támadás módosító: `-(Y-2)`
🔵Agóra: szűnjön meg a Daráló fortély


🟡Márk-modell: 2 támadástól: annyi TÉ levonás minden támadásnál, amennyi a max tám/kör.

- Pl. 4 tám/kör: TÉ:-4
- Vagy 1-et támadsz max TÉ-vel, vagy többet max levonással.

🔵Agóra: megrajzolni a függvényeket összehasonlításként.

🔵Agóra: TÉ:-3

🔵Agóra: 1 támadás taktika: csak 1-et támadsz, de azt eredeti TÉ-vel, tehát TÉ:+3
- Karakterlakotóban látszódjon, hogy a 2+ támadástól kezdve már a levont TÉ érték van a rubrikában. Hint a TÉ oszlopon.

<br />

---
## [Fegyvergenerátor](STUDY.fegyvergenerator)

Kidolgozni

<br />

---
### Páncél SFÉ

| Vért kategória | Fizikai SFÉ | Energia SFÉ | Típus (Bónuszokhoz)     |
| -------------- | :---------: | :---------: | ----------------------- |
| Posztó / Bunda |      4      |      4      | Lánc alatti, Bőr alatti |
| Fegyverkabát   |      6      |      8      | Lánc alatti, Bőr alatti |
| Bőrpáncél      |      8      |     14      | Lánc alatti             |
| Lánc / Sodrony |     10      |     10      | Fém, lánc               |
| Pikkelyvért    |     15      |     10      | Fém, merev              |
| Lemezpáncél    |     20      |      8      | Fém, merev              |

## [Természetes páncél](https://github.com/kaktusztea/szilankrpg/blob/master/md/fortelyok.harci/termeszetes_pancel.md) fortély

SFÉ értékek beálítása.

| Vért kategória  | Fizikai SFÉ | Energia SFÉ | Típus (Bónuszokhoz)     |
| --------------- | :---------: | :---------: | ----------------------- |
| Természetes I   |     ⭕2      |      ⭕      | Lánc alatti, Bőr alatti |
| Természetes II  |     ⭕6      |      ⭕      | Lánc alatti, Bőr alatti |
| Természetes III |     ⭕9      |      ⭕      | Lánc alatti             |

<br />

---
## 🟢Bálint: Vértek hatása [Felszerelésre](https://github.com/kaktusztea/szilankrpg/blob/master/md/010_03_06_felszereles.md)

🔵Agóra: ezt még kidolgozni közösen.

```
1 pont: Könnyűvért 50%+ fedésben
2 pont: Merevvért 50%+ fedésben
```

🟡Márk: 2 db bünti kategória, amik kalandozás közben jönnek elő.

Teljes vért, Nagy pajzs: cipeléséhez segédló, kíséret, esetleg szekér kell. Ezek nélkül (ha folyton rajtad van) rohadt kimerítő. Hatása:

```
Státusz: Fizikai (2)
+ 1/4 távot tudsz megtenni naponta.
  Ez hátráltatja a csapatot.
+ lovat is csesztetik a nagy tárgyak, macera a karbantartás.
  Alacsony MGT szupervértekre IS vonatkozik!
```

Félvért, közepes pajzs, stb. cipelni. Kíséret nélkül:
```
Státusz: Fizikai (1)
+ 1/2 távot tudsz megtenni naponta
  Ez hátráltatja a csapatot.
```

Mágikus könnyítések magasabb szinteken: mágikus pajzs, ami harcon kívül át tud alakulni valami apró tárggyá.

<br />

---
## 🟡Márk: [Fajok, lények ÉP kategóriái, tartományok](ADR.faj.kepessegek.modellezese#fajok-l%C3%A9nyek-%C3%A9p-kateg%C3%B3ri%C3%A1i-tartom%C3%A1nyok)

- Kidolgozni, majd integrálni a rendszerbe.
- [Nagy méretű lény](https://github.com/kaktusztea/szilankrpg/blob/master/md/fortelyok.kiemelt/nagy_meretu_leny.md) fortély
  - primer fortély legyen?
  - Adjon `VÉ` csökkentés extrát is? 🟢Bálint: `+1 VÉ csökkentés / fok`
- Legyen **Fajgenerátor**!

<br />

---
## Keresés: "mennyi időt szánsz rá?"

[Nyomok, nyomkövetés városban](https://github.com/kaktusztea/szilankrpg/blob/master/md/szituaciok/nyomok_nyomkovetes_varos.md)

```
Célszám módosítók

→ kapkodós +3
→ 5 perc    0 (default)
→ fél óra  -3
```

🔵Agóra: áttérünk az Hátrány/Előny modellre.

<br />

---
## 🟡Márk: [Kétkezesség](https://github.com/kaktusztea/szilankrpg/blob/master/md/fortelyok.harci/ketkezesseg.md) adjon még más bónuszt is @🟣Freevo

Adjon `+1 KÉ` bónuszt is fixen.

🟢Bálint: Mindig vagy csak Kétkezes harcban? Amúgy ez megint a bónuszok halmozása. Nem hiszem, hogy ez kéne.

🔵Agóra: Még nem eldöntött.

<br />

---
## Legyen VÉ levonás a Lovas roham taktikánál is, mint a sima Roham taktikánál?

Jelenleg nincs.

🟢Bálint: szerintem nem kell, maga a lovas roham akkor elrettentő támadó kapacitást ad, ami miatt nem tartom szükségesnek a `VÉ` levonást.

Döntés kihat erre: [Lovas, léglovas akasztása](https://github.com/kaktusztea/szilankrpg/blob/master/md/067_04_lovas_manoverek.md#%EF%B8%8F-lovas-l%C3%A9glovas-akaszt%C3%A1sa) Manőver
- ha lesz VÉ levonás (újra) rohamozó oldalon, akkor visszatenni ezt a szövegrészletet
- "Megelőző támadásodnál támadódat a [Lovas roham](https://github.com/kaktusztea/szilankrpg/blob/master/md/067_03_lovas_harci_taktikak.md#lovas-roham--l%C3%A9glovas-roham) / [Lovas támadás galoppból](https://github.com/kaktusztea/szilankrpg/blob/master/md/067_03_lovas_harci_taktikak.md#lovas-t%C3%A1mad%C3%A1s-galoppb%C3%B3l) és egyéb harci taktikákból adódó `VÉ` levonások természetesen sújtják, így extrém veszélyes egy ilyen pikába hátassal belefutni."

🔵Agóra: OK, ne legyen VÉ levonás.

<br />

---
## Kiemelt fortély KP bónuszai

Vannak, amik **adnak** első TSz alkalmával bónusz `KP`-t:

[Analfabéta](https://github.com/kaktusztea/szilankrpg/blob/master/md/fortelyok.kiemelt/analfabeta.md),  [Apró méretű lény](https://github.com/kaktusztea/szilankrpg/blob/master/md/fortelyok.kiemelt/apro_meretu_leny.md), [Süketség](https://github.com/kaktusztea/szilankrpg/blob/master/md/fortelyok.kiemelt/suketseg.md), [Tartós sérültség](https://github.com/kaktusztea/szilankrpg/blob/master/md/fortelyok.kiemelt/tartos_serultseg.md), [Vakság](https://github.com/kaktusztea/szilankrpg/blob/master/md/fortelyok.kiemelt/vaksag.md)

Az így kapott KP-k primer ismeretekre is fordíthatóak legyenek?

🔵Agóra: Primer KP-t kapsz. Ha megszűnik a hátrány, akkor vissza kell adnod a KP-t.

<br />

---
## [Harci fortélyok](https://github.com/kaktusztea/szilankrpg/blob/master/md/044_harci_fortelyok.md) követelményei @🟣Freevo

Más fortélyoknak eltöröltük a követelményeit, de ezek nem kihúzhatóak. Gáz lenne, ha rögtön fel lehetne venni magasabb szinteken. Mi legyen?

🔵Agóra után (Márk, Bálint):
- Harci fortélyoknak CSAK Harcmodor követelmény-szintjei legyenek.
- Fegyveres harcmodorok közül ha **bármelyik** eléri a követelmény szintjét, akkor felvehető és használható általánosan.
- ⭕Na de melyik...? Ha bármelyik megvan, már felveheti? És utána bármelyikkel használhatja? És ha nem, akkor nyilván kell(ene) tartani, hogy melyikkel tudja használni és melyikkel nem.

🟡Márk:
- Legyenek Mesterfegyver fortélyok - a harci fortély alkategóriájaként
- Ezeknek Mf követelménye legyen - fegyver specifikusak

#### Mf kapcsolódó fortélyok

- Daráló (Mf 2. fok)
- Lövés hátasról: Lovaglás + Mf + Lovas harc fortélyok

#### Primer fortélyok - nem Harcmodor képzettséggel

Ezek megmaradnak:
- Elpusztíthatatlan: Fájdalomtűrés képzettség
- [Harci akrobatika](https://github.com/kaktusztea/szilankrpg/blob/master/md/fortelyok.harci/harci_akrobatika.md): **Akrobatika** képzettség
- Kínokozás: Harci anatómia fortély - `1. fok`
- Lovas harc:
  - Lovaglás képzettség
  - 🔵Agóra: +Harcmodor
- [Léglovas harc](https://github.com/kaktusztea/szilankrpg/blob/master/md/fortelyok.harci/leglovas_harc.md):
  - Léglovaglás képzettség
  -  🔵Agóra: +Harcmodor
- Vezető: Alakzatparancsnok / Lovaskapitány / Léglovaskapitány:
  - Alakzatharc
  -  Befolyásolás képzettség
- Vezető: Fejvadász strategis: Lopakodás/rejtőzés + Fejvadász Tradíció⭕
- Vezető: Testőrparancsnok: Észlelés + Befolyásolás képzettség


Eltávolított Összpontosítás képzettségek
- Kitartott célzás: Távolsági harcmodor + ~~Összpontosítás képzettség~~
- Kitérés lövés elől: ~~Összpontosítás képzettség~~
- Harci anatómia: Harcmodor + ~~Összpontosítás képzettség~~
- Harcos elme: ~~Összpontosítás képzettség~~
- Testőr: ~~Összpontosítás képzettség~~
- Vakharc: ~~Összpontosítás képzettség~~

<br />

---
## Vért vagy Páncél kifejezés használata?

Most full kevert, van, hogy a fejezet címekben mindkettő benne van.

- Narratív részeknél lehet Vért is, egyébként Páncél?
- Nekem tökre tetszik a Vért kifejezés amúgy.

🔵Agóra:
- Páncél: szabályokban így hivatkozzunk rá (páncél anyaga, Páncél MGT)
- Vért: a konkrét elnevezéseknél lehet pl. bőrvért, lemezvért, mellvért

<br />

---
## Hátbaszúrás: fogalmak tisztázása szabványosítása @🟣Freevo

**Kérdés-1**: jók -e ezek az elnevezések?

- Szituáció: [Hátbaszúrás - harcon kívül](https://github.com/kaktusztea/szilankrpg/blob/master/md/szituaciok/hatbaszuras_harcon_kivul.md)
- Szituáció: [Hátbaszúrás - harcolót](https://github.com/kaktusztea/szilankrpg/blob/master/md/szituaciok/hatbaszuras_harcolot.md)
- Harci helyzet: [Észrevétlen támadás](https://github.com/kaktusztea/szilankrpg/blob/master/md/065_01_03_harci_poziciok.md#%C3%A9szrev%C3%A9tlen-t%C3%A1mad%C3%A1s) - ez adja spéci VÉ értéket és SP bónuszt
- Harci helyzet: [Hátulról támadás](https://github.com/kaktusztea/szilankrpg/blob/master/md/065_01_03_harci_poziciok.md#h%C3%A1tulr%C3%B3l-t%C3%A1mad%C3%A1s) - nem meglepetés szituban
- Fortély: [Harci anatómia](https://github.com/kaktusztea/szilankrpg/blob/master/md/fortelyok.harci/harci_anatomia.md) - SP bónuszt ad "Észrevétlen támadás" harci helyzetben

**Kérdés-2**:\
🟡Márk: legyen egy **új Fortély: Hátbaszúrás(**?), ami hátbaszúrásnál TÉ dobás Előnyt ad:

```
TÉ dobás bónusz
1.fok: Előny+1 Észrevétlennél
2.fok: Előny+2 Észrevétlennél
       Előny+1 Meglepetésnél
```

🟢Bálint: nem elég, hogy a **Harci anatómia** fortély SP bónuszt ad "**Észrevétlen támadás**" helyzetben és "**Pontra támadás**" manővernél? "**Észrevétlen támadás**" esetben amúgy is csak a mozgás jellege adja a `VÉ`-t.

<br />

---
## Fárasztás taktika

```
🟡 Márk:   3 VÉ csökkentés
🟢 Bálint: 2 VÉ csökkentés
```

Ehhez illeszteni kell az [Alakzatharc VÉ csökkentéseit](https://github.com/kaktusztea/szilankrpg/blob/master/md/065_03_harc_alakzatban.md) is!

<br />

---
## Képzettség review ( [Proton Sheets táblázat](https://drive.proton.me/urls/482GP9KW3M#qUAqJDjQ7Ckz) )

Képzettségeket közösen végigellenőrizni. Következő:
- Primer: [Észlelés](https://github.com/kaktusztea/szilankrpg/blob/master/md/kepzettsegek.primer.altalanos/eszleles.md)
- Szekunder: [Alkímia](https://github.com/kaktusztea/szilankrpg/blob/master/md/kepzettsegek.szekunder/alkimia.md)

<br />

---
##  [Méregrendszer](TODO.meregrendszer)

Most `85 %` körül van, a kérdéses részeit befejezni.
