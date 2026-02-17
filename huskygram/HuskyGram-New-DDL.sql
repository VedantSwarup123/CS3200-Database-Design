-- Enhanced HuskyGram Database Schema


DROP DATABASE IF EXISTS HuskyGram;
CREATE DATABASE IF NOT EXISTS HuskyGram;
USE HuskyGram;

CREATE TABLE users (
  id               INT AUTO_INCREMENT PRIMARY KEY,
  username         VARCHAR(255) NOT NULL UNIQUE,
  email            VARCHAR(255) UNIQUE,
  phone            VARCHAR(50) UNIQUE,
  status           ENUM('active','suspended','deleted') NOT NULL DEFAULT 'active',
  is_private       BOOLEAN NOT NULL DEFAULT FALSE,
  bio              TEXT,
  website_url      VARCHAR(2048),
  birthdate        DATE,
  graduation_year  SMALLINT,
  last_login_at    DATETIME,
  created_at       DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at       DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

CREATE TABLE user_settings (
  user_id      INT PRIMARY KEY,
  language     VARCHAR(20) NOT NULL DEFAULT 'en',
  timezone     VARCHAR(64) NOT NULL DEFAULT 'America/New_York',
  created_at   DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at   DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  CONSTRAINT fk_user_settings_user
    FOREIGN KEY (user_id) REFERENCES users(id)
);

CREATE TABLE roles (
  id         INT AUTO_INCREMENT PRIMARY KEY,
  role_name  VARCHAR(100) NOT NULL UNIQUE,
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

CREATE TABLE user_roles (
  user_id     INT NOT NULL,
  role_id     INT NOT NULL,
  assigned_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  created_at  DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at  DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (user_id, role_id),
  CONSTRAINT fk_user_roles_user
    FOREIGN KEY (user_id) REFERENCES users(id),
  CONSTRAINT fk_user_roles_role
    FOREIGN KEY (role_id) REFERENCES roles(id)
);

-- -------------------------
-- MEDIA and POSTS
-- -------------------------

CREATE TABLE posts (
  id             INT AUTO_INCREMENT PRIMARY KEY,
  user_id         INT NOT NULL,
  caption         TEXT,
  visibility      ENUM('public','followers','private') NOT NULL DEFAULT 'public',
  allow_comments  BOOLEAN NOT NULL DEFAULT TRUE,
  created_at      DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at      DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  CONSTRAINT fk_posts_user
    FOREIGN KEY (user_id) REFERENCES users(id)
);

CREATE TABLE media_items (
  id           INT AUTO_INCREMENT PRIMARY KEY,
  post_id      INT NOT NULL,
  media_type   ENUM('photo','video') NOT NULL,
  url          VARCHAR(2048) NOT NULL,
  width        INT,
  height       INT,
  duration_ms  INT,           -- for video
  ordinal      INT NOT NULL,  -- ordering within a post carousel
  created_at   DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at   DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  CONSTRAINT fk_media_items_post
    FOREIGN KEY (post_id) REFERENCES posts(id),
  CONSTRAINT uq_media_items_post_ordinal
    UNIQUE (post_id, ordinal)
);

-- -------------------------
-- SOCIAL GRAPH FEATURES
-- Following, blocking, requesting, close friends
-- -------------------------

CREATE TABLE follows (
  follower_user_id  INT NOT NULL,
  followed_user_id  INT NOT NULL,
  status            ENUM('requested','accepted','rejected','blocked') NOT NULL DEFAULT 'accepted',
  created_at        DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at        DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (follower_user_id, followed_user_id),
  CONSTRAINT fk_follows_follower
    FOREIGN KEY (follower_user_id) REFERENCES users(id),
  CONSTRAINT fk_follows_followed
    FOREIGN KEY (followed_user_id) REFERENCES users(id),
  CONSTRAINT chk_no_self_follow
    CHECK (follower_user_id <> followed_user_id)
);

CREATE TABLE blocks (
  blocking_user_id  INT NOT NULL,
  blocked_user_id   INT NOT NULL,
  created_at        DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at        DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (blocking_user_id, blocked_user_id),
  CONSTRAINT fk_blocks_blocking
    FOREIGN KEY (blocking_user_id) REFERENCES users(id),
  CONSTRAINT fk_blocks_blocked
    FOREIGN KEY (blocked_user_id) REFERENCES users(id),
  CONSTRAINT chk_no_self_block
    CHECK (blocking_user_id <> blocked_user_id)
);

CREATE TABLE close_friends (
  user_id              INT NOT NULL,
  close_friend_user_id INT NOT NULL,
  created_at           DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at           DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (user_id, close_friend_user_id),
  CONSTRAINT fk_close_friends_user
    FOREIGN KEY (user_id) REFERENCES users(id),
  CONSTRAINT fk_close_friends_close_friend
    FOREIGN KEY (close_friend_user_id) REFERENCES users(id),
  CONSTRAINT chk_no_self_close_friend
    CHECK (user_id <> close_friend_user_id)
);

-- -------------------------
-- POST COMMENTS
-- -------------------------

CREATE TABLE comments (
  id            INT AUTO_INCREMENT PRIMARY KEY,
  post_id       INT NOT NULL,
  user_id       INT NOT NULL,
  comment_text  VARCHAR(1000) NOT NULL,
  status        ENUM('visible','deleted','hidden','flagged') NOT NULL DEFAULT 'visible',
  created_at    DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at    DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  CONSTRAINT fk_comments_post
    FOREIGN KEY (post_id) REFERENCES posts(id),
  CONSTRAINT fk_comments_user
    FOREIGN KEY (user_id) REFERENCES users(id)
);

CREATE TABLE comment_reports (
  id                INT AUTO_INCREMENT PRIMARY KEY,
  comment_id        INT NOT NULL,
  reporter_user_id  INT NOT NULL,
  reason            ENUM('spam','harassment','hate','nudity','violence','misinformation','other') NOT NULL,
  created_at        DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at        DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  CONSTRAINT fk_comment_reports_comment
    FOREIGN KEY (comment_id) REFERENCES comments(id),
  CONSTRAINT fk_comment_reports_reporter
    FOREIGN KEY (reporter_user_id) REFERENCES users(id)
);

-- -------------------------
-- MENTIONS (posts/comments only; still polymorphic)
-- -------------------------

CREATE TABLE mentions (
  id                INT AUTO_INCREMENT PRIMARY KEY,
  source_type       ENUM('post','comment') NOT NULL,
  source_id         INT NOT NULL,
  mentioned_user_id INT NOT NULL,
  created_at        DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at        DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  CONSTRAINT fk_mentions_mentioned_user
    FOREIGN KEY (mentioned_user_id) REFERENCES users(id),
  INDEX idx_mentions_source (source_type, source_id),
  INDEX idx_mentions_user (mentioned_user_id)
);

-- -------------------------
-- TAGS
-- -------------------------

CREATE TABLE tags (
  id         INT AUTO_INCREMENT PRIMARY KEY,
  tag_name   VARCHAR(255) NOT NULL UNIQUE,
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

CREATE TABLE post_tags (
  post_id INT NOT NULL,
  tag_id  INT NOT NULL,
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (post_id, tag_id),
  CONSTRAINT fk_post_tags_post
    FOREIGN KEY (post_id) REFERENCES posts(id),
  CONSTRAINT fk_post_tags_tag
    FOREIGN KEY (tag_id) REFERENCES tags(id)
);

-- -------------------------
-- REACTIONS
-- -------------------------

CREATE TABLE reactions (
  id            INT AUTO_INCREMENT PRIMARY KEY,
  user_id       INT NOT NULL,
  target_type   ENUM('post','comment') NOT NULL,
  target_id     INT NOT NULL,
  reaction_type ENUM('like','love','laugh','wow','sad','angry') NOT NULL DEFAULT 'like',
  created_at    DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at    DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  CONSTRAINT fk_reactions_user
    FOREIGN KEY (user_id) REFERENCES users(id),
  -- optional: enforce at most one reaction per (user,target) by making reaction_type part of uniqueness or not.
  UNIQUE KEY uq_reactions_user_target (user_id, target_type, target_id),
  INDEX idx_reactions_target (target_type, target_id),
  INDEX idx_reactions_type (reaction_type)
);

-- -------------------------
-- SAVES + COLLECTIONS
-- -------------------------

CREATE TABLE collections (
  id         INT AUTO_INCREMENT PRIMARY KEY,
  user_id    INT NOT NULL,
  name       VARCHAR(255) NOT NULL,
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  CONSTRAINT fk_collections_user
    FOREIGN KEY (user_id) REFERENCES users(id),
  UNIQUE KEY uq_collection_user_name (user_id, name)
);

CREATE TABLE saved_posts (
  user_id       INT NOT NULL,
  post_id       INT NOT NULL,
  collection_id INT,
  saved_at      DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  created_at    DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at    DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (user_id, post_id),
  CONSTRAINT fk_saved_posts_user
    FOREIGN KEY (user_id) REFERENCES users(id),
  CONSTRAINT fk_saved_posts_post
    FOREIGN KEY (post_id) REFERENCES posts(id),
  CONSTRAINT fk_saved_posts_collection
    FOREIGN KEY (collection_id) REFERENCES collections(id)
);

-- -------------------------
-- FEED / ANALYTICS
-- -------------------------

CREATE TABLE post_impressions (
  id        INT AUTO_INCREMENT PRIMARY KEY,
  user_id   INT NOT NULL,
  post_id   INT NOT NULL,
  seen_at   DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  surface   ENUM('feed','profile','search','hashtag') NOT NULL,
  position  INT,
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  CONSTRAINT fk_post_impressions_user
    FOREIGN KEY (user_id) REFERENCES users(id),
  CONSTRAINT fk_post_impressions_post
    FOREIGN KEY (post_id) REFERENCES posts(id),
  INDEX idx_impressions_post_time (post_id, seen_at),
  INDEX idx_impressions_user_time (user_id, seen_at),
  INDEX idx_impressions_surface_time (surface, seen_at)
);

CREATE TABLE post_engagement_events (
  id         INT AUTO_INCREMENT PRIMARY KEY,
  user_id    INT NOT NULL,
  post_id    INT NOT NULL,
  event_type ENUM('open','share','copy_link','comment','save') NOT NULL,
  event_at   DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  metadata   JSON,
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  CONSTRAINT fk_post_engagement_user
    FOREIGN KEY (user_id) REFERENCES users(id),
  CONSTRAINT fk_post_engagement_post
    FOREIGN KEY (post_id) REFERENCES posts(id),
  INDEX idx_engagement_post_time (post_id, event_at),
  INDEX idx_engagement_user_time (user_id, event_at),
  INDEX idx_engagement_type_time (event_type, event_at)
);

-- -------------------------
-- SEARCH REALISM
-- -------------------------

CREATE TABLE search_history (
  id         INT AUTO_INCREMENT PRIMARY KEY,
  user_id    INT NOT NULL,
  query_text VARCHAR(255) NOT NULL,
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  CONSTRAINT fk_search_history_user
    FOREIGN KEY (user_id) REFERENCES users(id),
  INDEX idx_search_user_time (user_id, created_at),
  INDEX idx_search_query (query_text)
);

