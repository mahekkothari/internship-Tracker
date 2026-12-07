USE internship_tracker;

INSERT INTO Students (StudentID, Name, Email) VALUES
  (1, 'Alex Rivera', 'alex.rivera@example.test'),
  (2, 'Jordan Lee', 'jordan.lee@example.test'),
  (3, 'Taylor Morgan', 'taylor.morgan@example.test'),
  (4, 'Casey Patel', 'casey.patel@example.test'),
  (5, 'Riley Chen', 'riley.chen@example.test'),
  (6, 'Avery Kim', 'avery.kim@example.test'),
  (7, 'Cameron Brooks', 'cameron.brooks@example.test'),
  (8, 'Quinn Davis', 'quinn.davis@example.test'),
  (9, 'Morgan Ellis', 'morgan.ellis@example.test'),
  (10, 'Jamie Park', 'jamie.park@example.test'),
  (11, 'Skyler Nguyen', 'skyler.nguyen@example.test'),
  (12, 'Drew Martinez', 'drew.martinez@example.test'),
  (13, 'Reese Thompson', 'reese.thompson@example.test'),
  (14, 'Parker Singh', 'parker.singh@example.test'),
  (15, 'Samira Ali', 'samira.ali@example.test');

INSERT INTO Companies (CompanyID, CompanyName, Industry, Location) VALUES
  (1, 'Northstar Software', 'Software', 'San Jose, CA'),
  (2, 'Blue Oak Health', 'Healthcare', 'San Francisco, CA'),
  (3, 'Cedar Finance', 'Financial Services', 'New York, NY'),
  (4, 'Bright Cart', 'E-Commerce', 'Seattle, WA'),
  (5, 'Atlas Mobility', 'Transportation', 'Austin, TX'),
  (6, 'Summit Analytics', 'Data Analytics', 'Boston, MA'),
  (7, 'Harbor Games', 'Gaming', 'Los Angeles, CA'),
  (8, 'Greenfield Energy', 'Energy', 'Denver, CO'),
  (9, 'Silverline Media', 'Media', 'Chicago, IL'),
  (10, 'Cloud Harbor', 'Cloud Services', 'Redmond, WA'),
  (11, 'Pulse Robotics', 'Robotics', 'Pittsburgh, PA'),
  (12, 'Sunrise Education', 'Education', 'San Diego, CA'),
  (13, 'Maple Logistics', 'Logistics', 'Atlanta, GA'),
  (14, 'Orion Security', 'Cybersecurity', 'Washington, DC'),
  (15, 'Riverbend Labs', 'Biotechnology', 'Cambridge, MA');

INSERT INTO Positions (PositionID, CompanyID, Title, Location, Deadline) VALUES
  (1, 1, 'Software Engineering Intern', 'San Jose, CA', '2026-12-15'),
  (2, 2, 'Data Engineering Intern', 'San Francisco, CA', '2026-12-18'),
  (3, 3, 'Business Analyst Intern', 'New York, NY', '2026-12-20'),
  (4, 4, 'Product Management Intern', 'Seattle, WA', '2026-12-16'),
  (5, 5, 'Mobile Developer Intern', 'Austin, TX', '2026-12-22'),
  (6, 6, 'Data Science Intern', 'Boston, MA', '2026-12-19'),
  (7, 7, 'Game Design Intern', 'Los Angeles, CA', '2026-12-21'),
  (8, 8, 'Systems Engineering Intern', 'Denver, CO', '2026-12-17'),
  (9, 9, 'Marketing Analytics Intern', 'Chicago, IL', '2026-12-23'),
  (10, 10, 'Cloud Platform Intern', 'Redmond, WA', '2026-12-24'),
  (11, 11, 'Robotics Software Intern', 'Pittsburgh, PA', '2026-12-26'),
  (12, 12, 'UX Research Intern', 'San Diego, CA', '2026-12-27'),
  (13, 13, 'Operations Analyst Intern', 'Atlanta, GA', '2026-12-28'),
  (14, 14, 'Security Engineering Intern', 'Washington, DC', '2026-12-29'),
  (15, 15, 'Bioinformatics Intern', 'Cambridge, MA', '2026-12-30');

INSERT INTO Applications
  (ApplicationID, StudentID, PositionID, ApplicationDate, Status, OADeadline) VALUES
  (1, 1, 1, '2026-10-01', 'Applied', '2026-12-03 23:59:00'),
  (2, 2, 2, '2026-10-02', 'Interviewing', '2026-10-09 23:59:00'),
  (3, 3, 3, '2026-10-03', 'Rejected', '2026-10-10 23:59:00'),
  (4, 4, 4, '2026-10-04', 'Offered', '2026-10-11 23:59:00'),
  (5, 5, 5, '2026-10-05', 'Interviewing', '2026-10-12 23:59:00'),
  (6, 6, 6, '2026-10-06', 'Rejected', '2026-10-13 23:59:00'),
  (7, 7, 7, '2026-10-07', 'Interviewing', '2026-10-14 23:59:00'),
  (8, 8, 8, '2026-10-08', 'Offered', '2026-10-15 23:59:00'),
  (9, 9, 9, '2026-10-09', 'Interviewing', '2026-10-16 23:59:00'),
  (10, 10, 10, '2026-10-10', 'Rejected', '2026-10-17 23:59:00'),
  (11, 11, 11, '2026-10-11', 'Interviewing', '2026-10-18 23:59:00'),
  (12, 12, 12, '2026-10-12', 'Offered', '2026-10-19 23:59:00'),
  (13, 13, 13, '2026-10-13', 'Interviewing', '2026-10-20 23:59:00'),
  (14, 14, 14, '2026-11-14', 'Applied', '2026-12-04 23:59:00'),
  (15, 15, 15, '2026-11-15', 'Applied', '2026-12-05 23:59:00'),
  (16, 1, 2, '2026-10-16', 'Interviewing', '2026-10-23 23:59:00'),
  (17, 2, 3, '2026-10-17', 'Offered', '2026-10-24 23:59:00'),
  (18, 3, 4, '2026-11-18', 'Applied', '2026-12-06 23:59:00'),
  (19, 4, 5, '2026-11-19', 'Applied', '2026-12-07 23:59:00'),
  (20, 5, 6, '2026-11-20', 'Applied', '2026-12-08 23:59:00');

INSERT INTO Interviews
  (InterviewID, ApplicationID, InterviewDate, InterviewType, Outcome) VALUES
  (1, 2, '2026-10-20 10:00:00', 'Phone', 'Advanced to next round'),
  (2, 3, '2026-10-21 11:00:00', 'Video', 'Rejected'),
  (3, 4, '2026-10-22 09:00:00', 'Video', 'Offer received'),
  (4, 5, '2026-10-23 13:00:00', 'Phone', 'Advanced to next round'),
  (5, 6, '2026-10-24 14:00:00', 'Video', 'Rejected'),
  (6, 7, '2026-10-25 10:30:00', 'Technical', 'Advanced to next round'),
  (7, 8, '2026-10-26 15:00:00', 'Video', 'Offer received'),
  (8, 9, '2026-10-27 09:30:00', 'Phone', 'Advanced to next round'),
  (9, 10, '2026-10-28 11:30:00', 'Technical', 'Rejected'),
  (10, 11, '2026-10-29 13:30:00', 'Video', 'Advanced to next round'),
  (11, 12, '2026-10-30 10:00:00', 'Video', 'Offer received'),
  (12, 13, '2026-10-31 14:00:00', 'Phone', 'Advanced to next round'),
  (13, 16, '2026-11-02 09:00:00', 'Phone', 'Advanced to next round'),
  (14, 16, '2026-11-09 10:00:00', 'Technical', 'Advanced to next round'),
  (15, 17, '2026-11-10 11:00:00', 'Video', 'Offer received');

INSERT INTO Documents
  (DocumentID, ApplicationID, DocumentType, FileName, UploadDate) VALUES
  (1, 1, 'Resume', 'alex_rivera_resume.pdf', '2026-10-01'),
  (2, 2, 'Resume', 'jordan_lee_resume.pdf', '2026-10-02'),
  (3, 3, 'Resume', 'taylor_morgan_resume.pdf', '2026-10-03'),
  (4, 4, 'Resume', 'casey_patel_resume.pdf', '2026-10-04'),
  (5, 5, 'Resume', 'riley_chen_resume.pdf', '2026-10-05'),
  (6, 6, 'Resume', 'avery_kim_resume.pdf', '2026-10-06'),
  (7, 7, 'Resume', 'cameron_brooks_resume.pdf', '2026-10-07'),
  (8, 8, 'Resume', 'quinn_davis_resume.pdf', '2026-10-08'),
  (9, 9, 'Resume', 'morgan_ellis_resume.pdf', '2026-10-09'),
  (10, 10, 'Resume', 'jamie_park_resume.pdf', '2026-10-10'),
  (11, 11, 'Resume', 'skyler_nguyen_resume.pdf', '2026-10-11'),
  (12, 12, 'Resume', 'drew_martinez_resume.pdf', '2026-10-12'),
  (13, 1, 'Cover Letter', 'alex_rivera_cover_letter.pdf', '2026-10-01'),
  (14, 4, 'Cover Letter', 'casey_patel_cover_letter.pdf', '2026-10-04'),
  (15, 16, 'Resume', 'alex_rivera_data_resume.pdf', '2026-10-16');
