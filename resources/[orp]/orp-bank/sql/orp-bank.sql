-- orp-bank: the statement (every deposit, withdrawal and transfer)
CREATE TABLE IF NOT EXISTS `orp_bank_transactions` (
  `id`         BIGINT       NOT NULL AUTO_INCREMENT,
  `steam_id`   VARCHAR(20)  NOT NULL,
  `kind`       ENUM('deposit','withdraw','transfer in','transfer out') NOT NULL,
  `amount`     BIGINT       NOT NULL,
  `fee`        BIGINT       NOT NULL DEFAULT 0,
  `balance`    BIGINT       NOT NULL,
  `other_id`   VARCHAR(20)  NULL,                     -- the other player of a transfer
  `location`   VARCHAR(64)  NULL,
  `created_at` TIMESTAMP    NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_player_time` (`steam_id`, `created_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
