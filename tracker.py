"""Queries and business rules for the internship tracker."""
from datetime import date, datetime

from db import fetch, write

STATUSES = ("Applied", "Interviewing", "Offered", "Rejected")
APPLICATIONS = """
    SELECT a.*, p.Title, c.CompanyName
    FROM Applications a
    JOIN Positions p ON p.PositionID = a.PositionID
    JOIN Companies c ON c.CompanyID = p.CompanyID
"""


def students():
    return fetch("SELECT StudentID, Name FROM Students ORDER BY Name, StudentID")


def positions():
    return fetch("""
        SELECT p.PositionID, p.Title, c.CompanyName
        FROM Positions p JOIN Companies c ON c.CompanyID = p.CompanyID
        ORDER BY c.CompanyName, p.Title
    """)


def dashboard(student_id):
    applications = fetch(
        APPLICATIONS + " WHERE a.StudentID = %s ORDER BY a.ApplicationDate DESC, a.ApplicationID DESC",
        (student_id,),
    )
    schedule = fetch("""
        SELECT a.ApplicationID, p.Title, c.CompanyName, i.InterviewDate AS EventDate,
               CONCAT(i.InterviewType, ' interview') AS EventType
        FROM Interviews i
        JOIN Applications a ON a.ApplicationID = i.ApplicationID
        JOIN Positions p ON p.PositionID = a.PositionID
        JOIN Companies c ON c.CompanyID = p.CompanyID
        WHERE a.StudentID = %s AND a.Status IN ('Applied', 'Interviewing')
          AND i.InterviewDate >= NOW()
        UNION ALL
        SELECT a.ApplicationID, p.Title, c.CompanyName, a.OADeadline, 'Online assessment'
        FROM Applications a
        JOIN Positions p ON p.PositionID = a.PositionID
        JOIN Companies c ON c.CompanyID = p.CompanyID
        WHERE a.StudentID = %s AND a.Status IN ('Applied', 'Interviewing')
          AND a.OADeadline >= NOW()
        ORDER BY EventDate, ApplicationID, EventType
    """, (student_id, student_id))
    totals = {status: 0 for status in STATUSES}
    for application in applications:
        totals[application["Status"]] += 1
    return applications, schedule, totals


def application(application_id):
    rows = fetch(APPLICATIONS + " WHERE a.ApplicationID = %s", (application_id,))
    return rows[0] if rows else None


def details(application_id):
    interviews = fetch("""
        SELECT * FROM Interviews WHERE ApplicationID = %s
        ORDER BY InterviewDate, InterviewID
    """, (application_id,))
    documents = fetch("""
        SELECT * FROM Documents WHERE ApplicationID = %s
        ORDER BY UploadDate DESC, DocumentID DESC
    """, (application_id,))
    return interviews, documents


def required_text(form, field, label, limit):
    value = form.get(field, "").strip()
    if not 1 <= len(value) <= limit:
        raise ValueError(f"{label} must be between 1 and {limit} characters.")
    return value


def parse_datetime(value):
    timestamp = datetime.fromisoformat(value)
    if timestamp.tzinfo is not None or timestamp.year < 1000:
        raise ValueError("Use a local date and time.")
    return timestamp


def save_application(form, student_id, application_id=None):
    status = form.get("status")
    if status not in STATUSES:
        raise ValueError("Select a valid status.")
    applied = date.fromisoformat(form.get("application_date", ""))
    if applied.year < 1000:
        raise ValueError("Enter a valid application date.")
    deadline = form.get("oa_deadline")
    values = (applied, status, parse_datetime(deadline) if deadline else None)
    if application_id is not None:
        write("""
            UPDATE Applications SET ApplicationDate = %s, Status = %s, OADeadline = %s
            WHERE ApplicationID = %s
        """, (*values, application_id))
        return application_id
    position_id = form.get("position_id", type=int)
    if not position_id or not fetch(
        "SELECT PositionID FROM Positions WHERE PositionID = %s", (position_id,)
    ):
        raise ValueError("Select a valid position.")
    return write("""
        INSERT INTO Applications (StudentID, PositionID, ApplicationDate, Status, OADeadline)
        VALUES (%s, %s, %s, %s, %s)
    """, (student_id, position_id, *values))


def schedule_interview(application_id, form):
    outcome = form.get("outcome", "").strip()
    if len(outcome) > 100:
        raise ValueError("Outcome must be at most 100 characters.")
    write("""
        INSERT INTO Interviews (ApplicationID, InterviewDate, InterviewType, Outcome)
        VALUES (%s, %s, %s, %s)
    """, (application_id, parse_datetime(form.get("interview_date", "")),
          required_text(form, "interview_type", "Interview type", 50), outcome or None))


def update_interview(application_id, interview_id, form):
    outcome = form.get("outcome", "").strip()
    if len(outcome) > 100:
        raise ValueError("Outcome must be at most 100 characters.")
    write("""
        UPDATE Interviews SET InterviewDate = %s, InterviewType = %s, Outcome = %s
        WHERE InterviewID = %s AND ApplicationID = %s
    """, (parse_datetime(form.get("interview_date", "")),
          required_text(form, "interview_type", "Interview type", 50),
          outcome or None, interview_id, application_id))


def add_document(application_id, form):
    write("""
        INSERT INTO Documents (ApplicationID, DocumentType, FileName, UploadDate)
        VALUES (%s, %s, %s, CURDATE())
    """, (application_id, required_text(form, "document_type", "Document type", 50),
          required_text(form, "file_name", "Filename", 255)))

def delete_application(application_id):
    """Delete an application and all associated interviews and documents."""
    write("DELETE FROM Interviews WHERE ApplicationID = %s", (application_id,))
    write("DELETE FROM Documents WHERE ApplicationID = %s", (application_id,))
    write("DELETE FROM Applications WHERE ApplicationID = %s", (application_id,))