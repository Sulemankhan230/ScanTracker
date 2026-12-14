USE scan_tracker_project;

INSERT INTO requests
    (request_id, Title, Requesting_department, Received_date)
VALUES
    (1, 'New student enrollment', 'Admissions', '2026-11-10'),
    (2, 'Tuition fee payment', 'Finance', '2026-10-27'),
    (3, 'Enrollment confirmation', 'Student Services', '2026-11-16');

INSERT INTO documents
    (document_id, request_id, document_name)
VALUES
    (1, 1, 'Transcript'),
    (2, 1, 'Signed enrollment form'),
    (3, 2, 'Tuition fee receipt'),
    (4, 2, 'Payment approval form'),
    (5, 3, 'Enrollment confirmation letter');

INSERT INTO scan_attempts
    (Attempt_id, Document_id, Attempt_number, Scanned_at, Result, Failure_reason)
VALUES
    (1, 1, 1, '2026-11-12 09:40:00', 'FAIL', 'Scanner signal lost'),
    (2, 1, 2, '2026-11-12 09:55:00', 'PASS', NULL),
    (3, 3, 1, '2026-10-28 10:20:00', 'FAIL', 'Receipt amount cut off'),
    (4, 4, 1, '2026-10-28 10:35:00', 'PASS', NULL);