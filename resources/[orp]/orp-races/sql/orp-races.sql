CREATE TABLE IF NOT EXISTS `orp_races_best` (
  `track`       VARCHAR(64)  NOT NULL,
  `char_id`     VARCHAR(32)  NOT NULL,
  `name`        VARCHAR(64)  NOT NULL,
  `ms`          INT          NOT NULL,
  `created_at`  TIMESTAMP    NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`track`, `char_id`),
  CONSTRAINT `chk_races_ms` CHECK (`ms` > 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
