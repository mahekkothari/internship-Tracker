USE internship_tracker;

-- READ: show existing applications with company and position information.
SELECT a.ApplicationID, s.Name AS Student, c.CompanyName, p.Title,
       DATE_FORMAT(a.ApplicationDate, '%Y-%m-%d') AS ApplicationDate,
       a.Status, a.OADeadline
FROM Applications AS a
JOIN Students AS s ON s.StudentID = a.StudentID
JOIN Positions AS p ON p.PositionID = a.PositionID
JOIN Companies AS c ON c.CompanyID = p.CompanyID
ORDER BY a.ApplicationID;

-- READ: show documents attached to applications.
SELECT d.DocumentID, d.ApplicationID, s.Name AS Student,
       d.DocumentType, d.FileName,
       DATE_FORMAT(d.UploadDate, '%Y-%m-%d') AS UploadDate
FROM Documents AS d
JOIN Applications AS a ON a.ApplicationID = d.ApplicationID
JOIN Students AS s ON s.StudentID = a.StudentID
ORDER BY d.DocumentID;

START TRANSACTION;

-- CREATE: add an application for an existing student and position.
INSERT INTO Applications (StudentID, PositionID, ApplicationDate, Status, OADeadline)
VALUES (1, 3, CURRENT_DATE(), 'Applied', '2026-12-10 23:59:00');
SET @demo_application_id = LAST_INSERT_ID();
SELECT ApplicationID, StudentID, PositionID,
       DATE_FORMAT(ApplicationDate, '%Y-%m-%d') AS ApplicationDate,
       Status, OADeadline
FROM Applications WHERE ApplicationID = @demo_application_id;

-- Attach a resume to the new application.
INSERT INTO Documents (ApplicationID, DocumentType, FileName, UploadDate)
VALUES (@demo_application_id, 'Resume', 'demo_resume.pdf', CURRENT_DATE());
SET @demo_document_id = LAST_INSERT_ID();
SELECT DocumentID, ApplicationID, DocumentType, FileName,
       DATE_FORMAT(UploadDate, '%Y-%m-%d') AS UploadDate
FROM Documents WHERE DocumentID = @demo_document_id;

-- UPDATE: change its status and verify the result.
UPDATE Applications
SET Status = 'Interviewing'
WHERE ApplicationID = @demo_application_id;
SELECT ApplicationID, StudentID, PositionID,
       DATE_FORMAT(ApplicationDate, '%Y-%m-%d') AS ApplicationDate,
       Status, OADeadline
FROM Applications WHERE ApplicationID = @demo_application_id;

-- UPDATE: change the document filename and verify it.
UPDATE Documents
SET FileName = 'demo_resume_v2.pdf'
WHERE DocumentID = @demo_document_id;
SELECT DocumentID, ApplicationID, DocumentType, FileName,
       DATE_FORMAT(UploadDate, '%Y-%m-%d') AS UploadDate
FROM Documents WHERE DocumentID = @demo_document_id;

-- DELETE: remove the demo application and verify that it is gone.
DELETE FROM Applications WHERE ApplicationID = @demo_application_id;
SELECT COUNT(*) AS remaining_demo_rows
FROM Applications WHERE ApplicationID = @demo_application_id;
SELECT COUNT(*) AS remaining_demo_documents
FROM Documents WHERE DocumentID = @demo_document_id;

ROLLBACK;

-- Custom query: count applications, interviews, and documents by company.
SELECT c.CompanyName,
       COUNT(DISTINCT a.ApplicationID) AS ApplicationCount,
       COUNT(DISTINCT i.InterviewID) AS InterviewCount,
       COUNT(DISTINCT d.DocumentID) AS DocumentCount
FROM Companies AS c
JOIN Positions AS p ON p.CompanyID = c.CompanyID
LEFT JOIN Applications AS a ON a.PositionID = p.PositionID
LEFT JOIN Interviews AS i ON i.ApplicationID = a.ApplicationID
LEFT JOIN Documents AS d ON d.ApplicationID = a.ApplicationID
GROUP BY c.CompanyID, c.CompanyName
ORDER BY ApplicationCount DESC, InterviewCount DESC, DocumentCount DESC, c.CompanyName;

-- Summary statistics for the presentation.
SELECT (SELECT COUNT(*) FROM Applications) AS TotalApplications,
       (SELECT COUNT(*) FROM Interviews) AS TotalInterviews,
       (SELECT COUNT(*) FROM Documents) AS TotalDocuments;
