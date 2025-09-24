from flask import Flask, render_template
from flask_mysqldb import MySQL

app = Flask(__name__)

# Database configuration
app.config['MYSQL_HOST'] = 'db'            # service name from docker-compose
app.config['MYSQL_USER'] = 'root'
app.config['MYSQL_PASSWORD'] = 'rootpassword'
app.config['MYSQL_DB'] = 'flaskdb'

mysql = MySQL(app)

@app.route('/')
def index():
    cur = mysql.connection.cursor()
    # Create table if not exists
    cur.execute('CREATE TABLE IF NOT EXISTS users (id INT AUTO_INCREMENT PRIMARY KEY, name VARCHAR(100))')
    # Insert sample data
    cur.execute("INSERT INTO users (name) VALUES ('Yash')")
    mysql.connection.commit()
    # Fetch all users
    cur.execute("SELECT * FROM users")
    users = cur.fetchall()
    cur.close()
    return str(users)  # Show result in browser

if __name__ == '__main__':
    app.run(host='0.0.0.0', port=5000, debug=True)

