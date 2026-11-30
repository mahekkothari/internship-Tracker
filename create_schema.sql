CREATE DATABASE IF NOT EXISTS internship_tracker
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_0900_ai_ci;

USE internship_tracker;

CREATE TABLE IF NOT EXISTS Students (
  StudentID INT UNSIGNED NOT NULL AUTO_INCREMENT,
  Name VARCHAR(100) NOT NULL,
  Email VARCHAR(255) NOT NULL,
  PRIMARY KEY (StudentID),
  UNIQUE KEY uq_students_email (Email)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS Companies (
  CompanyID INT UNSIGNED NOT NULL AUTO_INCREMENT,
  CompanyName VARCHAR(150) NOT NULL,
  Industry VARCHAR(100),
  Location VARCHAR(150),
  PRIMARY KEY (CompanyID)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS Positions (
  PositionID INT UNSIGNED NOT NULL AUTO_INCREMENT,
  CompanyID INT UNSIGNED NOT NULL,
  Title VARCHAR(150) NOT NULL,
  Location VARCHAR(150),
  Deadline DATE,
  PRIMARY KEY (PositionID),
  KEY idx_positions_company (CompanyID),
  CONSTRAINT fk_positions_company
    FOREIGN KEY (CompanyID) REFERENCES Companies (CompanyID)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS Applications (
  ApplicationID INT UNSIGNED NOT NULL AUTO_INCREMENT,
  StudentID INT UNSIGNED NOT NULL,
  PositionID INT UNSIGNED NOT NULL,
  ApplicationDate DATE NOT NULL,
  Status ENUM('Applied', 'Interviewing', 'Rejected', 'Offered') NOT NULL DEFAULT 'Applied',
  OADeadline DATETIME NULL,
  PRIMARY KEY (ApplicationID),
  KEY idx_applications_student (StudentID),
  KEY idx_applications_position (PositionID),
  KEY idx_applications_status_date (Status, ApplicationDate),
  CONSTRAINT fk_applications_student
    FOREIGN KEY (StudentID) REFERENCES Students (StudentID),
  CONSTRAINT fk_applications_position
    FOREIGN KEY (PositionID) REFERENCES Positions (PositionID)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS Interviews (
  InterviewID INT UNSIGNED NOT NULL AUTO_INCREMENT,
  ApplicationID INT UNSIGNED NOT NULL,
  InterviewDate DATETIME NOT NULL,
  InterviewType VARCHAR(50) NOT NULL,
  Outcome VARCHAR(100),
  PRIMARY KEY (InterviewID),
  KEY idx_interviews_application_date (ApplicationID, InterviewDate),
  CONSTRAINT fk_interviews_application
    FOREIGN KEY (ApplicationID) REFERENCES Applications (ApplicationID)
    ON DELETE CASCADE
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS Documents (
  DocumentID INT UNSIGNED NOT NULL AUTO_INCREMENT,
  ApplicationID INT UNSIGNED NOT NULL,
  DocumentType VARCHAR(50) NOT NULL,
  FileName VARCHAR(255) NOT NULL,
  UploadDate DATE NOT NULL,
  PRIMARY KEY (DocumentID),
  KEY idx_documents_application (ApplicationID),
  CONSTRAINT fk_documents_application
    FOREIGN KEY (ApplicationID) REFERENCES Applications (ApplicationID)
    ON DELETE CASCADE
) ENGINE=InnoDB;
