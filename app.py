from flask import Flask, render_template, request
from conexao import connect_to_database

app = Flask(__name__)

@app.route('/', methods=['GET', 'POST'])
def login():
    if request.method == 'POST':
        email = request.form['email']
        password = request.form['password']

        connection = connect_to_database()
        cursor = connection.cursor(dictionary=True)
        cursor.execute(
            "SELECT * FROM Users WHERE email = %s",
            (email,)
        )
        user = cursor.fetchone()
        if user is None:
            print('User not found!')
        else:
            if password == user['password']:
                print('Login successful!')
            else:
                print('Incorrect password')

    return render_template('login.html')

@app.route('/products')
def products():
    return render_template('products.html')

if __name__ == '__main__':
    app.run(debug=True)