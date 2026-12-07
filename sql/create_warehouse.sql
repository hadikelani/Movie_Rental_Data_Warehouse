CREATE TABLE IF NOT EXISTS DimDate (
    DateKey INT PRIMARY KEY,
    FullDate DATE,
    Day INT,
    Month INT,
    MonthName VARCHAR(20),
    Quarter INT,
    Year INT,
    DayOfWeek VARCHAR(20)
);

CREATE TABLE IF NOT EXISTS DimFilm (
    FilmKey INT PRIMARY KEY,
    FilmID INT UNIQUE,
    Title VARCHAR(255),
    Description TEXT,
    ReleaseYear INT,
    Language VARCHAR(50),
    Length INT,
    Rating VARCHAR(10),
    RentalRate DECIMAL(10,2),
    AllowedRentalDuration INT
);

CREATE TABLE IF NOT EXISTS DimCustomer (
    CustomerKey INT PRIMARY KEY,
    CustomerID INT UNIQUE,
    FullName VARCHAR(100),
    Email VARCHAR(100),
    Address VARCHAR(100),
    City VARCHAR(50),
    Country VARCHAR(50),
    Active BOOLEAN,
    CreateDate DATE
);

CREATE TABLE IF NOT EXISTS DimStore (
    StoreKey INT PRIMARY KEY,
    StoreID INT UNIQUE,
    Address VARCHAR(100),
    District VARCHAR(50),
    City VARCHAR(50),
    Country VARCHAR(50),
    PostalCode VARCHAR(20)
);

CREATE TABLE IF NOT EXISTS DimStaff (
    StaffKey INT PRIMARY KEY,
    StaffID INT UNIQUE,
    FullName VARCHAR(100),
    Email VARCHAR(100),
    Active BOOLEAN
);

CREATE TABLE IF NOT EXISTS DimCategory (
    CategoryKey INT PRIMARY KEY,
    CategoryID INT UNIQUE,
    CategoryName VARCHAR(50)
);

CREATE TABLE IF NOT EXISTS BridgeFilmCategory (
    FilmKey INT,
    CategoryKey INT,
    AllocationWeight DECIMAL(10,6) NOT NULL,

    PRIMARY KEY (FilmKey, CategoryKey),

    FOREIGN KEY (FilmKey)
        REFERENCES DimFilm(FilmKey),

    FOREIGN KEY (CategoryKey)
        REFERENCES DimCategory(CategoryKey)
);

CREATE TABLE IF NOT EXISTS FactRental (
    RentalID INT PRIMARY KEY,
    FilmKey INT NOT NULL,
    CustomerKey INT NOT NULL,
    StoreKey INT NOT NULL,
    StaffKey INT NOT NULL,
    RentalDateKey INT NOT NULL,
    ReturnDateKey INT NOT NULL,

    RentalCount INT NOT NULL,
    RentalDuration DECIMAL(10,2),
    ExpectedDuration INT,
    LateReturnFlag INT,

    FOREIGN KEY (FilmKey)
        REFERENCES DimFilm(FilmKey),

    FOREIGN KEY (CustomerKey)
        REFERENCES DimCustomer(CustomerKey),

    FOREIGN KEY (StoreKey)
        REFERENCES DimStore(StoreKey),

    FOREIGN KEY (StaffKey)
        REFERENCES DimStaff(StaffKey),

    FOREIGN KEY (RentalDateKey)
        REFERENCES DimDate(DateKey),

    FOREIGN KEY (ReturnDateKey)
        REFERENCES DimDate(DateKey)
);

CREATE TABLE IF NOT EXISTS FactPayment (
    PaymentID INT PRIMARY KEY,
    FilmKey INT NOT NULL,
    CustomerKey INT NOT NULL,
    StoreKey INT NOT NULL,
    StaffKey INT NOT NULL,
    PaymentDateKey INT NOT NULL,

    RentalID INT,
    PaymentAmount DECIMAL(10,2) NOT NULL,
    PaymentCount INT NOT NULL,

    FOREIGN KEY (FilmKey)
        REFERENCES DimFilm(FilmKey),

    FOREIGN KEY (CustomerKey)
        REFERENCES DimCustomer(CustomerKey),

    FOREIGN KEY (StoreKey)
        REFERENCES DimStore(StoreKey),

    FOREIGN KEY (StaffKey)
        REFERENCES DimStaff(StaffKey),

    FOREIGN KEY (PaymentDateKey)
        REFERENCES DimDate(DateKey)
);