# ScanTracker

ScanTracker is a MariaDB project for tracking university enrollment documents and their scan attempts. It records each attempt so staff can see which documents are waiting, which need a retry, and what happened on previous scans. The repository includes fictional sample data.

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

## Database design

[Editable Mermaid source](ScanTracker.mmd)

```mermaid
erDiagram
    direction LR
    requests {
        INT request_id PK
        VARCHAR(1000) Title
        VARCHAR(50) Requesting_department
        DATE Received_date
    }
    documents {
        INT document_id PK
        INT request_id FK
        VARCHAR(100) document_name
    }
    scan_attempts {
        INT Attempt_id PK
        INT Document_id FK
        INT Attempt_number
        DATETIME Scanned_at
        VARCHAR(10) Result
        VARCHAR(200) Failure_reason
    }
    requests ||..o{ documents : contains
    documents ||..o{ scan_attempts : has
```

Each request has zero or more documents. Each document has zero or more attempts. Both foreign keys are required. The combination of Document_id and Attempt_number must be unique. A failed scan requires a non-NULL reason and a passed scan requires NULL.

## Optional CRUD demonstration in a separate database

1. Use **local copies** of Create_tables.sql and Sample_data.sql. Replace every occurrence of `scan_tracker_project` in those two copies with `scan_tracker_crud_test`. Use a fresh, unused database name. If that test database exists already, stop and choose another unused name in both copies and the demo script.
2. Run the setup copy followed by the sample data copy once. Leave your original project files unchanged.
3. Open [CRUD_demo.sql](CRUD_demo.sql). Execute each statement separately, starting with USE. Confirm the first SELECT returns no rows. Stop if it returns a row or any statement fails.
4. Check that document 901 changes from “Test enrollment from” to “Test enrollment form”. The last SELECT should return no rows. The five original documents should remain.

## Expected results

- **Waiting for a first scan** — Signed enrollment form and Enrollment confirmation letter.
- **Needs a retry** — Tuition fee receipt, with the reason `Receipt amount cut off`.
- **Scan history for request 1** — The Transcript failed on attempt 1 and passed on attempt 2. The Signed enrollment form appears without an attempt.
- **Attempt counts by department** — Admissions 2, Finance 2, Student Services 0.

