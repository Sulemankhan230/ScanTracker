CREATE DATABASE IF NOT EXISTS scan_tracker_project;
USE scan_tracker_project;

CREATE TABLE IF NOT EXISTS `requests` (
  `request_id` INT NOT NULL,
  `Title` VARCHAR(1000) NOT NULL,
  `Requesting_department` VARCHAR(50) NOT NULL,
  `Received_date` DATE NOT NULL,
  PRIMARY KEY (`request_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

CREATE TABLE IF NOT EXISTS `documents` (
  `document_id` INT NOT NULL,
  `request_id` INT NOT NULL,
  `document_name` VARCHAR(100) NOT NULL,
  PRIMARY KEY (`document_id`),
  KEY `request_id` (`request_id`),
  CONSTRAINT `B_Document_request`
    FOREIGN KEY (`request_id`) REFERENCES `requests` (`request_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

CREATE TABLE IF NOT EXISTS `scan_attempts` (
  `Attempt_id` INT NOT NULL,
  `Document_id` INT NOT NULL,
  `Attempt_number` INT NOT NULL,
  `Scanned_at` DATETIME NOT NULL,
  `Result` VARCHAR(10) NOT NULL,
  `Failure_reason` VARCHAR(200) DEFAULT NULL,
  PRIMARY KEY (`Attempt_id`),
  UNIQUE KEY `Y_Document_attempt` (`Document_id`, `Attempt_number`),
  CONSTRAINT `X_Attempt_document`
    FOREIGN KEY (`Document_id`) REFERENCES `documents` (`document_id`),
  CONSTRAINT `Z_Attempt_number` CHECK (`Attempt_number` > 0),
  CONSTRAINT `A_Scan_result` CHECK (`Result` IN ('PASS', 'FAIL')),
  CONSTRAINT `B_Failure_reason` CHECK (
    (`Result` = 'PASS' AND `Failure_reason` IS NULL)
    OR
    (`Result` = 'FAIL' AND `Failure_reason` IS NOT NULL)
  )
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
