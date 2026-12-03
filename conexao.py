import mysql.connector

def connect_to_database():
    connection = mysql.connector.connect(
        host='localhost',
        user='root',
        password='', # Enter your MySQL root password here
        database='estoque_db'
    )

    return connection
