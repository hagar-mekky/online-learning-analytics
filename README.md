# Online Learning Analytics

Project exploring student engagement, course completion, and feedback for an online learning platform.

## Data

All data lives in the `Data/` folder (CSV files) and is **not** modified by this project.

| Table | Rows |
|---|---|
| Students | 600 |
| Courses | 100 |
| Enrollments | 1,500 |
| Feedback | 700 |
| Progress | 12,000 |

## Key findings (computed from the actual data)

**Overall completion**
- Completion rate: **39.27%** (589 completed out of 1,500 enrollments)
- Dropout rate: **18.47%** (277 dropped out of 1,500 enrollments)
- In Progress: 42.27% (634 enrollments)

**Feedback**
- Average rating: **3.92 / 5**
- Rating distribution: 1★: 23, 2★: 49, 3★: 136, 4★: 246, 5★: 246

**Progress**
- Average **latest** progress per enrollment: **73.90%**
  - This is computed from `vw_StudentProgress`, which returns one row per enrollment using only that enrollment's most recent progress record (`LatestProgressPercent`).
  - The Power BI dashboard's **Average Progress** measure (`AVERAGE(Progress[ProgressPercent])` in the semantic model) shows **42.86%**. It differs because the dashboard measure averages **every** progress row in the `Progress` table (all 12,000 records, including early/low progress), not just the latest per enrollment.

**Top 5 courses by completion rate**
| Course | Category | Completion Rate | Enrollments |
|---|---|---|---|
| Excel Analytics Foundations | Data Analytics | 70.00% | 10 |
| Generative AI Workshop | AI and Machine Learning | 66.67% | 15 |
| Customer Segmentation Masterclass | Marketing | 66.67% | 12 |
| Web Performance Capstone | Web Development | 64.29% | 14 |
| Risk Management Intermediate | Project Management | 62.50% | 16 |

**Average latest progress by category**
- Design and UX: 76.41%
- Cybersecurity: 75.02%
- Data Analytics: 74.31%
- Project Management: 74.26%
- Cloud Computing: 73.91%
- Business: 73.82%
- AI and Machine Learning: 73.37%
- Marketing: 73.29%
- Web Development: 73.01%
- Programming: 71.65%

**Average rating by category** (same method as the dashboard: `AVERAGE(Feedback[Rating])`, so each feedback record counts equally and the result is weighted by the number of feedback records in the category)
- Data Analytics: 4.16 (55 records)
- Project Management: 4.10 (78 records)
- Cybersecurity: 3.99 (71 records)
- AI and Machine Learning: 3.99 (71 records)
- Programming: 3.93 (73 records)
- Business: 3.88 (67 records)
- Design and UX: 3.84 (76 records)
- Cloud Computing: 3.81 (72 records)
- Marketing: 3.76 (63 records)
- Web Development: 3.76 (74 records)

No student names are included in this report.

## SQL

- `create.sql` — creates the `OnlineLearningDB` database and all tables.
- `bulking.sql` — bulk-imports the CSV files. Replace the `<CSV_FOLDER_PATH>` placeholder at the top with the folder containing the CSVs before running.
- `view.sql` — defines `vw_StudentProgress` (one row per enrollment via `ROW_NUMBER`, latest progress only, divide-by-zero guarded with `NULLIF`) and `vw_CourseFeedback`.

## Notebook

`Python/OnlineLearning (1).ipynb` runs locally with no Google Colab dependency. All data paths are relative to `../Data/`. Required packages are listed in `requirements.txt`:

```
pip install -r requirements.txt
```

## Semantic model (read-only reference)

The Power BI semantic model (`PowerBi/Online Learning Analysis.SemanticModel`) defines the measures used by the report, including `Completion Rate` (`DIVIDE([Completed Enrollments], [Total Enrollments], 0)`), `Dropout Rate`, `Average Progress` (`AVERAGE(Progress[ProgressPercent])`), and `Average Rating` (`AVERAGE(Feedback[Rating])`). These were inspected read-only to explain the figures above; the model itself was not changed.
