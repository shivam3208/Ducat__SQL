Drop database if exists DDL_Commands;
create DATABASE DDL_Commands;
use  DDL_Commands;

CREATE TABLE my_table(
id INT,
name VARCHAR(100) Not NULL,
age int NOT NULL,
created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO my_table (id, name, age) VALUES
(1, 'Rohit', 25),
(2, 'Sachin', 35),
(3, 'Vikas', 28);

-- Create my_table2
-- Create my_table2
CREATE TABLE my_table2(
    id INT,
    description VARCHAR(255) NOT NULL
);

-- Insert data into my_table2
INSERT INTO my_table2 (id, description) VALUES
(1, 'Item 1'),
(2, 'Item 2'),
(3, 'Item 3');

-- Write a SQL query to rename a column in an existing table my_table from name to full_name.
Alter Table my_table Change Column name full_name varchar(100) not null;

-- Write a SQL query to change the data type of the age column in my_table from INT to BIGINT.
Alter Table my_table Modify age Bigint not null;

-- Write a SQL query to add a new column email of type VARCHAR(100) to the table my_table.
ALTER TABLE my_table add email varchar(100) NOT NULL;

-- Write a SQL query to add a new column middle_name of type VARCHAR(50) after the name column in my_table.
ALTER TABLE my_table add middle_name varchar(50) after full_name;

-- Write a SQL query to add a new column EMP_Rank of type INT as the first column in my_table.
ALTER TABLE my_table add Emp_Rank int first;

-- Write a SQL query to modify the created_at column in my_table to DATETIME instead of TIMESTAMP.
ALTER TABLE my_table modify created_at DATETIME;

-- Write a SQL query to change the data type of the description column in my_table2 from VARCHAR(255) to TEXT.
ALTER TABLE my_table2 modify description varchar(255);

-- Write a SQL query to make the name column in my_table nullable.
ALTER TABLE my_table modify full_name varchar(255) NULL;

-- Write a SQL query to add a PRIMARY KEY constraint on the id column in my_table.
ALTER TABLE my_table add primary key(id);

-- Write a SQL query to drop the middle_name column from my_table.
ALTER TABLE my_table drop column middle_name;

-- Write a SQL query to rename the column email_address back to email in my_table.
ALTER TABLE my_table rename Column email TO email_address;

-- Write a SQL query to change the age column to allow NULL values in my_table.
ALTER TABLE my_table modify age int NULL;

-- Write a SQL query to add a foreign key constraint to the id column in my_table2, referencing the id column in my_table.
ALTER TABLE my_table2 add constraint fk_id 
foreign key (id) References my_table(id);

--  Write a SQL query to remove a foreign key constraint from the my_table2 referencing my_table.
ALTER TABLE my_table2 drop foreign key fk_id;

-- Write a SQL query to modify the name column in my_table to allow a maximum length of 200 characters.
ALTER TABLE my_table MODIFY full_name varchar(200);

-- Write a SQL query to drop the my_table2 from the database.
drop table my_table2;

-- Write a SQL query to drop the foreign key constraint fk_id in my_table2.
alter table my_table2 drop foreign key fk_id;

-- Write a SQL query to drop the PRIMARY KEY constraint on the id column in my_table.
ALTER TABLE my_table drop primary key;

-- Write a SQL query to drop a column named age from the my_table.
ALTER TABLE my_table drop column age;

-- Write a SQL query to drop the DDL_Commands database.
DROP database ddl_commands;