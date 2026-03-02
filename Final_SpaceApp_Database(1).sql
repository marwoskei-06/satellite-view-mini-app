

CREATE TABLE User (
  UserID INT PRIMARY KEY AUTO_INCREMENT,
  Name VARCHAR(100),
  Email VARCHAR(100) UNIQUE,
  PasswordHash VARCHAR(255),
  CreatedAt DATETIME DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE Satellite (
  SatelliteID VARCHAR(20) PRIMARY KEY,
  Name VARCHAR(50),
  LaunchDate DATE,
  MissionType VARCHAR(30),
  OrbitType VARCHAR(30),
  Status VARCHAR(20),
  MassKg DECIMAL(6,1),
  PowerWatts INT
);

INSERT INTO Satellite (SatelliteID, Name, LaunchDate, MissionType, OrbitType, Status, MassKg, PowerWatts) VALUES
('SAT001', 'Landsat 9', '2021-09-27', 'Earth Observation', 'LEO', 'Active', 2680.0, 4000),
('SAT002', 'James Webb Space Telescope', '2021-12-25', 'Astronomy', 'L2 Orbit', 'Active', 6200.0, 2000),
('SAT003', 'Hubble Space Telescope', '1990-04-24', 'Astronomy', 'LEO', 'Active', 11110.0, 2800),
('SAT004', 'Sentinel-6 Michael Freilich', '2020-11-21', 'Oceanography', 'LEO', 'Active', 1440.0, 1360),
('SAT005', 'Terra', '1999-12-18', 'Climate Monitoring', 'Sun-synchronous', 'Active', 5100.0, 3300);


CREATE TABLE Instrument (
  InstrumentID INT PRIMARY KEY,
  SatelliteID VARCHAR(20),
  Name VARCHAR(50),
  Type VARCHAR(50),
  `Range` VARCHAR(50),
  Resolution VARCHAR(50),
  Purpose TEXT,
  PowerConsumption INT,
  Status VARCHAR(20),
  Manufacturer VARCHAR(50),
  FOREIGN KEY (SatelliteID) REFERENCES Satellite(SatelliteID)
);

INSERT INTO Instrument (InstrumentID, SatelliteID, Name, Type, `Range`, Resolution, Purpose, PowerConsumption, Status, Manufacturer) VALUES
(1, 'SAT001', 'OLI-2', 'Multispectral Imaging System', '0.43-2.3 µm', '30 meters', 'Earth surface monitoring', 60, 'Active', 'NASA'),
(2, 'SAT002', 'NIRCam', 'Near-Infrared Camera', '0.6-5 µm', '0.1 arcseconds', 'Exoplanet and galaxy observation', 400, 'Active', 'NASA'),
(3, 'SAT003', 'WFC3', 'Imaging', '200-1000 nm', '0.1 arcseconds', 'Astronomy and astrophysics', 300, 'Active', 'NASA'),
(4, 'SAT004', 'Poseidon-4', 'Altimeter', 'Ku/C bands', '2 cm', 'Sea level and ocean topography', 180, 'Active', 'ESA'),
(5, 'SAT005', 'CERES', 'Radiometer', '0.3-100 µm', 'Unknown', 'Measure Earth’s radiation budget', 250, 'Active', 'NASA');


CREATE TABLE ControlStation (
  StationID INT PRIMARY KEY,
  Name VARCHAR(100),
  Country VARCHAR(50),
  Status VARCHAR(20)
);

INSERT INTO ControlStation (StationID, Name, Country, Status) VALUES
(1, 'Wallops Flight Facility', 'USA', 'Active'),
(2, 'Kourou Space Center', 'France', 'Active'),
(3, 'Canberra Deep Space Station', 'Australia', 'Maintenance');


CREATE TABLE PositionTracking (
  TrackID INT PRIMARY KEY AUTO_INCREMENT,
  SatelliteID VARCHAR(20),
  StationID INT,
  Timestamp DATETIME,
  Latitude DECIMAL(9,6),
  Longitude DECIMAL(9,6),
  AltitudeKM DECIMAL(6,2),
  VelocityKMPS DECIMAL(5,2),
  Orientation VARCHAR(50),
  Status VARCHAR(20),
  FOREIGN KEY (StationID) REFERENCES ControlStation(StationID),
  FOREIGN KEY (SatelliteID) REFERENCES Satellite(SatelliteID) ON DELETE CASCADE
);

INSERT INTO PositionTracking (SatelliteID, StationID, Timestamp, Latitude, Longitude, AltitudeKM, VelocityKMPS, Orientation, Status) VALUES
('SAT002', 3, '2025-07-25 08:00:00', 0.000000, -45.000000, 1500000.00, 0.50, 'Sun-facing', 'Active'),
('SAT002', 3, '2025-07-25 08:01:00', 0.050000, -44.950000, 1500001.00, 0.50, 'Sun-facing', 'Active'),
('SAT003', 1, '2025-07-25 09:00:00', 28.500000, -80.500000, 550.00, 7.60, 'Earth-facing', 'Active');


CREATE TABLE DataLogs (
  LogID INT PRIMARY KEY AUTO_INCREMENT,
  InstrumentID INT,
  Timestamp DATETIME,
  DataType VARCHAR(50),
  DataValue VARCHAR(255),
  Unit VARCHAR(20),
  FOREIGN KEY (InstrumentID) REFERENCES Instrument(InstrumentID)
);

INSERT INTO DataLogs (InstrumentID, Timestamp, DataType, DataValue, Unit) VALUES
(1, '2025-07-25 08:00:00', 'Spectral Reflectance', '0.46', 'unitless'),
(2, '2025-07-25 08:05:00', 'Infrared Flux', '118', 'W/m^2'),
(3, '2025-07-25 09:00:00', 'UV Intensity', '295', 'nm');
