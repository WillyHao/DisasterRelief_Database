DROP TABLE ReliefCenter CASCADE CONSTRAINTS;
DROP TABLE DisasterEvent CASCADE CONSTRAINTS;
DROP TABLE Beneficiary CASCADE CONSTRAINTS;
DROP TABLE Volunteer CASCADE CONSTRAINTS;
DROP TABLE AidType CASCADE CONSTRAINTS;
DROP TABLE VolunteerAssignment CASCADE CONSTRAINTS;
DROP TABLE Inventory CASCADE CONSTRAINTS;
DROP TABLE Donation CASCADE CONSTRAINTS;
DROP TABLE AidDistribution CASCADE CONSTRAINTS;

CREATE TABLE DisasterEvent (
    EventID NUMERIC PRIMARY KEY,
    DisasterType VARCHAR(50) NOT NULL UNIQUE,
    EventName VARCHAR(100) NOT NULL,
    Location VARCHAR(100) NOT NULL,
    Severity NUMBER(1,0) NOT NULL
);

CREATE TABLE ReliefCenter (
    ReliefCenterID NUMERIC PRIMARY KEY,
    EventID NUMERIC,
    ReliefCenterName VARCHAR(100) NOT NULL UNIQUE,
    FOREIGN KEY (EventID) REFERENCES DisasterEvent(EventID)
);

CREATE TABLE Beneficiary (
    BeneficiaryID NUMERIC PRIMARY KEY,
    ReliefCenterID NUMERIC,
    Address VARCHAR(100) NOT NULL,
    BeneficiaryName VARCHAR(100) NOT NULL,
    VulnerabilityLevel NUMBER(1,0) NOT NULL,
    FOREIGN KEY (ReliefCenterID) REFERENCES ReliefCenter(ReliefCenterID)
);

CREATE TABLE Volunteer (
    VolunteerID NUMERIC PRIMARY KEY,
    ReliefCenterID NUMERIC,
    VolunteerName VARCHAR(100) NOT NULL,
    Phone VARCHAR(50) UNIQUE,
    Role VARCHAR(20) NOT NULL,
    FOREIGN KEY (ReliefCenterID) REFERENCES ReliefCenter(ReliefCenterID)
);

CREATE TABLE AidType (
    AidTypeID NUMERIC PRIMARY KEY,
    AidName VARCHAR(50) NOT NULL UNIQUE,
    Category VARCHAR(50) NOT NULL,
    Unit VARCHAR(20)
);

CREATE TABLE VolunteerAssignment (
    VolunteerAssignmentID NUMERIC PRIMARY KEY,
    VolunteerID NUMERIC,
    ReliefCenterID NUMERIC,
    JoinDate DATE,
    FOREIGN KEY (VolunteerID) REFERENCES Volunteer(VolunteerID),
    FOREIGN KEY (ReliefCenterID) REFERENCES ReliefCenter(ReliefCenterID)
);

CREATE TABLE Inventory (
    ReliefCenterID NUMERIC,
    AidTypeID NUMERIC,
    Quantity NUMERIC,
    FOREIGN KEY (AidTypeID) REFERENCES AidType(AidTypeID),
    FOREIGN KEY (ReliefCenterID) REFERENCES ReliefCenter(ReliefCenterID)
);

CREATE TABLE Donation (
    DonationID NUMERIC PRIMARY KEY,
    ReliefCenterID NUMERIC,
    AidTypeID NUMERIC,
    DonorName VARCHAR(50) NOT NULL,
    DonationDate DATE,
    DonationAmount NUMERIC,
    FOREIGN KEY (AidTypeID) REFERENCES AidType(AidTypeID),
    FOREIGN KEY (ReliefCenterID) REFERENCES ReliefCenter(ReliefCenterID)
);


CREATE TABLE AidDistribution (
    AidDistributionID NUMERIC PRIMARY KEY,
    AidTypeID NUMERIC,
    VolunteerID NUMERIC,
    ReliefCenterID NUMERIC,
    BeneficiaryID NUMERIC,
    EventID NUMERIC,
    AidQuantity NUMERIC,
    AidDate DATE,
    FOREIGN KEY (VolunteerID) REFERENCES Volunteer(VolunteerID),
    FOREIGN KEY (BeneficiaryID) REFERENCES Beneficiary(BeneficiaryID),
    FOREIGN KEY (EventID) REFERENCES DisasterEvent(EventID),
    FOREIGN KEY (AidTypeID) REFERENCES AidType(AidTypeID),
    FOREIGN KEY (ReliefCenterID) REFERENCES ReliefCenter(ReliefCenterID)
);

INSERT INTO AidType (AidTypeID, AidName, Category, Unit) VALUES (1, 'Water Bottle', 'Water', 'Bottles');
INSERT INTO AidType (AidTypeID, AidName, Category, Unit) VALUES (2, 'Apple', 'Food', 'Pounds');
INSERT INTO AidType (AidTypeID, AidName, Category, Unit) VALUES (3, 'Shirt', 'Essentials', 'Units');
INSERT INTO AidType (AidTypeID, AidName, Category, Unit) VALUES (4, 'Sock', 'Essentials', 'Pairs');
INSERT INTO AidType (AidTypeID, AidName, Category, Unit) VALUES (5, 'Ready-to-Eat Meal', 'Food', 'Packs');
INSERT INTO AidType (AidTypeID, AidName, Category, Unit) VALUES (6, 'Shoes', 'Essentials', 'Pairs');
INSERT INTO AidType (AidTypeID, AidName, Category, Unit) VALUES (7, 'Tents', 'Shelter', 'Units');
