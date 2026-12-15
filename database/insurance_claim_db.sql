CREATE DATABASE IF NOT EXISTS insurance_claim_db;
USE insurance_claim_db;

CREATE TABLE IF NOT EXISTS insurance_claim (
    claim_id INT PRIMARY KEY AUTO_INCREMENT,
    policy_number VARCHAR(30) NOT NULL UNIQUE,
    customer_name VARCHAR(100) NOT NULL,
    claim_type VARCHAR(30) NOT NULL,
    claim_amount DECIMAL(12,2) NOT NULL,
    incident_date DATE NOT NULL,
    description VARCHAR(1000) NOT NULL,
    claim_status VARCHAR(20) NOT NULL DEFAULT 'Pending'
);

INSERT INTO insurance_claim
(policy_number, customer_name, claim_type, claim_amount, incident_date, description, claim_status)
VALUES
('POL-1001', 'Aarav Sharma', 'Vehicle', 45000.00, '2026-01-12', 'Vehicle damage after a road accident.', 'Pending'),
('POL-1002', 'Meera Patel', 'Health', 18500.00, '2026-02-03', 'Hospitalization and medical expenses.', 'Under Review'),
('POL-1003', 'Rohan Desai', 'Property', 72000.00, '2026-03-18', 'Water damage to insured property.', 'Approved');
