-- Extracted SQL examples from markdown_notes/Level_06_Database_Design.md

-- Section 1
CREATE TABLE project_assignments (
    emp_id INT,
    project_id INT,
    assigned_date DATE,
    -- Composite Primary Key
    PRIMARY KEY (emp_id, project_id),
    -- Foreign Key references
    FOREIGN KEY (emp_id) REFERENCES employees(emp_id)
);
