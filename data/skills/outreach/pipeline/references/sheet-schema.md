# Pipeline Google Sheet — schema

The sheet lives at `${PIPELINE_SHEET_ID}`. If empty, create these three tabs with these exact headers in row 1.

## Tab 1: `Pipeline` (one row per brand — the live state)
| Col | Header | Notes |
|---|---|---|
| A | Brand | unique key |
| B | Contact | name |
| C | Email | contact email (or "unverified: pattern") |
| D | IG handle | @… |
| E | Category | niche/vertical |
| F | Channel | email / dm / both |
| G | Status | Researching → Drafted → Contacted → Followed-up → Replied → Negotiating → Won → Passed/No-reply |
| H | Date contacted | first pitch date |
| I | Last touch | most recent action date |
| J | Next follow-up | computed date |
| K | # follow-ups | 0–2 |
| L | Rate quoted | if any |
| M | Notes | short |
| N | Outcome | Won / Passed / — |

## Tab 2: `Activity log` (APPEND-ONLY — one row per event)
| Col | Header | Notes |
|---|---|---|
| A | Timestamp | date+time of the event |
| B | Brand | |
| C | Event | researched / pitched / followed-up / opened / replied / negotiating / won / passed |
| D | Channel | email / dm |
| E | Subject line | the subject used (for pitched events) |
| F | Hook | the personalization hook used |
| G | Notes | |

> Every status change in Tab 1 must add a row here. This is the metrics source. Never overwrite rows.

## Tab 3: `Dashboard` (formulas — reads from Activity log)
Suggested metrics (build with COUNTIF/QUERY over `Activity log`):
- **Pitches sent** = count of Event="pitched"
- **Replies** = count of Event="replied"
- **Reply rate** = Replies ÷ Pitches sent
- **Reply rate by channel** = replies(channel) ÷ pitches(channel), for email vs dm
- **Reply rate by category** = pull from Pipeline join
- **Funnel**: Contacted → Replied → Negotiating → Won (counts + conversion %)
- **Avg time-to-first-reply** = avg(reply timestamp − pitched timestamp) per brand
- **Top hooks** = replies grouped by Hook, ranked (what actually converts)
- **Top subject lines** = replies grouped by Subject line
- **Volume** = pitches per week; wins per month

Example formulas:
```
Pitches sent:  =COUNTIF('Activity log'!C:C,"pitched")
Replies:       =COUNTIF('Activity log'!C:C,"replied")
Reply rate:    =IFERROR(B2/B1,0)
Email pitches: =COUNTIFS('Activity log'!C:C,"pitched",'Activity log'!D:D,"email")
Top hooks:     =QUERY('Activity log'!B:F,"select F, count(B) where C='replied' group by F order by count(B) desc label count(B) 'replies'",1)
```
