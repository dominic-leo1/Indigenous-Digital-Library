"""
project/__init__.py

Flask application factory for System

"""

from flask_login import LoginManager
from flask import Flask, render_template, session
from flask_mysqldb import MySQL
from flask_bootstrap import Bootstrap

mysql = MySQL()

# Flask-Login setup
login_manager = LoginManager()
login_manager.login_view = "main.login"
login_manager.login_message = "Please log in to access this page."

# Application Factory
def create_app():
    app = Flask(__name__)
    bootstrap = Bootstrap(app)
    app.debug = True
    app.secret_key = 'IFQ582_Secret_Key_2026'

    print("finding database")
    # Configuration
    app.config['MYSQL_USER'] = 'root'
    app.config['MYSQL_PASSWORD'] = 'Going2Mysql!'
    app.config['MYSQL_DB'] = 'weblibrary'
    app.config['MYSQL_HOST'] = 'localhost'
    app.config['MYSQL_CURSORCLASS'] = 'DictCursor'
    

    # Initialise extensions
    mysql.init_app(app)
    login_manager.init_app(app)

    # Blueprint registration -
    from project.views import main as main_blueprint
    app.register_blueprint(main_blueprint)

    # User loader 
    from project.database import get_user_by_id

    @login_manager.user_loader
    def load_user(user_id):
        return get_user_by_id(user_id)



    return app
