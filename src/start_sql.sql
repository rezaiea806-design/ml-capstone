create database if not exists ml_capstone 
character set utf8mb4;
use ml_capstone;
select database();
CREATE TABLE customers (
  customerID       VARCHAR(20)   NOT NULL,
  gender           VARCHAR(10),
  SeniorCitizen    TINYINT,
  Partner          VARCHAR(3),
  Dependents       VARCHAR(3),
  tenure           INT,
  PhoneService     VARCHAR(3),
  MultipleLines    VARCHAR(20),
  InternetService  VARCHAR(20),
  OnlineSecurity   VARCHAR(20),
  OnlineBackup     VARCHAR(20),
  DeviceProtection VARCHAR(20),
  TechSupport      VARCHAR(20),
  StreamingTV      VARCHAR(20),
  StreamingMovies  VARCHAR(20),
  Contract         VARCHAR(20),
  PaperlessBilling VARCHAR(3),
  PaymentMethod    VARCHAR(30),
  MonthlyCharges   DECIMAL(8,2),
  TotalCharges     DECIMAL(10,2) NULL,
  Churn            VARCHAR(3),
  PRIMARY KEY (customerID)
);
SHOW TABLES;
DESCRIBE customers;
ALTER TABLE customers MODIFY TotalCharges VARCHAR(20);