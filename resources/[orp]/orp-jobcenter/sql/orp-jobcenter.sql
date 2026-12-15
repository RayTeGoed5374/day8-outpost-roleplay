CREATE TABLE IF NOT EXISTS `orp_jobcenter_cooldowns` (
  `steam_id`   VARCHAR(20)  NOT NULL,
  `taken_at`   TIMESTAMP    NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `job`        VARCHAR(32)  NOT NULL,
  PRIMARY KEY (`steam_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
