DROP TABLE IF EXISTS Review;
DROP TABLE IF EXISTS Job;
DROP TABLE IF EXISTS TechnicianSkill;
DROP TABLE IF EXISTS Technician;
DROP TABLE IF EXISTS Dispatcher;
DROP TABLE IF EXISTS Client;
DROP TABLE IF EXISTS Skill;
DROP TABLE IF EXISTS Region;
DROP TABLE IF EXISTS Person;

PRAGMA foreign_keys = ON;
-- 1. PERSON (base table, no dependencies)
CREATE TABLE Person (
    personId    INTEGER PRIMARY KEY,
    name        TEXT    NOT NULL,
    email       TEXT    NOT NULL,
    phone       TEXT
);

-- 2. REGION (no dependencies)
CREATE TABLE Region (
    regionId    INTEGER PRIMARY KEY,
    regionName  TEXT    NOT NULL,
    city        TEXT    NOT NULL,
    state       TEXT    NOT NULL
);

-- 3. SKILL (no dependencies)
CREATE TABLE Skill (
    skillId     INTEGER PRIMARY KEY,
    skillName   TEXT    NOT NULL,
    category    TEXT
);

-- 4. CLIENT (depends on Person, Region)
CREATE TABLE Client (
    personId    INTEGER PRIMARY KEY,
    address     TEXT,
    regionId    INTEGER NOT NULL,
    FOREIGN KEY (personId)  REFERENCES Person(personId),
    FOREIGN KEY (regionId)  REFERENCES Region(regionId)
);

-- 5. DISPATCHER (depends on Person)
CREATE TABLE Dispatcher (
    personId    INTEGER PRIMARY KEY,
    department  TEXT,
    FOREIGN KEY (personId)  REFERENCES Person(personId)
);

-- 6. TECHNICIAN (depends on Person, Region)
CREATE TABLE Technician (
    personId    INTEGER PRIMARY KEY,
    isAvailable INTEGER NOT NULL DEFAULT 1,
    regionId    INTEGER NOT NULL,
    FOREIGN KEY (personId)  REFERENCES Person(personId),
    FOREIGN KEY (regionId)  REFERENCES Region(regionId)
);

-- 7. TECHNICIAN_SKILL (depends on Technician, Skill)
CREATE TABLE TechnicianSkill (
    technicianId    INTEGER,
    skillId         INTEGER,
    PRIMARY KEY (technicianId, skillId),
    FOREIGN KEY (technicianId)  REFERENCES Technician(personId),
    FOREIGN KEY (skillId)       REFERENCES Skill(skillId)
);

-- 8. JOB (depends on Client, Technician, Dispatcher)
CREATE TABLE Job (
    jobId           INTEGER PRIMARY KEY,
    description     TEXT,
    status          TEXT    NOT NULL DEFAULT "Assigned",
    scheduledDate   TEXT    NOT NULL,
    completedDate   TEXT,
    priority        TEXT,
    clientId        INTEGER NOT NULL,
    technicianId    INTEGER,
    dispatcherId    INTEGER,
    FOREIGN KEY (clientId)      REFERENCES Client(personId),
    FOREIGN KEY (technicianId)  REFERENCES Technician(personId),
    FOREIGN KEY (dispatcherId)  REFERENCES Dispatcher(personId)
);

-- 9. REVIEW (depends on Job)
CREATE TABLE Review (
    reviewId    INTEGER PRIMARY KEY,
    rating      INTEGER NOT NULL,
    comment     TEXT,
    reviewDate  TEXT    NOT NULL,
    jobId       INTEGER NOT NULL,
    FOREIGN KEY (jobId) REFERENCES Job(jobId)
);
