-- orp-trader: stock per shop, reputation, sales and robberies
CREATE TABLE IF NOT EXISTS `orp_trader_stock` (
  `shop`       VARCHAR(32)  NOT NULL,
  `item`       VARCHAR(64)  NOT NULL,
  `count`      DECIMAL(10,3) NOT NULL,              -- kept with fractions so slow items refill too
  `updated_at` TIMESTAMP    NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`shop`, `item`),
  CONSTRAINT `chk_stock` CHECK (`count` >= 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `orp_trader_reputation` (
  `steam_id`   VARCHAR(20)  NOT NULL,
  `shop`       VARCHAR(32)  NOT NULL,
  `spent`      BIGINT       NOT NULL DEFAULT 0,
  PRIMARY KEY (`steam_id`, `shop`),
  CONSTRAINT `chk_spent` CHECK (`spent` >= 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `orp_trader_sales` (
  `id`         BIGINT       NOT NULL AUTO_INCREMENT,
  `steam_id`   VARCHAR(20)  NOT NULL,
  `shop`       VARCHAR(32)  NOT NULL,
  `direction`  ENUM('buy','sell') NOT NULL,         -- buy: the player bought from the shop
  `item`       VARCHAR(64)  NOT NULL,
  `count`      INT          NOT NULL,
  `total`      BIGINT       NOT NULL,
  `account`    ENUM('cash','bank','black') NOT NULL,
  `created_at` TIMESTAMP    NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_player_time` (`steam_id`, `created_at`),
  KEY `idx_shop_time` (`shop`, `created_at`),
  CONSTRAINT `chk_trade` CHECK (`count` > 0 AND `total` >= 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `orp_trader_robberies` (
  `id`         BIGINT       NOT NULL AUTO_INCREMENT,
  `shop`       VARCHAR(32)  NOT NULL,
  `steam_id`   VARCHAR(20)  NOT NULL,
  `take`       BIGINT       NOT NULL DEFAULT 0,       -- 0 when it failed
  `created_at` TIMESTAMP    NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_shop_time` (`shop`, `created_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
