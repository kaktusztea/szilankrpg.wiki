# Software

Az alábbi projekteket tervezzük a Szilánk RPG-hez.

## Alkalmazások

- [Kezdeményezés mobilapp](ADR.kezdemenyezes.gyorsitas.mobilapp)
- karakteralkotó (pyscript)
- vértgenerátor (pyscript)
- méreggenerátor (pyscript)

---
## Adat konvertálások

Exportálás: a teljes [md](https://github.com/kaktusztea/szilankrpg/tree/master/md) könyvtár az összes markdown állománnyal legyen exportálva `1 db` **pdf** dokumentumba, ahol a belső linkek is működnek

---
## Teljes szöveg angolra fordítása

### Input

[Full raw document in markdown](https://raw.githubusercontent.com/kaktusztea/szilankrpg/refs/heads/master/work/szilank.rpg.full.md)

### Modell

Google Gemini Pro

### Prompt

```
Translate this entire Hungarian Markdown file to natural English, preserving all Markdown formatting, headings, lists, code blocks, and links. Output: a downloadable markdown file. Don't put the output text to the output console.
```
