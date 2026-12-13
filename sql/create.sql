CREATE TABLE LIBRARY_SYSTEM (
    lib_name    VARCHAR(100)    NOT NULL,
    main_phone  VARCHAR(20),
    main_address    VARCHAR(150),
    email   VARCHAR(100),
    PRIMARY KEY (lib_name),
    UNIQUE(email)
);

CREATE TABLE LIBRARY_BRANCH (
    branch_id   INT NOT NULL,
    library_name    VARCHAR(100)    NOT NULL,
    branch_name VARCHAR(100)    NOT NULL,
    hours_open   VARCHAR(100),
    phone_number    VARCHAR(20),
    city    VARCHAR(30),
    state_loc   VARCHAR(30),
    zip_code    VARCHAR(10),
    PRIMARY KEY (branch_id),
    FOREIGN KEY (library_name) REFERENCES LIBRARY_SYSTEM(lib_name)
);

CREATE TABLE STAFF (
    staff_id    INT NOT NULL,
    brnch_id    INT NOT NULL,
    f_name  VARCHAR(50) NOT NULL,
    l_name  VARCHAR(50) NOT NULL,
    middle  VARCHAR(50),
    email   VARCHAR(100),
    phone_number    VARCHAR(20),
    salary  DECIMAL(8,2),
    PRIMARY KEY (staff_id),
    UNIQUE (email),
    FOREIGN KEY (brnch_id) REFERENCES LIBRARY_BRANCH(branch_id)
);

CREATE TABLE LIBRARIAN (
    staff_id    INT NOT NULL,
    speciality_area VARCHAR(100),
    PRIMARY KEY (staff_id),
    FOREIGN KEY (staff_id) REFERENCES STAFF(staff_id)
        ON DELETE CASCADE
);

CREATE TABLE MANAGER (
    staff_id    INT NOT NULL,
    office_number   VARCHAR(20),
    PRIMARY KEY (staff_id),
    FOREIGN KEY (staff_id) REFERENCES STAFF(staff_id)
        ON DELETE CASCADE
);

CREATE TABLE ASSISTANT (
    staff_id    INT NOT NULL,
    shift   VARCHAR(20),
    PRIMARY KEY (staff_id),
    FOREIGN KEY (staff_id) REFERENCES STAFF(staff_id)
        ON DELETE CASCADE
);

CREATE TABLE PUBLISHER (
    publisher_id    INT NOT NULL,
    pub_name    VARCHAR(100)    NOT NULL,
    city    VARCHAR(30),
    country VARCHAR(30),
    PRIMARY KEY (publisher_id),
    UNIQUE (pub_name)
);

CREATE TABLE AUTHOR (
    author_id   INT NOT NULL,
    f_name  VARCHAR(50) NOT NULL,
    l_name  VARCHAR(50) NOT NULL,
    middle  VARCHAR(30),
    PRIMARY KEY (author_id)
);

CREATE TABLE BOOK (
    book_id INT NOT NULL,
    book_pub_id INT NOT NULL,
    title   VARCHAR(150)    NOT NULL,
    book_language    VARCHAR(50),
    genre   VARCHAR(50),
    book_format  VARCHAR(30),
    pub_year    INT,
    PRIMARY KEY (book_id),
    FOREIGN KEY (book_pub_id) REFERENCES PUBLISHER(publisher_id)
);

CREATE TABLE WRITES (
    author_id INT NOT NULL,
    book_id INT NOT NULL,
    PRIMARY KEY (author_id, book_id),
    FOREIGN KEY (author_id) REFERENCES AUTHOR(author_id),
    FOREIGN KEY (book_id) REFERENCES BOOK(book_id)
);

CREATE TABLE BOOK_COPY (
    copy_id INT NOT NULL,
    book_id INT NOT NULL,
    brnch_id    INT NOT NULL,
    shelf_location  VARCHAR(50),
    bc_status   VARCHAR(30),
    PRIMARY KEY (copy_id),
    FOREIGN KEY (book_id) REFERENCES BOOK(book_id),
    FOREIGN KEY (brnch_id) REFERENCES LIBRARY_BRANCH(branch_id)
);

CREATE TABLE MEMBERSHIP (
    membership_id   INT NOT NULL,
    membership_type VARCHAR(50) NOT NULL,
    duration    INT,
    max_allowed INT,
    PRIMARY KEY (membership_id),
    UNIQUE (membership_type)
);

CREATE TABLE LIBRARY_MEMBER (
    member_id   INT NOT NULL,
    membership_id   INT NOT NULL,
    phone_number    VARCHAR(20),
    email   VARCHAR(100),
    city    VARCHAR(50),
    state_loc   VARCHAR(30),
    zip_code    VARCHAR(10),
    PRIMARY KEY (member_id),
    UNIQUE (email),
    FOREIGN KEY (membership_id) REFERENCES MEMBERSHIP(membership_id)
);

CREATE TABLE PERSONAL (
    member_id   INT NOT NULL,
    f_name  VARCHAR(50) NOT NULL,
    l_name  VARCHAR(50) NOT NULL,
    middle  VARCHAR(50),
    date_of_birth   DATE,
    PRIMARY KEY (member_id),
    FOREIGN KEY (member_id) REFERENCES LIBRARY_MEMBER(member_id)
        ON DELETE CASCADE
);

CREATE TABLE ORGANIZATIONAL (
    member_id   INT NOT NULL,
    org_name    VARCHAR(200)    NOT NULL,
    PRIMARY KEY (member_id),
    FOREIGN KEY (member_id) REFERENCES LIBRARY_MEMBER(member_id)
        ON DELETE CASCADE
);

CREATE TABLE LOAN (
    loan_id INT NOT NULL,
    copy_id INT NOT NULL,
    staff_id    INT NOT NULL,
    member_id   INT NOT NULL,
    loan_date   DATE    NOT NULL,
    due_date    DATE    NOT NULL,
    return_date DATE,
    loan_status VARCHAR(30),
    PRIMARY KEY (loan_id),
    FOREIGN KEY (copy_id) REFERENCES BOOK_COPY(copy_id),
    FOREIGN KEY (staff_id) REFERENCES STAFF(staff_id),
    FOREIGN KEY (member_id) REFERENCES LIBRARY_MEMBER(member_id)
);

CREATE TABLE FINE (
    fine_id INT NOT NULL,
    loan_fine_id    INT NOT NULL,
    f_date  DATE    NOT NULL,
    f_amount    DECIMAL(8,2)    NOT NULL,
    f_reason    VARCHAR(100),
    fine_status VARCHAR(20),
    PRIMARY KEY (fine_id),
    FOREIGN KEY (loan_fine_id) REFERENCES LOAN(loan_id)
);

CREATE TABLE RESERVATION (
    reservation_id  INT NOT NULL,
    book_rs_id  INT NOT NULL,
    member_rs_id    INT NOT NULL,
    rs_status  VARCHAR(20),
    request_date    DATE    NOT NULL,
    exp_date    DATE,
    PRIMARY KEY (reservation_id),
    FOREIGN KEY (book_rs_id) REFERENCES BOOK(book_id),
    FOREIGN KEY (member_rs_id) REFERENCES LIBRARY_MEMBER(member_id)
);