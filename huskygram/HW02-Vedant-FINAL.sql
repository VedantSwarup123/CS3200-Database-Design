-- CS 3200 - Introduction to Databases - Fontenot
-- Homework 02 - SQL #1

-- Question 1
-- N/A

-- Question 2
SELECT COUNT(*) AS num_users FROM users;

-- Question 3
SELECT u.username AS username, p.caption AS caption, p.created_at AS post_date
FROM users u JOIN posts p ON u.id = p.user_id
WHERE p.created_at < '2026-01-12' AND p.visibility = 'public'
ORDER BY p.created_at, u.username;

-- Question 4
SELECT c.id AS comment_id, c.status AS comment_status, c.comment_text,
       cr.reason AS report_reason, cr.created_at AS report_time,
       u.username AS commenter_uname, c.post_id
FROM comments c
JOIN comment_reports cr ON c.id = cr.comment_id
JOIN users u ON c.user_id = u.id
WHERE cr.reason IN ('spam', 'harassment')
  AND c.status != 'visible'
ORDER BY cr.created_at DESC;

-- Question 5
SELECT r.id AS reaction_id, r.reaction_type,
       reactor.username AS reactor_username,
       p.id AS post_id,
       author.username AS post_author_username
FROM reactions r
JOIN posts p ON r.target_id = p.id AND r.target_type = 'post'
JOIN users reactor ON r.user_id = reactor.id
JOIN users author ON p.user_id = author.id
WHERE r.reaction_type IN ('wow', 'laugh')
  AND p.visibility = 'public'
  AND r.created_at >= '2026-01-08'
  AND r.created_at < '2026-01-12'
  AND r.user_id != p.user_id
ORDER BY r.id;

-- Question 6
SELECT u.id AS user_id, u.username,
       COUNT(*) AS number_of_followers
FROM follows f
JOIN users u ON f.followed_user_id = u.id
WHERE f.status = 'accepted'
GROUP BY u.id, u.username
ORDER BY number_of_followers DESC
LIMIT 1;
