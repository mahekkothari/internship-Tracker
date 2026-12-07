-- Run once after initialize_data.sql in a fresh demo database.
USE internship_tracker;
START TRANSACTION;
INSERT INTO Students (StudentID, Name, Email) VALUES
  (101, 'Natalie Tran', 'natalie.tran@example.test'),
  (102, 'Noel Reed', 'noel.reed@example.test');
INSERT INTO Companies (CompanyID, CompanyName, Industry, Location)
VALUES (101, 'Willow Studio', NULL, 'Remote'),
       (102, 'Juniper Design', 'Design', 'Remote');
INSERT INTO Positions (PositionID, CompanyID, Title, Location, Deadline)
VALUES (101, 101, 'Design Intern', 'Remote', NULL),
       (102, 101, 'Research Intern', 'Remote', DATE_ADD(CURDATE(), INTERVAL 14 DAY)),
       (103, 101, 'Accessibility Intern', 'Remote', NULL);
INSERT INTO Applications (ApplicationID, StudentID, PositionID, ApplicationDate, Status, OADeadline)
VALUES
  (101, 101, 101, CURDATE() - INTERVAL 5 DAY, 'Interviewing', NOW() + INTERVAL 2 DAY),
  (102, 101, 102, CURDATE() - INTERVAL 4 DAY, 'Applied', NULL),
  (103, 101, 1, CURDATE() - INTERVAL 3 DAY, 'Applied', NOW() - INTERVAL 1 DAY),
  (104, 101, 2, CURDATE() - INTERVAL 3 DAY, 'Rejected', NOW() + INTERVAL 1 DAY),
  (105, 101, 3, CURDATE() - INTERVAL 2 DAY, 'Offered', NULL);
INSERT INTO Interviews (InterviewID, ApplicationID, InterviewDate, InterviewType, Outcome)
VALUES
  (101, 101, NOW() - INTERVAL 1 DAY, 'Phone', 'Advanced to next round'),
  (102, 101, NOW() + INTERVAL 3 DAY, 'Technical', NULL);
INSERT INTO Documents (DocumentID, ApplicationID, DocumentType, FileName, UploadDate)
VALUES
  (101, 101, 'Resume', 'natalie_resume.pdf', CURDATE() - INTERVAL 5 DAY),
  (102, 101, 'Portfolio', 'natalie_portfolio.pdf', CURDATE() - INTERVAL 5 DAY);
COMMIT;
