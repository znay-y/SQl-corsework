-- Stores information about the contires 
CREATE TABLE Countries(
    CountryID INT PRIMARY KEY,
    CountryName VARCHAR(100) NOT NULL,
    CountryGDP DECIMAL(18, 2) NOT NULL,
    CountryPopulation INT NOT NULL,
    CountryArea DECIMAL(18, 2) NOT NULL
    CountryDevelopment varchar(50) NOT NULL
)

-- Stores information about the communities in a given country
CREATE TABLE Commnuitiies(
    CountryID INT PRIMARY KEY,
    CommunityID INT NOT NULL,
    CommunityName VARCHAR(100) NOT NULL,
    Location VARCHAR(100) NOT NULL,
    Population INT NOT NULL,
    Finance DECIMAL(18, 2) NOT NULL,
    FOREIGN KEY (CountryID) REFERENCES Countries(CountryID)
)

-- Data for teh climate of a given country
CREATE TABLE Climate(
    ClimateID INT PRIMARY KEY,
    CountryID INT NOT NULL,
    AverageTemperature decimal(5, 2) NOT NULL,
    AirqualityIndex INT NOT NULL,
    RiverPollutionLevel INT NOT NULL,
    DateRecorded DATE NOT NULL,
    FOREIGN KEY (CountryID) REFERENCES Countries(CountryID)
)

-- General table for issues and actions
/*

CREATE TABLE ClimateEvent(
    ClimateEventID INT PRIMARY KEY,
    CountryID INT NOT NULL,
    EventName VARCHAR(100) NOT NULL,
    Status VARCHAR(50) NOT NULL,
)
*/

-- Specialization of climate events for issues (natrual disasters, pollution, etc.)
CREATE TABLE ClimateIsues(
    ClimateEventID INT PRIMARY KEY,
    CountryID INT NOT NULL,
    EventName VARCHAR(100) NOT NULL,
    Status VARCHAR(50) NOT NULL,
    EstimatedDamageCost DECIMAL(18, 2) NOT NULL,
    SeverityLevel INT NOT NULL,
    IssueBudget DECIMAL(18, 2) NOT NULL,
    IssuesDate DATE NOT NULL,
    FOREIGN KEY (CountryID) REFERENCES Countries(CountryID)
)

-- Specialization of climate events for actions (renewable energy projects, reforestation, etc.)
CREATE TABLE ClimateActions(
    ClimateEventID INT PRIMARY KEY,
    CountryID INT NOT NULL,
    EventName VARCHAR(100) NOT NULL,
    Status VARCHAR(50) NOT NULL,
    RequiredBudget DECIMAL(18, 2) NOT NULL,
    BudgetReceived DECIMAL(18, 2) NOT NULL,
    FOREIGN KEY (CountryID) REFERENCES Countries(CountryID)
)

-- Information for transactions related to climate events
CREATE TABLE Transactions(
    TransactionID INT PRIMARY KEY,
    CountryID INT NOT NULL,
    amount DECIMAL(18, 2) NOT NULL,
    ClimateEventID INT NOT NULL,
    FOREIGN KEY (ClimateEventID) REFERENCES ClimateEvent(ClimateEventID)
)

CREATE TABLE COPEvents(
    EventID INT PRIMARY KEY,
    CountryID INT NOT NULL,
    Location VARCHAR(100) NOT NULL,
    eventDate DATE NOT NULL,
    FOREIGN KEY (CountryID) REFERENCES Countries(CountryID)
)


INSERT INTO Countries (CountryID, CountryName, CountryGDP, CountryPopulation, CountryArea, CountryDevelopment) VALUES
(1, 'United Kingdom', 2825200.00, 67886011, 243610.00, 'Advanced'),
(2, 'United States', 21433226.00, 331893745, 9833517.00, 'Advanced'),
(3, 'China', 14342903.00, 1444216107, 9596961.00, 'Developing'),
(4, 'India', 2875142.00, 1393409038, 3287263.00, 'Developing'),
(5, 'Germany', 3845630.00, 83149300, 357022.00, 'Advanced'),
(6, 'France', 2715538.00, 68129000, 643801.00, 'Advanced'),
(7, 'Brazil', 1839758.00, 213993437, 8515767.00, 'Developing'),
(8, 'Japan', 5081770.00, 125960000, 377975.00, 'Advanced'),
(9, 'Canada', 1647126.00, 38008005, 9984670.00, 'Advanced'),
(10, 'Australia', 1392687.00, 25687041, 7692024.00, 'Advanced');