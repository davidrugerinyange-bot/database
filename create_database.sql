
-- GoWildlife Park Complete Database Script

CREATE TABLE Diet (
    DietID INTEGER PRIMARY KEY AUTOINCREMENT,
    DietType TEXT'50' NOT NULL,
    FoodDescription TEXT(255),
    FeedingFrequency TEXT(50),
    SpecialInstructions TEXT(255)
);

CREATE TABLE Species (
    SpeciesID INTEGER PRIMARY KEY AUTOINCREMENT,
    SpeciesType TEXT(50) NOT NULL,
    ScientificName TEXT(100),
    ConservationStatus TEXT(50),
    AverageLifespan INTEGER,
    AverageWeight DECIMAL(10,2),
    NativeRegion TEXT(100),
    FeedsPerDay INTEGER,
    DietID INTEGER,
    FOREIGN KEY (DietID) REFERENCES Diet(DietID)
);

CREATE TABLE Keepers (
    KeeperID INTEGER PRIMARY KEY AUTOINCREMENT,
    FirstName TEXT(50),
    LastName TEXT(50),
    DateOfBirth DATE,
    PhoneNumber TEXT(20),
    EmailAddress TEXT(100),
    HireDate DATE,
    Qualification TEXT(100),
    Salary DECIMAL(10,2)
);

CREATE TABLE Departments (
    DepartmentID INTEGER PRIMARY KEY AUTOINCREMENT,
    DepartmentName TEXT(100),
    ManagerName TEXT(100),
    Budget DECIMAL(12,2)
);

CREATE TABLE Enclosures (
    EnclosureID INTEGER PRIMARY KEY AUTOINCREMENT,
    EnclosureName TEXT(100),
    HabitatType TEXT(50),
    Capacity INTEGER,
    CurrentOccupancy INTEGER,
    TemperatureRange TEXT(50),
    Location TEXT(100)
);

CREATE TABLE Animals (
    AnimalID INTEGER PRIMARY KEY AUTOINCREMENT,
    AnimalName TEXT(50),
    DateOfBirth DATE,
    Gender TEXT(10),
    YearArrival INTEGER,
    HealthStatus TEXT(50),
    Weight DECIMAL(8,2),
    SpeciesID INTEGER,
    KeeperID INTEGER,
    EnclosureID INTEGER,
    FOREIGN KEY (SpeciesID) REFERENCES Species(SpeciesID),
    FOREIGN KEY (KeeperID) REFERENCES Keepers(KeeperID),
    FOREIGN KEY (EnclosureID) REFERENCES Enclosures(EnclosureID)
);

CREATE TABLE VeterinaryRecords (
    RecordID INTEGER PRIMARY KEY AUTOINCREMENT,
    AnimalID INTEGER,
    TreatmentDate DATE,
    Diagnosis TEXT(255),
    TreatmentProvided TEXT(255),
    VeterinarianName TEXT(100),
    FollowUpRequired BOOLEAN,
    FOREIGN KEY (AnimalID) REFERENCES Animals(AnimalID)
);

CREATE TABLE FeedingSchedule (
    ScheduleID INTEGER PRIMARY KEY AUTOINCREMENT,
    AnimalID INTEGER,
    FeedingTime DATETIME,
    FoodProvided TEXT(100),
    Quantity TEXT(50),
    KeeperID INTEGER,
    FOREIGN KEY (AnimalID) REFERENCES Animals(AnimalID),
    FOREIGN KEY (KeeperID) REFERENCES Keepers(KeeperID)
);

CREATE TABLE Visitors (
    VisitorID INTEGER PRIMARY KEY AUTOINCREMENT,
    FirstName TEXT(50),
    LastName TEXT(50),
    Email TEXT(100),
    PhoneNumber TEXT(20)
);

CREATE TABLE Tickets (
    TicketID INTEGER PRIMARY KEY AUTOINCREMENT,
    VisitorID INTEGER,
    VisitDate DATE,
    TicketType TEXT(50),
    TicketPrice DECIMAL(10,2),
    FOREIGN KEY (VisitorID) REFERENCES Visitors(VisitorID)
);

CREATE TABLE Events (
    EventID INTEGER PRIMARY KEY AUTOINCREMENT,
    EventName TEXT(100),
    EventDate DATE,
    EventLocation TEXT(100),
    MaximumVisitors INTEGER
);

CREATE TABLE AnimalTransfers (
    TransferID INTEGER PRIMARY KEY AUTOINCREMENT,
    AnimalID INTEGER,
    OldEnclosure INTEGER,
    NewEnclosure INTEGER,
    TransferDate DATE,
    ReasonForTransfer TEXT(255),
    FOREIGN KEY (AnimalID) REFERENCES Animals(AnimalID)
);

-- Sample Data

INSERT INTO Diet (DietType, FoodDescription, FeedingFrequency, SpecialInstructions) VALUES
('Carnivore','Meat and poultry','Twice Daily','Fresh meat only'),
('Herbivore','Grass and vegetables','Three Times Daily','Fresh vegetables required'),
('Omnivore','Mixed diet','Three Times Daily','Balanced nutrition');

INSERT INTO Species (SpeciesType, ScientificName, ConservationStatus, AverageLifespan, AverageWeight, NativeRegion, FeedsPerDay, DietID) VALUES
('Lion','Panthera leo','Vulnerable',15,190,'Africa',2,1),
('Elephant','Loxodonta africana','Endangered',60,6000,'Africa',3,2),
('Chimpanzee','Pan troglodytes','Endangered',40,50,'Africa',3,3);

INSERT INTO Keepers (FirstName, LastName, DateOfBirth, PhoneNumber, EmailAddress, HireDate, Qualification, Salary) VALUES
('Dave','Mugisha','1985-06-12','0788000001','dave@gowildlife.com','2018-02-01','Animal Management',35000),
('Temi','Johnson','1990-03-21','0788000002','temi@gowildlife.com','2020-07-15','Wildlife Conservation',32000);

INSERT INTO Enclosures (EnclosureName, HabitatType, Capacity, CurrentOccupancy, TemperatureRange, Location) VALUES
('Savannah Zone','Grassland',10,2,'20-35C','North Section'),
('Elephant Plains','Grassland',8,1,'20-30C','East Section'),
('Primate House','Forest',15,1,'22-28C','Central Section');

INSERT INTO Animals (AnimalName, DateOfBirth, Gender, YearArrival, HealthStatus, Weight, SpeciesID, KeeperID, EnclosureID) VALUES
('Simba','2019-05-15','Male',2022,'Healthy',185,1,1,1),
('Nala','2020-08-11','Female',2021,'Healthy',160,1,1,1),
('Dumbo','2015-02-20','Male',2020,'Healthy',5400,2,2,2),
('Kiki','2021-04-01','Female',2023,'Healthy',45,3,2,3);

-- Useful Queries

-- SpeciesType, FeedsPerDay, NumberOfAnimals
SELECT
    S.SpeciesType,
    S.FeedsPerDay,
    COUNT(A.AnimalID) AS NumberOfAnimals
FROM Species S
LEFT JOIN Animals A ON S.SpeciesID = A.SpeciesID
GROUP BY S.SpeciesType, S.FeedsPerDay;

-- Dave and Temi with DOB
SELECT FirstName, LastName, DateOfBirth
FROM Keepers;

-- AnimalID, YearArrival, SpeciesID, KeeperID
SELECT AnimalID, YearArrival, SpeciesID, KeeperID
FROM Animals;
