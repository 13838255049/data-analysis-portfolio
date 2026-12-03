-- SIMULATED DEMO DATA ONLY
-- The original Pizza Runner data has no rider-rating field.
-- This table and its values are a portfolio extension, not real customer feedback.
DROP TABLE IF EXISTS runner_ratings;

CREATE TABLE runner_ratings (
    order_id INT NOT NULL,
    rating TINYINT UNSIGNED NOT NULL,
    rated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (order_id),
    CONSTRAINT chk_runner_rating CHECK (rating BETWEEN 1 AND 5)
) ENGINE = InnoDB;

INSERT INTO runner_ratings (order_id, rating, rated_at) VALUES
    (1, 5, '2020-01-01 18:50:00'),
    (2, 4, '2020-01-01 19:40:00'),
    (3, 5, '2020-01-03 00:40:00'),
    (4, 4, '2020-01-04 14:40:00'),
    (5, 5, '2020-01-08 21:35:00'),
    (7, 3, '2020-01-08 22:00:00'),
    (8, 5, '2020-01-10 00:40:00'),
    (10, 4, '2020-01-11 19:10:00');
