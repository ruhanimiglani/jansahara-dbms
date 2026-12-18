CREATE DATABASE IF NOT EXISTS jansahara_db;
USE jansahara_db;
 
SET FOREIGN_KEY_CHECKS = 0;

DROP TABLE IF EXISTS User_Service;
DROP TABLE IF EXISTS User_Helpline;
DROP TABLE IF EXISTS IncidentAlert;
DROP TABLE IF EXISTS ComplaintAttachment;
DROP TABLE IF EXISTS Complaint;
DROP TABLE IF EXISTS EmergencyIncident;
DROP TABLE IF EXISTS TrustedContact;
DROP TABLE IF EXISTS SupportService;
DROP TABLE IF EXISTS Helpline;
DROP TABLE IF EXISTS HelpOrganisation;
DROP TABLE IF EXISTS Location;
DROP TABLE IF EXISTS `User`;

SET FOREIGN_KEY_CHECKS = 1;

CREATE TABLE `User` (
 User_ID INT AUTO_INCREMENT PRIMARY KEY,
 Name VARCHAR(100) NOT NULL, Age INT, Gender VARCHAR(20),
 Phone VARCHAR(15), Email VARCHAR(100), Address VARCHAR(255),
 CHECK (Age IS NULL OR Age BETWEEN 0 AND 120)
);
 
CREATE TABLE Location (
 Location_ID INT AUTO_INCREMENT PRIMARY KEY,
 Street_Area VARCHAR(150), City VARCHAR(100) NOT NULL,
 State VARCHAR(100) NOT NULL, Pincode VARCHAR(10)
);
 
CREATE TABLE TrustedContact (
 Contact_ID INT AUTO_INCREMENT PRIMARY KEY,
 User_ID INT NOT NULL, Name VARCHAR(100) NOT NULL,
 Phone VARCHAR(15) NOT NULL, Relationship VARCHAR(50),
 Is_Active BOOLEAN NOT NULL DEFAULT TRUE,
 FOREIGN KEY (User_ID) REFERENCES `User`(User_ID)
);
 
CREATE TABLE EmergencyIncident (
 Incident_ID INT AUTO_INCREMENT PRIMARY KEY,
 User_ID INT NOT NULL, Incident_Type VARCHAR(50) NOT NULL,
 Incident_Time DATETIME NOT NULL, Description TEXT,
 Status VARCHAR(20) NOT NULL DEFAULT 'New', Location_ID INT NULL,
 FOREIGN KEY (User_ID) REFERENCES `User`(User_ID),
 FOREIGN KEY (Location_ID) REFERENCES Location(Location_ID),
 CHECK (Status IN ('New','In Progress','Closed'))
);
 
CREATE TABLE Complaint (
 Complaint_ID INT AUTO_INCREMENT PRIMARY KEY,
 User_ID INT NOT NULL, Complaint_Type VARCHAR(50) NOT NULL,
 Complaint_Date DATE NOT NULL, Description TEXT,
 Anonymous_Flag BOOLEAN NOT NULL DEFAULT FALSE,
 Status VARCHAR(20) NOT NULL DEFAULT 'Submitted', Location_ID INT NULL,
 FOREIGN KEY (User_ID) REFERENCES `User`(User_ID),
 FOREIGN KEY (Location_ID) REFERENCES Location(Location_ID),
 CHECK (Status IN ('Submitted','Under Review','Resolved','Closed'))
);
 
CREATE TABLE ComplaintAttachment (
 Attachment_ID INT AUTO_INCREMENT PRIMARY KEY,
 Complaint_ID INT NOT NULL, File_Name VARCHAR(255) NOT NULL,
 File_Path VARCHAR(500) NOT NULL,
 Upload_Time DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
 FOREIGN KEY (Complaint_ID) REFERENCES Complaint(Complaint_ID)
 ON DELETE CASCADE
);
 
CREATE TABLE HelpOrganisation (
 Organisation_ID INT AUTO_INCREMENT PRIMARY KEY,
 Organisation_Name VARCHAR(150) NOT NULL,
 Organisation_Type VARCHAR(50) NOT NULL,
 Phone VARCHAR(15), Address VARCHAR(255), Location_ID INT NOT NULL,
 Status VARCHAR(20) NOT NULL DEFAULT 'Active',
 FOREIGN KEY (Location_ID) REFERENCES Location(Location_ID),
 CHECK (Organisation_Type IN ('Police Station','Hospital','NGO',
 'Women Shelter','Child Care Centre','One Stop Centre'))
);
 
CREATE TABLE Helpline (
 Helpline_ID INT AUTO_INCREMENT PRIMARY KEY,
 Helpline_Name VARCHAR(150) NOT NULL,
 Phone_Number VARCHAR(20) NOT NULL,
 Category VARCHAR(30) NOT NULL, Description TEXT,
 Status VARCHAR(20) NOT NULL DEFAULT 'Active',
 CHECK (Category IN ('Women','Men','Child','Mental Health','Emergency'))
);
 
CREATE TABLE SupportService (
 Service_ID INT AUTO_INCREMENT PRIMARY KEY,
 Service_Name VARCHAR(150) NOT NULL, Category VARCHAR(50) NOT NULL,
 Description TEXT, Active_Flag BOOLEAN NOT NULL DEFAULT TRUE
);
 
CREATE TABLE IncidentAlert (
 Alert_ID INT AUTO_INCREMENT PRIMARY KEY,
 Incident_ID INT NOT NULL,
 Alert_Time DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
 Alert_Type VARCHAR(30) NOT NULL, Sent_To VARCHAR(100),
 Delivery_Status VARCHAR(20) NOT NULL DEFAULT 'Pending',
 FOREIGN KEY (Incident_ID) REFERENCES EmergencyIncident(Incident_ID),
 CHECK (Alert_Type IN ('SMS','Call','Location Share','Emergency Alert')),
 CHECK (Delivery_Status IN ('Pending','Sent','Failed'))
);
 
CREATE TABLE User_Service (
 User_ID INT NOT NULL, Service_ID INT NOT NULL, Use_Date DATE NOT NULL,
 Notes TEXT, PRIMARY KEY (User_ID, Service_ID, Use_Date),
 FOREIGN KEY (User_ID) REFERENCES `User`(User_ID),
 FOREIGN KEY (Service_ID) REFERENCES SupportService(Service_ID)
);
 
CREATE TABLE User_Helpline (
 User_ID INT NOT NULL, Helpline_ID INT NOT NULL,
 Contact_Time DATETIME NOT NULL, Outcome VARCHAR(255),
 PRIMARY KEY (User_ID, Helpline_ID, Contact_Time),
 FOREIGN KEY (User_ID) REFERENCES `User`(User_ID),
 FOREIGN KEY (Helpline_ID) REFERENCES Helpline(Helpline_ID)
);

INSERT INTO `User` (Name,Age,Gender,Phone,Email,Address) VALUES
('Aarav Sharma',24,'Male','9876500011','aarav@example.com','Sector 4, Udaipur'),
('Meera Joshi',22,'Female','9876500022','meera@example.com','Hiran Magri, Udaipur'),
('Kabir Singh',28,'Male','9876500033','kabir@example.com','City Centre, Udaipur');
 
INSERT INTO Location (Street_Area,City,State,Pincode) VALUES
('Sector 4','Udaipur','Rajasthan','313001'),
('Hiran Magri','Udaipur','Rajasthan','313002'),
('Surajpole','Udaipur','Rajasthan','313001');

INSERT INTO TrustedContact (User_ID,Name,Phone,Relationship,Is_Active) VALUES
(1,'Rohan Sharma','9876511111','Brother',TRUE),
(2,'Anita Joshi','9876522222','Mother',TRUE),
(2,'Neha Joshi','9876533333','Sister',TRUE);
 
INSERT INTO EmergencyIncident
(User_ID,Incident_Type,Incident_Time,Description,Status,Location_ID) VALUES
(1,'Medical Emergency','2026-10-10 10:30:00','Assistance requested near Sector 4.','New',1),
(2,'Safety Concern','2026-10-11 19:15:00','Help requested while travelling.','In Progress',2);
 
INSERT INTO Complaint
(User_ID,Complaint_Type,Complaint_Date,Description,Anonymous_Flag,Status,Location_ID) VALUES
(2,'Women Support','2026-10-12','A safety-related complaint was submitted.',TRUE,'Submitted',2),
(1,'General','2026-10-13','A public-area issue was reported.',FALSE,'Under Review',3);
 
INSERT INTO ComplaintAttachment (Complaint_ID,File_Name,File_Path) VALUES
(1,'complaint_photo_1.jpg','/uploads/complaint_photo_1.jpg'),
(1,'supporting_document.pdf','/uploads/supporting_document.pdf');
 
INSERT INTO HelpOrganisation
(Organisation_Name,Organisation_Type,Phone,Address,Location_ID,Status) VALUES
('City Care Hospital','Hospital','02942400000','Surajpole, Udaipur',3,'Active'),
('Community Support Centre','NGO','02942400001','Hiran Magri, Udaipur',2,'Active');
 
INSERT INTO Helpline (Helpline_Name,Phone_Number,Category,Description,Status) VALUES
('Emergency Support','112','Emergency','General emergency assistance number.','Active'),
('Mental Health Support','14416','Mental Health','Mental health support helpline.','Active');
 
INSERT INTO SupportService (Service_Name,Category,Description,Active_Flag) VALUES
('Legal Aid','Legal','Basic legal guidance and referral support.',TRUE),
('Counselling','Mental Health','Counselling and support service.',TRUE);
 
INSERT INTO IncidentAlert (Incident_ID,Alert_Time,Alert_Type,Sent_To,Delivery_Status) VALUES
(1,'2026-10-10 10:31:00','SMS','9876511111','Sent'),
(1,'2026-10-10 10:32:00','Call','9876511111','Pending'),
(2,'2026-10-11 19:16:00','Emergency Alert','9876522222','Sent');
 
INSERT INTO User_Service (User_ID,Service_ID,Use_Date,Notes) VALUES
(1,1,'2026-10-14','Asked for information about legal aid.'),
(2,2,'2026-10-15','Requested counselling information.');
 
INSERT INTO User_Helpline (User_ID,Helpline_ID,Contact_Time,Outcome) VALUES
(1,1,'2026-10-10 10:35:00','Emergency contact was notified.'),
(2,2,'2026-10-15 16:20:00','Support information was provided.');

USE jansahara_db;
SHOW TABLES;

DESCRIBE `User`;
DESCRIBE Location;
DESCRIBE TrustedContact;
DESCRIBE EmergencyIncident;
DESCRIBE Complaint;
DESCRIBE ComplaintAttachment;
DESCRIBE HelpOrganisation;
DESCRIBE Helpline;
DESCRIBE SupportService;
DESCRIBE IncidentAlert;
DESCRIBE User_Service;
DESCRIBE User_Helpline;

SELECT * FROM `User`;
SELECT * FROM Complaint;
SELECT * FROM EmergencyIncident;
SELECT * FROM User_Service;
SELECT * FROM User_Helpline;

SELECT u.User_ID, u.Name, c.Complaint_ID, c.Complaint_Type,
       c.Complaint_Date, c.Status
FROM `User` u
JOIN Complaint c ON u.User_ID = c.User_ID;

SELECT i.Incident_ID, u.Name, i.Incident_Type, i.Status,
       l.City, l.State, a.Alert_Type, a.Delivery_Status
FROM EmergencyIncident i
JOIN `User` u ON i.User_ID = u.User_ID
LEFT JOIN Location l ON i.Location_ID = l.Location_ID
LEFT JOIN IncidentAlert a ON i.Incident_ID = a.Incident_ID;

SELECT c.Complaint_ID, c.Complaint_Type, a.Attachment_ID,
       a.File_Name, a.Upload_Time
FROM Complaint c
LEFT JOIN ComplaintAttachment a
ON c.Complaint_ID = a.Complaint_ID;

SELECT u.Name, s.Service_Name, us.Use_Date, us.Notes
FROM User_Service us
JOIN `User` u ON us.User_ID = u.User_ID
JOIN SupportService s ON us.Service_ID = s.Service_ID;

SELECT u.Name, h.Helpline_Name, h.Phone_Number,
       uh.Contact_Time, uh.Outcome
FROM User_Helpline uh
JOIN `User` u ON uh.User_ID = u.User_ID
JOIN Helpline h ON uh.Helpline_ID = h.Helpline_ID;


INSERT INTO TrustedContact (User_ID,Name,Phone)
VALUES (9999,'Invalid Contact','9000000000');


INSERT INTO EmergencyIncident
(User_ID,Incident_Type,Incident_Time,Status)
VALUES (1,'Test','2026-10-20 10:00:00','Waiting');

-- phase 4

USE jansahara_db;

DELIMITER $$

CREATE PROCEDURE Cursor_ComplaintSummary()
BEGIN
    DECLARE v_done INT DEFAULT 0;
    DECLARE v_user_id INT;
    DECLARE v_name VARCHAR(100);
    DECLARE v_total INT DEFAULT 0;

    DECLARE cur_users CURSOR FOR
        SELECT User_ID, Name
        FROM `User`
        ORDER BY User_ID;

    DECLARE CONTINUE HANDLER FOR NOT FOUND
        SET v_done = 1;

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        DROP TEMPORARY TABLE IF EXISTS ComplaintSummaryResult;
        RESIGNAL;
    END;

    DROP TEMPORARY TABLE IF EXISTS ComplaintSummaryResult;

    CREATE TEMPORARY TABLE ComplaintSummaryResult (
        User_ID INT,
        User_Name VARCHAR(100),
        Total_Complaints INT
    );

    OPEN cur_users;

    read_loop: LOOP
        FETCH cur_users INTO v_user_id, v_name;

        IF v_done = 1 THEN
            LEAVE read_loop;
        END IF;

        SELECT COUNT(*)
        INTO v_total
        FROM Complaint
        WHERE User_ID = v_user_id;

        INSERT INTO ComplaintSummaryResult
        VALUES (v_user_id, v_name, v_total);
    END LOOP;

    CLOSE cur_users;

    SELECT User_ID, User_Name, Total_Complaints
    FROM ComplaintSummaryResult
    ORDER BY User_ID;

    DROP TEMPORARY TABLE ComplaintSummaryResult;
END$$

DELIMITER ;


DELIMITER $$

CREATE PROCEDURE Cursor_IncidentAlertReport()
BEGIN
    DECLARE v_done INT DEFAULT 0;
    DECLARE v_incident_id INT;
    DECLARE v_user_id INT;
    DECLARE v_type VARCHAR(50);
    DECLARE v_status VARCHAR(20);
    DECLARE v_alert_count INT DEFAULT 0;

    DECLARE cur_incidents CURSOR FOR
        SELECT Incident_ID, User_ID, Incident_Type, Status
        FROM EmergencyIncident
        ORDER BY Incident_ID;

    DECLARE CONTINUE HANDLER FOR NOT FOUND
        SET v_done = 1;

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        DROP TEMPORARY TABLE IF EXISTS IncidentAlertReport;
        RESIGNAL;
    END;

    DROP TEMPORARY TABLE IF EXISTS IncidentAlertReport;

    CREATE TEMPORARY TABLE IncidentAlertReport (
        Incident_ID INT,
        User_ID INT,
        Incident_Type VARCHAR(50),
        Incident_Status VARCHAR(20),
        Total_Alerts INT
    );

    OPEN cur_incidents;

    incident_loop: LOOP
        FETCH cur_incidents
        INTO v_incident_id, v_user_id, v_type, v_status;

        IF v_done = 1 THEN
            LEAVE incident_loop;
        END IF;

        SELECT COUNT(*)
        INTO v_alert_count
        FROM IncidentAlert
        WHERE Incident_ID = v_incident_id;

        INSERT INTO IncidentAlertReport
        VALUES (v_incident_id, v_user_id, v_type,
                v_status, v_alert_count);
    END LOOP;

    CLOSE cur_incidents;

    SELECT Incident_ID, User_ID, Incident_Type,
           Incident_Status, Total_Alerts
    FROM IncidentAlertReport
    ORDER BY Incident_ID;

    DROP TEMPORARY TABLE IncidentAlertReport;
END$$

DELIMITER ;


DELIMITER $$

CREATE PROCEDURE UpdateComplaintStatus(
    IN p_complaint_id INT,
    IN p_new_status VARCHAR(20),
    OUT p_result VARCHAR(100)
)
BEGIN
    DECLARE v_exists INT DEFAULT 0;

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        SET p_result = 'Error: complaint status was not updated';
        RESIGNAL;
    END;

    IF p_new_status NOT IN
       ('Submitted', 'Under Review', 'Resolved', 'Closed') THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Invalid complaint status';
    END IF;

    SELECT COUNT(*)
    INTO v_exists
    FROM Complaint
    WHERE Complaint_ID = p_complaint_id;

    IF v_exists = 0 THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Complaint ID does not exist';
    END IF;

    UPDATE Complaint
    SET Status = p_new_status
    WHERE Complaint_ID = p_complaint_id;

    SET p_result = 'Complaint status updated successfully';
END$$

DELIMITER ;


DELIMITER $$

CREATE PROCEDURE RegisterIncidentWithAlert(
    IN p_user_id INT,
    IN p_incident_type VARCHAR(50),
    IN p_description TEXT,
    IN p_location_id INT,
    IN p_alert_type VARCHAR(30),
    IN p_sent_to VARCHAR(100),
    OUT p_incident_id INT
)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        SET p_incident_id = NULL;
        RESIGNAL;
    END;

    IF p_incident_type IS NULL OR TRIM(p_incident_type) = '' THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Incident type is required';
    END IF;

    IF p_alert_type NOT IN
       ('SMS', 'Call', 'Location Share', 'Emergency Alert') THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Invalid alert type';
    END IF;

    START TRANSACTION;

    INSERT INTO EmergencyIncident
        (User_ID, Incident_Type, Incident_Time,
         Description, Status, Location_ID)
    VALUES
        (p_user_id, p_incident_type, NOW(),
         p_description, 'New', p_location_id);

    SET p_incident_id = LAST_INSERT_ID();

    INSERT INTO IncidentAlert
        (Incident_ID, Alert_Time, Alert_Type,
         Sent_To, Delivery_Status)
    VALUES
        (p_incident_id, NOW(), p_alert_type,
         p_sent_to, 'Pending');

    COMMIT;
END$$

DELIMITER ;


DELIMITER $$

CREATE FUNCTION fn_CountUserComplaints(p_user_id INT)
RETURNS INT
READS SQL DATA
BEGIN
    DECLARE v_count INT DEFAULT 0;
    DECLARE v_exists INT DEFAULT 0;

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
        RETURN -1;

    SELECT COUNT(*)
    INTO v_exists
    FROM `User`
    WHERE User_ID = p_user_id;

    IF v_exists = 0 THEN
        RETURN -1;
    END IF;

    SELECT COUNT(*)
    INTO v_count
    FROM Complaint
    WHERE User_ID = p_user_id;

    RETURN v_count;
END$$

DELIMITER ;


DELIMITER $$

CREATE FUNCTION fn_ActiveTrustedContacts(p_user_id INT)
RETURNS INT
READS SQL DATA
BEGIN
    DECLARE v_count INT DEFAULT 0;
    DECLARE v_exists INT DEFAULT 0;

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
        RETURN -1;

    SELECT COUNT(*)
    INTO v_exists
    FROM `User`
    WHERE User_ID = p_user_id;

    IF v_exists = 0 THEN
        RETURN -1;
    END IF;

    SELECT COUNT(*)
    INTO v_count
    FROM TrustedContact
    WHERE User_ID = p_user_id
      AND Is_Active = TRUE;

    RETURN v_count;
END$$

DELIMITER ;


DELIMITER $$

CREATE TRIGGER trg_ValidateEmergencyIncident
BEFORE INSERT ON EmergencyIncident
FOR EACH ROW
BEGIN
    IF NEW.Incident_Type IS NULL
       OR TRIM(NEW.Incident_Type) = '' THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Incident type is required';
    END IF;

    IF NEW.Status NOT IN ('New', 'In Progress', 'Closed') THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Invalid incident status';
    END IF;
END$$

DELIMITER ;


CREATE TABLE IF NOT EXISTS ComplaintStatusLog (
    Log_ID INT AUTO_INCREMENT PRIMARY KEY,
    Complaint_ID INT NOT NULL,
    Old_Status VARCHAR(20),
    New_Status VARCHAR(20),
    Changed_At DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (Complaint_ID)
        REFERENCES Complaint(Complaint_ID)
);


DELIMITER $$

CREATE TRIGGER trg_LogComplaintStatus
AFTER UPDATE ON Complaint
FOR EACH ROW
BEGIN
    IF NOT (OLD.Status <=> NEW.Status) THEN
        INSERT INTO ComplaintStatusLog
            (Complaint_ID, Old_Status, New_Status, Changed_At)
        VALUES
            (OLD.Complaint_ID, OLD.Status, NEW.Status, NOW());
    END IF;
END$$

DELIMITER ;


-- EXECUTION QUERIES

SET @result = '';

CALL UpdateComplaintStatus(1, 'Under Review', @result);

SELECT @result AS Result;

SELECT Complaint_ID, Status
FROM Complaint
WHERE Complaint_ID = 1;


SET @new_incident_id = NULL;

CALL RegisterIncidentWithAlert(
    1,
    'Safety Concern',
    'Assistance requested near the main road.',
    1,
    'SMS',
    '9876511111',
    @new_incident_id
);

SELECT @new_incident_id AS New_Incident_ID;

SELECT *
FROM EmergencyIncident
WHERE Incident_ID = @new_incident_id;

SELECT *
FROM IncidentAlert
WHERE Incident_ID = @new_incident_id;


CALL Cursor_ComplaintSummary();

CALL Cursor_IncidentAlertReport();


SELECT fn_CountUserComplaints(1) AS Total_Complaints;

SELECT User_ID, Name,
       fn_CountUserComplaints(User_ID) AS Total_Complaints
FROM `User`;


SELECT fn_ActiveTrustedContacts(1) AS Active_Trusted_Contacts;

SELECT User_ID, Name,
       fn_ActiveTrustedContacts(User_ID) AS Active_Trusted_Contacts
FROM `User`;


INSERT INTO EmergencyIncident
    (User_ID, Incident_Type, Incident_Time,
     Description, Status, Location_ID)
VALUES
    (1, 'Test Incident', NOW(),
     'Trigger validation test.', 'New', 1);

SELECT *
FROM EmergencyIncident
WHERE Incident_Type = 'Test Incident';


UPDATE Complaint
SET Status = 'Under Review'
WHERE Complaint_ID = 1;

SELECT *
FROM ComplaintStatusLog
WHERE Complaint_ID = 1
ORDER BY Changed_At;


-- FINAL VERIFICATION

SHOW PROCEDURE STATUS
WHERE Db = 'jansahara_db';

SHOW FUNCTION STATUS
WHERE Db = 'jansahara_db';

SHOW TRIGGERS FROM jansahara_db;



