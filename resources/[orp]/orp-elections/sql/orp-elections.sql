CREATE TABLE IF NOT EXISTS `orp_elections` (
  `number`      INT          NOT NULL,
  `ended_at`    BIGINT       NOT NULL,
  `winner`      VARCHAR(32)  NULL,
  `winner_name` VARCHAR(64)  NULL,
  `votes`       INT          NOT NULL DEFAULT 0,
  `turnout`     INT          NOT NULL DEFAULT 0,
  PRIMARY KEY (`number`),
  CONSTRAINT `chk_elections_counts` CHECK (`votes` >= 0 AND `turnout` >= 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
