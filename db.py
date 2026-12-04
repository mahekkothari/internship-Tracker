import os

import mysql.connector
from flask import g


def connection():
    if "db" not in g:
        g.db = mysql.connector.connect(
            host=os.getenv("MYSQL_HOST", "127.0.0.1"),
            port=int(os.getenv("MYSQL_PORT", "3306")),
            user=os.getenv("MYSQL_USER", "root"),
            password=os.getenv("MYSQL_PASSWORD", ""),
            database="internship_tracker",
            connection_timeout=5,
        )
    return g.db


def close(_error):
    db = g.pop("db", None)
    if db is not None:
        db.close()


def fetch(sql, params=()):
    with connection().cursor(dictionary=True) as cursor:
        cursor.execute(sql, params)
        return cursor.fetchall()


def write(sql, params):
    db = connection()
    try:
        with db.cursor() as cursor:
            cursor.execute(sql, params)
            new_id = cursor.lastrowid
        db.commit()
        return new_id
    except Exception:
        db.rollback()
        raise