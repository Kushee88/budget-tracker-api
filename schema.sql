CREATE TABLE users (
    userID SERIAL PRIMARY KEY,
    name VARCHAR(70) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    password VARCHAR(100) NOT NULL
);

CREATE TABLE category (
    categoryID SERIAL PRIMARY KEY,
    name VARCHAR(70) NOT NULL,
    description TEXT,
    userID INT NOT NULL REFERENCES users(userID) ON DELETE CASCADE,
    UNIQUE (userID, name)
);

CREATE TABLE paymentmethod (
    paymentMethodID SERIAL PRIMARY KEY,
    methodName VARCHAR(70) NOT NULL UNIQUE
);

CREATE TABLE expense (
    expenseID SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    costAmount DECIMAL(10,2) NOT NULL CHECK (costAmount > 0),
    description TEXT,
    dateBought DATE NOT NULL CHECK (dateBought <= CURRENT_DATE),
    location VARCHAR(255),
    categoryID INT NOT NULL REFERENCES category(categoryID) ON DELETE CASCADE,
    paymentMethodID INT NOT NULL REFERENCES paymentmethod(paymentMethodID) ON DELETE RESTRICT,
    userID INT NOT NULL REFERENCES users(userID) ON DELETE CASCADE
);

CREATE TABLE budget (
    budgetID SERIAL PRIMARY KEY,
    userID INT NOT NULL REFERENCES users(userID) ON DELETE CASCADE,
    categoryID INT NOT NULL REFERENCES category(categoryID) ON DELETE CASCADE,
    monthlyLimit DECIMAL(10,2) NOT NULL CHECK (monthlyLimit >= 0),
    month INT NOT NULL CHECK (month BETWEEN 1 AND 12),
    year INT NOT NULL,
    UNIQUE (userID, categoryID, month, year)
);





















