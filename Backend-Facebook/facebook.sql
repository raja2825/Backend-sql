create database Facebook;
use Facebook;
-- 1.users 
create table users(
id int auto_increment primary key,
username varchar(50) UNIQUE not null,
full_name varchar(100) not null,
email varchar(150) unique not null,
password varchar(100) not null,
bio text,
profile_pic varchar(255),
cover_pic  varchar(255),
created_at  TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
-- 2.posts
create table posts(
id int auto_increment primary key,
user_id int,
caption text,
img_url varchar(255),
share_count int default 0,
created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
foreign key (user_id) references users(id)
); 
-- 3. Likes
create table likes(
id int auto_increment primary key,
user_id int,
post_id int,
created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
foreign key (user_id) references users(id),
foreign key (post_id) references posts(id),
UNIQUE KEY unique_like (user_id, post_id)
); 
-- 4. comments
create table comments(
id int auto_increment primary key,
user_id int,
post_id int,
content text,
created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
foreign key (user_id) references users(id),
foreign key (post_id) references posts(id)
); 
-- 5. Friends
create table friends(
id int auto_increment primary key,
sender_id int not null,
receiver_id int not null,
req_status ENUM('pending', 'accepted', 'rejected') DEFAULT 'pending',
created_at  TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
foreign key (sender_id) references users(id),
foreign key (receiver_id) references users(id),
UNIQUE KEY unique_friend (sender_id, receiver_id)
);
-- 6. notifications
create table notifications(
id int auto_increment primary key,
user_id int not null,
from_id int not null,
 notification_type ENUM('like', 'comment', 'friend_request', 'friend_accept', 'message', 'share'),
 post_id      INT,
is_read      BOOLEAN DEFAULT FALSE,
created_at   TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
FOREIGN KEY (user_id) REFERENCES users(id),
FOREIGN KEY (from_id) REFERENCES users(id)
); 
-- 7. message
create table messages(
id int auto_increment primary key,
sender_id int not null,
receiver_id int not null,
content text,
is_read      BOOLEAN DEFAULT FALSE,
created_at   TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
foreign key (sender_id) references users(id),
foreign key (receiver_id) references users(id)
);
-- 8. shares
create table shares(
id int auto_increment primary key,
user_id int not null,
post_id int not null,
content text,
created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
foreign key (user_id) references users(id),
foreign key (post_id) references posts(id),
UNIQUE KEY unique_share (user_id, post_id)
);
 -- 9. otp
create table otp(
id int auto_increment primary key,
user_id int,
otp_code   VARCHAR(6) NOT NULL,
expires_at TIMESTAMP NOT NULL,
is_used    BOOLEAN DEFAULT FALSE,
created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
FOREIGN KEY (user_id) REFERENCES users(id)
 );
 
 
 ALTER TABLE otp ADD COLUMN email VARCHAR(150) NOT NULL AFTER user_id;
 use Facebook;
 select * from comments;
 ALTER TABLE comments ADD COLUMN rply_id int NULL AFTER user_id;
 
select * from friend_request;
 select * from notifications;
 select * from messages;
 delete from messages where sender_id=5;
 select*from posts;
 select*from users;
 delete from notifications where id=5;
 delete from posts where id<7;
INSERT INTO users (id,full_name, username, email, password, created_at)
VALUES (5,'rap', 'rs', 'rap2825raja@gmail.com', 'jiji', NOW());
 create table friends (
 id int auto_increment primary key,
sender_id int not null,
receiver_id int not null,
created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
foreign key (sender_id) references users(id),
foreign key (receiver_id) references users(id),
UNIQUE KEY unique_friend (sender_id, receiver_id)
 );
DROP TABLE likes;
CREATE TABLE likes(
  id INT AUTO_INCREMENT PRIMARY KEY,
  user_id INT,
  post_id INT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
  FOREIGN KEY (post_id) REFERENCES posts(id) ON DELETE CASCADE,
  UNIQUE KEY unique_like (user_id, post_id)
);
 DROP TABLE comments;
CREATE TABLE comments(
  id INT AUTO_INCREMENT PRIMARY KEY,
  user_id INT,
  post_id INT,
  content TEXT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
  FOREIGN KEY (post_id) REFERENCES posts(id) ON DELETE CASCADE
);
drop table shares;
create table shares(
id int auto_increment primary key,
user_id int not null,
post_id int not null,
content text,
created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
foreign key (user_id) references users(id) on delete cascade,
foreign key (post_id) references posts(id) on delete cascade,
UNIQUE KEY unique_share (user_id, post_id)
);