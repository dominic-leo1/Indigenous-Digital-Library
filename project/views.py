"""
views.py
Controller layer for system.

"""

from flask import Blueprint, session, render_template, request, redirect, url_for, flash, current_app
from flask_login import login_user, logout_user, login_required, current_user
from .forms import LoginForm, RegisterForm, RoleForm, EditUserForm
from project.database import add_role_request, get_unapproved_role_requests, get_unapproved_access_requests, get_all_users, get_access_requests_by_user, update_role_request, get_role_requests_by_user, update_role_by_request, update_user, get_user_by_id
from werkzeug.security import generate_password_hash, check_password_hash
import os
from werkzeug.utils import secure_filename

import project.database as db

import project.models as models

import project.forms as forms
import project.decorators as dec
from project.user import User
from flask_mysqldb import MySQL



# Blueprint
main = Blueprint("main", __name__)
mysql = MySQL()



# Home Page
@main.route("/")
def home():

    keyword = request.args.get("keyword")
    recordClassification = request.args.get("recordClassification")
    cultural_group = request.args.get("mob")
    format = request.args.get("format")
    language = request.args.get("language")

    items = db.search_items(
        keyword=keyword,
        recordClassification=recordClassification,
        format=format,
        language=language,
        cultural_group=cultural_group
    )

    no_results = False

    # Trigger only when user actually searched/filtered
    if (keyword  or recordClassification or cultural_group) and len(items) == 0: # or category
        no_results = True

    features=db.list_features()

    return render_template(
        "home.html",
        items=items,
        no_results=no_results,
        mobs=features['mob'], # list of available mobs
        formats=features['format'], # list of available formats
        languages=features['language'] # list of available languages
    )



## Route for deleting an item
@main.route('/item/<string:item_id>/delete', methods=['POST'])
@dec.admin_required
def delete_item(item_id):
    db.deleteMetadata(item_id)
    flash('Item deleted successfully.')
    return redirect(url_for('main.home')) # redirects to the home page

## Route for the item details page 
@main.route('/item/<string:item_id>', methods=['POST', 'GET'])
def item_details(item_id):
    item = db.getMetadata(item_id)[0]
    item_form = forms.ItemDetails()
    can_view_item = False # checks that user has permissions to view the item
    if item['recordClassification'] == 'public': # viewable if public
        can_view_item = True
    elif current_user.is_authenticated:
        if current_user.role in ['admin', 'library staff', 'elder']: # by default admins, library staff and elders can view restricted or under review items
            can_view_item = True
        else:
            can_view_item = db.hasApprovedAccess(item_id, current_user.id) # if the user has an approved access request for that item they can view it
    return render_template('item_details.html',
                           item=item,
                           item_form=item_form,
                           can_view_item=can_view_item)


# Dashboard
@main.route("/dashboard")
# @login_required
def dashboard():
    return redirect(url_for("main.home"))


# Login
@main.route("/login", methods=["GET", "POST"])
def login():

    if request.method == "POST":

        email = request.form.get("email")
        password = request.form.get("password")

        user_data = db.get_user_by_email(email)

        if not user_data or not check_password_hash(user_data["password"], password):
            flash("Invalid login details", "danger")
            return redirect(url_for("main.login"))

        user = db.get_user_by_id(user_data["user_id"])

        login_user(user)

        flash(f"Welcome {user.name}", "success")
        return redirect(url_for("main.home"))

    return render_template("login.html", form=LoginForm())




# Register
@main.route("/register", methods=["GET", "POST"])
def register():

    form = RegisterForm()

    if form.validate_on_submit():

        email = form.email.data.lower().strip()
        name = form.name.data
        mob = form.mob.data
        password = form.password.data

        cursor = mysql.connection.cursor()

        cursor.execute("SELECT * FROM User WHERE email = %s", (email,))
        existing = cursor.fetchone()

        if existing:
            flash("Email already exists", "danger")
            cursor.close()
            return redirect(url_for("main.register"))

        hashed = generate_password_hash(password)
        user_id = db.get_new_user_id()

        cursor.execute("""
            INSERT INTO User (user_id, name, emails, password, mob, reviewer, role)
            VALUES (%s, %s, %s, %s, %s, %s, 'public')
        """, (user_id, name, email, hashed, mob, 0))

        mysql.connection.commit()
        cursor.close()

        flash("Account created successfully", "success")
        return redirect(url_for("main.login"))

    return render_template("register.html", form=form)

# Logout
@main.route("/logout")
# @login_required
def logout():
    session.clear()  # Clear the session data
    logout_user()
    flash("You have been logged out", "info")
    return redirect(url_for("main.home"))

@main.route('/item-assessment/<string:item_id>/decision/<string:access_request_id>', methods=['POST'])
@dec.reviewer_required
def add_assessment(item_id, access_request_id):

    decision = request.form['decision']
    comments = request.form['comments']
    user_id = current_user.id
    if current_user.role == 'admin': # if user has role of admin this is the final decision
        final = True
    else:
        final = False
    db.addAssessment(item_id, user_id, decision, comments) # every decision gets recorded in the assessment table
    if final:
        db.updateUserAccessRequestStatus(item_id, decision)
        db.updateItemAccessStatus(item_id, decision)
        flash('Final decision recorded and item status updated.') 
    else: 
        flash('Decision recorded. An admin will finalise the status once all decisions have been received.')
    return redirect(url_for('main.item_assessment', item_id=item_id)) # reloads the page

@main.route('/item-assessment/<string:item_id>/', methods=['POST', 'GET']) # updated to reflect the specific access request being responded to
@dec.not_public_required
def item_assessment(item_id):
    print(item_id)
    item = db.getMetadata(item_id)[0] # calls the database and grabs the relevant item id

    collections = db.getCollectionList() # list of all collections
    assessments = db.viewAssessments(item_id)  # list of assessments for that item
    access_request = db.get_access_requests_by_item(item_id) # the specific access request being viewed

    totalRequests = len(access_request) # total number of access requests for that item
    accessRequestID = access_request[0]["accessRequestID"]
    features = db.list_features()
    return render_template('item_assessment.html', assessments=assessments, mobs=features['mob'], totalRequest=totalRequests, accessRequestID=accessRequestID, requests=access_request, item=item) 

## Route for updating item details
@main.route('/item-details/<item_id>/update-info', methods=['POST'])
@dec.reviewer_required
def update_information(item_id):
    item_form = forms.ItemDetails()

    # fetch collections and populate form
    collections = db.getCollectionList()
    names = [each['collectionName'] for each in collections]
    item_form.collection.choices = [(each, each.capitalize()) for each in names]

    if item_form.validate_on_submit():
        db.modifyMetadata(item_id,
        item_form.title.data,
        item_form.description.data,
        item_form.format.data,
        item_form.language.data,
        item_form.date.data,
        item_form.physicalLocation.data,
        item_form.collection.data,
        item_form.mob.data,
        item_form.culturalSummary.data,
        item_form.restrictions.data,
        item_form.accessStatus.data)
        flash('Item information updated.')
    else:
        flash('Please check the form for errors.', 'error')
    return redirect(url_for('main.item_details', item_id=item_id))

@main.route('/item-assessment/<item_id>/update-cultural-info', methods=['POST'])
@dec.staff_or_admin_required
def update_cultural_information(item_id, access_request_id):
    culturalSummary = request.form['culturalSummary']
    restrictions = request.form['restrictions']
    mob = request.form['mob']
    db.modifyCulturalMetadata(item_id, culturalSummary, restrictions, mob)
    flash('Item information updated.') 
    return redirect(url_for('main.item_assessment', item_id=item_id, access_request_id=access_request_id)) # reloads the page

@main.route('/item-details/<item_id>/request', methods=['POST']) # user access request
def request_access(item_id):
    if not current_user.is_authenticated: # user must be logged in
        flash('Please log in to submit an access request.')
        return redirect(url_for('main.login'))
    db.submitAccessRequest(current_user.id, item_id)
    flash('Access request submitted.')
    return redirect(url_for('main.item_details', item_id=item_id))


# Comments
@main.route("/add_comment/<string:item_id>", methods=["POST"])
# @login_required
def add_item_comment(item_id):

    comment = request.form.get("comment")

    if not comment:
        flash("Comment cannot be empty", "danger")
        return redirect(url_for("main.item_details", item_id=item_id))

    db.add_comment(item_id, current_user.id, comment)

    flash("Comment added", "success")
    return redirect(url_for("main.item_details", item_id=item_id))

# Decisions
@main.route("/make_decision/<string:request_id>", methods=["POST"])
@dec.reviewer_required
def make_decision(request_id):

    decision = request.form.get("decision")
    comments = request.form.get("comments")

    if not decision:
        flash("Decision is required", "danger")
        return redirect(request.referrer or url_for("main.home"))

    add_assessment(
        request_id,
        current_user.id,
        decision,
        comments
    )

    db.update_access_request_status(request_id, decision)

    flash("Assessment updated successfully", "success")
    return redirect(request.referrer or url_for("main.home"))

@main.route("/user", methods=["GET", "POST"])
@login_required
#@admin_required
def user():

    form = RoleForm()

    if form.validate_on_submit():
        add_role_request(form, current_user.id)
        flash("Role request submitted", "success")
        return redirect(url_for("auth.user"))

    requests = get_unapproved_role_requests()
    accessrequests = get_unapproved_access_requests()
    users = get_all_users()

    return render_template("user.html",user=current_user, uses = users, role_form=form, requests=requests, accessrequests = accessrequests)

@main.route("/user/<string:user_id>", methods=["GET"])
def user_details(user_id):

    user = get_user_by_id(user_id)
    form = EditUserForm()

    accessrequests = get_access_requests_by_user(user_id)
    rolerequests = get_role_requests_by_user(user_id)

    # populate form
    form.name.data = user.name
    form.email.data = user.email
    form.mob.data = user.mob
    form.role.data = user.role
    form.reviewer.data = str(user.reviewer)

    return render_template(
        "user_details.html",
        user=user,
        accessrequests=accessrequests,
        rolerequests=rolerequests,
        form=form
    )
@main.route("/user/<string:user_id>/update", methods=["POST"])
def update_user_route(user_id):

    form = EditUserForm()
    if form.validate_on_submit():

        if form.role.data == "elder" and form.mob.data == "None":
            flash("User must have a mob to be a community elder.", "danger")
            return redirect(url_for("main.user_details", user_id=user_id))

        update_user(
            user_id,
            form.name.data,
            form.email.data,
            form.mob.data,
            form.role.data,
            form.reviewer.data
        )

        flash("User updated.", "success")
        return redirect(url_for("main.user_details", user_id=user_id))

@main.route("/user/<string:user_id>/role-request/update", methods=["POST"])
def update_role_request_route(user_id):

    request_id = request.form.get("request_id")
    new_role = request.form.get("role")
    status_update = request.form.get("status")
    user = get_user_by_id(user_id)
    if status_update == "approved" and new_role == "elder" and user.mob == "None":
        
        flash("User must have a mob to be a community elder.", "danger")
        return redirect(url_for("main.user_details", user_id=user_id))

    else:
        # update request for all other cases
        update_role_request(request_id, status_update)

        # only apply role change if approved
        if status_update == "approved":
            update_role_by_request(new_role, user_id)

        flash("Role request updated.", "success")

    return redirect(url_for("main.user_details", user_id=user_id))

@main.route("/item-details/create", methods=["GET", "POST"])
def create():
    form = forms.UploadForm()

    # Populate collection dropdown
    collections = db.getCollectionList()
    form.collection.choices = [(c["collectionID"], c["collectionName"])for c in collections]
    if form.validate_on_submit():
        
        new_item_id = db.get_new_IT_id()
        new_meta_id = db.get_new_M_id()
        f = form.file.data

        print("===== FORM VALID =====")
        print("Title:", form.title.data)
        print("Description:", form.description.data)
        print("Cultural Summary:", form.culturalSummary.data)
        print("Warning:", form.warning.data)
        print("Restrictions:", form.restrictions.data)
        print("Collection:", form.collection.data)
        print("Format:", form.format.data)
        print("Language:", form.language.data)
        print("Physical Location:", form.physicalLocation.data)
        print("Mob:", form.mob.data)
        print("File:", form.file.data)
        print("Filename:", form.file.data.filename)

        filename = secure_filename(f.filename)
        f.save(os.path.join(current_app.root_path, 'static', 'images', filename))
        db.create_item(
            new_item_id,
            filename,
            new_meta_id,
            form.title.data,
            form.description.data,
            form.culturalSummary.data,
            form.warning.data,
            form.restrictions.data,
            form.collection.data,
            form.format.data,
            form.language.data,
            form.physicalLocation.data,
            form.mob.data

        )
        flash("Item created successfully.", "success")
        return redirect(url_for('main.item_details', item_id=new_item_id))
    return render_template("create_item.html", form=form)

# Error Handlers
@main.app_errorhandler(404)
def not_found(error):
    return render_template("404.html"), 404


@main.app_errorhandler(500)
def server_error(error):
    return render_template("500.html"), 500