DROP TABLE IF EXISTS employees;
CREATE TABLE employees (
    id   INTEGER PRIMARY KEY,
    name TEXT NOT NULL
);

INSERT INTO employees (id, name) VALUES (1, 'Grace Hopper');
INSERT INTO employees (id, name) VALUES (2, 'Alan Turing');
