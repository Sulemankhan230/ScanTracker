USE scan_tracker_setup_test;

## Insert a temporary document
INSERT INTO documents (document_id, request_id, document_name)
VALUES (901, 1, 'Student enrollment from');

## Check the document before updating
SELECT * FROM documents
WHERE document_id = 901;

## Correct the spelling mistake
UPDATE documents
SET document_name = 'Student enrollment form'
WHERE document_id = 901;

## Check the updated document
SELECT * FROM documents
WHERE document_id = 901;

## Delete the temporary document
DELETE FROM documents
WHERE document_id = 901;

## Confirm that the document was deleted
SELECT * FROM documents
WHERE document_id = 901;
