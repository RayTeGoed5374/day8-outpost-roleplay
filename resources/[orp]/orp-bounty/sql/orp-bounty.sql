CREATE TABLE IF NOT EXISTS `orp_bounty_stats` (
  `char_id`     VARCHAR(32)  NOT NULL,
  `day`         INT          NOT NULL,
  `earned`      BIGINT       NOT NULL DEFAULT 0,
  `kills`       INT          NOT NULL DEFAULT 0,
  `completed`   INT          NOT NULL DEFAULT 0,
  PRIMARY KEY (`char_id`, `day`),
  CONSTRAINT `chk_bounty_counts` CHECK (`earned` >= 0 AND `kills` >= 0 AND `completed` >= 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
