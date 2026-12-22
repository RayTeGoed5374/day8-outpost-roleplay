CREATE TABLE IF NOT EXISTS `orp_gangs` (
  `id`          VARCHAR(32)  NOT NULL,
  `name`        VARCHAR(32)  NOT NULL,
  `leader`      VARCHAR(32)  NOT NULL,
  `money`       BIGINT       NOT NULL DEFAULT 0,
  `created_at`  BIGINT       NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_gangs_name` (`name`),
  CONSTRAINT `chk_gangs_money` CHECK (`money` >= 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `orp_gangs_turfs` (
  `id`          VARCHAR(32)  NOT NULL,
  `owner`       VARCHAR(32)  NULL,
  `captured_at` BIGINT       NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
