--Lab 1 ćwiczenie 1
CREATE TABLE REGIONS (
    region_id NUMBER PRIMARY KEY
);
ALTER TABLE REGIONS ADD region_name VARCHAR2(25) NOT NULL;

CREATE TABLE COUNTRIES (
    country_id NUMBER PRIMARY KEY,
    country_name VARCHAR2(40) NOT NULL,
    region_id NUMBER NOT NULL
);
ALTER TABLE COUNTRIES ADD CONSTRAINT countries_regions_fk FOREIGN KEY (region_id) REFERENCES REGIONS(region_id);

CREATE TABLE LOCATIONS (
    location_id NUMBER PRIMARY KEY,
    street_address VARCHAR2(40) NOT NULL,
    postal_code VARCHAR2(12),
    city VARCHAR2(30) NOT NULL,
    state_province VARCHAR2(25),
    country_id NUMBER NOT NULL,
    FOREIGN KEY (country_id) REFERENCES COUNTRIES(country_id)
);

CREATE TABLE JOBS (
    job_id NUMBER PRIMARY KEY,
    job_title VARCHAR2(35),
    min_salary NUMBER(6),
    max_salary NUMBER(6)
);
ALTER TABLE JOBS MODIFY job_title VARCHAR2(35) NOT NULL;
ALTER TABLE JOBS ADD CONSTRAINT salary_check CHECK (max_salary - min_salary >= 2000);

CREATE TABLE DEPARTMENTS (
    department_id NUMBER PRIMARY KEY,
    department_name VARCHAR2(30) NOT NULL,
    manager_id NUMBER,
    location_id NUMBER NOT NULL,
    FOREIGN KEY (location_id) REFERENCES LOCATIONS(location_id)
);

CREATE TABLE EMPLOYEES (
    employee_id NUMBER PRIMARY KEY,
    first_name VARCHAR2(20) NOT NULL,
    last_name VARCHAR(25) NOT NULL,
    email VARCHAR(25) UNIQUE NOT NULL,
    phone_number VARCHAR(20),
    hire_date DATE NOT NULL,
    salary NUMBER(10,2) NOT NULL,
    commission_pct NUMBER(3,2),
    job_id NUMBER NOT NULL,
    manager_id NUMBER,
    department_id NUMBER,
    FOREIGN KEY (job_id) REFERENCES JOBS(job_id),
    FOREIGN KEY (department_id) REFERENCES DEPARTMENTS(department_id),
    FOREIGN KEY (manager_id) REFERENCES EMPLOYEES(employee_id)
);

CREATE TABLE JOB_HISTORY (
    employee_id NUMBER NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE, 
    job_id NUMBER NOT NULL,
    department_id NUMBER NOT NULL,
    PRIMARY KEY (employee_id, start_date),
    FOREIGN KEY (employee_id) REFERENCES EMPLOYEES(employee_id),
    FOREIGN KEY (job_id) REFERENCES JOBS(job_id),
    FOREIGN KEY (department_id) REFERENCES DEPARTMENTS(department_id)
);


--Lab 1 ćwiczenie 2
INSERT INTO JOBS (JOB_ID, JOB_TITLE, MIN_SALARY, MAX_SALARY) VALUES (1, 'Cloud Architect', 1000, 5000);
INSERT INTO JOBS (JOB_ID, JOB_TITLE, MIN_SALARY, MAX_SALARY) VALUES (2, 'AI Analyst', 2500, 4500);
INSERT INTO JOBS (JOB_ID, JOB_TITLE, MIN_SALARY, MAX_SALARY) VALUES (3, 'Product Innovator', 5000, 10000);
INSERT INTO JOBS (JOB_ID, JOB_TITLE, MIN_SALARY, MAX_SALARY) VALUES (4, 'Manager', 7250, 11500);

--Lab 1 ćwiczenie 3
INSERT INTO EMPLOYEES (EMPLOYEE_ID, FIRST_NAME, LAST_NAME, EMAIL, PHONE_NUMBER, HIRE_DATE, SALARY, COMMISSION_PCT, JOB_ID, MANAGER_ID, DEPARTMENT_ID)
VALUES (1, 'Damian', 'Stenan', 'Damian.Stenan@example.com', '123-123-123', TO_DATE('2023-11-20', 'YYYY-MM-DD'), 5000, 2.3, 4, NULL, NULL);
INSERT INTO EMPLOYEES (EMPLOYEE_ID, FIRST_NAME, LAST_NAME, EMAIL, PHONE_NUMBER, HIRE_DATE, SALARY, COMMISSION_PCT, JOB_ID, MANAGER_ID, DEPARTMENT_ID)
VALUES (2, 'Aleksander', 'Kuron', 'Aleksander.Kuron@example.com', '123-123-123', TO_DATE('2024-10-10', 'YYYY-MM-DD'), 7000, 3.0, 3, NULL, NULL);
INSERT INTO EMPLOYEES (EMPLOYEE_ID, FIRST_NAME, LAST_NAME, EMAIL, PHONE_NUMBER, HIRE_DATE, SALARY, COMMISSION_PCT, JOB_ID, MANAGER_ID, DEPARTMENT_ID)
VALUES (3, 'Robert', 'Makłowicz', 'Robert.lewy@example.com', '123-123-123', TO_DATE('2024-05-10', 'YYYY-MM-DD'), 4000, 2.5, 2, NULL, NULL);
INSERT INTO EMPLOYEES (EMPLOYEE_ID, FIRST_NAME, LAST_NAME, EMAIL, PHONE_NUMBER, HIRE_DATE, SALARY, COMMISSION_PCT, JOB_ID, MANAGER_ID, DEPARTMENT_ID)
VALUES (4, 'Piotr', 'Kowalski', 'Piotr.Kowalski@example.com', '123-123-123', TO_DATE('2022-11-25', 'YYYY-MM-DD'), 8000, 1.0, 1, NULL, NULL);

--Lab 1 ćwiczenie 4
UPDATE EMPLOYEES SET MANAGER_ID = 1 WHERE EMPLOYEE_ID IN (2,3);

--Lab 1 ćwiczenie 5
UPDATE JOBS SET MIN_SALARY = MIN_SALARY + 500, MAX_SALARY = MAX_SALARY + 500 WHERE JOB_TITLE LIKE '%b%' OR JOB_TITLE LIKE '%s%';

--Lab 1 ćwiczenie 6
DELETE FROM JOBS WHERE MAX_SALARY > 9000;
--Jest możliwość usunięcia w przypadku gdy JOB nie jest połączone z tablea EMPLOYEE

--Lab 1 ćwiczenie 7
--Mogę jeśli nie zatwierdzę zmian poleceniem commit; albo przyciskiem na górze
--jeśli nie chcę by zmiany zostały zapisane mogę wrócić do oryginalnej wersji
--za pomocap rzycisku rollback na górze.