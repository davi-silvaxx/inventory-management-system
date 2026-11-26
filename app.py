from conexao import connect_to_database

try:
    connection = connect_to_database()
    if connection.is_connected():
        print("Connection to the database was successful!")
except Exception as e:
    print(f"An error occurred: {e}")
    print("Failed to connect to the database.")    