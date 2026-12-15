CREATE TABLE IF NOT EXISTS `orp_vehicles` (
  `plate`      VARCHAR(8)   NOT NULL,
  `steam_id`   VARCHAR(20)  NOT NULL,
  `model`      VARCHAR(32)  NOT NULL,
  `price`      BIGINT       NOT NULL DEFAULT 0,
  `entity_id`  INT          NULL,
  `stored`     MEDIUMTEXT   NULL,
  `created_at` TIMESTAMP    NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`plate`),
  KEY `idx_owner` (`steam_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
