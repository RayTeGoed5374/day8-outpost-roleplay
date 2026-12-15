-- orp-jobs: deliveries and sales, for statistics and the daily cap
CREATE TABLE IF NOT EXISTS `orp_jobs_deliveries` (
  `id`          BIGINT       NOT NULL AUTO_INCREMENT,
  `steam_id`    VARCHAR(20)  NOT NULL,
  `destination` VARCHAR(32)  NOT NULL,
  `distance_m`  INT          NOT NULL,
  `seconds`     INT          NOT NULL,
  `pay`         BIGINT       NOT NULL,
  `created_at`  TIMESTAMP    NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_player_time` (`steam_id`, `created_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `orp_jobs_sales` (
  `id`          BIGINT       NOT NULL AUTO_INCREMENT,
  `steam_id`    VARCHAR(20)  NOT NULL,
  `buyer`       VARCHAR(32)  NOT NULL,
  `item`        VARCHAR(64)  NOT NULL,
  `count`       INT          NOT NULL,
  `amount`      BIGINT       NOT NULL,
  `created_at`  TIMESTAMP    NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_player_time` (`steam_id`, `created_at`),
  CONSTRAINT `chk_sale` CHECK (`count` > 0 AND `amount` >= 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
