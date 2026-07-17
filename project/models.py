from dataclasses import dataclass, field
from datetime import datetime
from typing import List
from enum import Enum
from uuid import uuid4

class Role(Enum):
    ADMIN = 'admin'
    ELDER = 'elder'
    LIB_STAFF = 'library staff'
    PUBLIC = 'public'


@dataclass
class User:
    id: str
    role: Role
    name: str
    email: str
    password: str
    mob: str
    reviewer: bool

@dataclass
class Item:
    id: str
    filelink: str


@dataclass
class Collection:
    id: str
    name: str
    description: str

class Status(Enum):
     UNDER_REVIEW = 'under review'
     APPROVED = 'approved'
     REJECTED = 'rejected'

class Classification(Enum):
    PUBLIC = 'public'
    RESTRICTED = 'restricted'
    UNDER_REVIEW = 'under review'

@dataclass
class AccessRequest:
    id: str
    item: Item
    user: User
    status: Classification
    date: datetime = field(default_factory=lambda: datetime.now())

class Decision(Enum):
    APPROVED = 'approved'
    REJECTED = 'rejected'

@dataclass
class Assessment:
    id: str
    item: Item
    user: User
    decision: Decision
    comments: str
    date: datetime = field(default_factory=lambda: datetime.now())

class Warning(Enum):
    PRESENT = 'present'
    ABSENT = 'absent'


class Mob(Enum):
    NONE = "None" # added enums for mob
    NOONGAR = 'noongar'
    YAMATJI = 'yamatji'
    WALPIRI = 'walpiri'
    PINTUPI = 'pintupi'

class Language(Enum): # added enums for language
    ENGLISH = 'english'
    NOONGAR = 'noongar'
    YAMATJI = 'yamatji'
    WALPIRI = 'walpiri'
    PINTUPI = 'pintupi'


class Format(Enum): # added enums for format
    AUDIO = 'audio'
    VIDEO = 'video'
    IMAGE = 'image'
    DOCUMENT = 'document'
    OTHER = 'other'

@dataclass
class Metadata:
    id: str
    item: Item
    title: str
    description: str
    culturalSummary: str
    warning: Warning
    restrictions: str
    collection: Collection
    format: Format
    language: str
    physicalLocation: str
    mob: str
    recordClassification: Classification
    lastAccessedBy: User
    lastAccessed: datetime
    date: datetime = field(default_factory=lambda: datetime.now())

@dataclass
class RoleRequest:
    id: str
    user_id: str
    role: str
    reason: str
    status: Status
    created_at: datetime = field(default_factory=lambda: datetime.now())