### Orphan notes

```dataview
LIST FROM ""
WHERE length(file.inlinks) = 0 AND length(file.outlinks) = 0 
  AND file.name != "_note_health" 
  AND file.name != "_Footer" 

```

