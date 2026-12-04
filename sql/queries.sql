USE internship_tracker;
SET @student_id = 101;
SET @as_of = NOW();

-- 1. Application history with role and company. Expected: five rows for Emery.
SELECT a.ApplicationID, s.Name, p.Title, c.CompanyName, a.ApplicationDate,
       a.Status, a.OADeadline
FROM Applications a
JOIN Students s ON s.StudentID = a.StudentID
JOIN Positions p ON p.PositionID = a.PositionID
JOIN Companies c ON c.CompanyID = p.CompanyID
WHERE a.StudentID = @student_id
ORDER BY a.ApplicationDate DESC, a.ApplicationID DESC;

-- 2. Counts by student. Expected: Emery 5 (2 applied, 1 of each other status), Noel 0.
SELECT s.Name, COUNT(a.ApplicationID) AS Total,
       COUNT(CASE WHEN a.Status = 'Applied' THEN 1 END) AS Applied,
       COUNT(CASE WHEN a.Status = 'Interviewing' THEN 1 END) AS Interviewing,
       COUNT(CASE WHEN a.Status = 'Rejected' THEN 1 END) AS Rejected,
       COUNT(CASE WHEN a.Status = 'Offered' THEN 1 END) AS Offered
FROM Students s
LEFT JOIN Applications a ON a.StudentID = s.StudentID
GROUP BY s.StudentID, s.Name
ORDER BY Total DESC, s.Name;

-- 3. Active assessments in the next seven days. Expected: 101 immediately after seeding.
SELECT a.ApplicationID, p.Title, c.CompanyName, a.OADeadline
FROM Applications a
JOIN Positions p ON p.PositionID = a.PositionID
JOIN Companies c ON c.CompanyID = p.CompanyID
WHERE a.StudentID = @student_id AND a.Status IN ('Applied', 'Interviewing')
  AND a.OADeadline >= @as_of AND a.OADeadline < @as_of + INTERVAL 7 DAY
ORDER BY a.OADeadline, a.ApplicationID;

-- 4. Interview history, including technical rounds. Expected: two rows for 101.
SELECT a.ApplicationID, p.Title, i.InterviewDate, i.InterviewType,
       COALESCE(i.Outcome, 'Pending') AS Outcome
FROM Interviews i
JOIN Applications a ON a.ApplicationID = i.ApplicationID
JOIN Positions p ON p.PositionID = a.PositionID
WHERE a.StudentID = @student_id
ORDER BY i.InterviewDate, i.InterviewID;

-- 5. Documents including applications with none. Expected: six rows, two for 101.
SELECT a.ApplicationID, d.DocumentType, d.FileName, d.UploadDate
FROM Applications a
LEFT JOIN Documents d ON d.ApplicationID = a.ApplicationID
WHERE a.StudentID = @student_id
ORDER BY a.ApplicationID, d.DocumentID;

-- 6. Open roles the student has never applied to, including roles without deadlines.
-- Expected to include position 103 (Accessibility Intern).
SELECT p.PositionID, p.Title, c.CompanyName, p.Location, p.Deadline
FROM Positions p
JOIN Companies c ON c.CompanyID = p.CompanyID
WHERE (p.Deadline IS NULL OR p.Deadline >= DATE(@as_of))
  AND NOT EXISTS (
    SELECT 1 FROM Applications a
    WHERE a.PositionID = p.PositionID AND a.StudentID = @student_id
  )
ORDER BY p.Deadline IS NULL, p.Deadline, p.PositionID;

-- 7. Company application and offer totals, including companies with zero applications.
-- Expected: Willow Studio 2 applications, Juniper Design 0.
SELECT c.CompanyName, COUNT(a.ApplicationID) AS Applications,
       COUNT(CASE WHEN a.Status = 'Offered' THEN 1 END) AS Offers
FROM Companies c
LEFT JOIN Positions p ON p.CompanyID = c.CompanyID
LEFT JOIN Applications a ON a.PositionID = p.PositionID
GROUP BY c.CompanyID, c.CompanyName
ORDER BY Applications DESC, c.CompanyName;

-- 8. Verify status changes and cascading deletes without retaining edits.
START TRANSACTION;
UPDATE Applications SET Status = 'Interviewing' WHERE ApplicationID = 102;
SELECT Status FROM Applications WHERE ApplicationID = 102; -- Interviewing
DELETE FROM Applications WHERE ApplicationID = 101;
SELECT
  (SELECT COUNT(*) FROM Interviews WHERE ApplicationID = 101) AS InterviewsRemaining,
  (SELECT COUNT(*) FROM Documents WHERE ApplicationID = 101) AS DocumentsRemaining;
-- Expected: 0 interviews and 0 documents remaining.
ROLLBACK;
