-- orp-identity: names in use (unique per server). The name and date of birth themselves are columns
-- of orp_characters (orp-core).
CREATE TABLE IF NOT EXISTS `orp_identity_names` (
  `name_key`   VARCHAR(65)  NOT NULL,                 -- lower-case "first last"
  `steam_id`   VARCHAR(20)  NOT NULL,
  `created_at` TIMESTAMP    NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`name_key`),
  KEY `idx_steam` (`steam_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
