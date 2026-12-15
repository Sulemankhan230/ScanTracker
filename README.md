# ScanTracker

ScanTracker is a MariaDB project for tracking university enrollment documents and their scan attempts. It records each attempt so staff can see which documents are waiting, which need a retry, and what happened on previous scans. The repository includes fictional sample data.

[ER diagram](ER%20Diagram.md) · [Evidence pictures](Evidence%20Pictures/)

## Run the project

1. Download the repository using **Code → Download ZIP**, then extract the files.
2. Connect DBeaver to a MariaDB server that supports the `utf8mb4_uca1400_ai_ci` collation. Use an account that can create a database and tables.
3. Open and execute the three scripts below in full, in this order.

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

## Optional CRUD test

[CRUD_demo.sql](CRUD_demo.sql) uses `scan_tracker_crud_test`. The DBeaver pictures show the same exercise in a local database named `scan_tracker_setup_test`. You only need one test database. The steps below use the name in the script.

1. Use a fresh MariaDB test database. If `scan_tracker_crud_test` already exists, stop and choose a new unused name in local copies of all three files mentioned here.
2. In local copies of `Create_tables.sql` and `Sample_data.sql`, replace every occurrence of `scan_tracker_project` with `scan_tracker_crud_test`. Run the setup copy first and the sample data copy once.
3. In DBeaver, run the first line of `CRUD_demo.sql` by itself. Check that request 1 exists and document 901 is unused before inserting anything.

```sql
SELECT * FROM requests WHERE request_id = 1;
SELECT * FROM documents WHERE document_id = 901;
```

4. Continue only if the first query returns request 1 and the second returns no rows. Run the remaining statements one at a time. Stop immediately on any error, especially if the insert fails. The update and delete target document 901.

| Check | Result for document 901 |
| --- | --- |
| [Before update](Evidence%20Pictures/Evidence%201.png) | Student enrollment from |
| [After update](Evidence%20Pictures/Evidence%202.png) | Student enrollment form |
| [After deletion](Evidence%20Pictures/Evidence%203.png) | No rows returned |
