# Agóra

🟡Márk 🟣Freevo 🟢Bálint

### Primer képzettség review

- [Lopakodás/rejtőzés](https://github.com/kaktusztea/szilankrpg/blob/master/md/kepzettsegek.primer/altalanos/lopakodas_rejtozes.md)

### Szekunder képzettség review

- [Csapdaállítás](https://github.com/kaktusztea/szilankrpg/blob/master/md/kepzettsegek.szekunder/csapdaallitas.md)
- [Kvantikum](https://github.com/kaktusztea/szilankrpg/blob/master/md/kepzettsegek.szekunder/kvantikum.md)
- [Lexikum](https://github.com/kaktusztea/szilankrpg/blob/master/md/kepzettsegek.szekunder/lexikum.md)
- [Természetjárás](https://github.com/kaktusztea/szilankrpg/blob/master/md/kepzettsegek.szekunder/termeszetjaras.md)
- [Vajákosság](https://github.com/kaktusztea/szilankrpg/blob/master/md/kepzettsegek.szekunder/vajakossag.md)
- [Városi jártasság](https://github.com/kaktusztea/szilankrpg/blob/master/md/kepzettsegek.szekunder/varosi_jartassag.md)
- [Zárnyitás](https://github.com/kaktusztea/szilankrpg/blob/master/md/kepzettsegek.szekunder/zarnyitas.md) 🚧

---
## [Felszerelés](https://github.com/kaktusztea/szilankrpg/blob/master/md/010_03_06_felszereles.md) képlet

Jelenleg a Felszerelés keret túlcsordulása okoz `Hátrány-1,2` hatást Tulajdonságpróbákra és Képzettségpróbákra (pontonként).

```
Felszerelés keret = 2 + Erő
```

Szigorítsuk? Ha szigorítjuk, akkor hamarabb eljön az, hogy mondjuk vértben már korlátozottan tudsz fizikai próbákat csinálni. Ekkor viszont meg kell emelni a "nem tudsz harcolni" szintet.

Példa a szigorításra:

```
Felszerelés keret = Erő

-4 érték alatt nem tudsz harcolni
```

Tehát egy átlagember (Erő: 0) már egy Hajlékonyvértben is büntit kap.

---
## Assist

Társ segítése próbában: egy karakter végzi a próbát, egy másik segít neki (a segítő nem a próba alanya).\
NEM azonos a csoportos próbával (ott mindenki ugyanazt csinálja).

### Mechanika: statikus bónusz

- Tulajdonságpróba: `+1` a dobásra
- Képzettségpróba: `+3` a dobásra
  - "Helyzetfüggő módosító" sorként, de NEM minden képzettségnél
  - Csak annál a képzettségnél kerül be, ahol a személyes segítségnek van értelme

### Feltétel

- Segítőnek: meg kell dobnia ugyanazt a próbát `+3` bónusszal (könnyebb).
- Ha sikerül a próba, akkor él a bónuszt a társad dobására.
- az egyes kepzettségeket megjelölni h lehet eájuk assist-ot adni
- ha többen segítenek, akkor ez halmozódhat. Max `+2/+6`
