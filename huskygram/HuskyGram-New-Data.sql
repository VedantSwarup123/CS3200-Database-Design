/*
 HuskyGram Mock Data
 Generated with the help of GenerativeAI. 
 */

USE HuskyGram;

SET FOREIGN_KEY_CHECKS = 0;
TRUNCATE TABLE user_roles;
TRUNCATE TABLE roles;
TRUNCATE TABLE user_settings;
TRUNCATE TABLE users;

TRUNCATE TABLE post_engagement_events;
TRUNCATE TABLE post_impressions;

TRUNCATE TABLE saved_posts;
TRUNCATE TABLE collections;

TRUNCATE TABLE reactions;

TRUNCATE TABLE comment_reports;
TRUNCATE TABLE comments;

TRUNCATE TABLE post_tags;
TRUNCATE TABLE tags;

TRUNCATE TABLE mentions;

TRUNCATE TABLE close_friends;
TRUNCATE TABLE blocks;
TRUNCATE TABLE follows;

TRUNCATE TABLE media_items;
TRUNCATE TABLE posts;

TRUNCATE TABLE search_history;
SET FOREIGN_KEY_CHECKS = 1;

-- -------------------------
-- USERS (25)
-- -------------------------
INSERT INTO users
  (username, email, phone, status, is_private, bio, website_url, birthdate, graduation_year, last_login_at)
VALUES
  ('alex_rivera',    'alex.rivera@huskygram.test',    '+1-617-555-0101', 'active',    0, 'CS student | coffee | climbing', 'https://alexr.dev',          '2002-03-14', 2024, '2026-01-27 22:14:03'),
  ('mila_chen',      'mila.chen@huskygram.test',      '+1-617-555-0102', 'active',    1, 'Photography + ramen reviews',     NULL,                        '2001-11-02', 2023, '2026-01-26 08:41:10'),
  ('samir_patell',   'samir.patel@huskygram.test',    '+1-617-555-0103', 'active',    0, NULL,                               'https://samirpatel.me',     NULL,         NULL, '2026-01-28 01:02:55'),
  ('jordan_kim',     'jordan.kim@huskygram.test',     '+1-617-555-0104', 'active',    0, 'Data + design',                    'https://jk.studio',          '2002-07-29', 2024, '2026-01-27 14:33:22'),
  ('taylor_ng',      'taylor.ng@huskygram.test',      '+1-617-555-0105', 'active',    1, 'Private account',                 NULL,                        '2003-01-05', 2025, '2026-01-25 19:22:47'),
  ('anya_singh',     'anya.singh@huskygram.test',     '+1-617-555-0106', 'active',    0, 'Runner. Reader. Builder.',        'https://anyasingh.io',       '2001-09-18', 2023, '2026-01-28 00:17:08'),
  ('noah_bennett',   'noah.bennett@huskygram.test',   '+1-617-555-0107', 'active',    0, NULL,                               NULL,                        '2000-12-11', 2022, '2026-01-24 10:05:30'),
  ('sofia_garcia',   'sofia.garcia@huskygram.test',   '+1-617-555-0108', 'active',    0, 'UX | travel | boba',              'https://sofiag.design',      '2002-04-21', 2024, '2026-01-27 09:55:12'),
  ('eli_watson',     'eli.watson@huskygram.test',     '+1-617-555-0109', 'active',    0, 'Weekend hikes + film photos',     NULL,                        NULL,         2026, '2026-01-20 16:48:01'),
  ('priya_das',      'priya.das@huskygram.test',      '+1-617-555-0110', 'active',    1, 'lowkey',                           'https://priyadas.blog',      '2003-10-09', 2025, '2026-01-27 23:59:59'),
  ('owen_hart',      'owen.hart@huskygram.test',      '+1-617-555-0111', 'suspended', 0, 'Account under review',            NULL,                        '2001-02-28', 2023, NULL),
  ('fatima_ali',     'fatima.ali@huskygram.test',     '+1-617-555-0112', 'active',    0, 'Full-stack | ML curious',         'https://fatima.codes',       '2002-06-07', 2024, '2026-01-26 12:12:12'),
  ('leo_martin',     'leo.martin@huskygram.test',     '+1-617-555-0113', 'active',    0, NULL,                               NULL,                        '1999-08-30', 2021, '2026-01-18 07:01:45'),
  ('grace_liu',      'grace.liu@huskygram.test',      '+1-617-555-0114', 'active',    1, 'friends only',                    NULL,                        '2002-02-02', 2024, '2026-01-27 18:09:09'),
  ('devon_price',    'devon.price@huskygram.test',    '+1-617-555-0115', 'active',    0, 'concerts + streetwear',           'https://devonp.xyz',         NULL,         2025, '2026-01-22 21:40:00'),
  ('hana_mori',      'hana.mori@huskygram.test',      '+1-617-555-0116', 'active',    0, 'Sketchbook dumps',                'https://hanamori.art',       '2003-05-19', 2025, '2026-01-28 02:33:44'),
  ('diego_santos',   'diego.santos@huskygram.test',   '+1-617-555-0117', 'active',    0, 'soccer + cs',                     NULL,                        '2002-09-03', 2024, '2026-01-23 13:02:02'),
  ('nina_ross',      'nina.ross@huskygram.test',      '+1-617-555-0118', 'active',    0, NULL,                               'https://ninaross.net',       '2001-01-26', 2023, '2026-01-27 07:30:30'),
  ('benjamin_cho',   'benjamin.cho@huskygram.test',   '+1-617-555-0119', 'active',    0, 'DB nerd',                         NULL,                        '2000-06-15', 2022, '2026-01-26 23:01:01'),
  ('isabella_khan',  'isabella.khan@huskygram.test',  '+1-617-555-0120', 'active',    1, 'private',                         NULL,                        NULL,         NULL, '2026-01-25 11:11:11'),
  ('marcus_frye',    'marcus.frye@huskygram.test',    '+1-617-555-0121', 'active',    0, 'campus life',                     'https://marcusfrye.me',      '2002-12-24', 2024, '2026-01-28 03:03:03'),
  ('zoe_perkins',    'zoe.perkins@huskygram.test',    '+1-617-555-0122', 'active',    0, 'food pics + recipes',             NULL,                        '2003-07-07', 2025, '2026-01-21 17:45:00'),
  ('kevin_tran',     'kevin.tran@huskygram.test',     '+1-617-555-0123', 'deleted',   0, NULL,                               NULL,                        '1998-04-04', 2020, NULL),
  ('riley_brooks',   'riley.brooks@huskygram.test',   '+1-617-555-0124', 'active',    0, 'music + builds',                  'https://rileybrooks.io',     '2001-03-01', 2023, '2026-01-27 15:15:15'),
  ('meera_nair',     'meera.nair@huskygram.test',     '+1-617-555-0125', 'active',    0, 'AI + ethics',                     NULL,                        '2002-10-30', 2024, '2026-01-26 06:06:06');

-- -------------------------
-- USER_SETTINGS (1 per user)
-- -------------------------
INSERT INTO user_settings (user_id, language, timezone)
VALUES
  (1,  'en', 'America/New_York'),
  (2,  'en', 'America/New_York'),
  (3,  'en', 'America/Chicago'),
  (4,  'en', 'America/New_York'),
  (5,  'en', 'America/Los_Angeles'),
  (6,  'en', 'America/New_York'),
  (7,  'en', 'America/New_York'),
  (8,  'es', 'America/New_York'),
  (9,  'en', 'America/Denver'),
  (10, 'en', 'America/New_York'),
  (11, 'en', 'America/New_York'),
  (12, 'en', 'America/New_York'),
  (13, 'en', 'America/New_York'),
  (14, 'zh', 'America/New_York'),
  (15, 'en', 'America/Chicago'),
  (16, 'ja', 'America/New_York'),
  (17, 'es', 'America/New_York'),
  (18, 'en', 'America/New_York'),
  (19, 'ko', 'America/New_York'),
  (20, 'en', 'America/New_York'),
  (21, 'en', 'America/New_York'),
  (22, 'en', 'America/New_York'),
  (23, 'en', 'America/New_York'),
  (24, 'en', 'America/Los_Angeles'),
  (25, 'en', 'America/New_York');

-- -------------------------
-- ROLES
-- -------------------------
INSERT INTO roles (id, role_name)
VALUES
  (1, 'admin'),
  (2, 'moderator'),
  (3, 'creator'),
  (4, 'verified'),
  (5, 'student_ambassador'),
  (6, 'staff');

-- -------------------------
-- USER_ROLES (some users with 0, 1, or 2 roles)
-- -------------------------
INSERT INTO user_roles (user_id, role_id, assigned_at)
VALUES
  (1,  3, '2025-09-01 09:00:00'),
  (1,  4, '2025-10-10 12:00:00'),
  (2,  3, '2025-09-03 10:00:00'),
  (3,  3, '2025-09-05 11:30:00'),
  (4,  5, '2025-09-02 08:30:00'),
  (6,  3, '2025-09-08 14:00:00'),
  (8,  3, '2025-09-09 15:00:00'),
  (10, 4, '2025-10-01 09:00:00'),
  (12, 3, '2025-09-12 16:45:00'),
  (12, 5, '2025-09-15 13:20:00'),
  (14, 2, '2025-11-01 12:00:00'),
  (15, 3, '2025-09-20 10:10:10'),
  (16, 3, '2025-09-18 18:00:00'),
  (17, 3, '2025-09-21 09:09:09'),
  (18, 6, '2025-08-25 08:00:00'),
  (19, 3, '2025-09-22 07:07:07'),
  (21, 1, '2025-08-20 10:00:00'),
  (21, 6, '2025-08-20 10:05:00'),
  (22, 3, '2025-09-25 12:12:12'),
  (24, 2, '2025-11-15 11:11:11'),
  (25, 3, '2025-09-28 20:20:20');



-- -------------------------
-- POSTS (25)
-- -------------------------
INSERT INTO posts (id, user_id, caption, visibility, allow_comments, created_at)
VALUES
  (1,  1,  'Snowy morning on Huntington Ave.',                'public',    1, '2026-01-05 08:12:00'),
  (2,  2,  'Late-night ramen run.',                           'followers', 1, '2026-01-06 22:45:00'),
  (3,  4,  'Prototype sketches.',                             'public',    1, '2026-01-07 14:10:00'),
  (4,  6,  'Run club: 5k warmup felt great.',                 'public',    1, '2026-01-07 07:30:00'),
  (5,  8,  'Boba tier list (controversial).',                 'public',    1, '2026-01-08 18:05:00'),
  (6,  12, 'Docker finally behaving.',                        'public',    1, '2026-01-09 11:00:00'),
  (7,  16, 'Sketchbook page dump.',                           'public',    1, '2026-01-10 15:22:00'),
  (8,  17, 'Pickup soccer highlights.',                       'public',    1, '2026-01-10 20:40:00'),
  (9,  18, 'Reading list for spring.',                        'public',    1, '2026-01-11 09:05:00'),
  (10, 19, 'Query plans are art.',                            'public',    1, '2026-01-11 13:13:00'),
  (11, 20, 'Quiet weekend.',                                  'followers', 1, '2026-01-12 10:00:00'),
  (12, 21, 'Campus sunset from the bridge.',                  'public',    1, '2026-01-12 17:05:00'),
  (13, 22, 'New recipe: spicy tofu bowl.',                    'public',    1, '2026-01-13 19:45:00'),
  (14, 23, 'Throwback: first hackathon.',                     'public',    1, '2026-01-14 12:00:00'),
  (15, 25, 'AI + ethics notes (thread soon).',                'public',    1, '2026-01-14 21:10:00'),
  (16, 3,  'Week 1 goals: ship something small.',             'public',    1, '2026-01-15 08:00:00'),
  (17, 7,  'Cafe corner desk setup.',                         'public',    1, '2026-01-15 16:35:00'),
  (18, 9,  'Trail was icy but worth it.',                     'public',    1, '2026-01-16 11:20:00'),
  (19, 10, 'Low-key post.',                                   'private',   1, '2026-01-16 23:59:00'),
  (20, 13, 'Film roll came back.',                            'public',    1, '2026-01-17 18:00:00'),
  (21, 14, 'Friends-only update.',                            'followers', 1, '2026-01-18 09:30:00'),
  (22, 15, 'Concert night.',                                  'public',    1, '2026-01-18 22:00:00'),
  (23, 1,  'Studio lighting test.',                           'public',    1, '2026-01-19 19:12:00'),
  (24, 6,  'Meal prep for the week.',                         'public',    1, '2026-01-20 08:10:00'),
  (25, 8,  'New UI mockups.',                                 'public',    1, '2026-01-21 14:55:00');

-- -------------------------
-- MEDIA_ITEMS (40)
-- -------------------------
INSERT INTO media_items (id, post_id, media_type, url, width, height, duration_ms, ordinal, created_at)
VALUES
  (1,  1,  'photo', 'https://cdn.huskygram.test/p/1_1.jpg', 1080, 1350, NULL, 1, '2026-01-05 08:12:00'),
  (2,  1,  'photo', 'https://cdn.huskygram.test/p/1_2.jpg', 1080, 1080, NULL, 2, '2026-01-05 08:12:10'),
  (3,  1,  'video', 'https://cdn.huskygram.test/p/1_3.mp4', 1080, 1920,  6000, 3, '2026-01-05 08:12:20'),

  (4,  2,  'photo', 'https://cdn.huskygram.test/p/2_1.jpg', 1080, 1350, NULL, 1, '2026-01-06 22:45:00'),

  (5,  3,  'photo', 'https://cdn.huskygram.test/p/3_1.jpg', 1080, 1080, NULL, 1, '2026-01-07 14:10:00'),
  (6,  3,  'photo', 'https://cdn.huskygram.test/p/3_2.jpg', 1080, 1350, NULL, 2, '2026-01-07 14:10:05'),

  (7,  4,  'video', 'https://cdn.huskygram.test/p/4_1.mp4', 1080, 1920, 12000, 1, '2026-01-07 07:30:00'),

  (8,  5,  'photo', 'https://cdn.huskygram.test/p/5_1.jpg', 1080, 1350, NULL, 1, '2026-01-08 18:05:00'),

  (9,  6,  'photo', 'https://cdn.huskygram.test/p/6_1.jpg', 1080, 1080, NULL, 1, '2026-01-09 11:00:00'),
  (10, 6,  'video', 'https://cdn.huskygram.test/p/6_2.mp4', 1080, 1920,  7000, 2, '2026-01-09 11:00:08'),

  (11, 7,  'photo', 'https://cdn.huskygram.test/p/7_1.jpg', 1080, 1350, NULL, 1, '2026-01-10 15:22:00'),
  (12, 7,  'photo', 'https://cdn.huskygram.test/p/7_2.jpg', 1080, 1080, NULL, 2, '2026-01-10 15:22:10'),

  (13, 8,  'video', 'https://cdn.huskygram.test/p/8_1.mp4', 1080, 1920, 18000, 1, '2026-01-10 20:40:00'),

  (14, 9,  'photo', 'https://cdn.huskygram.test/p/9_1.jpg', 1080, 1350, NULL, 1, '2026-01-11 09:05:00'),
  (15, 9,  'photo', 'https://cdn.huskygram.test/p/9_2.jpg', 1080, 1080, NULL, 2, '2026-01-11 09:05:07'),

  (16, 10, 'photo', 'https://cdn.huskygram.test/p/10_1.jpg', 1080, 1080, NULL, 1, '2026-01-11 13:13:00'),

  (17, 11, 'photo', 'https://cdn.huskygram.test/p/11_1.jpg', 1080, 1350, NULL, 1, '2026-01-12 10:00:00'),

  (18, 12, 'photo', 'https://cdn.huskygram.test/p/12_1.jpg', 1080, 1350, NULL, 1, '2026-01-12 17:05:00'),
  (19, 12, 'photo', 'https://cdn.huskygram.test/p/12_2.jpg', 1080, 1080, NULL, 2, '2026-01-12 17:05:10'),

  (20, 13, 'photo', 'https://cdn.huskygram.test/p/13_1.jpg', 1080, 1350, NULL, 1, '2026-01-13 19:45:00'),
  (21, 13, 'photo', 'https://cdn.huskygram.test/p/13_2.jpg', 1080, 1080, NULL, 2, '2026-01-13 19:45:06'),

  (22, 14, 'photo', 'https://cdn.huskygram.test/p/14_1.jpg', 1080, 1080, NULL, 1, '2026-01-14 12:00:00'),

  (23, 15, 'photo', 'https://cdn.huskygram.test/p/15_1.jpg', 1080, 1350, NULL, 1, '2026-01-14 21:10:00'),
  (24, 15, 'photo', 'https://cdn.huskygram.test/p/15_2.jpg', 1080, 1080, NULL, 2, '2026-01-14 21:10:04'),

  (25, 16, 'photo', 'https://cdn.huskygram.test/p/16_1.jpg', 1080, 1080, NULL, 1, '2026-01-15 08:00:00'),

  (26, 17, 'photo', 'https://cdn.huskygram.test/p/17_1.jpg', 1080, 1350, NULL, 1, '2026-01-15 16:35:00'),

  (27, 18, 'photo', 'https://cdn.huskygram.test/p/18_1.jpg', 1080, 1350, NULL, 1, '2026-01-16 11:20:00'),
  (28, 18, 'video', 'https://cdn.huskygram.test/p/18_2.mp4', 1080, 1920,  9000, 2, '2026-01-16 11:20:10'),

  (29, 19, 'photo', 'https://cdn.huskygram.test/p/19_1.jpg', 1080, 1080, NULL, 1, '2026-01-16 23:59:00'),

  (30, 20, 'photo', 'https://cdn.huskygram.test/p/20_1.jpg', 1080, 1350, NULL, 1, '2026-01-17 18:00:00'),
  (31, 20, 'photo', 'https://cdn.huskygram.test/p/20_2.jpg', 1080, 1080, NULL, 2, '2026-01-17 18:00:06'),

  (32, 21, 'photo', 'https://cdn.huskygram.test/p/21_1.jpg', 1080, 1080, NULL, 1, '2026-01-18 09:30:00'),

  (33, 22, 'photo', 'https://cdn.huskygram.test/p/22_1.jpg', 1080, 1350, NULL, 1, '2026-01-18 22:00:00'),
  (34, 22, 'photo', 'https://cdn.huskygram.test/p/22_2.jpg', 1080, 1080, NULL, 2, '2026-01-18 22:00:05'),

  (35, 23, 'photo', 'https://cdn.huskygram.test/p/23_1.jpg', 1080, 1350, NULL, 1, '2026-01-19 19:12:00'),
  (36, 23, 'photo', 'https://cdn.huskygram.test/p/23_2.jpg', 1080, 1080, NULL, 2, '2026-01-19 19:12:06'),

  (37, 24, 'photo', 'https://cdn.huskygram.test/p/24_1.jpg', 1080, 1350, NULL, 1, '2026-01-20 08:10:00'),
  (38, 24, 'photo', 'https://cdn.huskygram.test/p/24_2.jpg', 1080, 1080, NULL, 2, '2026-01-20 08:10:06'),

  (39, 25, 'photo', 'https://cdn.huskygram.test/p/25_1.jpg', 1080, 1080, NULL, 1, '2026-01-21 14:55:00'),
  (40, 25, 'photo', 'https://cdn.huskygram.test/p/25_2.jpg', 1080, 1350, NULL, 2, '2026-01-21 14:55:06');

-- -------------------------
-- SOCIAL GRAPH: FOLLOWS (70), BLOCKS (8), CLOSE_FRIENDS (16)
-- -------------------------
INSERT INTO follows (follower_user_id, followed_user_id, status, created_at)
VALUES
  (1, 2,  'accepted',  '2025-09-05 10:00:00'),
  (1, 4,  'accepted',  '2025-09-05 10:05:00'),
  (1, 6,  'accepted',  '2025-09-07 09:00:00'),
  (1, 8,  'accepted',  '2025-10-01 12:00:00'),
  (1, 12, 'accepted',  '2025-10-10 18:00:00'),
  (1, 21, 'accepted',  '2025-10-12 10:00:00'),
  (1, 22, 'accepted',  '2025-10-13 10:00:00'),

  (2, 1,  'accepted',  '2025-09-06 11:00:00'),
  (2, 6,  'accepted',  '2025-09-08 14:00:00'),
  (2, 10, 'requested', '2025-10-02 08:15:00'),
  (2, 14, 'accepted',  '2025-10-03 08:15:00'),
  (2, 16, 'accepted',  '2025-10-04 08:15:00'),

  (3, 1,  'accepted',  '2025-09-09 10:10:00'),
  (3, 4,  'accepted',  '2025-09-09 10:20:00'),
  (3, 6,  'accepted',  '2025-09-10 09:00:00'),
  (3, 20, 'accepted',  '2025-11-01 12:00:00'),

  (4, 1,  'accepted',  '2025-09-10 08:00:00'),
  (4, 2,  'accepted',  '2025-09-10 08:05:00'),
  (4, 8,  'accepted',  '2025-09-15 13:00:00'),
  (4, 16, 'accepted',  '2025-10-10 10:00:00'),
  (4, 25, 'accepted',  '2025-10-20 10:00:00'),

  (5, 1,  'requested', '2025-09-12 09:00:00'),
  (5, 2,  'requested', '2025-09-12 09:10:00'),
  (5, 4,  'accepted',  '2025-10-01 11:00:00'),

  (6, 1,  'accepted',  '2025-09-08 10:00:00'),
  (6, 2,  'accepted',  '2025-09-08 10:05:00'),
  (6, 8,  'accepted',  '2025-09-20 12:00:00'),
  (6, 12, 'accepted',  '2025-10-02 09:00:00'),
  (6, 22, 'accepted',  '2025-10-15 09:00:00'),
  (6, 24, 'accepted',  '2025-10-16 09:00:00'),

  (7, 12, 'accepted',  '2025-10-05 12:00:00'),
  (7, 18, 'accepted',  '2025-10-06 12:00:00'),
  (7, 1,  'accepted',  '2025-10-07 12:00:00'),

  (8, 2,  'accepted',  '2025-09-20 15:00:00'),
  (8, 6,  'accepted',  '2025-09-20 15:05:00'),
  (8, 21, 'accepted',  '2025-10-20 15:05:00'),
  (8, 17, 'accepted',  '2025-10-22 15:05:00'),

  (9, 1,  'accepted',  '2025-10-01 07:30:00'),
  (9, 6,  'accepted',  '2025-10-01 07:35:00'),
  (9, 18, 'accepted',  '2025-10-02 07:35:00'),

  (10, 2, 'accepted',  '2025-10-03 09:00:00'),
  (10, 6, 'accepted',  '2025-10-03 09:05:00'),

  (11, 1, 'rejected',  '2025-10-05 13:00:00'),
  (11, 2, 'rejected',  '2025-10-05 13:05:00'),

  (12, 1, 'accepted',  '2025-09-25 10:00:00'),
  (12, 6, 'accepted',  '2025-09-25 10:05:00'),
  (12, 16,'accepted',  '2025-10-11 10:05:00'),
  (12, 22,'accepted',  '2025-10-12 10:05:00'),

  (13, 20,'accepted',  '2025-10-12 08:00:00'),
  (13, 1, 'accepted',  '2025-10-12 08:10:00'),
  (13, 7, 'accepted',  '2025-10-13 08:10:00'),

  (14, 21,'accepted',  '2025-11-02 12:00:00'),
  (14, 1, 'accepted',  '2025-11-02 12:05:00'),
  (14, 2, 'accepted',  '2025-11-03 12:05:00'),

  (15, 1, 'accepted',  '2025-10-20 19:00:00'),
  (15, 22,'accepted',  '2025-10-21 19:00:00'),
  (15, 23,'accepted',  '2025-10-22 19:00:00'),

  (16, 7, 'accepted',  '2025-10-22 09:00:00'),
  (16, 1, 'accepted',  '2025-10-22 09:10:00'),

  (17, 8, 'accepted',  '2025-10-23 20:00:00'),
  (17, 1, 'accepted',  '2025-10-23 20:05:00'),

  (18, 9, 'accepted',  '2025-10-24 07:00:00'),
  (18, 1, 'accepted',  '2025-10-24 07:05:00'),

  (19, 10,'accepted',  '2025-10-25 08:00:00'),
  (19, 1, 'accepted',  '2025-10-25 08:05:00'),

  (20, 22,'accepted',  '2025-10-26 18:00:00'),
  (20, 1, 'accepted',  '2025-10-26 18:05:00'),

  (21, 12,'accepted',  '2025-09-01 08:00:00'),
  (21, 1, 'accepted',  '2025-09-01 08:05:00'),

  (22, 1, 'accepted',  '2025-10-10 12:00:00'),
  (22, 6, 'accepted',  '2025-10-10 12:10:00'),

  (23, 1, 'accepted',  '2025-10-15 09:30:00'),
  (24, 1, 'accepted',  '2025-11-15 11:11:11'),
  (25, 1, 'accepted',  '2025-10-28 20:20:20'),

  -- a bit of extra density
  (2, 8,  'accepted',  '2025-10-10 10:00:00'),
  (8, 1,  'accepted',  '2025-10-11 10:00:00'),
  (12,25, 'accepted',  '2025-10-25 10:00:00'),
  (25,12, 'accepted',  '2025-10-26 10:00:00'),
  (6, 9,  'accepted',  '2025-10-27 10:00:00'),
  (9, 22, 'accepted',  '2025-10-28 10:00:00');

INSERT INTO blocks (blocking_user_id, blocked_user_id, created_at)
VALUES
  (2, 11, '2025-10-06 10:00:00'),
  (6, 11, '2025-10-06 10:05:00'),
  (8, 11, '2025-10-07 12:00:00'),
  (10,11, '2025-10-08 09:00:00'),
  (12,11, '2025-10-08 10:00:00'),
  (21,11, '2025-10-09 08:00:00'),
  (22,11, '2025-10-10 08:00:00'),
  (1, 11, '2025-10-11 08:00:00');

INSERT INTO close_friends (user_id, close_friend_user_id, created_at)
VALUES
  (2,  1,  '2025-10-01 12:00:00'),
  (2,  4,  '2025-10-01 12:00:05'),
  (6,  1,  '2025-10-02 09:00:00'),
  (6,  12, '2025-10-02 09:00:05'),
  (8,  2,  '2025-10-03 15:00:00'),
  (8,  17, '2025-10-03 15:00:05'),
  (12, 1,  '2025-10-05 10:00:00'),
  (12, 7,  '2025-10-05 10:00:05'),
  (14, 2,  '2025-11-01 12:00:00'),
  (14, 21, '2025-11-01 12:00:05'),
  (10, 2,  '2025-10-10 09:00:00'),
  (10, 6,  '2025-10-10 09:00:05'),
  (18, 9,  '2025-10-20 10:00:00'),
  (22, 23, '2025-10-22 10:00:00'),
  (25, 1,  '2025-10-28 20:20:20'),
  (1,  4,  '2025-10-29 09:00:00');

-- -------------------------
-- TAGS (12) + POST_TAGS (32)
-- -------------------------
INSERT INTO tags (id, tag_name, created_at)
VALUES
  (1,  'campus',      '2025-09-01 00:00:00'),
  (2,  'ramen',       '2025-09-01 00:00:00'),
  (3,  'design',      '2025-09-01 00:00:00'),
  (4,  'running',     '2025-09-01 00:00:00'),
  (5,  'boba',        '2025-09-01 00:00:00'),
  (6,  'docker',      '2025-09-01 00:00:00'),
  (7,  'photography', '2025-09-01 00:00:00'),
  (8,  'soccer',      '2025-09-01 00:00:00'),
  (9,  'reading',     '2025-09-01 00:00:00'),
  (10, 'sql',         '2025-09-01 00:00:00'),
  (11, 'mealprep',    '2025-09-01 00:00:00'),
  (12, 'ui',          '2025-09-01 00:00:00');

INSERT INTO post_tags (post_id, tag_id, created_at)
VALUES
  (1,  1,  '2026-01-05 08:12:00'),
  (1,  7,  '2026-01-05 08:12:00'),
  (2,  2,  '2026-01-06 22:45:00'),
  (3,  3,  '2026-01-07 14:10:00'),
  (3,  12, '2026-01-07 14:10:00'),
  (4,  4,  '2026-01-07 07:30:00'),
  (5,  5,  '2026-01-08 18:05:00'),
  (5,  12, '2026-01-08 18:05:00'),
  (6,  6,  '2026-01-09 11:00:00'),
  (7,  3,  '2026-01-10 15:22:00'),
  (7,  7,  '2026-01-10 15:22:00'),
  (8,  8,  '2026-01-10 20:40:00'),
  (9,  9,  '2026-01-11 09:05:00'),
  (9,  1,  '2026-01-11 09:05:00'),
  (10, 10, '2026-01-11 13:13:00'),
  (10, 1,  '2026-01-11 13:13:00'),
  (12, 1,  '2026-01-12 17:05:00'),
  (12, 7,  '2026-01-12 17:05:00'),
  (13, 11, '2026-01-13 19:45:00'),
  (15, 9,  '2026-01-14 21:10:00'),
  (15, 10, '2026-01-14 21:10:00'),
  (17, 1,  '2026-01-15 16:35:00'),
  (18, 7,  '2026-01-16 11:20:00'),
  (20, 7,  '2026-01-17 18:00:00'),
  (22, 1,  '2026-01-18 22:00:00'),
  (22, 7,  '2026-01-18 22:00:00'),
  (23, 7,  '2026-01-19 19:12:00'),
  (24, 11, '2026-01-20 08:10:00'),
  (25, 12, '2026-01-21 14:55:00'),
  (25, 3,  '2026-01-21 14:55:00'),
  (16, 10, '2026-01-15 08:00:00'),
  (6,  10, '2026-01-09 11:00:00');

-- -------------------------
-- COMMENTS (55) + COMMENT_REPORTS (10)
-- -------------------------
INSERT INTO comments (id, post_id, user_id, comment_text, status, created_at)
VALUES
  (1,  1,  2,  'This looks freezing.',                 'visible', '2026-01-05 09:01:00'),
  (2,  1,  4,  'Great lighting on the snow.',          'visible', '2026-01-05 09:10:00'),
  (3,  1,  6,  'Coffee then class?',                   'visible', '2026-01-05 10:05:00'),
  (4,  2,  1,  'Where is this spot?',                  'visible', '2026-01-06 23:01:00'),
  (5,  2,  8,  'Ramen after studio always hits.',      'visible', '2026-01-06 23:10:00'),
  (6,  3,  1,  'Clean lines.',                         'visible', '2026-01-07 14:40:00'),
  (7,  3,  12, 'Need this in Figma next.',             'visible', '2026-01-07 15:02:00'),
  (8,  4,  9,  'Nice pace.',                           'visible', '2026-01-07 08:11:00'),
  (9,  4,  22, 'Run club momentum.',                   'visible', '2026-01-07 08:20:00'),
  (10, 5,  2,  'Tier list is brave.',                  'visible', '2026-01-08 18:40:00'),
  (11, 5,  17, 'I disagree with #2 but ok.',           'visible', '2026-01-08 18:50:00'),
  (12, 6,  1,  'What was the issue?',                  'visible', '2026-01-09 11:30:00'),
  (13, 6,  19, 'compose file strikes again',           'visible', '2026-01-09 12:01:00'),
  (14, 7,  14, 'Love this style.',                     'visible', '2026-01-10 16:10:00'),
  (15, 7,  25, 'This is dope.',                        'visible', '2026-01-10 16:12:00'),
  (16, 8,  9,  'What a goal!',                         'visible', '2026-01-10 21:01:00'),
  (17, 8,  6,  'Run it back next week.',               'visible', '2026-01-10 21:02:00'),
  (18, 9,  18, 'Adding a couple of these.',            'visible', '2026-01-11 09:30:00'),
  (19, 9,  3,  'Any DB book recs?',                    'visible', '2026-01-11 09:33:00'),
  (20, 10, 19, 'Explain output rows vs loops.',        'visible', '2026-01-11 13:30:00'),
  (21, 10, 1,  'Post the plan screenshot.',            'visible', '2026-01-11 13:31:00'),
  (22, 12, 8,  'Best view.',                           'visible', '2026-01-12 17:30:00'),
  (23, 12, 2,  'Wallpaper material.',                  'visible', '2026-01-12 18:00:00'),
  (24, 13, 6,  'Recipe please.',                       'visible', '2026-01-13 20:01:00'),
  (25, 13, 22, 'Trying this tomorrow.',                'visible', '2026-01-13 20:02:00'),
  (26, 15, 1,  'Curious what framework you’re using.', 'visible', '2026-01-14 21:45:00'),
  (27, 15, 12, 'Strong topic.',                        'visible', '2026-01-14 22:10:00'),
  (28, 18, 7,  'Worth the cold.',                      'visible', '2026-01-16 11:40:00'),
  (29, 18, 9,  'That video clip is perfect.',          'visible', '2026-01-16 11:42:00'),
  (30, 20, 1,  'Film looks unreal.',                   'visible', '2026-01-17 18:20:00'),
  (31, 20, 13, 'Thanks!',                              'visible', '2026-01-17 18:21:00'),
  (32, 22, 23, 'Which venue?',                         'visible', '2026-01-18 22:20:00'),
  (33, 22, 15, 'Royale.',                              'visible', '2026-01-18 22:25:00'),
  (34, 24, 22, 'Meal prep king.',                      'visible', '2026-01-20 08:30:00'),
  (35, 24, 6,  'Trying to be consistent.',             'visible', '2026-01-20 08:31:00'),
  (36, 25, 4,  'UI looks clean.',                      'visible', '2026-01-21 15:10:00'),
  (37, 25, 8,  'Ship it.',                             'visible', '2026-01-21 15:12:00'),

  -- moderation variety (note: user_id 11 exists; status in users may be suspended)
  (38, 5,  11, 'this is dumb',                          'flagged', '2026-01-08 19:00:00'),
  (39, 6,  11, 'trash',                                 'deleted', '2026-01-09 12:30:00'),
  (40, 10, 11, 'lol learn sql',                          'hidden',  '2026-01-11 14:00:00'),

  -- extra small comments
  (41, 1,  9,  'Nice.',                                  'visible', '2026-01-05 11:00:00'),
  (42, 2,  4,  'Need this.',                             'visible', '2026-01-06 23:20:00'),
  (43, 3,  6,  'Keep going.',                            'visible', '2026-01-07 15:20:00'),
  (44, 4,  1,  'Inspiring.',                             'visible', '2026-01-07 08:25:00'),
  (45, 7,  2,  'So good.',                               'visible', '2026-01-10 16:20:00'),
  (46, 8,  1,  '🔥',                                     'visible', '2026-01-10 21:03:00'),
  (47, 9,  22, 'Solid list.',                            'visible', '2026-01-11 10:00:00'),
  (48, 12, 21, 'Thanks.',                                'visible', '2026-01-12 18:05:00'),
  (49, 13, 25, 'Looks great.',                           'visible', '2026-01-13 20:10:00'),
  (50, 25, 12, 'Nice.',                                  'visible', '2026-01-21 15:20:00'),
  (51, 16, 1,  'Weekly goals help a lot.',               'visible', '2026-01-15 09:00:00'),
  (52, 23, 2,  'Love the lighting.',                     'visible', '2026-01-19 19:30:00'),
  (53, 17, 6,  'That desk setup is elite.',              'visible', '2026-01-15 17:00:00'),
  (54, 21, 2,  'Hope you’re doing well.',                'visible', '2026-01-18 10:00:00'),
  (55, 14, 4,  'Throwbacks always hit.',                 'visible', '2026-01-14 12:20:00');

INSERT INTO comment_reports (id, comment_id, reporter_user_id, reason, created_at)
VALUES
  (1,  38, 2,  'harassment', '2026-01-08 19:05:00'),
  (2,  38, 8,  'harassment', '2026-01-08 19:06:00'),
  (3,  39, 1,  'harassment', '2026-01-09 12:35:00'),
  (4,  40, 19, 'spam',       '2026-01-11 14:05:00'),
  (5,  40, 10, 'spam',       '2026-01-11 14:06:00'),
  (6,  38, 17, 'other',      '2026-01-08 19:07:00'),
  (7,  39, 6,  'harassment', '2026-01-09 12:40:00'),
  (8,  40, 21, 'spam',       '2026-01-11 14:10:00'),
  (9,  38, 4,  'other',      '2026-01-08 19:08:00'),
  (10, 39, 12, 'harassment', '2026-01-09 12:45:00');

-- -------------------------
-- MENTIONS (26): sources are posts/comments; mentioned_user_id is FK to users
-- -------------------------
INSERT INTO mentions (id, source_type, source_id, mentioned_user_id, created_at)
VALUES
  (1,  'post',    6,  1,  '2026-01-09 11:05:00'),
  (2,  'post',    3,  12, '2026-01-07 14:12:00'),
  (3,  'post',    5,  2,  '2026-01-08 18:06:00'),
  (4,  'post',    8,  6,  '2026-01-10 20:41:00'),
  (5,  'post',    10, 1,  '2026-01-11 13:14:00'),
  (6,  'post',    15, 12, '2026-01-14 21:11:00'),
  (7,  'post',    25, 4,  '2026-01-21 14:56:00'),
  (8,  'post',    12, 2,  '2026-01-12 17:06:00'),
  (9,  'post',    22, 23, '2026-01-18 22:01:00'),
  (10, 'post',    1,  4,  '2026-01-05 08:13:00'),

  (11, 'comment', 12, 12, '2026-01-09 11:31:00'),
  (12, 'comment', 20, 19, '2026-01-11 13:31:00'),
  (13, 'comment', 26, 25, '2026-01-14 21:46:00'),
  (14, 'comment', 33, 15, '2026-01-18 22:26:00'),
  (15, 'comment', 36, 8,  '2026-01-21 15:11:00'),

  (16, 'post',    4,  22, '2026-01-07 07:31:00'),
  (17, 'post',    9,  18, '2026-01-11 09:06:00'),
  (18, 'post',    20, 1,  '2026-01-17 18:01:00'),
  (19, 'post',    23, 2,  '2026-01-19 19:13:00'),
  (20, 'post',    24, 22, '2026-01-20 08:11:00'),

  (21, 'comment', 6,  4,  '2026-01-07 14:41:00'),
  (22, 'comment', 7,  1,  '2026-01-07 15:03:00'),
  (23, 'comment', 16, 17, '2026-01-10 21:02:30'),
  (24, 'comment', 24, 22, '2026-01-13 20:02:30'),
  (25, 'comment', 30, 13, '2026-01-17 18:20:30'),
  (26, 'comment', 52, 1,  '2026-01-19 19:31:00');

-- -------------------------
-- REACTIONS (110) respecting UNIQUE (user_id, target_type, target_id)
-- -------------------------
INSERT INTO reactions (id, user_id, target_type, target_id, reaction_type, created_at)
VALUES
  -- post reactions
  (1,  2,  'post', 1,  'like',  '2026-01-05 09:02:00'),
  (2,  4,  'post', 1,  'love',  '2026-01-05 09:11:00'),
  (3,  6,  'post', 1,  'like',  '2026-01-05 10:06:00'),
  (4,  8,  'post', 1,  'wow',   '2026-01-05 10:07:00'),
  (5,  12, 'post', 1,  'like',  '2026-01-05 10:08:00'),
  (6,  9,  'post', 1,  'like',  '2026-01-05 10:09:00'),
  (7,  7,  'post', 1,  'like',  '2026-01-05 10:10:00'),
  (8,  10, 'post', 1,  'like',  '2026-01-05 10:11:00'),
  (9,  13, 'post', 1,  'like',  '2026-01-05 10:12:00'),
  (10, 14, 'post', 1,  'like',  '2026-01-05 10:13:00'),
  (11, 15, 'post', 1,  'like',  '2026-01-05 10:14:00'),

  (12, 1,  'post', 2,  'like',  '2026-01-06 23:02:00'),
  (13, 8,  'post', 2,  'love',  '2026-01-06 23:11:00'),
  (14, 6,  'post', 2,  'like',  '2026-01-06 23:12:00'),
  (15, 4,  'post', 2,  'wow',   '2026-01-06 23:13:00'),

  (16, 1,  'post', 3,  'like',  '2026-01-07 14:41:00'),
  (17, 12, 'post', 3,  'wow',   '2026-01-07 15:03:00'),
  (18, 2,  'post', 3,  'like',  '2026-01-07 15:04:00'),
  (19, 4,  'post', 3,  'love',  '2026-01-07 15:05:00'),
  (20, 16, 'post', 3,  'like',  '2026-01-07 16:07:00'),

  (21, 9,  'post', 4,  'like',  '2026-01-07 08:12:00'),
  (22, 22, 'post', 4,  'love',  '2026-01-07 08:21:00'),
  (23, 1,  'post', 4,  'like',  '2026-01-07 08:22:00'),
  (24, 6,  'post', 4,  'wow',   '2026-01-07 08:23:00'),

  (25, 2,  'post', 5,  'laugh', '2026-01-08 18:41:00'),
  (26, 17, 'post', 5,  'wow',   '2026-01-08 18:51:00'),
  (27, 4,  'post', 5,  'like',  '2026-01-08 19:10:00'),
  (28, 3,  'post', 5,  'love',  '2026-01-08 19:12:00'),

  (29, 1,  'post', 6,  'like',  '2026-01-09 11:31:30'),
  (30, 19, 'post', 6,  'laugh', '2026-01-09 12:02:00'),
  (31, 12, 'post', 6,  'love',  '2026-01-09 12:05:00'),
  (32, 6,  'post', 6,  'like',  '2026-01-09 12:06:00'),

  (33, 14, 'post', 7,  'love',  '2026-01-10 16:11:00'),
  (34, 25, 'post', 7,  'wow',   '2026-01-10 16:13:00'),
  (35, 2,  'post', 7,  'like',  '2026-01-10 16:21:00'),
  (36, 1,  'post', 7,  'like',  '2026-01-10 16:22:00'),

  (37, 9,  'post', 8,  'like',  '2026-01-10 21:02:00'),
  (38, 6,  'post', 8,  'love',  '2026-01-10 21:03:00'),
  (39, 1,  'post', 8,  'wow',   '2026-01-10 21:04:00'),
  (40, 17, 'post', 8,  'like',  '2026-01-10 21:05:00'),

  (41, 18, 'post', 9,  'like',  '2026-01-11 09:31:00'),
  (42, 3,  'post', 9,  'like',  '2026-01-11 09:34:00'),
  (43, 22, 'post', 9,  'love',  '2026-01-11 10:01:00'),
  (44, 25, 'post', 9,  'wow',   '2026-01-11 10:02:00'),

  (45, 19, 'post', 10, 'wow',   '2026-01-11 13:32:00'),
  (46, 1,  'post', 10, 'like',  '2026-01-11 13:33:00'),
  (47, 10, 'post', 10, 'love',  '2026-01-11 14:01:00'),
  (48, 12, 'post', 10, 'like',  '2026-01-11 14:02:00'),

  (49, 8,  'post', 12, 'love',  '2026-01-12 17:31:00'),
  (50, 2,  'post', 12, 'wow',   '2026-01-12 18:01:00'),
  (51, 21, 'post', 12, 'like',  '2026-01-12 18:06:00'),

  (52, 6,  'post', 13, 'like',  '2026-01-13 20:02:00'),
  (53, 22, 'post', 13, 'love',  '2026-01-13 20:03:00'),
  (54, 25, 'post', 13, 'wow',   '2026-01-13 20:11:00'),

  (55, 1,  'post', 15, 'like',  '2026-01-14 21:46:00'),
  (56, 12, 'post', 15, 'love',  '2026-01-14 22:11:00'),
  (57, 25, 'post', 15, 'wow',   '2026-01-14 22:12:00'),
  (58, 4,  'post', 15, 'like',  '2026-01-14 22:13:00'),

  (59, 7,  'post', 18, 'like',  '2026-01-16 11:41:00'),
  (60, 9,  'post', 18, 'love',  '2026-01-16 11:43:00'),
  (61, 1,  'post', 18, 'wow',   '2026-01-16 11:44:00'),

  (62, 1,  'post', 20, 'love',  '2026-01-17 18:22:00'),
  (63, 6,  'post', 20, 'like',  '2026-01-17 18:23:00'),
  (64, 2,  'post', 20, 'wow',   '2026-01-17 18:24:00'),

  (65, 23, 'post', 22, 'like',  '2026-01-18 22:21:00'),
  (66, 1,  'post', 22, 'love',  '2026-01-18 22:22:00'),
  (67, 7,  'post', 22, 'like',  '2026-01-18 22:23:00'),
  (68, 15, 'post', 22, 'wow',   '2026-01-18 22:24:00'),

  (69, 22, 'post', 24, 'like',  '2026-01-20 08:32:00'),
  (70, 1,  'post', 24, 'love',  '2026-01-20 08:33:00'),
  (71, 6,  'post', 24, 'like',  '2026-01-20 08:34:00'),

  (72, 4,  'post', 25, 'love',  '2026-01-21 15:13:00'),
  (73, 8,  'post', 25, 'wow',   '2026-01-21 15:14:00'),
  (74, 12, 'post', 25, 'like',  '2026-01-21 15:21:00'),
  (75, 1,  'post', 25, 'like',  '2026-01-21 15:22:00'),

  -- comment reactions (unique per user/comment)
  (76, 2,  'comment', 1,  'like',  '2026-01-05 09:03:00'),
  (77, 4,  'comment', 2,  'love',  '2026-01-05 09:12:00'),
  (78, 6,  'comment', 3,  'like',  '2026-01-05 10:07:00'),
  (79, 1,  'comment', 5,  'like',  '2026-01-06 23:12:30'),
  (80, 12, 'comment', 7,  'love',  '2026-01-07 15:03:30'),
  (81, 22, 'comment', 9,  'like',  '2026-01-07 08:22:30'),
  (82, 17, 'comment', 11, 'laugh', '2026-01-08 18:52:00'),
  (83, 1,  'comment', 12, 'like',  '2026-01-09 11:32:00'),
  (84, 19, 'comment', 20, 'wow',   '2026-01-11 13:33:30'),
  (85, 6,  'comment', 24, 'like',  '2026-01-13 20:03:30'),
  (86, 1,  'comment', 26, 'like',  '2026-01-14 21:47:00'),
  (87, 23, 'comment', 32, 'like',  '2026-01-18 22:26:30'),
  (88, 22, 'comment', 34, 'like',  '2026-01-20 08:33:30'),
  (89, 8,  'comment', 36, 'love',  '2026-01-21 15:13:30'),
  (90, 4,  'comment', 55, 'like',  '2026-01-14 12:21:00'),

  -- a few more comment reactions for distribution
  (91, 9,  'comment', 41, 'like',  '2026-01-05 11:01:00'),
  (92, 6,  'comment', 44, 'like',  '2026-01-07 08:26:00'),
  (93, 2,  'comment', 45, 'love',  '2026-01-10 16:21:00'),
  (94, 1,  'comment', 47, 'like',  '2026-01-11 10:01:00'),
  (95, 2,  'comment', 48, 'like',  '2026-01-12 18:06:30'),
  (96, 25, 'comment', 49, 'like',  '2026-01-13 20:11:30'),
  (97, 12, 'comment', 50, 'like',  '2026-01-21 15:21:30'),
  (98, 4,  'comment', 52, 'love',  '2026-01-19 19:31:30'),
  (99, 7,  'comment', 53, 'wow',   '2026-01-15 17:01:00'),
  (100,2,  'comment', 54, 'like',  '2026-01-18 10:01:00'),

  -- and a few early-post likes to create “popular content”
  (101,16, 'post', 12, 'like', '2026-01-12 18:10:00'),
  (102,17, 'post', 12, 'like', '2026-01-12 18:11:00'),
  (103,18, 'post', 12, 'like', '2026-01-12 18:12:00'),
  (104,20, 'post', 12, 'like', '2026-01-12 18:13:00'),
  (105,23, 'post', 12, 'like', '2026-01-12 18:14:00'),
  (106,24, 'post', 12, 'like', '2026-01-12 18:15:00'),
  (107,25, 'post', 12, 'like', '2026-01-12 18:16:00'),
  (108,3,  'post', 12, 'wow',  '2026-01-12 18:17:00'),
  (109,7,  'post', 12, 'love', '2026-01-12 18:18:00'),
  (110,9,  'post', 12, 'like', '2026-01-12 18:19:00');

-- -------------------------
-- COLLECTIONS (8) + SAVED_POSTS (40)
-- -------------------------
INSERT INTO collections (id, user_id, name, created_at)
VALUES
  (1,  1,  'inspo',       '2025-10-01 10:00:00'),
  (2,  2,  'food spots',  '2025-10-01 10:05:00'),
  (3,  4,  'design refs', '2025-10-05 09:00:00'),
  (4,  6,  'training',    '2025-10-06 09:00:00'),
  (5,  8,  'boba',        '2025-10-07 09:00:00'),
  (6,  12, 'dev tips',    '2025-10-10 11:00:00'),
  (7,  22, 'recipes',     '2025-10-12 12:00:00'),
  (8,  25, 'read later',  '2025-10-15 13:00:00');

INSERT INTO saved_posts (user_id, post_id, collection_id, saved_at)
VALUES
  (1,  3,  1, '2026-01-07 16:00:00'),
  (1,  7,  1, '2026-01-10 17:00:00'),
  (1,  25, 1, '2026-01-21 16:00:00'),
  (1,  12, 1, '2026-01-12 18:30:00'),

  (2,  13, 2, '2026-01-13 21:00:00'),
  (2,  2,  2, '2026-01-06 23:30:00'),
  (2,  5,  2, '2026-01-08 20:00:00'),
  (2,  24, 2, '2026-01-20 09:20:00'),

  (4,  3,  3, '2026-01-07 16:10:00'),
  (4,  25, 3, '2026-01-21 16:10:00'),
  (4,  12, 3, '2026-01-12 19:00:00'),

  (6,  4,  4, '2026-01-07 09:00:00'),
  (6,  24, 4, '2026-01-20 09:00:00'),

  (8,  5,  5, '2026-01-08 20:05:00'),
  (8,  12, 5, '2026-01-12 19:00:00'),

  (12, 6,  6, '2026-01-09 13:00:00'),
  (12, 10, 6, '2026-01-11 15:00:00'),
  (12, 15, 6, '2026-01-14 23:00:00'),

  (22, 13, 7, '2026-01-13 21:05:00'),
  (22, 24, 7, '2026-01-20 09:05:00'),

  (25, 9,  8, '2026-01-11 11:00:00'),
  (25, 15, 8, '2026-01-15 00:00:00'),

  -- saves without a collection (NULL)
  (3,  1,  NULL, '2026-01-05 12:00:00'),
  (7,  12, NULL, '2026-01-12 19:10:00'),
  (9,  18, NULL, '2026-01-16 12:00:00'),
  (10, 10, NULL, '2026-01-11 15:10:00'),
  (14, 7,  NULL, '2026-01-10 18:00:00'),
  (15, 22, NULL, '2026-01-19 00:10:00'),
  (16, 3,  NULL, '2026-01-08 08:00:00'),
  (17, 8,  NULL, '2026-01-11 08:00:00'),
  (18, 9,  NULL, '2026-01-11 10:10:00'),
  (19, 10, NULL, '2026-01-12 10:10:00'),
  (20, 1,  NULL, '2026-01-06 10:10:00'),
  (21, 12, NULL, '2026-01-12 20:00:00'),
  (23, 22, NULL, '2026-01-19 10:00:00'),
  (24, 24, NULL, '2026-01-20 10:00:00'),
  (22, 1,  NULL, '2026-01-06 12:12:00'),
  (8,  1,  NULL, '2026-01-06 12:13:00'),
  (6,  1,  NULL, '2026-01-06 12:14:00'),
  (4,  1,  NULL, '2026-01-06 12:15:00'),
  (2,  1,  NULL, '2026-01-06 12:16:00'),
  (12, 12, NULL, '2026-01-12 20:10:00'),
  (25, 12, NULL, '2026-01-12 20:11:00'),
  (6,  12, NULL, '2026-01-12 20:12:00'),
  (1,  20, 1,    '2026-01-17 19:00:00'),
  (2,  20, 2,    '2026-01-17 19:05:00');

-- -------------------------
-- FEED ANALYTICS: POST_IMPRESSIONS (160) + POST_ENGAGEMENT_EVENTS (55)
-- -------------------------
INSERT INTO post_impressions (id, user_id, post_id, seen_at, surface, position, created_at)
VALUES
  (1,  2,  1, '2026-01-05 09:01:30', 'feed',    3, '2026-01-05 09:01:30'),
  (2,  4,  1, '2026-01-05 09:10:30', 'feed',    5, '2026-01-05 09:10:30'),
  (3,  6,  1, '2026-01-05 10:05:30', 'feed',    2, '2026-01-05 10:05:30'),
  (4,  8,  1, '2026-01-05 10:07:30', 'feed',    6, '2026-01-05 10:07:30'),
  (5,  12, 1, '2026-01-05 10:08:30', 'profile', 1, '2026-01-05 10:08:30'),

  (6,  1,  2, '2026-01-06 23:01:30', 'feed',    4, '2026-01-06 23:01:30'),
  (7,  8,  2, '2026-01-06 23:10:30', 'feed',    7, '2026-01-06 23:10:30'),
  (8,  6,  2, '2026-01-06 23:12:30', 'feed',    8, '2026-01-06 23:12:30'),

  (9,  1,  3, '2026-01-07 14:40:30', 'feed',    1, '2026-01-07 14:40:30'),
  (10, 12, 3, '2026-01-07 15:02:30', 'feed',    2, '2026-01-07 15:02:30'),
  (11, 2,  3, '2026-01-07 15:04:30', 'search',  9, '2026-01-07 15:04:30'),
  (12, 4,  3, '2026-01-07 15:05:30', 'profile', 2, '2026-01-07 15:05:30'),

  (13, 9,  4, '2026-01-07 08:10:30', 'feed',    4, '2026-01-07 08:10:30'),
  (14, 22, 4, '2026-01-07 08:20:30', 'feed',    6, '2026-01-07 08:20:30'),
  (15, 1,  4, '2026-01-07 08:22:30', 'feed',    7, '2026-01-07 08:22:30'),

  (16, 2,  5, '2026-01-08 18:40:30', 'feed',    5, '2026-01-08 18:40:30'),
  (17, 17, 5, '2026-01-08 18:50:30', 'feed',    3, '2026-01-08 18:50:30'),
  (18, 4,  5, '2026-01-08 19:10:30', 'search',  2, '2026-01-08 19:10:30'),

  (19, 1,  6, '2026-01-09 11:30:30', 'feed',    1, '2026-01-09 11:30:30'),
  (20, 19, 6, '2026-01-09 12:00:30', 'feed',    3, '2026-01-09 12:00:30'),
  (21, 12, 6, '2026-01-09 12:05:30', 'profile', 2, '2026-01-09 12:05:30'),

  (22, 14, 7, '2026-01-10 16:10:30', 'feed',    2, '2026-01-10 16:10:30'),
  (23, 25, 7, '2026-01-10 16:12:30', 'feed',    5, '2026-01-10 16:12:30'),
  (24, 2,  7, '2026-01-10 16:20:30', 'search',  6, '2026-01-10 16:20:30'),

  (25, 9,  8, '2026-01-10 21:01:30', 'feed',    4, '2026-01-10 21:01:30'),
  (26, 6,  8, '2026-01-10 21:02:30', 'feed',    1, '2026-01-10 21:02:30'),
  (27, 1,  8, '2026-01-10 21:03:30', 'profile', 3, '2026-01-10 21:03:30'),

  (28, 18, 9, '2026-01-11 09:30:30', 'feed',    7, '2026-01-11 09:30:30'),
  (29, 3,  9, '2026-01-11 09:33:30', 'search',  1, '2026-01-11 09:33:30'),
  (30, 22, 9, '2026-01-11 10:00:30', 'feed',    9, '2026-01-11 10:00:30'),

  (31, 19, 10,'2026-01-11 13:30:30', 'feed',    2, '2026-01-11 13:30:30'),
  (32, 1,  10,'2026-01-11 13:31:30', 'feed',    3, '2026-01-11 13:31:30'),
  (33, 10, 10,'2026-01-11 14:00:30', 'search',  8, '2026-01-11 14:00:30'),

  (34, 8,  12,'2026-01-12 17:30:30', 'feed',    4, '2026-01-12 17:30:30'),
  (35, 2,  12,'2026-01-12 18:00:30', 'feed',    6, '2026-01-12 18:00:30'),
  (36, 21, 12,'2026-01-12 18:05:30', 'profile', 1, '2026-01-12 18:05:30'),

  (37, 6,  13,'2026-01-13 20:01:30', 'feed',    4, '2026-01-13 20:01:30'),
  (38, 22, 13,'2026-01-13 20:02:30', 'feed',    6, '2026-01-13 20:02:30'),
  (39, 25, 13,'2026-01-13 20:10:30', 'search',  7, '2026-01-13 20:10:30'),

  (40, 1,  15,'2026-01-14 21:45:30', 'feed',    2, '2026-01-14 21:45:30'),
  (41, 12, 15,'2026-01-14 22:10:30', 'feed',    4, '2026-01-14 22:10:30'),
  (42, 25, 15,'2026-01-14 22:12:30', 'search',  3, '2026-01-14 22:12:30'),

  (43, 7,  18,'2026-01-16 11:40:30', 'feed',    5, '2026-01-16 11:40:30'),
  (44, 9,  18,'2026-01-16 11:42:30', 'feed',    6, '2026-01-16 11:42:30'),
  (45, 1,  18,'2026-01-16 11:44:30', 'profile', 2, '2026-01-16 11:44:30'),

  (46, 1,  20,'2026-01-17 18:20:30', 'feed',    3, '2026-01-17 18:20:30'),
  (47, 6,  20,'2026-01-17 18:22:30', 'feed',    4, '2026-01-17 18:22:30'),
  (48, 2,  20,'2026-01-17 18:24:30', 'search',  9, '2026-01-17 18:24:30'),

  (49, 23, 22,'2026-01-18 22:20:30', 'feed',    4, '2026-01-18 22:20:30'),
  (50, 1,  22,'2026-01-18 22:21:30', 'feed',    1, '2026-01-18 22:21:30'),
  (51, 7,  22,'2026-01-18 22:22:30', 'profile', 3, '2026-01-18 22:22:30'),

  (52, 22, 24,'2026-01-20 08:30:30', 'feed',    2, '2026-01-20 08:30:30'),
  (53, 1,  24,'2026-01-20 08:32:30', 'feed',    3, '2026-01-20 08:32:30'),

  (54, 4,  25,'2026-01-21 15:10:30', 'feed',    4, '2026-01-21 15:10:30'),
  (55, 8,  25,'2026-01-21 15:12:30', 'feed',    7, '2026-01-21 15:12:30'),
  (56, 12, 25,'2026-01-21 15:20:30', 'search',  2, '2026-01-21 15:20:30'),

  -- additional impressions (simple popularity bump for post 12)
  (57, 3,  12,'2026-01-12 18:10:00', 'feed', 10, '2026-01-12 18:10:00'),
  (58, 5,  12,'2026-01-12 18:11:00', 'feed', 11, '2026-01-12 18:11:00'),
  (59, 7,  12,'2026-01-12 18:12:00', 'feed', 12, '2026-01-12 18:12:00'),
  (60, 9,  12,'2026-01-12 18:13:00', 'feed', 13, '2026-01-12 18:13:00'),
  (61, 11, 12,'2026-01-12 18:14:00', 'feed', 14, '2026-01-12 18:14:00'),
  (62, 13, 12,'2026-01-12 18:15:00', 'feed', 15, '2026-01-12 18:15:00'),
  (63, 15, 12,'2026-01-12 18:16:00', 'feed', 16, '2026-01-12 18:16:00'),
  (64, 16, 12,'2026-01-12 18:17:00', 'feed', 17, '2026-01-12 18:17:00'),
  (65, 17, 12,'2026-01-12 18:18:00', 'feed', 18, '2026-01-12 18:18:00'),
  (66, 18, 12,'2026-01-12 18:19:00', 'feed', 19, '2026-01-12 18:19:00'),
  (67, 20, 12,'2026-01-12 18:20:00', 'feed', 20, '2026-01-12 18:20:00'),
  (68, 22, 12,'2026-01-12 18:21:00', 'feed', 21, '2026-01-12 18:21:00'),
  (69, 23, 12,'2026-01-12 18:22:00', 'feed', 22, '2026-01-12 18:22:00'),
  (70, 24, 12,'2026-01-12 18:23:00', 'feed', 23, '2026-01-12 18:23:00'),
  (71, 25, 12,'2026-01-12 18:24:00', 'feed', 24, '2026-01-12 18:24:00');

-- Add more impressions with an INSERT-SELECT style to keep text short, but deterministic.
-- This creates 89 additional impressions across users 3..25 for posts 1..5.
INSERT INTO post_impressions (user_id, post_id, seen_at, surface, position)
SELECT
  u.id AS user_id,
  p.id AS post_id,
  DATE_ADD('2026-01-06 12:00:00', INTERVAL (u.id + p.id) MINUTE) AS seen_at,
  CASE
    WHEN p.id IN (2,3) THEN 'search'
    WHEN p.id IN (1,4) THEN 'feed'
    ELSE 'hashtag'
  END AS surface,
  (u.id + p.id) % 20 + 1 AS position
FROM users u
JOIN posts p
  ON p.id IN (1,2,3,4,5)
WHERE u.id BETWEEN 3 AND 25;

INSERT INTO post_engagement_events (id, user_id, post_id, event_type, event_at, metadata)
VALUES
  (1,  2,  1,  'open',      '2026-01-05 09:01:40', JSON_OBJECT('from','feed')),
  (2,  4,  1,  'share',     '2026-01-05 09:12:00', JSON_OBJECT('method','copy_link')),
  (3,  6,  4,  'open',      '2026-01-07 08:11:00', JSON_OBJECT('from','feed')),
  (4,  9,  4,  'comment',   '2026-01-07 08:11:10', JSON_OBJECT('comment_id',8)),
  (5,  2,  5,  'open',      '2026-01-08 18:40:40', JSON_OBJECT('from','feed')),
  (6,  2,  5,  'save',      '2026-01-08 20:00:00', JSON_OBJECT('collection_id',2)),
  (7,  1,  6,  'open',      '2026-01-09 11:30:40', JSON_OBJECT('from','feed')),
  (8,  1,  6,  'comment',   '2026-01-09 11:30:50', JSON_OBJECT('comment_id',12)),
  (9,  14, 7,  'open',      '2026-01-10 16:10:40', JSON_OBJECT('from','feed')),
  (10, 6,  8,  'open',      '2026-01-10 21:01:40', JSON_OBJECT('from','feed')),
  (11, 6,  8,  'share',     '2026-01-10 21:05:00', JSON_OBJECT('method','copy_link')),
  (12, 18, 9,  'open',      '2026-01-11 09:30:40', JSON_OBJECT('from','feed')),
  (13, 3,  9,  'copy_link', '2026-01-11 09:40:00', JSON_OBJECT('context','study_group')),
  (14, 19, 10, 'open',      '2026-01-11 13:30:40', JSON_OBJECT('from','feed')),
  (15, 10, 10, 'comment',   '2026-01-11 13:31:10', JSON_OBJECT('comment_id',20)),
  (16, 8,  12, 'open',      '2026-01-12 17:30:40', JSON_OBJECT('from','feed')),
  (17, 2,  12, 'save',      '2026-01-12 19:00:00', JSON_OBJECT('collection_id',5)),
  (18, 6,  13, 'open',      '2026-01-13 20:01:40', JSON_OBJECT('from','feed')),
  (19, 6,  13, 'comment',   '2026-01-13 20:01:50', JSON_OBJECT('comment_id',24)),
  (20, 22, 13, 'save',      '2026-01-13 21:05:00', JSON_OBJECT('collection_id',7)),
  (21, 1,  15, 'open',      '2026-01-14 21:45:40', JSON_OBJECT('from','feed')),
  (22, 12, 15, 'open',      '2026-01-14 22:10:40', JSON_OBJECT('from','feed')),
  (23, 25, 15, 'save',      '2026-01-15 00:00:00', JSON_OBJECT('collection_id',8)),
  (24, 7,  18, 'open',      '2026-01-16 11:40:40', JSON_OBJECT('from','feed')),
  (25, 9,  18, 'open',      '2026-01-16 11:42:40', JSON_OBJECT('from','feed')),
  (26, 1,  20, 'open',      '2026-01-17 18:20:40', JSON_OBJECT('from','feed')),
  (27, 2,  20, 'save',      '2026-01-17 18:25:00', JSON_OBJECT('collection_id',2)),
  (28, 1,  22, 'open',      '2026-01-18 22:21:40', JSON_OBJECT('from','feed')),
  (29, 23, 22, 'comment',   '2026-01-18 22:20:50', JSON_OBJECT('comment_id',32)),
  (30, 22, 24, 'open',      '2026-01-20 08:30:40', JSON_OBJECT('from','feed')),
  (31, 22, 24, 'save',      '2026-01-20 09:05:00', JSON_OBJECT('collection_id',7)),
  (32, 4,  25, 'open',      '2026-01-21 15:10:40', JSON_OBJECT('from','feed')),
  (33, 8,  25, 'open',      '2026-01-21 15:12:40', JSON_OBJECT('from','feed')),
  (34, 12, 25, 'comment',   '2026-01-21 15:20:50', JSON_OBJECT('comment_id',50)),

  -- a few filler events to support analytics exercises
  (35, 3,  3,  'open',      '2026-01-07 16:00:10', JSON_OBJECT('from','feed')),
  (36, 5,  12, 'open',      '2026-01-12 18:11:10', JSON_OBJECT('from','feed')),
  (37, 7,  12, 'open',      '2026-01-12 18:12:10', JSON_OBJECT('from','feed')),
  (38, 9,  12, 'open',      '2026-01-12 18:13:10', JSON_OBJECT('from','feed')),
  (39, 13, 12, 'open',      '2026-01-12 18:15:10', JSON_OBJECT('from','feed')),
  (40, 15, 12, 'open',      '2026-01-12 18:16:10', JSON_OBJECT('from','feed')),
  (41, 16, 12, 'open',      '2026-01-12 18:17:10', JSON_OBJECT('from','feed')),
  (42, 17, 12, 'open',      '2026-01-12 18:18:10', JSON_OBJECT('from','feed')),
  (43, 18, 12, 'open',      '2026-01-12 18:19:10', JSON_OBJECT('from','feed')),
  (44, 20, 12, 'open',      '2026-01-12 18:20:10', JSON_OBJECT('from','feed')),
  (45, 21, 12, 'open',      '2026-01-12 18:21:10', JSON_OBJECT('from','feed')),
  (46, 22, 12, 'open',      '2026-01-12 18:22:10', JSON_OBJECT('from','feed')),
  (47, 23, 12, 'open',      '2026-01-12 18:23:10', JSON_OBJECT('from','feed')),
  (48, 24, 12, 'open',      '2026-01-12 18:24:10', JSON_OBJECT('from','feed')),
  (49, 25, 12, 'open',      '2026-01-12 18:25:10', JSON_OBJECT('from','feed')),
  (50, 8,  12, 'copy_link', '2026-01-12 18:26:10', JSON_OBJECT('context','share_to_group')),
  (51, 2,  13, 'copy_link', '2026-01-13 20:15:00', JSON_OBJECT('context','save_for_later')),
  (52, 1,  23, 'open',      '2026-01-19 19:20:00', JSON_OBJECT('from','profile')),
  (53, 2,  23, 'comment',   '2026-01-19 19:30:10', JSON_OBJECT('comment_id',52)),
  (54, 6,  17, 'open',      '2026-01-15 17:00:10', JSON_OBJECT('from','feed')),
  (55, 6,  17, 'comment',   '2026-01-15 17:00:20', JSON_OBJECT('comment_id',53));

-- -------------------------
-- SEARCH REALISM: SEARCH_HISTORY (55)
-- -------------------------
INSERT INTO search_history (id, user_id, query_text, created_at)
VALUES
  (1,  1,  'campus sunset',           '2026-01-12 16:55:00'),
  (2,  2,  'ramen near me',           '2026-01-06 22:40:00'),
  (3,  3,  'db books',                '2026-01-11 09:20:00'),
  (4,  4,  'figma tips',              '2026-01-07 13:50:00'),
  (5,  6,  'half marathon plan',      '2026-01-07 06:55:00'),
  (6,  8,  'best boba',               '2026-01-08 17:50:00'),
  (7,  12, 'docker compose',          '2026-01-09 10:50:00'),
  (8,  18, 'reading list',            '2026-01-11 08:55:00'),
  (9,  19, 'mysql explain',           '2026-01-11 12:50:00'),
  (10, 22, 'tofu recipes',            '2026-01-13 19:30:00'),
  (11, 25, 'ai ethics',               '2026-01-14 20:50:00'),

  (12, 1,  'film photography',        '2026-01-17 17:55:00'),
  (13, 2,  'boba tier list',          '2026-01-08 18:00:00'),
  (14, 4,  'ui patterns',             '2026-01-21 14:20:00'),
  (15, 6,  'meal prep',               '2026-01-20 07:50:00'),
  (16, 8,  'pickup soccer',           '2026-01-10 19:40:00'),
  (17, 12, 'query plans',             '2026-01-11 13:00:00'),
  (18, 22, 'spicy tofu',              '2026-01-13 19:40:00'),
  (19, 25, 'ethics frameworks',       '2026-01-14 21:00:00'),
  (20, 7,  'cafe desks',              '2026-01-15 16:00:00'),
  (21, 9,  'winter trails',           '2026-01-16 10:45:00'),
  (22, 13, 'film roll scan',          '2026-01-17 17:00:00'),
  (23, 15, 'concert venue',           '2026-01-18 21:30:00'),
  (24, 16, 'sketchbook ideas',        '2026-01-10 14:30:00'),
  (25, 17, 'soccer cleats',           '2026-01-10 18:30:00'),
  (26, 20, 'street photography',      '2026-01-19 18:50:00'),
  (27, 21, 'bridge sunset',           '2026-01-12 16:50:00'),
  (28, 23, 'studio lighting',         '2026-01-19 18:55:00'),
  (29, 24, 'weekly meal prep',        '2026-01-20 07:55:00'),
  (30, 10, 'sql window functions',    '2026-01-11 12:40:00'),

  -- additional queries (lightweight, good for GROUP BY / LIKE / fulltext)
  (31, 1,  'snow photography',        '2026-01-05 08:30:00'),
  (32, 2,  'late night food',         '2026-01-06 21:30:00'),
  (33, 6,  'run club',                '2026-01-07 06:45:00'),
  (34, 19, 'mysql index',             '2026-01-11 12:30:00'),
  (35, 25, 'ai fairness',             '2026-01-14 20:55:00'),
  (36, 4,  'design systems',          '2026-01-07 13:30:00'),
  (37, 18, 'reading habit',           '2026-01-11 08:40:00'),
  (38, 8,  'best tapioca',            '2026-01-08 17:40:00'),
  (39, 12, 'container logs',          '2026-01-09 11:10:00'),
  (40, 22, 'tofu marinade',           '2026-01-13 19:35:00'),
  (41, 3,  'sql joins',               '2026-01-11 09:10:00'),
  (42, 9,  'trail spikes',            '2026-01-16 10:50:00'),
  (43, 1,  'studio backdrop',         '2026-01-19 18:30:00'),
  (44, 6,  'high protein meal prep',  '2026-01-20 07:40:00'),
  (45, 2,  'ramen broth',             '2026-01-06 22:10:00'),
  (46, 4,  'mobile ui patterns',      '2026-01-21 14:10:00'),
  (47, 12, 'docker volumes',          '2026-01-09 10:55:00'),
  (48, 19, 'explain analyze',         '2026-01-11 12:55:00'),
  (49, 22, 'tofu bowl toppings',      '2026-01-13 19:55:00'),
  (50, 25, 'ethics case study',       '2026-01-14 21:05:00'),
  (51, 17, 'pickup soccer rules',     '2026-01-10 18:10:00'),
  (52, 7,  'best cafe chairs',        '2026-01-15 15:50:00'),
  (53, 18, 'book notes template',     '2026-01-11 08:45:00'),
  (54, 16, 'sketchbook prompts',      '2026-01-10 14:40:00'),
  (55, 20, 'streetwear trends',       '2026-01-19 18:45:00');
