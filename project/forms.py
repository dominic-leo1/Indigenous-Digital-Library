from flask_wtf import FlaskForm
from wtforms.fields import SubmitField, StringField, DateField, SelectField, EmailField
from project.models import Mob, Metadata, Format, Collection, Classification
from wtforms import StringField, PasswordField, BooleanField, SubmitField, SelectField, TextAreaField
from wtforms.validators import DataRequired, Email, Length, EqualTo, InputRequired
from project import database as db
from flask_wtf.file import FileField, FileRequired, FileAllowed


class ItemDetails(FlaskForm):

    title = StringField("Title", validators=[InputRequired()])
    description = StringField("Description", validators=[InputRequired()])
    format = SelectField("Format", validators=[InputRequired()], choices=[(f.name, f.value) for f in Format])
    language = StringField("Language", validators=[InputRequired()])
    physicalLocation = StringField("Physical Location", validators=[InputRequired()])
    collection = SelectField("Collection", choices=[]) # , choices=[(c.name, c.value) for c in Collection]
    mob = SelectField("Mob", choices=[(m.name, m.value) for m in Mob])
    culturalSummary = StringField("Cultural Summary")
    restrictions = StringField("Restrictions")
    warning = StringField("Warning")
    submit = SubmitField("Save Item Information")

class UploadForm(FlaskForm):
    file = FileField('File', validators=[FileRequired(), FileAllowed(["jpg", "jpeg", "png", "tif", "tiff", "wav", "flac", "mp3", "m4a", "pdf", "doc", "docx", "txt", "csv", "xml", "svg", "jp2"], "Unsupported file type.")])
    title = StringField("Title", validators=[InputRequired()])
    description = StringField("Description", validators=[InputRequired()])
    format = SelectField("Format", validators=[InputRequired()], choices=[(f.name, f.value) for f in Format])
    language = StringField("Language", validators=[InputRequired()])
    physicalLocation = StringField("Physical Location", validators=[InputRequired()])
    collection = SelectField("Collection", choices=[]) # , choices=[(c.name, c.value) for c in Collection]
    mob = SelectField("Mob", choices=[(m.name, m.value) for m in Mob])
    culturalSummary = StringField("Cultural Summary")
    restrictions = StringField("Restrictions")
    warning = SelectField("Warning", choices=[("present", "present"),
            ("absent", "absent")])
    submit = SubmitField("Save Item Information")
        




class LoginForm(FlaskForm):
    email = StringField("Email", validators=[DataRequired(), Email()])
    password = PasswordField("Password", validators=[DataRequired()])
    remember_me = BooleanField("Remember Me")
    submit = SubmitField("Login")


class RegisterForm(FlaskForm):
    name = StringField("Name", validators=[DataRequired(), Length(min=2, max=100)])
    mob = SelectField(
        "Indigenous Community",
        choices=[
            ("None", "None"),
            ("Noongar", "Noongar"),
            ("Yamatji", "Yamatji"),
            ("Wongi", "Wongi")
        ],
        validators=[DataRequired()]
    )
    email = StringField("Email", validators=[DataRequired(), Email()])
    password = PasswordField("Password", validators=[DataRequired(), Length(min=6)])
    confirm_password = PasswordField(
        "Confirm Password",
        validators=[DataRequired(), EqualTo("password")]
    )
    submit = SubmitField("Register")

class RoleForm(FlaskForm):
    role = SelectField(
        "Role",
        choices=[
            ("admin", "Admin"),
            ("library staff", "Library Staff"),
            ("elder", "Community Elder"),
            ("public", "Public")
        ],
        validators=[DataRequired()]
    )

    reason = TextAreaField("Reason", validators=[DataRequired()])
    submit = SubmitField("Submit Request")

class EditUserForm(FlaskForm):
    name = StringField("Name", validators=[DataRequired()])
    email = StringField("Email", validators=[DataRequired()])
    mob = SelectField(
        "Indigenous Community",
        choices=[
            ("None", "None"),
            ("Noongar", "Noongar"),
            ("Yamatji", "Yamatji"),
            ("Wongi", "Wongi")
        ],
        validators=[DataRequired()]
    ) #(m.value, m.value) for m in Mob]
    role = SelectField(
        "Role",
        choices=[
            ("admin", "Admin"),
            ("library staff", "Library Staff"),
            ("elder", "Community Elder"),
            ("public", "Public")
        ],
        validators=[DataRequired()]
    )
    reviewer = SelectField("Reviewer", choices = [("1", "Yes"), ("0", "No")])
    submit = SubmitField("Save Changes")