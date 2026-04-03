-- Project Name-SOCIAL MEDIA PLATFORM (like Instagram/Twitter) --
/* -----------------------------------------------------------
---Today's challenge-KEYS, CONSTRAINTS, INSERT/UPDATE/DELETE---

-----Challenge 1 — Posts Table with Constraints-------
Create a posts table:
Column -Type  -Constraint
post_id-INT- PK, auto_increment
user_id- INT -FK → users.user_id
caption-TEXT
posted_at-DATETIME ->DEFAULT CURRENT-TIMESTAMP 
----------------------------------------------------------------*/
/*--------------------------------------------- 
Challenge 2 – Followers Table
Create a followers table:
Column-Type-->Constraint
follower_id-INT-->FK → users.user_id
following_id-INT-->FK → users.user_id
follow_date-DATETIME-->DEFAULT CURRENT_TIMESTAMP 
------------------------------------------------------*/

create database if not exists socialmedia;
use socialmedia;

CREATE TABLE IF NOT EXISTS users (
    userid INT PRIMARY KEY AUTO_INCREMENT,
    username VARCHAR(100) NOT NULL,
    emailid VARCHAR(100) UNIQUE,
    created DATETIME DEFAULT CURRENT_TIMESTAMP
);

-- Create the posts table second
CREATE TABLE IF NOT EXISTS posts (
    postid INT PRIMARY KEY AUTO_INCREMENT,
    userid INT,
    caption TEXT,
    posted_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (userid) REFERENCES users(userid)
);
create table if not exists followers(
followerid int, 
followingid int,
followdate datetime default current_timestamp,
foreign key (followerid) references users(userid),
foreign key (followingid)references users(userid));
/*------------------------------------
Challenge 3 – Insert Sample Data
Insert 5 users and 5 posts.*/
insert into users(
username,emailid)values("john","john20@gmail.com"),
    ("johnathan", "johnathan.smith@gmail.com"),
    ("giovanni", "g.giovanni88@hotmail.com"),
    ("arah", "arah_j22@yahoo.com"),
    ("ivan", "ivan.terrible@gmail.com"),
    ("emily", "emily.doe99@hotmail.com"),
    ("juan", "juan_perez@yahoo.com"),
    ("michael", "mike.johnson@gmail.com"),
    ("johann", "johann_b@hotmail.com"),
    ("sophia", "sophia.v@yahoo.com"),
    ("hans", "hans.muller@gmail.com"),
    ("jean", "jean.pierre@hotmail.com"),
    ("olivia", "olivia_live@yahoo.com"),
    ("jan", "jan.kowalski@gmail.com"),
    ("liam", "liam_w@hotmail.com"),
    ("sean", "sean_o@yahoo.com"),
    ("isabella", "bella.iz@gmail.com"),
    ("ian", "ian.mac@hotmail.com"),
    ("yannis", "yannis_g@yahoo.com"),
    ("lucas", "lucas.dev@gmail.com"),
    ("joao", "joao_silva@hotmail.com");
    select*from users;
    insert into posts(
    userid,caption)values
    ("01", "Golden hour magic"),
    ("02", "Sky's on fire tonight"),
    ("03", "Proof that the end can be beautiful."),
    ("04", "Fifty shades of pink and orange. "),
    ("05", "Sunsets and palm trees. "),
    ("06", "Cotton candy skies for days."),
    ("07", "Another day, another masterpiece."),
    ("08", "No filter needed for this view. "),
    ("09", "Stay gold, ponyboy."),
    ("10", "Sunkissed and blessed. "),
    ("11", "Wait for the magic hour."),
    ("12", "The sky is showing off again."),
    ("13", "Keep your face to the sunshine."),
    ("14", "Wild hearts and sunset starts."),
    ("15", "Lost in the glow. "),
    ("16", "My favorite color is sunset."),
    ("17", "Even the city looks better in this light."),
    ("18", "Peace is a sunset in the rearview."),
    ("19", "Chasing the sun before it says goodbye."),
    ("20", "Catching rays and good vibes.");
    select*from posts;
    INSERT INTO followers (followerid, followingid) VALUES
("1", "2"),
("2", "3"),
("3", "4"),
("4", "5"),
("5", "6"),
("6", "7"),
("7", "8"),
("8", "9"),
("9", "10"),
("10", "11"),
("11", "12"),
("12", "13"),
("13", "14"),
("14", "15"),
("15", "16"),
("16", "17"),
("17", "18"),
("18", "19"),
("19", "20"),
("20", "21");
select*from followers;
/*DISTINCT, WHERE, IN, BETWEEN, NULL checks
Challenge 1 — Filter Users
Retrieve all users whose username starts with “a”.
Challenge 2 — Posts Filter
Get posts posted BETWEEN '2024-01-01' AND '2024-12-31'.
Challenge 3 — NULL checks
Find posts that have NULL captions.
Challenge 4 — IN Clause
Find users whose email domain is in:
(@gmail.com, @hotmail.com, @yahoo.com) */

select *from users
where username like"a%";
select*from posts
where posted_at BETWEEN '2024-01-01' AND '2024-12-31';
select*from users
where username is null;
SELECT*FROM users
WHERE emailid LIKE '%@gmail.com'
OR emailid LIKE '%@hotmail.com'
OR emailid LIKE '%@yahoo.com';
select userid,count(*) as total_posts from posts
group  by userid
order by total_posts desc
limit 5;
select date (posted_at) posted_on,count(*)as total_posts
from posts
group by posted_on
having total_posts>10;
/* JOINS, UNION, BUILT-IN FUNCTIONS
Challenge 1 — Comments Table
Create
comments
comment_id (PK)
post_id (FK)
user_id (FK)
comment_text
commented_at
likes
like_id (PK)
post_id (FK)
user_id (FK)
liked_at*/
create table if not exists comments(comment_id int primary key,
post_id  int ,
user_id int,
comment_text text,
commented_at datetime default current_timestamp,
foreign key(user_id)references users(userid),
foreign key(post_id)references posts(postid)
);
create table if not exists likes(
like_id int primary key,
post_id  int ,
user_id int,
liked_at datetime default current_timestamp,
foreign key(user_id)references users(userid),
foreign key(post_id)references posts(postid)
);
select*from comments;
select *from likes;
INSERT INTO comments (comment_id, post_id, user_id, comment_text) VALUES
(1, 1, 2, 'This is an amazing post!'),
(2, 1, 3, 'I totally agree with this.'),
(3, 2, 1, 'Where was this photo taken?'),
(4, 3, 2, 'Great work on the project!'),
(5, 4, 4, 'Love the caption here.');
INSERT INTO likes (like_id, post_id, user_id) VALUES
(1, 1, 1),
(2, 1, 3),
(3, 1, 4),
(4, 2, 2),
(5, 3, 1),
(6, 4, 3);

/*Challenge 2 — JOIN Report
Display:
post_id, username, caption, total likes, total comments.*/
SELECT 
    p.postid, 
    u.username, 
    p.caption, 
    COUNT( l.like_id) AS total_likes, 
    COUNT( c.comment_id) AS total_comments
FROM posts p
JOIN users u ON u.userid = p.userid
LEFT JOIN comments c ON c.post_id = p.postid
LEFT JOIN likes l ON l.post_id = p.postid
GROUP BY p.postid, u.username, p.caption;

/*Challenge 3 — Built-in Functions
Show usernames in UPPER case.
Extract month name from posted_at.
Return the length of each caption.*/
select upper(username)as upper_username from users;
select userid,length(caption) from posts;
select posted_at, date_format(posted_at,'%d_%b_%y')
as formatted_year_date from posts;

/*Challenge 4 — UNION
Combine list of users who commented OR liked.*/
select user_id from likes
union
select user_id from comments;

/* FUNCTIONS, SUBQUERIES, STORED PROCEDURES
Challenge 1 — User Defined Function
Create a function:
GetUserEngagement(user_id)
Returns total likes + comments made by the user.*/
delimiter //
create function GetUserEngagement(p_user_id int)
returns int
deterministic
begin
declare total_likes int;
declare total_comments int;
select count(*) into total_likes from likes where user_id=p_user_id;
select count(*) into total_comments from comments where user_id=p_user_id;
return total_likes+total_comments;
end //
delimiter ;
select GetUserEngagement(1);

/*Challenge 2 — Subquery
Find users who have more followers than the average follower count.*/
select count(followerid)as followers_count,followingid
from followers 
group by followingid
having count(followerid)>(
select avg(followers_count)
from(
select count(followerid)as followers_count
from followers
group by followingid
)as avg_counts
);
select*from followers;
/* Stored Procedure
Stored procedure to retrieve all posts for a given username.*/
DELIMITER //

CREATE PROCEDURE getusername(IN input_username VARCHAR(255))
BEGIN
    SELECT p.postid, u.username, p.caption, p.posted_at
    FROM posts p
    JOIN users u ON p.userid = u.userid
    WHERE u.username = input_username; 
END //

DELIMITER ;
call getusername('arah');
/* VIEWS & TRIGGERS
Challenge 1 — View
Create a view post_summary showing:
post_id
username
caption
total likes
total comments*/
CREATE OR REPLACE VIEW post_summary AS
SELECT 
    p.postid,
    u.username,
    p.caption,
    (SELECT COUNT(*) FROM likes l WHERE l.post_id = p.postid) AS total_likes,
    (SELECT COUNT(*) FROM comments c WHERE c.post_id = p.postid) AS total_comments
FROM posts p
JOIN users u ON p.userid = u.userid;

-- To see the results:
SELECT * FROM post_summary;
CREATE TABLE notifications (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT,                  
    message VARCHAR(255),
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);
INSERT INTO notifications (user_id, message, created_at)
VALUES 
(1, 'Welcome to the platform!', NOW()),
(2, 'User "arah" followed you.', NOW()),
(3, 'Your post reached 100 likes!', NOW()),
(1, 'Someone mentioned you in a comment.', NOW());
select*from notifications;

/*Trigger on likes table:
When a user likes a post, insert a row into a new table:
notifications (user_id, message, created_at)*/
DELIMITER //

CREATE TRIGGER after_comment_insert
AFTER INSERT ON comments
FOR EACH ROW
BEGIN
    DECLARE post_owner INT;
SELECT userid INTO post_owner 
    FROM posts 
    WHERE post_id = NEW.post_id;
INSERT INTO notifications (user_id, message, created_at)
    VALUES (post_owner, 'Someone commented on your post!', NOW());
END //

DELIMITER ;

/*Final Challenges
Top influencers (users with highest total engagement)*/
SELECT 
    username,
    GetUserEngagement(userid) AS total_engagement
FROM users
ORDER BY total_engagement DESC
LIMIT 5;
/*Virality report (posts with unusually high engagement)*/
SELECT 
    postid, 
    username, 
    caption, 
    (total_likes + total_comments) AS engagement_score
FROM post_summary
WHERE (total_likes + total_comments) > (
    SELECT AVG(total_likes + total_comments) * 2 
    FROM post_summary
)
ORDER BY engagement_score DESC;

/*User activity timeline (daily/weekly posting patterns)*/
SELECT 
    HOUR(posted_at) AS hour_of_day, 
    COUNT(*) AS post_count
FROM posts
GROUP BY hour_of_day
ORDER BY post_count DESC;

/*Follower growth (who gained the most followers recently)*/
SELECT 
    u.username, 
    COUNT(f.followerid) AS new_followers_count
FROM users u
JOIN followers f ON u.userid = f.followingid
WHERE f.followdate >= CURRENT_DATE - INTERVAL 30 DAY
GROUP BY u.userid, u.username
ORDER BY new_followers_count DESC
LIMIT 10;

/*Trending hashtags (most used hashtags in last 30 days)*/
CREATE TABLE hashtags (
    id INT AUTO_INCREMENT PRIMARY KEY,
    tag_name VARCHAR(100) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE post_hashtags (
    post_id INT NOT NULL,
    hashtag_id INT NOT NULL,
    PRIMARY KEY (post_id, hashtag_id),
    FOREIGN KEY (post_id) REFERENCES posts(postid) ON DELETE CASCADE,
    FOREIGN KEY (hashtag_id) REFERENCES hashtags(id) ON DELETE CASCADE
);
INSERT IGNORE INTO hashtags (tag_name) VALUES 
('#coding'), 
('#database'), 
('#sql_challenge'), 
('#tech_tips'), 
('#growth_mindset'), 
('#viral_content');
INSERT INTO post_hashtags (post_id, hashtag_id)
SELECT 5, id 
FROM hashtags 
WHERE tag_name IN ('#coding', '#tech', '#sql_challenge');
select*from post_hashtags;
SELECT 
    h.tag_name, 
    COUNT(ph.post_id) AS total_usage
FROM hashtags h
JOIN post_hashtags ph ON h.id = ph.hashtag_id
JOIN posts p ON ph.post_id = p.postid
WHERE p.posted_at >= CURRENT_DATE - INTERVAL 30 DAY
GROUP BY h.tag_name
ORDER BY total_usage DESC
LIMIT 10;
















