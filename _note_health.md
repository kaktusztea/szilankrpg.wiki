### Orphan notes

```dataview
LIST FROM ""
WHERE length(file.inlinks) = 0 AND length(file.outlinks) = 0 
  AND file.name != "_note_health" 
  AND file.name != "_Footer" 

```


---
## Wiki oldalon ".md" vég a lokális file-oknál

```
git grep -E "ADR.*.md"
```

Ezeket ki kell szedni, mert törött linket okozhat.

---
