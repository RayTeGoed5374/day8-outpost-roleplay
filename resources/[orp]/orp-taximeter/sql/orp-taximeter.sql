CREATE TABLE IF NOT EXISTS `orp_taximeter_stats` (
  `char_id`     VARCHAR(32)  NOT NULL,
  `fares`       INT          NOT NULL DEFAULT 0,
  `metres`      BIGINT       NOT NULL DEFAULT 0,
  `billed`      BIGINT       NOT NULL DEFAULT 0,
  PRIMARY KEY (`char_id`),
  CONSTRAINT `chk_taximeter_counts` CHECK (`fares` >= 0 AND `metres` >= 0 AND `billed` >= 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
