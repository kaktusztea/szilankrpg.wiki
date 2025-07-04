# Harcrendszer TODO

<br />

# WORK 🚧

---
## Fegyverek forgatási módja

🚧work🚧

Szűnjön meg teljesen a fegyvereknél a "**Forgatási mód**" (egykezes, kétkezes)? 

Végülis már nem kell semmire. (talán ahhoz, hogy lehet -e pajzzsal együtt használni)

Fegyvereknek a Harc doksiban is külön oszlop: harcmodor (hogy szinkronban legyen a karakteralkotó táblázatával)

→ Forgatási mód pedig megszűnik..?


Egykezes
```
$ git grep --color -i egykezes | grep -v 068_0
063_04_tamadasok_szama_fegyverrel.md:(7) egykezes és szálfegyverek  → 7 Sebesség pontonként nő 1-el a támadások száma
065_01_harci_helyzetek.md:A **Puszta kéz** – mint fegyver – szabály szempontjából „egykezes” fegyvernek számít, tehát **nem** lehet vele **Kétkezes harcot** folytatni!
066_05_altalanos_manoverek.md:    - `0`: egykezes kardvívó fegyverekkel, Puszta kéz
fortelyok.harci/kinokozas.md:- Csak egykezes szúró-vágó fegyverrel alkalmazhatod, amellyel lehetséges pontra támadni
```

Kétkezes
```
$ git grep --color -i kétkezes | grep -v 068_0
062_02_harcmodor_kepzettsegek_es_bonuszaik.md:- **Kardvívás**: minden további „pengés” fegyver (kétkezes kard is)
063_04_tamadasok_szama_fegyverrel.md:(8) kétkezes fegyverek         → 8 Sebesség pontonként nő 1-el a támadások száma
064_02_06_sebzes.md:- Cobaq Ereje: `+5`, Kétkezes kardot (`+8`) forgat
065_01_harci_helyzetek.md:Nagy kétkezes fegyverek esetén értelmetlen a fegyverrántás, hiszen vagy kézben vannak, vagy olyan módon tárolva, ahonnan lehetetlen fegyverrántással előhúzni.
066_05_altalanos_manoverek.md:- Követelmény: Aktuális harcmodor - `6.szint`, `Erő: +1`, Zúzó- vagy kétkezes fegyver használata.
066_05_altalanos_manoverek.md:**Hatás**: Sebzést dobsz. Zúzó- és kétkezes fegyverek sebzése (SP) `1:1`-ben csökkenti ellenfeled pajzsának **Védő Értékét** (véglegesen).
fortelyok.harci/harci_anatomia.md:- Csatabárdokkal, buzogányokkal, kétkezes fegyverekkel a fortély nem alkalmazható.
```

<br />

---
## Új harci taktika

🚧work🚧

Kevesebb támadás hatására nincs TÉ levonás a második+ támadásokra. Átgondolni, modellezni.

`2 támadás` feláldozásáért cserébe nincs `TÉ-20` bünti a többi támadáara.

<br />

---
---
# AGÓRA📍

---
## Harc alakzatban 

📍AGÓRA📍

- [Személyek száma utáni VÉ bónusz](https://github.com/kaktusztea/szilankrpg/blob/master/md/065_03_harc_alakzatban.md#szem%C3%A9lyek-sz%C3%A1ma-ut%C3%A1ni-v%C3%A9-b%C3%B3nusz): jó ez a mérték?
- [Alakzat vs alakzat](https://github.com/kaktusztea/szilankrpg/blob/master/md/065_03_harc_alakzatban.md#alakzat-vs-alakzat): max alakzat létszám, amit még kezelünk mennyi legyen? Most 20.
- Meg lehessen lepni az alakzatot? Ha igen, akkor legyen Csoportos szellemi Észlelés próba?

<br />

---
## Közrefogás

📍AGÓRA📍

- Kidolgozni
- Szálfegyverest ha közrefogják az 1 pengével kisebb fegyverű ellenfelek, akkor már ők is nagykockával csökkentenek VÉ-t.

<br />

---
## Kezdeményezés

📍AGÓRA📍

`1.` Most akkor vonjuk be a harci dominanciát, vagy csak a "ki üt előbb"-et jelentse?

A [Terelés](https://github.com/kaktusztea/szilankrpg/blob/master/md/066_05_altalanos_manoverek.md#terel%C3%A9s) Manőver miatt fontos

`2.` Dobás: `k10` helyett `k20` legyen?
- átgondolni
- Márk szerint jó lenne a nagyobb randomitás

<br />

---
## 00-ás dobás és mágia

📍AGÓRA📍

Ellenfél vért SFÉ nem számít. De mi van ezekkel?
- Aranyharang
- Elemi Erő aura (már be van írva, nem...?)

---
## [ADR: Harckeret](ADR.harckeret)

📍AGÓRA📍

[Varázskeretben](https://github.com/kaktusztea/szilankrpg/blob/master/md/063_08_tamadasok_szama_abra.md) is legyen `-3`? Eléggé eltér a képlet mondjuk, de a `-3 = nullpont` lehet, hogy ott is kéne.