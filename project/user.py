"""
user.py
Flask-Login User class for system
"""
from flask_login import UserMixin


class User(UserMixin):
    """
    User class required by Flask-Login.

    Wraps a database user record and provides:
    - authentication identity
    - role-based access support
    """

    def __init__(self, user_data):
        """
        user_data is a dictionary from MySQL query.
        """

        self.id = user_data["user_id"]
        self.user_id = user_data["user_id"]

        self.name = user_data["name"]
        self.email = user_data["email"]

        self.password = user_data["password"]
        self.role = user_data["role"]

        self.mob = user_data["mob"]
        self.reviewer = user_data["reviewer"]

    # Role

    def is_admin(self):
        return self.role == "Admin"

    def is_staff(self):
        return self.role == "LibraryStaff"

    def is_reviewer(self):
        return self.role == "CommunityReviewer"

    def is_public(self):
        return self.role == "Public"


    # Display
    def full_name(self):
        return f"{self.name}"
    
