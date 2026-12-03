CREATE TABLE universities (
    university_id INT AUTO_INCREMENT PRIMARY KEY,
    university_name VARCHAR(225) NOT NULL,
    city VARCHAR(100) NOT NULL
);


CREATE TABLE users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(128) NOT NULL,
    email VARCHAR(258) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    profile_url VARCHAR(258),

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

    CONSTRAINT unique_friendship
	UNIQUE (user1_id, user2_id),

	FOREIGN KEY (user1_id)
	REFERENCES users(user_id),

    FOREIGN KEY (user2_id)
	REFERENCES users(user_id)
);

CREATE TABLE stud_uni (
    wishlist_id INT AUTO_INCREMENT PRIMARY KEY,
    user_ INT NOT NULL,
    wish_uni INT NOT NULL,

    CONSTRAINT unique_wishlist
    UNIQUE (user_, wish_uni),

    FOREIGN KEY (user_)
    REFERENCES users(user_id),

    FOREIGN KEY (wish_uni)
    REFERENCES universities(university_id)
);