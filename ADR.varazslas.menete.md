# Tervezésnapló: Varázslás menete
**2025-12-22**

## ⚜️ MODELL-A

1. [Auraérintés, mágikus akaratok összemérése](https://github.com/kaktusztea/szilankrpg/blob/master/md/104_aura_magia_akarata_magiaellenallas.md) (`Aura+k10  vs  Aura +k10`). Ha a támadóé az erősebb, tovább a lentiekkel. Csak ha a varázsló direkt a célpont(ok)ra varázsol.
2. **Komplexitás-próba**: [ADR: Varázslás komplexitás](ADR.varazslas.komplexitas)
3. **Erősség** meghatározása.  [ADR: Varázslás Erőssége, kimerülés](ADR.varazslas.erossege.kimerules.md). Ezt lehet majd Fürkészni, Destruálni más mágiatudók által. Az **Időtartam** kitolás is ezt az értéket tolja fel.
4. **Mágikus kimerülés**: [ADR: Varázslás Erőssége, kimerülés](ADR.varazslas.erossege.kimerules.md)

---
## Márk: Komplexitás próbák varázsláskor

⭕Ezt egyszerűsíteni, túl részletes⭕

`Arkánum + Tulajdonság + 1  <=  A varázslat célszáma`\
→ nem kell dobni, "at will" varázslás (mert minimum egyet dobna, és azzal is elérné ezt az értéket)

`Arkánum + Tulajdonság + k10  =  Célszám - 9`\
→ halálos hiba, a mágia elszabadul, a varázshasználó meghal. Másodlagos hatásokat a KM dönti el. Például: Manaháló roncsolódik (erősség függő, hogy meddig), Térkapu-vihar, Síkkapu-vihar, Démon jelenik meg. "Kalandod itt véget ér", új karaktert kell indítani. Ez abban az esetben jön ki, ha csak `10`-es dobás esetén sikerülne a varázslat, de `1`-t dob).

`Arkánum + Tulajdonság + k10  =  Célszám - 8`\
→ katasztrofális hiba, ájulás, a varázshasználó élet-halál között lebeg (ÉP:0), és oly mértékben roncsolódik a manateste, hogy elveszíti a varázslás képességét. Külön kaland lesz ezt helyrehozni. A mágia elszabadul.

`Arkánum + Tulajdonság + k10  =  Célszám - 7`\
→ Ájulás, SP sebzés: `k20+0` kritikus hiba. A mágia elszabadul, a varázslat valamilyen bizarr módon visszahat, teljes erősséggel.

`Arkánum + Tulajdonság + k10  =  Célszám - 6`\
→ FP sebzés: `k20+10`. A varázslat valamilyen bizarr módon visszahat, kb. fele erősségel, esetleg célt vált. KM dönt. Zavarodottság, 1 kör elvész (vagy Összpontosítás próba: 21 (Nehéz) esetén semmi).

`Arkánum + Tulajdonság + k10  =  Célszám - 5`\
→ Zavarodottság, 1 kör elvész (vagy Összpontosítás próba: 18 (Nehéz) esetén semmi), FP sebzés: `k20+5`

`Arkánum + Tulajdonság + k10  =  Célszám - 4`\
→ Zavarodottság, 1 kör elvész (vagy Összpontosítás próba: 15 (Nehéz) esetén semmi), FP sebzés: `k20+0`

`Arkánum + Tulajdonság + k10  =  Célszám - 3`\
→ Zavarodottság, 1 kör elvész (vagy Összpontosítás próba: 12 (Nehéz) esetén semmi)

`Arkánum + Tulajdonság + k10  =  Célszám - 1-2`\
→ a varázslat sikertelen, de nincs semmi mellékhatás

---
