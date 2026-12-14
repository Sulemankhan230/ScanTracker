USE scan_tracker_project;

## Documents waiting for their first scan
SELECT d.document_name AS Document_name
FROM documents AS d
LEFT JOIN scan_attempts AS a
    ON d.document_id = a.Document_id
WHERE a.Attempt_id IS NULL
ORDER BY d.document_id;

## Documents whose latest scan failed
SELECT d.document_name AS Document_name,
       a.Failure_reason
FROM documents AS d
JOIN scan_attempts AS a
    ON d.document_id = a.Document_id
WHERE a.Attempt_number = (
    SELECT MAX(s.Attempt_number)
    FROM scan_attempts AS s
    WHERE s.Document_id = d.document_id
)
AND a.Result = 'FAIL'
ORDER BY d.document_id;

## history for request 1
SELECT r.Title AS Request_title,
       d.document_name AS Document_name,
       a.Attempt_number,
       a.Scanned_at,
       a.Result,
       a.Failure_reason
FROM requests AS r
JOIN documents AS d
    ON r.request_id = d.request_id
LEFT JOIN scan_attempts AS a
    ON d.document_id = a.Document_id
WHERE r.request_id = 1
ORDER BY d.document_id, a.Attempt_number;

## Number of scan attempts per department
SELECT r.Requesting_department,
       COUNT(a.Attempt_id) AS Total_attempts
FROM requests AS r
LEFT JOIN documents AS d
    ON r.request_id = d.request_id
LEFT JOIN scan_attempts AS a
    ON d.document_id = a.Document_id
GROUP BY r.Requesting_department
ORDER BY r.Requesting_department;
