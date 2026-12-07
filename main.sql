-- Stores information about the contires 
CREATE TABLE Countries(
    CountryID INT PRIMARY KEY,
    CountryName VARCHAR(100) NOT NULL,
    CountryGDP DECIMAL(18, 2) NOT NULL,
    CountryPopulation INT NOT NULL,
    CountryArea DECIMAL(18, 2) NOT NULL,
    CountryDevelopment varchar(50) NOT NULL
)

-- Stores information about the communities in a given country
CREATE TABLE Commnuitiies(
    CommunityID INT PRIMARY KEY,
    CountryID INT NOT NULL,
    CommunityName VARCHAR(100) NOT NULL,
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

INSERT INTO Commnuitiies (CountryID, CommunityID, CommunityName, Population, Finance) VALUES
(1, 1, 'London', 8982000, 100000000.00),
(2, 2, 'New York City', 8419600, 150000000.00),
(3, 3, 'Beijing', 21540000, 120000000.00),
(4, 4, 'Mumbai', 12442373, 80000000.00),
(5, 5, 'Berlin', 3769000, 90000000.00),
(6, 6, 'Paris', 2148000, 95000000.00),
(7, 7, 'São Paulo', 12330000, 70000000.00),
(8, 8, 'Tokyo', 13929286, 110000000.00),
(9, 9, 'Toronto', 2731571, 85000000.00),
(10, 10, 'Sydney', 5312163, 75000000.00);

INSERT INTO ClimateIsues(ClimateEventID, CountryID, EventName, Status,EstimatedDamageCost, SeverityLevel, IssueBudget, IssuesDate) VALUES
(1, 1, 'Flooding', 'Ongoing', 5000000, 5, 3000000, '2026-01-15'),
(2, 2, 'Air Pollution', 'Ongoing', 2000000, 4, 1500000, '2026-02-10'),
(3, 3, 'Wildfires', 'Resolved', 8000000, 5, 6000000, '2026-03-12'),
(4, 4, 'Drought', 'Ongoing', 4500000, 4, 2500000, '2026-04-20'),
(5, 5, 'River Pollution', 'Ongoing', 1200000, 3, 900000, '2026-05-08'),
(6, 6, 'Coastal Erosion', 'Ongoing', 3000000, 4, 2000000, '2026-06-14'),
(7, 7, 'Heatwave', 'Resolved', 2500000, 4, 1800000, '2026-07-19'),
(8, 8, 'Deforestation', 'Ongoing', 6000000, 5, 4000000, '2026-08-22'),
(9, 9, 'Water Shortage', 'Ongoing', 1800000, 3, 1000000, '2026-09-05'),
(10, 10, 'Landslide', 'Resolved', 3500000, 4, 2800000, '2026-10-11');

INSERT INTO ClimateActions(ClimateEventID, CountryID, EventName, Status,RequiredBudget, BudgetReceived) VALUES
(11, 1, 'Flood Defence Construction', 'In Progress', 3000000, 2000000),
(12, 2, 'Electric Vehicle Programme', 'In Progress', 1500000, 1000000),
(13, 3, 'Forest Restoration', 'Completed', 6000000, 6000000),
(14, 4, 'Water Conservation Programme', 'Planned', 2500000, 800000),
(15, 5, 'River Cleaning Project', 'In Progress', 900000, 600000),
(16, 6, 'Coastal Protection Project', 'In Progress', 2000000, 1500000),
(17, 7, 'Urban Tree Planting', 'Completed', 1800000, 1800000),
(18, 8, 'Reforestation Programme', 'In Progress', 4000000, 2500000),
(19, 9, 'Solar Powered Water Pumps', 'Planned', 1000000, 300000),
(20, 10, 'Slope Stabilisation', 'Completed', 2800000, 2800000);

INSERT INTO Climate(ClimateID, CountryID, AverageTemperature, AirqualityIndex, RiverPollutionLevel, DateRecorded) VALUES
(1, 1, 15.5, 45, 30, '2026-01-01'),
(2, 2, 12.3, 60, 40, '2026-02-01'),
(3, 3, 20.1, 70, 50, '2026-03-01'),
(4, 4, 25.4, 55, 35, '2026-04-01'),
(5, 5, 10.2, 50, 25, '2026-05-01'),
(6, 6, 18.7, 65, 45, '2026-06-01'),
(7, 7, 22.9, 75, 55, '2026-07-01'),
(8, 8, 16.4, 40, 20, '2026-08-01'),
(9, 9, 14.8, 55, 30, '2026-09-01'),
(10, 10, 19.3, 60, 40, '2026-10-01');

INSERT INTO Transactions(TransactionID, CountryID, amount, ClimateEventID) VALUES
(1, 1, 2000000, 11),
(2, 2, 1000000, 12),
(3, 3, 6000000, 13),
(4, 4, 800000, 14),
(5, 5, 600000, 15),
(6, 6, 1500000, 16),
(7, 7, 1800000, 17),
(8, 8, 2500000, 18),
(9, 9, 300000, 19),
(10, 10, 2800000, 20);

INSERT INTO COPEvents(EventID, CountryID, Location, eventDate) VALUES
(1, 1, 'London', '2026-11-01'),
(2, 2, 'New York City', '2025-11-01'),
(3, 3, 'Beijing', '2024-11-01'),
(4, 4, 'Mumbai', '2023-11-01'),
(5, 5, 'Berlin', '2022-11-01'),
(6, 6, 'Paris', '2021-11-01'),
(7, 7, 'São Paulo', '2020-11-01'),
(8, 8, 'Tokyo', '2019-11-01'),
(9, 9, 'Toronto', '2018-11-01'),
(10, 10, 'Sydney', '2017-11-01');


