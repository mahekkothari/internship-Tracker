# Internship Tracker

Flask application backed by a local MySQL database. The demo login is for a fictional Natalie Tran account.

## Set up the demo

1. Create and activate a Python virtual environment, then install dependencies with `pip install -r requirements.txt`.
2. Start MySQL and run `create_schema.sql`, then `initialize_data.sql` once on a fresh database.
3. Run `sql/test_data.sql` once to add Natalie's demo applications. If you already ran the older version of that script, update the existing student instead:

   ```sql
   UPDATE internship_tracker.Students
   SET Name = 'Natalie Tran', Email = 'natalie.tran@example.test'
   WHERE StudentID = 101;
   ```

4. Set `MYSQL_PASSWORD` to your own local MySQL password. The app also accepts `MYSQL_HOST`, `MYSQL_PORT`, and `MYSQL_USER`; defaults are `127.0.0.1`, `3306`, and `root`. Set `FLASK_SECRET_KEY` to a long random string so sessions survive server restarts. Do not commit these values.
5. Run `flask --app app run` and open the local URL shown in Terminal.

Demo credentials:

```text
Email: natalie.tran@example.test
Password: InternshipDemo2026!
```

The demo password is stored as a salted hash in the application code. The login limits web access to student 101 and checks ownership on application pages. These public demo credentials are intended only for a local class presentation; change the account design before putting the app online.
