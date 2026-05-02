CREATE TABLE patients (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100),
    age INT,
    gender VARCHAR(10)
);

CREATE TABLE labs (
    id SERIAL PRIMARY KEY,
    lab_name VARCHAR(100)
);

CREATE TABLE exams (
    id SERIAL PRIMARY KEY,
    patient_id INT,
    exam_type VARCHAR(50),
    order_date DATE,
    result_date DATE,
    lab_id INT,
    FOREIGN KEY (patient_id) REFERENCES patients(id),
    FOREIGN KEY (lab_id) REFERENCES labs(id)
);