# Later

<br />

## ⚜️ Webapp DEVSTATE

Nem sürgős webapp-fejlesztések. Ma semmit nem számolnak rosszul, csak hiányoznak.

<br />

---
## Harc alakzatban (§28)

Az alakzatban harcoló csapat (3-20 fő) közös Támadó / Védekező szintet és közös TÉ / VÉ-t kap. Az Alakzatharc képzettség már működik, maga az alakzat még nincs a webappban.

Előfeltétel: a [Harc alakzatban](https://github.com/kaktusztea/szilankrpg/blob/master/md/065_04_harc_alakzatban.md) fejezet véglegesítése.

Teendők:

- [ ] alakzat-típusok listájának bővítése
- [ ] KM-eszköz: NJK alakzat kalkulátor
- [ ] "Alakzat ellen" harci helyzet (mérsékelt VÉ csökkentés, egyes taktikák tiltása)
- [ ] Fárasztó, Kezdeményező, Kiváró és Visszafogott taktika tiltása alakzat ellen

Kapcsolódik: [Alakzatharc teszt](feature.teszt#alakzatharc-teszt)

<br />

---
## Csapatharc-validálás (sim)

Forrás: DEVSTATE, Headless sim, "Heterogén csapatok - maradék".

- A Közrefogás ma pozíció nélküli közelítés ("2+ ellenfél támadta", `harc.ts közrefogott`). Ellenőrizni, mennyire tér el a valós helyzettől.
- A beépített `taktikai_ai` célválasztása a Python-port, nincs saját közrefogó taktika (a külső irányító dönt).
- Csapatharc összevetése a Python szimulátor csapatos forgatókönyveivel (az F4e csak párbajt mért).

Kapcsolódik: [Headless sim: agent-csapat teszt](https://github.com/kaktusztea/szilankrpg/blob/master/data/docs/sim_agent_manual.md#127-agent-csapat-km--4-jk) (sim_agent_manual 12.7), [Harc teszt vezetővel](feature.teszt#harc-teszt-vezetővel) (feature.teszt)

<br />

---
## Méreggenerátor (§39)

KM-eszköz, amely a [méregkeverés szabályai](https://github.com/kaktusztea/szilankrpg/blob/master/md/141_mereggenerator.md) alapján összerak egy mérget, és kiszámolja a komplexitását és a keveréshez szükséges szintet.

Teendők:

- [ ] a méreg-paraméterek táblái adatként
- [ ] a generátor felülete
- [ ] kész mérgek a [példamérgekből](https://github.com/kaktusztea/szilankrpg/blob/master/md/148_peldamergek.md)

Kapcsolódik: [Méreglista](NEXT#méreglista) (NEXT)

<br />

---
## Ellenfél statblokk nézet

Ma a webapp csak a saját karaktert ismeri, ezért az ellenféltől függő hatásokat a KM-nek kell fejben tartania (például a sebzésjelleg és az ellenfél páncélja, az ellenfél harci helyzete, a Precíz támadás lefedettség-sora).

Ötlet: egy KM-nézet, ahol megadható az ellenfél néhány értéke (páncél, SFÉ, VÉ, harci helyzet), és ezek a hatások maguktól kiszámolódnak.

Előtte el kell dönteni: hol tárolódik, csak harc idejére vagy NJK-ból töltve, mennyire részletes.

<br />

---
## Fegyverek véglegesítése, egyedi fegyver

- [ ] Mind a 67 fegyver értékei még "nyers" (`raw`) állapotúak. Balansz után véglegesíteni kell őket. Eszköz: a fegyvergenerátor szimulátora, l. [STUDY.fegyvergenerator_harcszimulacio](STUDY.fegyvergenerator_harcszimulacio).
- [ ] Egyedi (generált) fegyver a karakterben. Nyitott, hogy a webapp előre vagy futás közben számolja ki, l. [STUDY.fegyvergenerator_v2](STUDY.fegyvergenerator_v2) 4a.

Kapcsolódik: [Hangolás: Fegyver értékek](feature.teszt#hangolás-fegyver-értékek)

<br />

---
## [Karakteralkotás manual step-by-step](TODO.karakteralkotas.manual)

Elkészíteni.

<br />

---
## Szabálykönyv: hiányzó részek

A szabálykönyvben ⭕-gal jelölt, még kitöltendő helyek (a misztikus fejezetek nélkül).

- [Példa karakterek](https://github.com/kaktusztea/szilankrpg/blob/master/md/160_pelda_karakterek.md): a fejezet és a "Slan harcművészetet ismerő típusok" bevezetője hiányzik.
- [Természetes páncél](https://github.com/kaktusztea/szilankrpg/blob/master/md/fortelyok.harci/termeszetes_pancel.md) fortély: a fokonkénti faj-háttér példák hiányosak (Sáskaharcos, Gyíklény ellenőrizendő, a 2. fokhoz nincs példa).
- [Érzékelés, észlelés](https://github.com/kaktusztea/szilankrpg/blob/master/md/szituaciok/erzekeles_eszleles_aktiv_passziv.md) szituáció: az érzékelés tágabb, általános szabályai (Hatodik érzék, mágikus érzékelés) még nincsenek összegyűjtve. Kapcsolódik: [FAQ: Hatodik érzék](#a-hatodik-érzék-az-vaaan).

<br />

---
## [webapp data layer egyszerüsítések](ADR.webapp.datalayer.egyszerusitesek)

Átnézni. Óvatosan, mert sok helyen elvészhet a mechanika alkalmazási lánc!

<br />

---
## engine_spec.md egyesített md fájlba

A full egyesített 1 file md végére be lehetne illeszteni az engine_spec fajlt?

<br />

---
## Kaland mesélő NotebookLM

Notebooklm-nek beadni a mentett karakter json fajl es meseltetni egy kalandot.

<br />

---
## Új fejezet: FAQ

Megválaszolunk kérdéseket.

### "A Hatodik érzék az vaaan?"

Elmagyarázzuk, hogy ha igen, akkor milyen formában (mágia lett), vagy ha nem, akkor miért.

### "Ne keresd" diszciplínák

Kidobott pszí diszciplínák listája. ÉS indoklás, hogy miért.

<br />

---
## Angol fordítás

- szabályrendszer
- webapp

<br />

---
## Szilánk logó

Kör, amiből 9 apró szilánk válik ki a kör kerületén

<br />

---
## [Kezdeményezés mobilapp](ADR.kezdemenyezes.gyorsitas.mobilapp)

Külön implementálni.

---
## [ADR.jatekstilus](ADR.jatekstilus)

Megírni, a konklúziókat beírni a doksiba.

<br />

---
## [Bestiárium](STUDY.bestiarium)

Belekezdeni.

<br />

---
## MAGUS alternatív rendszerek fórumban topikot nyitni

`https://lfg.hu/forum/forum/326-alternativ-rendszerek/`

---
