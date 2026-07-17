"""
models.py
Database layer (Model) for system.
"""


from project.user import User
from flask_mysqldb import MySQL
from datetime import datetime

mysql = MySQL()

# User
def get_user_by_email(email):
    cursor = mysql.connection.cursor()
    cursor.execute("SELECT * FROM user WHERE email = %s", (email,))
    user = cursor.fetchone()
    cursor.close()
    return user


def get_user_by_id(user_id):
    cursor = mysql.connection.cursor()
    cursor.execute("SELECT * FROM User WHERE user_id = %s", (user_id,))
    row = cursor.fetchone()
    cursor.close()
    if row:
        return User(row)
    return None

def get_new_user_id():
    type = "U"
    cursor = mysql.connection.cursor()
    cursor.execute("SELECT user_id FROM weblibrary.user ORDER BY user_id DESC")
    last_row = cursor.fetchone()
    if not last_row:
        new_id = type + ((6 - len(type)) * "0") + "1"
        return new_id

    last_row = str(last_row["user_id"]).strip(type)
    new_number = str(int(last_row) + 1)


    new_id = type + (((6 - len(type)) - len(new_number)) * "0") + new_number

    return str(new_id)

def get_new_AR_id():
    type = "AR"
    cursor = mysql.connection.cursor()
    cursor.execute("SELECT accessRequestID FROM weblibrary.accessRequest ORDER BY accessRequestID DESC")
    last_row = cursor.fetchone()
    if not last_row:
        new_id = type + ((5 - len(type)) * "0") + "1"
        return new_id

    last_row = str(last_row["accessRequestID"]).strip(type)
    new_number = str(int(last_row) + 1)


    new_id = type + (((6 - len(type)) - len(new_number)) * "0") + new_number

    return str(new_id)

def get_new_AS_id():
    type = "AS"
    cursor = mysql.connection.cursor()
    cursor.execute("SELECT assessmentID FROM weblibrary.assessment ORDER BY assessmentID DESC")
    last_row = cursor.fetchone()
    if not last_row:
        new_id = type + ((5 - len(type)) * "0") + "1"
        return new_id

    last_row = str(last_row["assessmentID"]).strip(type)
    new_number = str(int(last_row) + 1)


    new_id = type + (((6 - len(type)) - len(new_number)) * "0") + new_number

    return str(new_id)

def get_new_IT_id():
    type = "IT"
    cursor = mysql.connection.cursor()
    cursor.execute("SELECT item_id  FROM weblibrary.item ORDER BY item_id DESC")
    last_row = cursor.fetchone()
    if not last_row:
        new_id = type + ((5 - len(type)) * "0") + "1"
        return new_id
 
    last_row = str(last_row["item_id"]).strip(type)
    new_number = str(int(last_row) + 1)
 
 
    new_id = type + (((6 - len(type)) - len(new_number)) * "0") + new_number
 
    return str(new_id)
#function for metadata ID
def get_new_M_id():
    type = "MD"
    cursor = mysql.connection.cursor()
    cursor.execute("SELECT metadataID  FROM weblibrary.metadata ORDER BY metadataID DESC")
    last_row = cursor.fetchone()
    if not last_row:
        new_id = type + ((5 - len(type)) * "0") + "1"
        return new_id
 
    last_row = str(last_row["metadataID"]).strip(type)
    new_number = str(int(last_row) + 1)
 
 
    new_id = type + (((6 - len(type)) - len(new_number)) * "0") + new_number
 
    return str(new_id)

def create_item(item_id, fileLink, id, title, description, culturalSummary, warning, restrictions, collection, format, language, physicalLocation, mob):
    cur = mysql.connection.cursor()

    cur.execute(
        """
        INSERT INTO weblibrary.item (item_id, fileLink)
        VALUES (%s, %s);
        """,
        (item_id, fileLink)
    )
    mysql.connection.commit()

    # Insert into Metadata
    cur.execute(
        """
        INSERT INTO weblibrary.metadata (
            metadataID,
            item_id,
            title,
            description,
            culturalSummary,
            warning,
            restrictions,
            collection,
            format,
            language,
            physicalLocation,
            mob,
            recordClassification,
            lastAccessedBy,
            lastAccessed,
            dateMetadata
        )
        VALUES (%s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s,%s, %s, %s);
        """,
        (
            id,
            item_id,
            title,
            description,
            culturalSummary,
            warning,
            restrictions,
            collection,
            format,
            language,
            physicalLocation,
            mob,
            'under review',
            None,
            None,
            datetime.now())
        )

    mysql.connection.commit()
    cur.close()

def modify_account(user):
    ### modifies USER information for the given USER
    cur = mysql.connection.cursor()
    cur.execute("""
        UPDATE weblibrary.user
        SET
        role = %s, name = %s, email = %s, password = %s, mob = %s,reviewer = %s
        WHERE user_id = %s;
    """, (user.role, user.name, user.email, user.password, user.mob, user.reviewer, user.id))
    mysql.connection.commit()
    cur.close()

def hasApprovedAccess(item_id, user_id): # Checks if the user is approved to view a given restricted item.
    cur = mysql.connection.cursor()
    cur.execute("""
        SELECT accessRequestID
        FROM weblibrary.accessrequest
        WHERE item_id = %s AND user_id = %s AND requestStatus = 'approved'
    """, (item_id, user_id))
    result = cur.fetchone()
    cur.close()
    return result is not None

def delete_account(user):
    ### deletes a given USER from the database
    cur = mysql.connection.cursor()
    cur.execute("""
        DELETE FROM weblibrary.user
        WHERE user_id = %s;
    """, user.id)
    mysql.connection.commit()
    cur.close()

def get_account(user):
    ### obtains USER information for a given user_id
    cur = mysql.connection.cursor()
    cur.execute("""
        SELECT * FROM weblibrary.user
        WHERE user_id = %s;
    """, user.id)
    result = cur.fetchall()
    cur.close()

    return result

# Collection items
def get_all_items():
    cursor = mysql.connection.cursor()
    cursor.execute("SELECT * FROM metadata ORDER BY item_id DESC")
    items = cursor.fetchall()
    cursor.close()
    return [clean_image(i) for i in items]

def deleteMetadata(item_id):
    ### deletes the METADATA and ITEM from the database
    cur = mysql.connection.cursor()

    cur.execute("DELETE FROM weblibrary.metadata WHERE item_ID = %s", (item_id,)) # deletes metadata
    cur.execute("DELETE FROM weblibrary.item WHERE item_ID = %s", (item_id,)) # deletes item
    mysql.connection.commit()
    cur.close()

def clean_image(item):
    if not item:
        return item
    img = item.get("fileLink")
    if img:
        img = img.replace("images/", "")
        img = img.replace("\\", "/")
        item["fileLink"] = img.strip()
    return item

def getMetadata(item):
    ### returns the METADATA for a given ITEM including the link to the item from the item table
    cur = mysql.connection.cursor()
    cur.execute("""
        SELECT *
        FROM weblibrary.metadata m
        JOIN weblibrary.item i ON m.item_id = i.item_id
        WHERE m.item_id = %s
    """, (item,))
    results = cur.fetchall()
    cur.close()
    return results

def get_item_by_id(item):
    cursor = mysql.connection.cursor()
    cursor.execute("""
        SELECT m.*, i.* 
        FROM weblibrary.item i JOIN weblibrary.metadata m ON i.item_id = m.item_id 
        WHERE 1=1 AND m.item_id = %s
    """, (item,))
    itemComplete = cursor.fetchone()
    cursor.close()
    return clean_image(itemComplete)


# Search and Filtering
def list_features():

    features = {"mob": [], "format": [], "language": []}
    results = []
    for feature in features.keys():
        cursor = mysql.connection.cursor()
        cursor.execute(f"""
            SELECT DISTINCT m.{feature}
            FROM weblibrary.item i JOIN weblibrary.metadata m ON i.item_id = m.item_id
            WHERE 1=1 AND m.{feature} IS NOT NULL ORDER BY m.{feature};
        """)
        row = cursor.fetchall()
        cursor.close()
        features[feature] = [each[feature] for each in row]

    return features

def search_items(keyword=None, category=None, recordClassification=None, cultural_group=None, format=None, language=None):
    print("Getting cursor!!")
    cursor = mysql.connection.cursor()

    query = "SELECT m.*, i.* FROM weblibrary.item i JOIN weblibrary.metadata m ON i.item_id = m.item_id WHERE 1=1"
    params = []

    if keyword:
        query += " AND (title LIKE %s OR description LIKE %s)"
        params.append(f"%{keyword}%")
        params.append(f"%{keyword}%")

    # if category:
    #     query += " AND category = %s"
    #     params.append(category)

    if recordClassification:
        query += " AND m.recordClassification = %s"
        params.append(recordClassification)

    if cultural_group:
        query += " AND mob = %s"
        params.append(cultural_group)

    if format:
        query += " AND format = %s"
        params.append(format)

    if language:
        query += " AND language = %s"
        params.append(language)

    query += " ORDER BY i.item_id DESC"

    cursor.execute(query, params)
    items = cursor.fetchall()
    cursor.close()
    return [clean_image(i) for i in items]


# Item Update
def update_item_metadata(item, sensitivity_notes, review_status):
    cursor = mysql.connection.cursor()
    cursor.execute("""
        UPDATE metadata
        SET sensitivity_notes = %s,
            review_status = %s
        WHERE item_id = %s
    """, (sensitivity_notes, review_status, item))
    mysql.connection.commit()
    cursor.close()


# Access Requests
def submitAccessRequest(user_id, item):

    cursor = mysql.connection.cursor()
    cursor.execute("""
        INSERT INTO AccessRequest (user_id, item_id, requeststatus, dateRequest, accessRequestID)
        VALUES (%s, %s, 'Requested', %s,  %s)
    """, (user_id, item, datetime.now(), get_new_AR_id()))
    mysql.connection.commit()
    cursor.close()


def get_access_requests_by_item(item):
    cursor = mysql.connection.cursor()
    cursor.execute("""
        SELECT 
            *
        FROM AccessRequest ar
        JOIN User u ON ar.user_id = u.user_id
        WHERE ar.item_id = %s
        ORDER BY ar.dateRequest DESC
    """, (item,))
    rows = cursor.fetchall()
    print("DL2")
    print(rows)
    cursor.close()
    return rows


def update_access_request_status(request_id, status):
    cursor = mysql.connection.cursor()
    cursor.execute("""
        UPDATE AccessRequest
        SET requestStatus = %s
        WHERE accessrequestID = %s
    """, (status, request_id))
    mysql.connection.commit()
    cursor.close()


# Assessments
def addAssessment(item_id, user_id, decision, comments):
    cursor = mysql.connection.cursor()
    cursor.execute("""
        INSERT INTO Assessment (assessmentID,item_id, user_id, decision, comments, dateAssessment)
        VALUES (%s, %s, %s, %s, %s, %s)
    """, (get_new_AS_id(), item_id, user_id, decision, comments, datetime.now()))
    mysql.connection.commit()
    cursor.close()

def viewAssessments(item_id):
### views all ASSESSMENTS for a given ITEM
    cur = mysql.connection.cursor()
    cur.execute("""
        SELECT a.*, u.name AS userName
        FROM weblibrary.assessment a
        JOIN weblibrary.user u ON a.user_ID = u.user_ID 
        WHERE a.item_ID = %s
    """, (item_id,))
    result = cur.fetchall()
    cur.close()
    return list(result)

def get_assessments_by_item(item_id):
    cursor = mysql.connection.cursor()
    cursor.execute("""
        SELECT a.*, u.name
        FROM Assessment a
        JOIN AccessRequest ar ON a.item_id = ar.item_id
        JOIN User u ON a.user_id = u.user_id
        WHERE ar.item_id = %s
        ORDER BY a.dateAssessment DESC
    """, (item_id,))
    data = cursor.fetchall()
    cursor.close()
    return data

def add_role_request(form, user_id):
    cursor = mysql.connection.cursor()

    cursor.execute("""
        INSERT INTO role_requests (user_id, role, reason, status)
        VALUES (%s, %s, %s, %s)
    """, (
        user_id,
        form.role.data,
        form.reason.data,
        "under review"
    ))

    mysql.connection.commit()
    cursor.close()

def add_role_request(form, user_id):
    cursor = mysql.connection.cursor()

    cursor.execute("""
        INSERT INTO role_requests (user_id, role, reason, status)
        VALUES (%s, %s, %s, %s)
    """, (
        user_id,
        form.role.data,
        form.reason.data,
        "under review"
    ))

    mysql.connection.commit()
    cursor.close()

def get_unapproved_role_requests():
    cursor = mysql.connection.cursor()

    cursor.execute("""
        SELECT id, user_id, role AS role_name, reason, status, created_at
        FROM role_requests
        WHERE status = "under review"
        ORDER BY created_at DESC
    """)

    rows = cursor.fetchall()
    cursor.close()

    return rows

# Collection
def getCollectionList():
    cursor = mysql.connection.cursor()
    cursor.execute("SELECT * FROM weblibrary.collection ORDER BY collectionID")
    rows = cursor.fetchall()
    cursor.close()
    
    return rows


# Comments
def add_comment(item_id, user_id, comment):
    cursor = mysql.connection.cursor()
    cursor.execute("""
        INSERT INTO assessment (item_id, user_id, comment)
        VALUES (%s, %s, %s)
    """, (item_id, user_id, comment))
    mysql.connection.commit()
    cursor.close()


def get_comments_by_item(item_id):
    cursor = mysql.connection.cursor()
    cursor.execute("""
        SELECT a.*, u.name
        FROM assessment a
        JOIN User u ON a.user_id = u.user_id
        WHERE a.item_id = %s
        ORDER BY a.dateAssessment DESC
    """, (item_id,))
    data = cursor.fetchall()
    cursor.close()
    return data

def get_role_requests():
    cur = mysql.connection.cursor()

    cur.execute("""
        SELECT 
            id,
            user_id,
            role,
            reason,
            status,
            created_at
        FROM role_requests
        WHERE status = 'under review'
        ORDER BY created_at DESC
    """)

    requests = cur.fetchall()

    cur.close()

    return requests


def get_unapproved_role_requests():
    cursor = mysql.connection.cursor()

    cursor.execute("""
        SELECT id, user_id, role, reason, status, created_at
        FROM role_requests
        WHERE status = "under review"
        ORDER BY created_at DESC
    """)

    rows = cursor.fetchall()
    cursor.close()

    return rows

def get_role_requests_by_user(user_id):

    cur = mysql.connection.cursor()

    cur.execute("""
        SELECT
            id,
            role,
            reason,
            status,
            created_at
        FROM role_requests
        WHERE user_id = %s
        ORDER BY created_at DESC
    """, (user_id,))

    requests = cur.fetchall()

    cur.close()

    return requests

def get_unapproved_access_requests():
    cur = mysql.connection.cursor()

    cur.execute("""
        SELECT 
            accessRequestid,
            user_id,
            item_id,
            requestStatus,
            dateRequest
        FROM AccessRequest
        WHERE requestStatus = 'under review'
        ORDER BY dateRequest DESC
    """)

    requests = cur.fetchall()

    cur.close()

    return requests

def get_access_requests_by_user(user_id):

    cur = mysql.connection.cursor()

    cur.execute("""
        SELECT
            accessRequestid,
            item_id,
            requestStatus,
            dateRequest
        FROM AccessRequest
        WHERE user_id = %s
        ORDER BY dateRequest DESC
    """, (user_id,))

    requests = cur.fetchall()

    cur.close()

    return requests

def update_user(user_id, name, email, mob, role, reviewer):
    cur = mysql.connection.cursor()

    cur.execute("""
        UPDATE user
        SET
            name = %s,
            email = %s,
            mob = %s,
            role = %s,
            reviewer = %s
        WHERE user_id = %s
    """, (
        name,
        email,
        mob,
        role,
        reviewer,
        user_id
    ))

    mysql.connection.commit()
    cur.close()

def update_role_request(request_id, status):
    cur = mysql.connection.cursor()
    cur.execute("""
        UPDATE role_requests
        SET status = %s
        WHERE id =%s
    """,(status,request_id))
    mysql.connection.commit()
    cur.close()

def update_role_by_request(role,user_id):
    cur = mysql.connection.cursor()
    cur.execute("""
        UPDATE user
        SET role = %s
        WHERE user_id =%s
    """,(role,user_id))
    mysql.connection.commit()
    cur.close() 

def get_all_users():
    cur = mysql.connection.cursor()

    cur.execute("""
        SELECT
            user_id,
            name,
            email,
            mob,
            role,
            reviewer
        FROM user
        ORDER BY name ASC
    """)

    users = cur.fetchall()

    cur.close()

    return users