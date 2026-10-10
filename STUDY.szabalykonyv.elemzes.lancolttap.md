# Kombó-láncok, rejtett tápolás, túlbonyolítás

## Big picture

Az eredeti feltételezés - sok cap nélkül halmozódó dobás-forrás - NEM áll. A kód + a `md/081_hatasok.md` szerint a kép jóval szűkebb. Három védelmi réteg fog meg szinte mindent:

- **E/H clamp [-2;+2]** - az `előny`/`hátrány`/`enyhít` hatások egyetlen szintbe adódnak, és a korlát halmozódásra is érvényes (081: "Halmozódásuk esetén is..."). Lefedi: KÉ, TÉ, CÉ, Manőver Ellenpróba, próbák, Sebzésdobás. Kód: `combat-roll-info.ts → clampEHSzint`.
- **KP-árazás** - a fortélyok fix bónuszai halmozódnak, de a karakter KP-vel fizet értük → szándékos, nem rés.
- **Taktika-kizárás** - sok taktika whitelist-üres (solo), így nem rakódnak egymásra.

Következmény: egyetlen nyitott mechanikai kérdés marad (lásd lentebb).

## ✅ NEM rés (a clamp vagy a KP véd)

- **`té_dobás`, `cé_dobás`, `sebzésdobás`, próbák** - `előny`/`hátrány`/`enyhít`, az E/H clamp [-2;+2] fogja. Pl. Láthatatlan+2, Levegőből+2, Meglepetés+1, Hátulról+1 nyersen +6, de clamp után **csak +2 Előny**.
- **`SP`, `TÉ`, `VÉ`, `KÉ`, `CÉ`, `SFÉ`, `harckeret`** - fortély-oldali flat, KP-vel árazott.
- **`vé_csökkentés` flat (taktika)** - határeset: a popupban választott bázist a taktika `szorzó` + fortély `flat` bővíti, de egyszerre egy taktika aktív (whitelist-üres solo), így rétegen át nem halmozódik; a fortély-rész árazott.

<br />

---
## Nyitott kérdés: `vé_veszteség` duplázás kereszt-rétegben

Az EGYETLEN tényleges mechanikai halmozás, amit a motor számol. Helyzet + státusz keresztben:

```
Földön fekve (duplázás ×2, helyzet)
Fizikai      (duplázás ×2, státusz)
```

Megkötés: helyzet+helyzet NEM lehetséges (Földön fekve kizárja Helyhez kötvét).

Nyitott: a kereszt-rétegű két duplázás additív (×2 marad) vagy szorzódik (×4) - a spec nem mondja meg.

- **Javaslat**: definiáld a `duplázás` stackelési szabályát a `hatas_operatorok.yaml`-ban (pl. nem szorzódik, a legerősebb dominál).
- **Számszerűsítés**: a `harcszimulacio_selftest.py` keretben felállítható a duplázás-statblokk a tényleges kimenet ellenőrzésére.
