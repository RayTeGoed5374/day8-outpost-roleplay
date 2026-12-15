-- orp-police: fines, jail, cuffs, the police record and evidence
CREATE TABLE IF NOT EXISTS `orp_police_fines` (
  `id`         BIGINT       NOT NULL,                 -- the fine number players use with /payfine
  `steam_id`   VARCHAR(20)  NOT NULL,
  `amount`     BIGINT       NOT NULL,
  `reason`     VARCHAR(128) NOT NULL DEFAULT '',
  `officer_id` VARCHAR(20)  NOT NULL,
  `created_at` TIMESTAMP    NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `paid_at`    TIMESTAMP    NULL,
  `cancelled`  TINYINT(1)   NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`),
  KEY `idx_player_open` (`steam_id`, `paid_at`),
  CONSTRAINT `chk_fine_amount` CHECK (`amount` > 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `orp_police_jail` (
  `steam_id`          VARCHAR(20)  NOT NULL,
  `remaining_seconds` INT          NOT NULL,
  `total_seconds`     INT          NOT NULL,
  `reason`            VARCHAR(128) NOT NULL DEFAULT '',
  `officer_id`        VARCHAR(20)  NOT NULL,
  `jailed_at`         TIMESTAMP    NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`steam_id`),
  CONSTRAINT `chk_jail_time` CHECK (`remaining_seconds` >= 0 AND `total_seconds` > 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `orp_police_cuffs` (
  `steam_id`   VARCHAR(20)  NOT NULL,
  `officer_id` VARCHAR(20)  NOT NULL,
  `cuffed_at`  TIMESTAMP    NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`steam_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- What /records shows: fines, payments, cuffs, jail, release, escapes
CREATE TABLE IF NOT EXISTS `orp_police_records` (
  `id`         BIGINT       NOT NULL AUTO_INCREMENT,
  `steam_id`   VARCHAR(20)  NOT NULL,
  `kind`       VARCHAR(16)  NOT NULL,
  `detail`     VARCHAR(160) NOT NULL DEFAULT '',
  `officer_id` VARCHAR(20)  NULL,
  `created_at` TIMESTAMP    NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_player_time` (`steam_id`, `created_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `orp_police_evidence` (
  `id`         BIGINT       NOT NULL AUTO_INCREMENT,
  `item`       VARCHAR(64)  NOT NULL,
  `count`      INT          NOT NULL,
  `from_id`    VARCHAR(20)  NOT NULL,
  `officer_id` VARCHAR(20)  NOT NULL,
  `created_at` TIMESTAMP    NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  CONSTRAINT `chk_evidence_count` CHECK (`count` > 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
