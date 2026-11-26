import mysql.connector

def connect_to_database():
    connection = mysql.connector.connect(
        host='localhost',
        user='root',
        password='',
        database='estoque_db'
    )

    return connection
