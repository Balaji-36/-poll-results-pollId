CREATE TABLE polls (
  id INT PRIMARY KEY AUTO_INCREMENT,
  question VARCHAR(255) NOT NULL,
  status ENUM('active', 'inactive') NOT NULL DEFAULT 'active'
);

CREATE TABLE options (
  id INT PRIMARY KEY AUTO_INCREMENT,
  poll_id INT,
  option_text VARCHAR(255) NOT NULL,
  FOREIGN KEY (poll_id) REFERENCES polls(id)
);

CREATE TABLE votes (
  id INT PRIMARY KEY AUTO_INCREMENT,
  poll_id INT,
  option_id INT,
  ip_address VARCHAR(45) NOT NULL,
  vote_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (poll_id) REFERENCES polls(id),
  FOREIGN KEY (option_id) REFERENCES options(id)
);