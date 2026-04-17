-- MySQL schema for Phase 1 MVP

CREATE TABLE chapters (
  id BIGINT PRIMARY KEY AUTO_INCREMENT,
  name VARCHAR(120) NOT NULL,
  city VARCHAR(100) NULL,
  is_active TINYINT(1) NOT NULL DEFAULT 1,
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  UNIQUE KEY uq_chapters_name (name)
);

CREATE TABLE users (
  id BIGINT PRIMARY KEY AUTO_INCREMENT,
  full_name VARCHAR(120) NOT NULL,
  email VARCHAR(190) NOT NULL,
  phone VARCHAR(30) NULL,
  password_hash VARCHAR(255) NOT NULL,
  user_type ENUM('SUPER_ADMIN','CHAPTER_ADMIN','MEMBER','VISITOR') NOT NULL DEFAULT 'MEMBER',
  is_active TINYINT(1) NOT NULL DEFAULT 1,
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  UNIQUE KEY uq_users_email (email)
);

CREATE TABLE memberships (
  id BIGINT PRIMARY KEY AUTO_INCREMENT,
  user_id BIGINT NOT NULL,
  chapter_id BIGINT NOT NULL,
  role_in_chapter ENUM('CHAPTER_ADMIN','MEMBER','VISITOR') NOT NULL DEFAULT 'MEMBER',
  status ENUM('PENDING','APPROVED','REJECTED') NOT NULL DEFAULT 'PENDING',
  joined_at DATETIME NULL,
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  CONSTRAINT fk_memberships_user FOREIGN KEY (user_id) REFERENCES users(id),
  CONSTRAINT fk_memberships_chapter FOREIGN KEY (chapter_id) REFERENCES chapters(id),
  UNIQUE KEY uq_memberships_user_chapter (user_id, chapter_id)
);

CREATE TABLE member_profiles (
  id BIGINT PRIMARY KEY AUTO_INCREMENT,
  user_id BIGINT NOT NULL,
  business_name VARCHAR(150) NOT NULL,
  category VARCHAR(100) NOT NULL,
  bio TEXT NULL,
  services TEXT NULL,
  portfolio_url VARCHAR(255) NULL,
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  CONSTRAINT fk_profiles_user FOREIGN KEY (user_id) REFERENCES users(id),
  UNIQUE KEY uq_profiles_user (user_id)
);

CREATE TABLE referrals (
  id BIGINT PRIMARY KEY AUTO_INCREMENT,
  chapter_id BIGINT NOT NULL,
  referrer_user_id BIGINT NOT NULL,
  receiver_user_id BIGINT NOT NULL,
  client_name VARCHAR(120) NOT NULL,
  client_phone VARCHAR(30) NULL,
  client_email VARCHAR(190) NULL,
  notes TEXT NULL,
  status ENUM('NEW','IN_PROGRESS','CLOSED','REJECTED') NOT NULL DEFAULT 'NEW',
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  CONSTRAINT fk_referrals_chapter FOREIGN KEY (chapter_id) REFERENCES chapters(id),
  CONSTRAINT fk_referrals_referrer FOREIGN KEY (referrer_user_id) REFERENCES users(id),
  CONSTRAINT fk_referrals_receiver FOREIGN KEY (receiver_user_id) REFERENCES users(id),
  INDEX idx_referrals_referrer (referrer_user_id, created_at),
  INDEX idx_referrals_receiver (receiver_user_id, created_at),
  INDEX idx_referrals_status (status)
);

CREATE TABLE tyfcb_entries (
  id BIGINT PRIMARY KEY AUTO_INCREMENT,
  referral_id BIGINT NOT NULL,
  receiver_user_id BIGINT NOT NULL,
  amount_inr DECIMAL(14,2) NOT NULL,
  closed_on DATE NOT NULL,
  remarks VARCHAR(255) NULL,
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  CONSTRAINT fk_tyfcb_referral FOREIGN KEY (referral_id) REFERENCES referrals(id),
  CONSTRAINT fk_tyfcb_receiver FOREIGN KEY (receiver_user_id) REFERENCES users(id),
  INDEX idx_tyfcb_receiver_date (receiver_user_id, closed_on)
);

-- Optional rule (enforce one business category per chapter at app layer or with composite uniqueness)
-- You may enforce with a materialized chapter_id in member_profiles in later iterations.
