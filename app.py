import os
import secrets
from datetime import date
from hmac import compare_digest

import mysql.connector
from flask import (
    Flask, abort, flash, redirect, render_template, request, session, url_for,
)

import db
import tracker

app = Flask(__name__)
app.secret_key = os.getenv("FLASK_SECRET_KEY") or secrets.token_hex(32)
app.teardown_appcontext(db.close)


@app.context_processor
def template_context():
    if "csrf_token" not in session:
        session["csrf_token"] = secrets.token_urlsafe(32)
    return {"csrf_token": session["csrf_token"], "statuses": tracker.STATUSES}


@app.before_request
def validate_post():
    if request.method == "POST":
        token = request.form.get("csrf_token", "")
        expected = session.get("csrf_token")
        if expected is None or not compare_digest(token.encode(), expected.encode()):
            abort(400)


@app.errorhandler(mysql.connector.Error)
def database_error(error):
    app.logger.error("MySQL request failed: %s", error)
    return render_template("error.html"), 503


def find_application(application_id):
    application = tracker.application(application_id)
    if application is None:
        abort(404)
    return application


@app.get("/")
def dashboard():
    students = tracker.students()
    student_id = request.args.get("student", type=int)
    if student_id is None and students:
        student_id = next(
            (student["StudentID"] for student in students if student["StudentID"] == 101),
            students[0]["StudentID"],
        )
    student = next((student for student in students if student["StudentID"] == student_id), None)
    if student is None and students:
        abort(404)
    rows, schedule, totals = tracker.dashboard(student_id)
    status = request.args.get("status", "")
    if status and status not in tracker.STATUSES:
        abort(400)
    shown = [row for row in rows if not status or row["Status"] == status]
    return render_template("dashboard.html", students=students, student=student,
                           student_id=student_id, rows=shown, schedule=schedule,
                           totals=totals, total=len(rows), status=status)


@app.route("/students/<int:student_id>/applications/new", methods=["GET", "POST"])
def new_application(student_id):
    if student_id not in {student["StudentID"] for student in tracker.students()}:
        abort(404)
    if request.method == "POST":
        try:
            application_id = tracker.save_application(request.form, student_id)
        except ValueError as error:
            flash(str(error))
        else:
            flash("Application added.")
            return redirect(url_for("application_detail", application_id=application_id))
    return render_template("new.html", student_id=student_id, positions=tracker.positions(),
                           today=date.today())


@app.route("/applications/<int:application_id>", methods=["GET", "POST"])
def application_detail(application_id):
    application = find_application(application_id)
    if request.method == "POST":
        action = request.form.get("action")
        try:
            if action == "application":
                tracker.save_application(request.form, application["StudentID"], application_id)
                flash("Application updated.")
            elif action == "interview":
                tracker.schedule_interview(application_id, request.form)
                flash("Interview scheduled.")
            elif action == "update_interview":
                interview_id = request.form.get("interview_id", type=int)
                interviews, _ = tracker.details(application_id)
                if not any(row["InterviewID"] == interview_id for row in interviews):
                    abort(404)
                tracker.update_interview(application_id, interview_id, request.form)
                flash("Interview updated.")
            elif action == "document":
                tracker.add_document(application_id, request.form)
                flash("Document recorded.")
            elif action == "delete":
                tracker.delete_application(application_id)
                flash("Application deleted.")
                return redirect(url_for("dashboard", student=application["StudentID"]))
            else:
                abort(400)
        except ValueError as error:
            flash(str(error))
        else:
            return redirect(url_for("application_detail", application_id=application_id))
    interviews, documents = tracker.details(application_id)
    return render_template("detail.html", application=application,
                           interviews=interviews, documents=documents)
