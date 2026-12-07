CREATE DATABASE IF NOT EXISTS univoyage CHARACTER SET utf8mb4;
USE univoyage;


CREATE TABLE universities (
    university_id INT AUTO_INCREMENT PRIMARY KEY,
    university_name VARCHAR(225) NOT NULL,
    city VARCHAR(100) NOT NULL
);


CREATE TABLE users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(128) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    profile_url VARCHAR(255),

    age INT NULL,
    major VARCHAR(100) NULL,
    year_of_study VARCHAR(20) NULL,
    bio TEXT NULL,


    current_uni INT NOT NULL,
    previous_uni INT NULL,

    FOREIGN KEY (current_uni)
    REFERENCES universities(university_id),

    FOREIGN KEY (previous_uni)
    REFERENCES universities(university_id)
);


CREATE TABLE friendships (
    pair_id INT AUTO_INCREMENT PRIMARY KEY,
    user1_id INT NOT NULL,
    user2_id INT NOT NULL,
    status ENUM('pending','accepted') NOT NULL DEFAULT 'pending',

    CONSTRAINT unique_friendship
	UNIQUE (user1_id, user2_id),

	FOREIGN KEY (user1_id)
	REFERENCES users(user_id),

    FOREIGN KEY (user2_id)
	REFERENCES users(user_id)
);

CREATE TABLE stud_uni (
    wishlist_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    wish_uni INT NOT NULL,

    CONSTRAINT unique_wishlist
    UNIQUE (user_id, wish_uni),

    FOREIGN KEY (user_id)
    REFERENCES users(user_id),

    FOREIGN KEY (wish_uni)
    REFERENCES universities(university_id)
);

CREATE TABLE past_exchanges (
    exchange_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    university_id INT NOT NULL,
    term VARCHAR(50) NULL,

    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE,
    FOREIGN KEY (university_id) REFERENCES universities(university_id)
);

CREATE TABLE board_posts (
    post_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    post_message VARCHAR(500) NOT NULL,
    upload_time DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,

    INDEX post_upload_time (upload_time),

    FOREIGN KEY (user_id) REFERENCES users(user_id) 
);

CREATE TABLE board_replies (
    reply_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    post_id INT NOT NULL,
    reply_message VARCHAR(500) NOT NULL,
    upload_time DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,

    INDEX reply_upload_time (upload_time),

    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE,
    FOREIGN KEY (post_id) REFERENCES board_posts(post_id) ON DELETE CASCADE
);

CREATE TABLE board_post_tags (
    post_id INT NOT NULL,
    university_id INT NOT NULL,

    PRIMARY KEY (post_id, university_id),
    FOREIGN KEY (post_id) REFERENCES board_posts(post_id) ON DELETE CASCADE,
    FOREIGN KEY (university_id) REFERENCES universities(university_id)
);

CREATE TABLE board_post_likes (
    post_id INT NOT NULL,
    user_id INT NOT NULL,

    PRIMARY KEY (post_id, user_id),
    FOREIGN KEY (post_id) REFERENCES board_posts(post_id) ON DELETE CASCADE,
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE,
);

-- SAMPLE DATA: Computer Science students (delete before final submission)

-- 1. Universities
INSERT INTO universities (university_name, city) VALUES
    ('McGill University',                 'Montreal'),   
    ('Tsinghua University',               'Beijing'),    
    ('National University of Singapore',  'Singapore'),  
    ('University of Strasbourg',          'Strasbourg'), 
    ('University of Leeds',               'Leeds'),      
    ('ETH Zurich',                        'Zurich');     

-- 2. Users (password 'x' is a placeholder, not a real hash)
INSERT INTO users (name, email, password, age, major, year_of_study, bio, current_uni) VALUES
    ('John Smith',   'john@mail.mcgill.ca',  'x', 21, 'Computer Science', 'U3',
     'Hoping to spend a semester abroad in Asia. Ask me about COMP 307 and course transfers!', 1),  -- 1
    ('Mina Park',    'mina@mail.mcgill.ca',  'x', 20, 'Computer Science', 'U2',
     'Into web dev and databases. Looking at Europe for a winter term.', 1),                         -- 2
    ('Chin Chong',   'chin@mail.mcgill.ca',  'x', 22, 'Computer Science', 'U3',
     'Interested in machine learning and computational linguistics.', 1),                            -- 3
    ('Kevin Nguyen', 'kevin@leeds.ac.uk',    'x', 23, 'Computer Science', 'U4',
     'Did an exchange at McGill. Happy to answer questions about COMP 202.', 5),                     -- 4
    ('Sam Okafor',   'sam@ethz.ch',          'x', 21, 'Computer Science', 'U3',
     'Systems and security. Curious about Montreal.', 6);                                            -- 5

-- 3. Friendships (user1 = sender, user2 = receiver)
INSERT INTO friendships (user1_id, user2_id, status) VALUES
    (1, 2, 'accepted'),
    (3, 1, 'accepted'),
    (1, 4, 'accepted'),
    (5, 1, 'pending');      -- shows in John's Requests tab

-- 4. "Wants to go on exchange"
INSERT INTO stud_uni (user_id, wish_uni) VALUES
    (1, 2), (1, 3),         -- John: Tsinghua, NUS
    (2, 4), (2, 6),         -- Mina: Strasbourg, ETH Zurich
    (3, 3);                 -- Chin: NUS

-- 5. "Has been on exchange"
INSERT INTO past_exchanges (user_id, university_id, term) VALUES
    (1, 4, 'Winter 2026'),  -- John: Strasbourg
    (4, 1, 'Fall 2025');    -- Kevin: McGill