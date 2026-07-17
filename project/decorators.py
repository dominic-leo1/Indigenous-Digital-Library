"""
decorators.py
Role-based access control for  system.

"""

from functools import wraps
from flask_login import current_user, login_required
from flask import abort, session, redirect, url_for, flash


# Administration

def admin_required(f):
    @wraps(f)
    @login_required
    def decorated_function(*args, **kwargs):

        if not current_user.is_authenticated:
            return abort(401)

        if current_user.role != "admin":
            return abort(403)

        return f(*args, **kwargs)

    return decorated_function

# Libary Staff
def staff_required(f):
    @wraps(f)
    @login_required
    def decorated_function(*args, **kwargs):

        if not current_user.is_authenticated:
            return abort(401)

        if current_user.role != "library staff":
            return abort(403)

        return f(*args, **kwargs)

    return decorated_function

# Not Public
def not_public_required(f):
    @wraps(f)
    @login_required
    def decorated_function(*args, **kwargs):
 
        if not current_user.is_authenticated:
            return abort(401)
 
        if current_user.role not in ["admin", "library staff", "elder"]:
            return abort(403)
 
        return f(*args, **kwargs)
 
    return decorated_function
 

# Elder
def reviewer_required(f):
    @wraps(f)
    @login_required
    def decorated_function(*args, **kwargs):

        if not current_user.is_authenticated:
            return abort(401)

        if current_user.role not in ["admin", "elder"]:
            return abort(403)

        return f(*args, **kwargs)

    return decorated_function

# Staff
def staff_or_admin_required(f):
    @wraps(f)
    @login_required
    def decorated_function(*args, **kwargs):

        if not current_user.is_authenticated:
            return abort(401)

        if current_user.role not in ["admin", "library staff"]:
            return abort(403)

        return f(*args, **kwargs)

    return decorated_function


# Other Users
def login_required_only(f):
    @wraps(f)
    @login_required
    def decorated_function(*args, **kwargs):
        return f(*args, **kwargs)

    return decorated_function

