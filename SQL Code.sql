CREATE TABLE author
  (
     auth_id        CHAR(9) NOT NULL,
     auth_fname     VARCHAR(20),
     auth_lname     VARCHAR(20),
     auth_code_name VARCHAR(10),
     CONSTRAINT pk_author PRIMARY KEY(auth_id)
  );

CREATE TABLE book
  (
     book_code  CHAR(7) NOT NULL,
     book_title VARCHAR(25),
     book_genre VARCHAR (20),
     book_year  CHAR (4),
     auth_id    CHAR(9) NOT NULL,
     CONSTRAINT pk_book PRIMARY KEY(book_code),
     CONSTRAINT fk_author FOREIGN KEY(auth_id) REFERENCES author(auth_id)
  );

CREATE TABLE members
  (
     mem_id         CHAR(9) NOT NULL,
     mem_fname      VARCHAR(20),
     mem_lname      VARCHAR(20),
     mem_country_cd VARCHAR(4),
     mem_phone      VARCHAR(15),
     mem_email      VARCHAR(50),
     CONSTRAINT pk_members PRIMARY KEY(mem_id)
  );

CREATE TABLE staff
  (
     staff_id         CHAR(9) NOT NULL,
     staff_fname      VARCHAR(20),
     staff_role       VARCHAR(20),
     staff_salary     DECIMAL(10, 2),
     staff_country_cd VARCHAR(4),
     staff_phone      VARCHAR(15),
     staff_email      VARCHAR(50),
     CONSTRAINT pk_staff PRIMARY KEY(staff_id)
  );

CREATE TABLE borrow
  (
     borr_record   CHAR(20) NOT NULL,
     book_code     CHAR(7) NOT NULL,
     mem_id        CHAR(9) NOT NULL,
     borr_date     VARCHAR(20),
     borr_due_date VARCHAR(20),
     borr_status   VARCHAR(20),
     staff_id      CHAR(9) NOT NULL,
     CONSTRAINT pk_borrow PRIMARY KEY(borr_record, book_code, mem_id),
     CONSTRAINT fk_book FOREIGN KEY(book_code) REFERENCES book(book_code),
     CONSTRAINT fk_members FOREIGN KEY(mem_id) REFERENCES members(mem_id),
     CONSTRAINT fk_staff FOREIGN KEY(staff_id) REFERENCES staff(staff_id)
  );

INSERT INTO author
VALUES     ('AUTH02510',
            'Mohammed',
            'Al-Zahrani',
            'M-Zahr');

INSERT INTO author
VALUES     ('AUTH00122',
            'Rashed',
            'Al-Saad',
            'R-AAD');

INSERT INTO author
VALUES     ('AUTH09881',
            'Raed',
            'Al-Fahd',
            'RaedFAHD');

INSERT INTO author
VALUES     ('AUTH01258',
            'Waleed',
            'Al-Bishri',
            'BishriW');

INSERT INTO author
VALUES     ('AUTH10009',
            'Baraa',
            'Khaled',
            'BaraaKh');

INSERT INTO book
VALUES     ('BK00201',
            'The Red Riser',
            'Sci-Fi, Action',
            '2018',
            'AUTH02510');

INSERT INTO book
VALUES     ('BK00591',
            'Ghislaine',
            'Mystery, Drama',
            '2023',
            'AUTH10009');

INSERT INTO book
VALUES     ('BK01927',
            'Partitioner',
            'Fantasy, Comedy',
            '2025',
            'AUTH01258');

INSERT INTO book
VALUES     ('BK00320',
            'The Red Riser II',
            'Sci-Fi, Action',
            '2020',
            'AUTH02510');

INSERT INTO book
VALUES     ('BK00401',
            'The Red Riser III',
            'Sci-Fi, Action',
            '2021',
            'AUTH02510');

INSERT INTO members
VALUES     ('M00000591',
            'Khaled',
            'Al-Ghamdi',
            'KSA',
            '0550198876',
            'K.Ghamdi91872@gmail.com');

INSERT INTO members
VALUES     ('M00000592',
            'Saleh',
            'Al-Ghamdi',
            'KSA',
            '0567918773',
            'Saleh.Gamdi0192@gmail.com');

INSERT INTO members
VALUES     ('M00000981',
            'Thunayan',
            'Abo Thneen',
            'QAT',
            '+974138876264',
            'Thunayan.BoThneen@gmail.com');

INSERT INTO members
VALUES     ('M00001092',
            'Fahd',
            'Al-Rashed',
            'KSA',
            '0512293761',
            'Fahd.Rashed.019@gmail.com');

INSERT INTO members
VALUES     ('M00001923',
            'Mohammed',
            'Al-Gahdani',
            'UAE',
            '0592817388',
            'Gahdani.SaadM1001@gmail.com');

INSERT INTO staff
VALUES     ('STAFF0001',
            'Ahmad',
            'Manager',
            10000.00,
            'KSA',
            '057-392-9338',
            'manager.library0001@gmail.com');

INSERT INTO staff
VALUES     ('STAFF0002',
            'Omar',
            'Assistant',
            4500.50,
            'KSA',
            '051-011-0229',
            'assistant.library0002@gmail.com');

INSERT INTO staff
VALUES     ('STAFF0003',
            'Fahd',
            'Assistant',
            5500.00,
            'KSA',
            '053-323-8423',
            'assistant.library0003@gmail.com');

INSERT INTO staff
VALUES     ('STAFF0004',
            'AbdulKarim',
            'Librarian',
            8000.0,
            'KSA',
            '052-382-9183',
            'librarian1.library0004@gmail.com');

INSERT INTO borrow
VALUES     ('BRW000001',
            'BK00201',
            'M00000591',
            '2025-01-03',
            '2025-01-17',
            'Returned',
            'STAFF0001');

INSERT INTO borrow
VALUES     ('BRW000002',
            'BK00591',
            'M00001092',
            '2025-02-10',
            '2025-02-24',
            'Borrowed',
            'STAFF0004');

INSERT INTO borrow
VALUES     ('BRW000003',
            'BK01927',
            'M00000981',
            '2025-03-01',
            '2025-03-15',
            'Late',
            'STAFF0002');

INSERT INTO borrow
VALUES     ('BRW000004',
            'BK00320',
            'M00001923',
            '2025-03-05',
            '2025-03-19',
            'Borrowed',
            'STAFF0003');

INSERT INTO borrow
VALUES     ('BRW000005',
            'BK00401',
            'M00000592',
            '2025-01-22',
            '2025-02-05',
            'Returned',
            'STAFF0001');

SELECT *
FROM   author;

SELECT *
FROM   book;

SELECT *
FROM   borrow;

SELECT *
FROM   members;

SELECT *
FROM   staff;

SELECT *
FROM   author
WHERE  auth_fname LIKE 'R%';

SELECT *
FROM   book
WHERE  fname LIKE ‘t%’;

SELECT *
FROM   book
WHERE  book_title LIKE '%I';

SELECT *
FROM   staff
WHERE  fname LIKE ‘f%’;

SELECT *
FROM   author,
       book
WHERE  author.auth_id = book.auth_id;

SELECT *
FROM   borrow
       INNER JOIN members
               ON borrow.mem_id = members.mem_id;

SELECT Avg(staff_salary)
FROM   staff;

SELECT staff_fname,
       Avg(staff_salary)
FROM   staff
GROUP  BY staff_fname;

SELECT staff_salary
FROM   staff
WHERE  staff_salary > (SELECT Avg(staff_salary)
                       FROM   staff); 