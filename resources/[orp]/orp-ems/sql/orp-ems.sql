-- orp-ems: deaths (for staff and medics) and supply runs (paid from the EMS account)
CREATE TABLE IF NOT EXISTS `orp_ems_deaths` (
  `id`         BIGINT       NOT NULL AUTO_INCREMENT,
  `steam_id`   VARCHAR(20)  NOT NULL,
  `x`          INT          NOT NULL,
  `y`          INT          NOT NULL,
  `z`          INT          NOT NULL,
  `cause`      VARCHAR(64)  NOT NULL DEFAULT '',
  `revived_by` VARCHAR(20)  NULL,
  `fee`        BIGINT       NOT NULL DEFAULT 0,
  `created_at` TIMESTAMP    NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_player_time` (`steam_id`, `created_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `orp_ems_supplies` (
  `id`         BIGINT       NOT NULL AUTO_INCREMENT,
  `medic_id`   VARCHAR(20)  NOT NULL,
  `item`       VARCHAR(64)  NOT NULL,
  `count`      INT          NOT NULL,
  `cost`       BIGINT       NOT NULL,
  `created_at` TIMESTAMP    NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  CONSTRAINT `chk_supply` CHECK (`count` > 0 AND `cost` >= 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
