>>SOURCE FORMAT FREE
IDENTIFICATION DIVISION.
PROGRAM-ID. CRUD-SQLITE.

DATA DIVISION.
WORKING-STORAGE SECTION.
01 CMD          PIC X(500).
01 STATUS-CODE  PIC S9(9) COMP.

PROCEDURE DIVISION.
    DISPLAY "--- READ: Current Employees ---".
    MOVE "sqlite3 employees.db 'SELECT * FROM employees;'" TO CMD.
    CALL "SYSTEM" USING CMD GIVING STATUS-CODE.

    *> CREATE (Insert new employee)
    DISPLAY "--- CREATE: Insert new employee ---".
    MOVE "sqlite3 employees.db ""INSERT INTO employees (id, name) VALUES (3, 'Ada Lovelace');""" TO CMD.
    CALL "SYSTEM" USING CMD GIVING STATUS-CODE.

    *> READ after INSERT
    DISPLAY "--- READ: After Insert ---".
    MOVE "sqlite3 employees.db 'SELECT * FROM employees;'" TO CMD.
    CALL "SYSTEM" USING CMD GIVING STATUS-CODE.

    *> UPDATE (Modify employee name)
    DISPLAY "--- UPDATE: Change employee name ---".
    MOVE "sqlite3 employees.db ""UPDATE employees SET name = 'Linus Torvalds' WHERE id = 1;""" TO CMD.
    CALL "SYSTEM" USING CMD GIVING STATUS-CODE.

    *> READ after UPDATE
    DISPLAY "--- READ: After Update ---".
    MOVE "sqlite3 employees.db 'SELECT * FROM employees;'" TO CMD.
    CALL "SYSTEM" USING CMD GIVING STATUS-CODE.

    *> DELETE (Remove employee)
    DISPLAY "--- DELETE: Remove employee with id=2 ---".
    MOVE "sqlite3 employees.db ""DELETE FROM employees WHERE id = 2;""" TO CMD.
    CALL "SYSTEM" USING CMD GIVING STATUS-CODE.

    *> READ after DELETE
    DISPLAY "--- READ: After Delete ---".
    MOVE "sqlite3 employees.db 'SELECT * FROM employees;'" TO CMD.
    CALL "SYSTEM" USING CMD GIVING STATUS-CODE.

    STOP RUN.
