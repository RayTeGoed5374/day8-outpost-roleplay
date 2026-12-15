CREATE TABLE IF NOT EXISTS `orp_characters` (
  `steam_id`   VARCHAR(20)  NOT NULL,
  `name`       VARCHAR(64)  NOT NULL DEFAULT '',
  `firstname`  VARCHAR(32)  NULL,
  `lastname`   VARCHAR(32)  NULL,
  `dob`        DATE         NULL,
  `job`        VARCHAR(32)  NOT NULL DEFAULT 'unemployed',
  `job_grade`  INT          NOT NULL DEFAULT 0,
  `cash`       BIGINT       NOT NULL DEFAULT 0,
  `bank`       BIGINT       NOT NULL DEFAULT 0,
  `black`      BIGINT       NOT NULL DEFAULT 0,
  `created_at` TIMESTAMP    NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP    NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`steam_id`),
  KEY `idx_job` (`job`, `job_grade`),
  CONSTRAINT `chk_money` CHECK (`cash` >= 0 AND `bank` >= 0 AND `black` >= 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `orp_societies` (
  `job`        VARCHAR(32)  NOT NULL,
  `money`      BIGINT       NOT NULL DEFAULT 0,
  `updated_at` TIMESTAMP    NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`job`),
  CONSTRAINT `chk_society_money` CHECK (`money` >= 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `orp_money_log` (
  `id`         BIGINT       NOT NULL AUTO_INCREMENT,
  `steam_id`   VARCHAR(20)  NOT NULL,
  `account`    ENUM('cash','bank','black') NOT NULL,
  `delta`      BIGINT       NOT NULL,
  `balance`    BIGINT       NOT NULL,
  `reason`     VARCHAR(128) NOT NULL DEFAULT '',
  `created_at` TIMESTAMP    NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_player_time` (`steam_id`, `created_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
