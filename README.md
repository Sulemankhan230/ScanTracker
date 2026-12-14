# ScanTracker

ScanTracker is a MariaDB project for tracking university enrollment documents and their scan attempts. It records each attempt so staff can see which documents are waiting, which need a retry, and what happened on previous scans. The repository includes fictional sample data.

## Run the project

1. Download the repository using **Code → Download ZIP**, then extract the files.
2. Connect DBeaver to a MariaDB server that supports the `utf8mb4_uca1400_ai_ci` collation. Use an account that can create a database and tables.
3. Open and execute each script in full, in this order.

| File | What it does |
| --- | --- |
| [Create_tables.sql](Create_tables.sql) | Creates the `scan_tracker_project` database and the `requests`, `documents`, and `scan_attempts` tables. |
| [Sample_data.sql](Sample_data.sql) | Inserts three fictional requests, five documents, and four scan attempts. Run this once against the empty tables. |
| [Scan_queries.sql](Scan_queries.sql) | Shows documents awaiting a first scan, documents whose latest attempt failed, the scan history for request 1, and scan attempt counts by department. |

For the first run, use a MariaDB instance without an existing `scan_tracker_project` database. If you already have that database and want an isolated test, make local copies of the three scripts and change `scan_tracker_project` to the same new database name throughout all three copies.

## Expected results

- **Waiting for a first scan** — Signed enrollment form and Enrollment confirmation letter.
- **Needs a retry** — Tuition fee receipt, with the reason `Receipt amount cut off`.
- **Scan history for request 1** — The Transcript failed on attempt 1 and passed on attempt 2. The Signed enrollment form appears without an attempt.
- **Attempt counts by department** — Admissions 2, Finance 2, Student Services 0.
