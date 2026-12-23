CREATE TABLE Book (
    ISBN          VARCHAR2(20)  PRIMARY KEY,
    title         VARCHAR2(150) NOT NULL,
    yearPublished NUMBER(4)     NOT NULL CHECK (yearPublished > 0)
);

CREATE TABLE BookSubject (
    ISBN    VARCHAR2(20) NOT NULL,
    subject VARCHAR2(80) NOT NULL,
    CONSTRAINT pk_booksubject PRIMARY KEY (ISBN, subject),
    CONSTRAINT fk_booksubject_book FOREIGN KEY (ISBN) REFERENCES Book(ISBN) ON DELETE CASCADE
);

CREATE TABLE Branch (
    branchNo   NUMBER        PRIMARY KEY,
    name       VARCHAR2(80)  NOT NULL,
    phone      VARCHAR2(20)  NOT NULL,
    location   VARCHAR2(100) NOT NULL,
    directorId NUMBER        NOT NULL UNIQUE
);

CREATE TABLE Employee (
    employeeId NUMBER        PRIMARY KEY,
    name       VARCHAR2(80)  NOT NULL,
    city       VARCHAR2(50)  NOT NULL,
    street     VARCHAR2(80)  NOT NULL,
    country    VARCHAR2(50)  NOT NULL,
    age        NUMBER(3)     NOT NULL CHECK (age >= 18),
    branchNo   NUMBER        NOT NULL,
    CONSTRAINT fk_employee_branch FOREIGN KEY (branchNo) REFERENCES Branch(branchNo)
);

ALTER TABLE Branch
    ADD CONSTRAINT fk_branch_director FOREIGN KEY (directorId)
    REFERENCES Employee(employeeId) DEFERRABLE INITIALLY DEFERRED;

CREATE TABLE EmployeeCellPhone (
    employeeId NUMBER       NOT NULL,
    cellPhone  VARCHAR2(20) NOT NULL,
    CONSTRAINT pk_empcellphone PRIMARY KEY (employeeId, cellPhone),
    CONSTRAINT fk_empcellphone_emp FOREIGN KEY (employeeId) REFERENCES Employee(employeeId) ON DELETE CASCADE
);

CREATE TABLE ProductionPeriod (
    periodNo  NUMBER      PRIMARY KEY CHECK (periodNo BETWEEN 1 AND 4),
    payRate   NUMBER(8,2) NOT NULL CHECK (payRate > 0),
    startHour VARCHAR2(5) NOT NULL,
    endHour   VARCHAR2(5) NOT NULL
);

CREATE TABLE Publication (
    branchNo      NUMBER       NOT NULL,
    ISBN          VARCHAR2(20) NOT NULL,
    periodNo      NUMBER       NOT NULL,
    day           DATE         NOT NULL,
    numberOfBooks NUMBER       NOT NULL CHECK (numberOfBooks >= 0),
    CONSTRAINT pk_publication PRIMARY KEY (branchNo, ISBN, periodNo, day),
    CONSTRAINT fk_pub_branch FOREIGN KEY (branchNo) REFERENCES Branch(branchNo),
    CONSTRAINT fk_pub_book   FOREIGN KEY (ISBN)     REFERENCES Book(ISBN),
    CONSTRAINT fk_pub_period FOREIGN KEY (periodNo) REFERENCES ProductionPeriod(periodNo)
);


INSERT INTO Book VALUES ('978-0-13-110362-7', 'The C Programming Language', 1988);
INSERT INTO Book VALUES ('978-0-07-352332-3', 'Database System Concepts', 2019);
INSERT INTO Book VALUES ('978-0-26-203384-8', 'Introduction to Algorithms', 2009);

INSERT INTO BookSubject VALUES ('978-0-13-110362-7', 'Programming');
INSERT INTO BookSubject VALUES ('978-0-13-110362-7', 'Computer Science');
INSERT INTO BookSubject VALUES ('978-0-07-352332-3', 'Databases');
INSERT INTO BookSubject VALUES ('978-0-26-203384-8', 'Algorithms');
INSERT INTO BookSubject VALUES ('978-0-26-203384-8', 'Computer Science');

INSERT INTO Branch VALUES (1, 'ABC Books - Bethlehem', '022345001', 'Bethlehem', 101);
INSERT INTO Branch VALUES (2, 'ABC Books - Ramallah',  '022345002', 'Ramallah',  102);
INSERT INTO Branch VALUES (3, 'ABC Books - Hebron',    '022345003', 'Hebron',    103);

INSERT INTO Employee VALUES (101, 'Akram Alqam',  'Bethlehem', 'Paul VI St',  'Palestine', 45, 1);
INSERT INTO Employee VALUES (102, 'Lina Saleh',   'Ramallah',  'Rukab St',    'Palestine', 39, 2);
INSERT INTO Employee VALUES (103, 'Mazen Battat', 'Hebron',    'Ein Sara St', 'Palestine', 50, 3);
INSERT INTO Employee VALUES (104, 'Sara Haddad',  'Bethlehem', 'Star St',     'Palestine', 28, 1);

INSERT INTO EmployeeCellPhone VALUES (101, '0599111111');
INSERT INTO EmployeeCellPhone VALUES (101, '0569111111');
INSERT INTO EmployeeCellPhone VALUES (102, '0599222222');
INSERT INTO EmployeeCellPhone VALUES (103, '0599333333');
INSERT INTO EmployeeCellPhone VALUES (104, '0599444444');

INSERT INTO ProductionPeriod VALUES (1, 10.00, '06:00', '12:00');
INSERT INTO ProductionPeriod VALUES (2, 12.50, '12:00', '18:00');
INSERT INTO ProductionPeriod VALUES (3, 15.00, '18:00', '00:00');
INSERT INTO ProductionPeriod VALUES (4, 20.00, '00:00', '06:00');

INSERT INTO Publication VALUES (1, '978-0-13-110362-7', 1, DATE '2026-12-01', 500);
INSERT INTO Publication VALUES (2, '978-0-13-110362-7', 1, DATE '2026-12-01', 300);
INSERT INTO Publication VALUES (3, '978-0-07-352332-3', 2, DATE '2026-12-02', 450);

COMMIT;


SELECT * FROM Book;
SELECT * FROM BookSubject;
SELECT * FROM Branch;
SELECT * FROM ProductionPeriod;
SELECT * FROM Employee;
SELECT * FROM EmployeeCellPhone;
SELECT * FROM Publication;
