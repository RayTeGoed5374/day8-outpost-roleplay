-- orp-housing: who lives where, and who has a key
CREATE TABLE IF NOT EXISTS `orp_housing_residents` (
  `property`   VARCHAR(32)  NOT NULL,
  `steam_id`   VARCHAR(20)  NOT NULL,
  `kind`       ENUM('rent','own') NOT NULL,
  `room`       INT          NULL,                     -- rooms: the room number
  `paid_until` TIMESTAMP    NULL,                     -- rent: the end of the paid period
  `arrears`    INT          NOT NULL DEFAULT 0,
  `since`      TIMESTAMP    NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`property`, `steam_id`),
  KEY `idx_player` (`steam_id`),
  CONSTRAINT `chk_arrears` CHECK (`arrears` >= 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `orp_housing_keys` (
  `property`   VARCHAR(32)  NOT NULL,
  `steam_id`   VARCHAR(20)  NOT NULL,
  `given_by`   VARCHAR(20)  NOT NULL,
  `created_at` TIMESTAMP    NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`property`, `steam_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
