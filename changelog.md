**v26.14** - "[xyz](changelog)"

![](https://raw.githubusercontent.com/kaktusztea/szilankrpg/master/md/images/github.logo.small.png) [Commit diff](https://github.com/kaktusztea/szilankrpg/compare/26.12..26.14)

### Sebzésmodell egyszerűsítés

- **SP→ÉP átváltás megszűnt**: `SP = ÉP` (1:1), nincs többé átváltó táblázat
- **ÉP higítás 2,5x**: `ÉP = 28 + (Edzettség x 4)` (korábban: `12 + Edzettség x 2`)

- Életerő ábrák frissítve az új ÉP rendszer szerint
- [Példaharc](https://github.com/kaktusztea/szilankrpg/blob/master/md/064_03_peldaharc.md) teljesen újraszámolva az új értékekkel

### Vért SFÉ egyszerűsítés

- `4` féle SFÉ helyett `2` maradt: `Fizikai SFÉ` és `Energia SFÉ`
- **Fegyver sebzéstípus bónusz**: a támadás jellege (Szúró/Vágó/Zúzó) ad `SP` bónuszt a vért típusa ellen. Csak a "Fizikai SFÉ" értékét használjuk fegyveres harcban.

### **[Karakteralkotás](https://github.com/kaktusztea/szilankrpg/blob/master/md/010_00_karakteralkotas.md)**

- Egyértelműsítve, hogy a Kezdő Tapasztalati Szint a `3`. Ez alatt csak NJK szereplőknek.
- **VÉ konstans**: `30` → `24`-re javítva (inkonzisztencia fix)

### **[Harci taktikák](https://github.com/kaktusztea/szilankrpg/blob/master/md/065_02_harci_taktikak.md)**

- **[Fárasztó taktika](https://github.com/kaktusztea/szilankrpg/blob/master/md/065_02_harci_taktikak.md#fárasztó-taktika-)** egyszerűsítve
  - nincs támadás
  - `2 VÉ` csökkentés összesen, nincs dobás sem
  - `+1` [Fárasztás](https://github.com/kaktusztea/szilankrpg/blob/master/md/fortelyok.harci/farasztas.md) fortéllyal
  - `+1` Pengeelőnyben

### **[Manőverek](https://github.com/kaktusztea/szilankrpg/blob/master/md/066_05_altalanos_manoverek.md)**

- [Forgószél támadás](https://github.com/kaktusztea/szilankrpg/blob/master/md/066_05_altalanos_manoverek.md#forg%C3%B3sz%C3%A9l-t%C3%A1mad%C3%A1s): megkötések hozzáadva
  - VÉ csökkentés: az így végrehajtott támadások NEM okoznak `VÉ` csökkentést
  - Körönként maximum `1x` alkalmazható

### **[Tradíciók](https://github.com/kaktusztea/szilankrpg/blob/master/md/050_tradiciok.md)**

- Új: **[Orgyilkos mágia tradíció](https://github.com/kaktusztea/szilankrpg/blob/master/md/051_03_orgyilkos_magia.md)**

### **Új fejezetek**

- [Példa karakterek](https://github.com/kaktusztea/szilankrpg/blob/master/md/160_pelda_karakterek.md) főfejezet

### **Dokumentumok**

- [Karakteralkotó v9.3.0](https://github.com/kaktusztea/szilankrpg/blob/master/md/szabalyrendszer.md)
  - `1 db` `SFÉ` lesz fegyverek ellen, `1 db` energia ellen
  - `ÉP` számítás: `28 ÉP alap + (Edzettség x4)`
  - Harc fül átformázása
- [Segédlet PDF](https://github.com/kaktusztea/szilankrpg/blob/master/md/szabalyrendszer.md) frissítve
- Tavaszi nagytakarítás: Rengeteg helyesírási hiba, dupla szóköz, fogalmazási javítások
