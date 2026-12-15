-- orp-admin: player reports (open and closed, so staff can look back)
CREATE TABLE IF NOT EXISTS `orp_reports` (
  `id`         INT          NOT NULL AUTO_INCREMENT,
  `steam_id`   VARCHAR(20)  NULL,                     -- NULL for console reports
  `name`       VARCHAR(64)  NOT NULL DEFAULT '',
  `text`       VARCHAR(300) NOT NULL,
  `created_at` TIMESTAMP    NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `closed_at`  TIMESTAMP    NULL,
  `closed_by`  VARCHAR(64)  NULL,
  `note`       VARCHAR(300) NULL,
  PRIMARY KEY (`id`),
  KEY `idx_open` (`closed_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
