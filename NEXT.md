# ⚜️ Fő backlog

<br />

## Fegyvergenerátor fejezet alá

`1.` Speciális fegyverek - nem generáltak
- Puszta kéz
- Kopja
- Ostromfegyverek (pika, stb.)


`2.` súly: könnyű  -- hány ilyen fegyver van?

<br />

---
## Támadó dobás -- mód (melyik aktor)

Már itt meg kéne jelenjen, mert a Aktorok TÉ,VÉ módosítót is adnak, nem csak SP-t.

Szóval a webappban is át kéne tenni Támadó dobás ablakba a Sebzés ablakból.

<br />

---
## Manőver Helyzetfüggő módosító <> fegyver extra

Már van: Precíz támadás -- Tőrkard (pontos)

Nézzük meg, hogy van-e még több ilyen "extra", ami manőverhez ad Helyzetfüggő módosítót.

Ha nincs, akkor lehet, hogy érdemes lenne. NEM kell mindegyik Manőverhez, néhány kiemeltnek kéne adni, ami NEM a legtáposabb. Pl. Lefegyverzés/Fegyvertörést NE tápoljuk tovább.

<br />

---
## DEVSTATE: Belharc rendszer

Még vannak nyitott elemek.

<br />

---
## Méreg tulajdonságok

betenni Méregtendszer alá:
- Erősség
- Eláll eddig: x
- Hatás
- Másodlagos hatás

<br /><br />

---
---
# ⚜️ Átfogóbb

## Szöveggondozás és "Nyesegetés"

Next: [Távolsági fegyverek](https://github.com/kaktusztea/szilankrpg/blob/master/md/078_tavharc_fegyverek.md) - Hatótáv

- Átolvasni a kész fejezeteket: fogalmazás, helyesírás, tördelés, formázás.
- Túlbonyolított, gördülékenységet, sebességet blokkoló részek egyszerűsítése.

<br />

---
## Új [Szituációk](https://github.com/kaktusztea/szilankrpg/blob/master/md/150_szituaciok.md) meghatározása

- Történelemismeret
- Humán ismeret próbák

<br /><br />

---
# ⚜️ Webapp

## DEVSTATE

```
- TODO: Harc alakzatban (§28)
- TODO: Méreggenerátor (§39)
- TODO: Belharc rendszer (§21.4)
```

<br />

## webapp BUG

### Fegyverfogás: Kétkezes harc

TÉ dobás -- mód választás nem jelenik meg

### Manőver - Csonkolás

Screenshot.\
Pedig a vágó-egyenes a default a Kard-lovagnál.\

Másik folyamánya: Mi van ha csak másodlagos mód a vágás?

<br />

---
## Effekt modell

⭕Egységes effekt-modell (§42, 3. fázis)

⭕hatasok.yaml - letezik, up-to-date, de nem hasznalja a webapp

```
Hatás: Sebzés csökkentett
- sehol nem használt
- van még ilyen Hatás, ami sehol nem használt?
```

Webapp UI: Hatásoknak kéne egy floating, glowing button
- aggregalva minden HATÁST mutat ami rajtad van
- Plusz az aktualis fegyver extráit is
- egyéb??

<br />

## Felszerelés: méret - "nincs" helyett

Valami értelmesebb kifejezést, ami jelzi, hogy nincs a test-felszerelésben épp benne.

- KÜLSŐ: ÚJ, jelentése: külső tárolóban (lovon, szekéren)
- MEGVAN: nincs nála ilyen (pl. fegyver, amihez amúgy ért)

## Akadály megvalósítása

webapp alatt

<br />

---
## Webapp tesztelése

karakterrel

<br /><br />

---
---
# ⚜️ Hangolások

## Fegyver értékek hangolása

- Sebzés mátrixot balanszolni, mert eléggé egyenlőtlen.
- Fegyverek összevonása: 1 manifesztum alatt több név. Pl. "Hosszúkard" alá
  - hosszúkard
  - mesterkard

❗Összehasonlítás a régi fegyver v1 értékekkel.

<br />

---
## Harcszimulátor fejlesztése

Hogy minél több szituációt le tudjunk fedni. Lehet, hogy nekem kéne konkrét helyzeteket leírni.

<br />

---
## Szilánk elemzések átnézése

- Szilánk elemzés: fortély táp
- Szilánk elemzés: képzettség táp

<br />

---
## [Státuszok, Hatások](https://github.com/kaktusztea/szilankrpg/blob/master/md/080_hatasok_es_statuszok.md) tesztelése

- Kellően gyors harcban?
- Mennyire molyolós?
- Mi van ha több Státusz egyszerre súlyt valakit?
