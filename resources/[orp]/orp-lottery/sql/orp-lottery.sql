CREATE TABLE IF NOT EXISTS `orp_lottery_draws` (
  `id`          INT          NOT NULL,
  `drawn_at`    BIGINT       NOT NULL,
  `pot`         BIGINT       NOT NULL DEFAULT 0,
  `tickets`     INT          NOT NULL DEFAULT 0,
  `winner`      VARCHAR(32)  NULL,
  PRIMARY KEY (`id`),
  CONSTRAINT `chk_lottery_counts` CHECK (`pot` >= 0 AND `tickets` >= 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
