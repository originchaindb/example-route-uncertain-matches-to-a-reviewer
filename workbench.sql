-- Route uncertain matches to a reviewer
-- Run each statement separately in a fresh development database.

CREATE TABLE unishop.parts (id TEXT PRIMARY KEY, top_score BIGINT, runner_up BIGINT);

INSERT INTO unishop.parts VALUES ('A', 95, 61), ('B', 92, 90), ('C', 60, 12);

SELECT id, top_score - runner_up AS margin
FROM unishop.parts
ORDER BY id;

SELECT id
FROM unishop.parts
WHERE top_score < 75 OR top_score - runner_up < 5
ORDER BY id;
