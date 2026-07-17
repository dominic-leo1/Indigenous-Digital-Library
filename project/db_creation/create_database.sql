-- Create a database
CREATE DATABASE IF NOT EXISTS weblibrary ;
USE weblibrary ;

-- Create all required tables
CREATE TABLE IF NOT EXISTS Collection (
collectionID CHAR(6) NOT NULL UNIQUE PRIMARY KEY,
collectionName TEXT NOT NULL,
description TEXT NOT NULL
);

CREATE TABLE IF NOT EXISTS User (
user_id CHAR(6) NOT NULL UNIQUE PRIMARY KEY,
role ENUM('elder', 'library staff', 'admin', 'public') DEFAULT 'public',
name TEXT NOT NULL,
email VARCHAR(255) NOT NULL UNIQUE,
password VARCHAR(255) NOT NULL UNIQUE,
mob TEXT,
reviewer BOOLEAN NOT NULL
);

CREATE TABLE IF NOT EXISTS Item (
item_id CHAR(6) NOT NULL UNIQUE PRIMARY KEY,
fileLink TEXT
);

CREATE TABLE IF NOT EXISTS AccessRequest (
accessRequestID CHAR(6) NOT NULL UNIQUE,
item_id CHAR(6) NOT NULL PRIMARY KEY,
user_id CHAR(6) NOT NULL,
requestStatus ENUM('requested', 'under review', 'approved', 'rejected') DEFAULT 'requested',
dateRequest DATETIME,
FOREIGN KEY (item_id) REFERENCES Item (item_id) ON UPDATE CASCADE ON DELETE NO ACTION
);

CREATE TABLE IF NOT EXISTS weblibrary.Assessment (
assessmentID CHAR(6) NOT NULL UNIQUE PRIMARY KEY,
item_id CHAR(6) NOT NULL,
user_id CHAR(6) NOT NULL,
decision ENUM('approved', 'rejected') DEFAULT 'rejected',
comments TEXT,
dateAssessment DATETIME,
FOREIGN KEY (item_id) REFERENCES Item (item_id) ON UPDATE CASCADE ON DELETE CASCADE,
FOREIGN KEY (user_id) REFERENCES User (user_id) ON UPDATE CASCADE ON DELETE NO ACTION
);

CREATE TABLE IF NOT EXISTS Metadata (
metadataID CHAR(6) NOT NULL UNIQUE PRIMARY KEY,
item_id CHAR(6) NOT NULL,
title TEXT NOT NULL,
description TEXT,
culturalSummary TEXT,
warning ENUM('present', 'absent'),
restrictions TEXT NOT NULL,
dateMetadata DATETIME NOT NULL,
collection CHAR(6) NOT NULL,
format TEXT,
language TEXT,
physicalLocation TEXT,
mob TEXT,
recordClassification ENUM('public', 'restricted', 'under review') DEFAULT 'under review',
lastAccessed DATETIME,
lastAccessedBy CHAR(6),
FOREIGN KEY (item_id) REFERENCES Item (item_id) ON UPDATE CASCADE ON DELETE NO ACTION,
FOREIGN KEY (collection) REFERENCES Collection (collectionID) ON UPDATE CASCADE ON DELETE NO ACTION,
FOREIGN KEY (lastAccessedby) REFERENCES User (user_id) ON UPDATE CASCADE ON DELETE NO ACTION
);

CREATE TABLE weblibrary.role_requests (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id CHAR(6) NOT NULL,
    role VARCHAR(50) NOT NULL,
    reason TEXT NOT NULL,
    status ENUM('approved', 'rejected', 'under review') DEFAULT 'under review',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);


-- Delete tables 
DROP TABLE weblibrary.Collection, weblibrary.User, weblibrary.Item, weblibrary.role_requests, weblibrary.AccessRequest, weblibrary.Assessment, weblibrary.Metadata restrict;
DROP TABLE weblibrary.metadata;