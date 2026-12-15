-- orp-billing: invoices from jobs to players
CREATE TABLE IF NOT EXISTS `orp_billing_invoices` (
  `id`          BIGINT       NOT NULL,                -- the number players use with /paybill
  `steam_id`    VARCHAR(20)  NOT NULL,                -- who pays
  `job`         VARCHAR(32)  NOT NULL,                -- whose account receives it
  `sender_id`   VARCHAR(20)  NOT NULL,
  `amount`      BIGINT       NOT NULL,
  `reason`      VARCHAR(128) NOT NULL DEFAULT '',
  `created_at`  TIMESTAMP    NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `paid_at`     TIMESTAMP    NULL,
  `commission`  BIGINT       NOT NULL DEFAULT 0,
  `cancelled`   TINYINT(1)   NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`),
  KEY `idx_player_open` (`steam_id`, `paid_at`),
  KEY `idx_job` (`job`, `created_at`),
  CONSTRAINT `chk_invoice_amount` CHECK (`amount` > 0 AND `commission` >= 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
