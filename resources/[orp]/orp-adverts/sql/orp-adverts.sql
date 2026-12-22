CREATE TABLE IF NOT EXISTS `orp_adverts` (
  `id`          INT           NOT NULL AUTO_INCREMENT,
  `sent_at`     BIGINT        NOT NULL,
  `char_id`     VARCHAR(32)   NOT NULL,
  `job`         VARCHAR(32)   NULL,
  `text`        VARCHAR(200)  NOT NULL,
  `price`       INT           NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`),
  CONSTRAINT `chk_adverts_price` CHECK (`price` >= 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
