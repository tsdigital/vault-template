---
type: dashboard
---
# Program Dashboard
*Requires the Dataview community plugin.*

## Courses by term
```dataview
TABLE term AS "Term", status AS "Status"
FROM "20-Courses"
WHERE type = "course"
SORT term ASC
```

## Interviews by venture and segment
```dataview
TABLE venture AS "Venture", segment AS "Segment", date AS "Date"
FROM "30-Projects"
WHERE type = "interview"
SORT date DESC
```

## Insights by confidence
```dataview
TABLE venture AS "Venture", confidence AS "Confidence", length(file.inlinks) AS "Links in"
FROM "30-Projects"
WHERE type = "insight"
SORT confidence DESC
```

## Decisions log
```dataview
TABLE venture AS "Venture", date AS "Date", status AS "Status"
FROM "30-Projects"
WHERE type = "decision"
SORT date DESC
```

## Most-connected concepts
```dataview
TABLE length(file.inlinks) AS "Used in"
FROM "40-Concepts"
WHERE type = "concept"
SORT length(file.inlinks) DESC
LIMIT 10
```
