-- Use only in a fresh test copy loaded with Sample_data.sql.
-- Run one statement at a time. Stop on any error.
USE scan_tracker_crud_test;

-- Check first. Stop if this returns a row.
SELECT document_id, request_id, document_name
FROM documents WHERE document_id = 901;

INSERT INTO documents (document_id, request_id, document_name)
VALUES (901, 1, 'Test enrollment from');

SELECT document_id, request_id, document_name
FROM documents WHERE document_id = 901;

-- Correct the spelling of "form" on this test document only.
UPDATE documents
SET document_name = 'Test enrollment form'
WHERE document_id = 901 AND request_id = 1
  AND document_name = 'Test enrollment from';

SELECT document_id, request_id, document_name
FROM documents WHERE document_id = 901;

DELETE FROM documents
WHERE document_id = 901 AND request_id = 1
  AND document_name = 'Test enrollment form';

-- Expected: no rows.
SELECT document_id, request_id, document_name
FROM documents WHERE document_id = 901;
