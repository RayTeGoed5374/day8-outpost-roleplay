CREATE TABLE IF NOT EXISTS `orp_casino_stats` (
  `char_id`     VARCHAR(32)  NOT NULL,
  `day`         INT          NOT NULL,
  `wagered`     BIGINT       NOT NULL DEFAULT 0,
  `won`         BIGINT       NOT NULL DEFAULT 0,
  `spins`       INT          NOT NULL DEFAULT 0,
  PRIMARY KEY (`char_id`, `day`),
  CONSTRAINT `chk_casino_counts` CHECK (`wagered` >= 0 AND `won` >= 0 AND `spins` >= 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
