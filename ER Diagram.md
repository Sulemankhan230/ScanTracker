# ScanTracker ER Diagram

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

**PK** means primary key. **FK** means foreign key.

- A request can contain zero or more documents. Each document belongs to exactly one request.
- A document can have zero or more scan attempts. Each attempt belongs to exactly one document.
