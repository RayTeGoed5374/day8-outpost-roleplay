CREATE TABLE IF NOT EXISTS `orp_heist_log` (
  `id`          BIGINT       NOT NULL AUTO_INCREMENT,
  `vault`       VARCHAR(64)  NOT NULL,
  `char_id`     VARCHAR(32)  NOT NULL,
  `result`      VARCHAR(16)  NOT NULL,
  `take`        INT          NOT NULL DEFAULT 0,
  `crew`        INT          NOT NULL DEFAULT 1,
  `created_at`  TIMESTAMP    NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_heist_vault` (`vault`, `created_at`),
  CONSTRAINT `chk_heist_take` CHECK (`take` >= 0 AND `crew` >= 1)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
