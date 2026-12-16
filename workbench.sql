-- Find a projector changeover gap
-- Run each statement separately in a fresh development database.

CREATE TABLE unishop.screenings (id TEXT PRIMARY KEY, ends BIGINT, next_start BIGINT, reset_min BIGINT);

INSERT INTO unishop.screenings VALUES ('A', 90, 102, 8), ('B', 130, 137, 10), ('C', 200, 220, 15);

SELECT id, next_start - ends AS gap
FROM unishop.screenings
ORDER BY id;

SELECT id, next_start - ends - reset_min AS spare
FROM unishop.screenings
WHERE next_start - ends < reset_min;
