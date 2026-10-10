# Kombó-láncok, rejtett tápolás, túlbonyolítás

## Big picture

Az eredeti feltételezés (sok cap nélkül halmozódó dobás-forrás) a kód + a `md/081_hatasok.md` fényében NEM áll. A tényleges kép jóval szűkebb:

- Az `Előny`/`Hátrány` hatások (`előny`/`hátrány`/`enyhít` operátor) **egyetlen E/H szintbe adódnak, és a clamp [-2;+2] halmozódás esetén is érvényes** (`md/081_hatasok.md`: "Halmozódásuk esetén is az alábbi alsó és felső korlátuk érvényes"). A kód ezt pontosan így csinálja (`combat-roll-info.ts` → `clampEHSzint`).
- Ez az E/H-érintett célok mindegyikét lefedi: KÉ, TÉ, CÉ, Manőver Ellenpróba, Tulajdonság/Érzék/Képzettség-próba, Sebzésdobás. Ezek **nem cap nélküli rések** - a clamp véd.
- A `Fortélyok` fix bónuszai + `Harci taktikák` statikus módosítók (nem E/H). A fortély-halmozás KP-vel árazott -> szándékos. A taktikák egy jelentős része whitelist-üres (solo), így nem halmozódnak egymásra.

Marad egyetlen valódi mechanikai rés + két konkrét adat-bug (lásd lentebb).

## 🔴 Valódi rés (a kód ténylegesen így számol)

- **`vé_veszteség` duplázás kereszt-rétegben** - az EGYETLEN tényleges mechanikai halmozás, amit a motor számol. Lásd lenti példa + nyitott kérdés.

Határeset (nem igazi rés): **`vé_csökkentés` flat (taktika)** - a popupban választott bázist a taktika `szorzó` + fortély `flat` bővíti, de egyszerre egy taktika aktív (whitelist-üres solo), így rétegen át nem halmozódik; a fortély-rész árazott.

## ✅ NEM rés (a clamp vagy a KP véd)

- **`té_dobás`, `cé_dobás`, `sebzésdobás`, próbák** - `előny`/`hátrány`/`enyhít`, az E/H clamp [-2;+2] fogja. Pl. Láthatatlan+2, Levegőből+2, Meglepetés+1, Hátulról+1 nyersen +6, de clamp után **csak +2 Előny**.
- **`SP`, `TÉ`, `VÉ`, `KÉ`, `CÉ`, `SFÉ`, `harckeret`** - fortély-oldali flat, KP-vel árazott.

<br />

---
## Konkrét adat-bug: `VÉ` / `vé_csökkentés` helyzet-hatás félre-címkézve

Tünet: `operátor: előny` címke, de az érték nem E/H-szint:

```
Láthatatlan teljesen → vé:            érték 10, operátor "előny"
Takarásban           → vé:            érték 5,  operátor "előny"
Láthatatlan teljesen → vé_csökkentés: érték 2,  operátor "előny"
```

- Az `előny` kanonikusan [-2;+2] kocka-szint (081), ez a 10/5/2 nem az.
- A kód a `vé` / `vé_csökkentés` helyzet-hatást nem is dolgozza fel:
  - `combat-roll-info` célszűrő: csak `té_dobás` / `sebzésdobás`.
  - a VÉ-csökkentést a játékos kézzel választja a `vé_csökkentés_alap` táblából.
- Következmény: jelenleg csak infó-szöveg, semmibe nem számít.

Javítási opciók:
- bekötni valódi hatásként, vagy
- átcímkézni (`flat`, nem `előny`) a data-konzisztenciáért.

<br />

---
## `vé_veszteség` duplázás

Valódi rés, helyzet + státusz keresztben.

```
Földön fekve (duplázás ×2, helyzet)
Fizikai      (duplázás ×2, státusz)
```

Megkötés: helyzet+helyzet NEM lehetséges (Földön fekve kizárja Helyhez kötvét).
 → nyitott: a kereszt-rétegű két duplázás additív (×2 marad) vagy szorzódik (×4) - a spec nem mondja meg.

<br />

---
## Nyitott kérdés / ajánlott fókusz

- **Duplázás kereszt-rétegben**: definiáld a `duplázás` stackelési szabályát a `hatas_operatorok.yaml`-ban (javaslat: nem szorzódik, a legerősebb dominál). Ez az egyetlen valódi mechanikai rés.
- **`vé`/`vé_csökkentés` címkézés**: bekötni vagy átcímkézni (konzisztencia).

Számszerűsítés: a `harcszimulacio_selftest.py` keretben fel tudom állítani a duplázás-statblokkot, hogy lásd a tényleges kimenetet.
