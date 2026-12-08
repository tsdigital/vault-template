---
type: venture
venture: team
kind: team
status: active
---
# Team Venture: {{venture name}}

**Thesis:** {{who has what problem, and why now}}

## Timeline
| Term | Milestone | Course that drove it |
| --- | --- | --- |
| [[Term 1]] | {{milestone}} | [[Course 1A]] |
| [[Term 2]] | {{milestone}} | [[Course 2A]] |
| [[Term 3]] | {{milestone}} | [[Course 3A]] |

## Interviews
```dataview
TABLE segment, date FROM "30-Projects/Team Venture/Interviews" WHERE type = "interview" SORT date DESC
```

## Insights
```dataview
TABLE confidence FROM "30-Projects/Team Venture/Insights" WHERE type = "insight"
```

## Decisions
```dataview
TABLE date, status FROM "30-Projects/Team Venture/Decisions" WHERE type = "decision" SORT date DESC
```
