-- orp-core 0.3.0: licences (weapon, driver, hunting, business; given and revoked by police)
CREATE TABLE IF NOT EXISTS `orp_licenses` (
  `steam_id`   VARCHAR(20)  NOT NULL,
  `kind`       VARCHAR(32)  NOT NULL,
  `given_by`   VARCHAR(20)  NOT NULL DEFAULT '',
  `created_at` TIMESTAMP    NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`steam_id`, `kind`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
