CREATE TABLE IF NOT EXISTS `orp_licences_exams` (
  `id`          BIGINT       NOT NULL AUTO_INCREMENT,
  `char_id`     VARCHAR(32)  NOT NULL,
  `kind`        VARCHAR(32)  NOT NULL,
  `part`        VARCHAR(16)  NOT NULL,
  `passed`      TINYINT(1)   NOT NULL,
  `score`       INT          NOT NULL DEFAULT 0,
  `taken_at`    BIGINT       NOT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_licences_char` (`char_id`),
  CONSTRAINT `chk_licences_part` CHECK (`part` IN ('theory', 'practical')),
  CONSTRAINT `chk_licences_score` CHECK (`score` >= 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
