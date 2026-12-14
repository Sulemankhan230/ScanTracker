Create Database If NOT EXISTS scan_tracker_project;
USE scan_tracker_project;
CREATE TABLE `requests` (
  `request_id` int(11) NOT NULL,
  `tiltle` varchar(1000) DEFAULT NULL,
  `requesting_Departments` varchar(50) DEFAULT NULL,
  `recieved_date` date DEFAULT NULL,
  PRIMARY KEY (`request_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

 CREATE TABLE `documents` (
  `document_id` int(11) NOT NULL,
  `request_id` int(11) NOT NULL,
  `document_name` varchar(100) NOT NULL,
  PRIMARY KEY (`document_id`),
  KEY `request_id` (`request_id`),
  CONSTRAINT `1` FOREIGN KEY (`request_id`) REFERENCES `requests` (`request_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
 
 CREATE TABLE `scan_attempts` (
  `Attempt_id` int(11) NOT NULL,
  `Document_id` int(11) NOT NULL,
  `Attempt_number` int(11) NOT NULL,
  `Scanned_at` datetime NOT NULL,
  `Result` varchar(10) NOT NULL,
  `Failure_reason` varchar(200) DEFAULT NULL,
  PRIMARY KEY (`Attempt_id`),
  UNIQUE KEY `Y_Document_attempt` (`Document_id`,`Attempt_number`),
  CONSTRAINT `X_Attempt_document` FOREIGN KEY (`Document_id`) REFERENCES `documents` (`document_id`),
  CONSTRAINT `Z_Attempt_number` CHECK (`Attempt_number` > 0),
  CONSTRAINT `A_Scan_result` CHECK (`Result` in ('PASS','FAIL'))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;