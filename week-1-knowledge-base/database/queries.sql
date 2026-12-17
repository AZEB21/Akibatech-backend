-- QUERY 1: Documents created by each user

SELECT
    u.username,
    COUNT(d.id) AS total_documents
FROM users u
LEFT JOIN documents d
    ON u.id = d.user_id
GROUP BY u.id, u.username
ORDER BY total_documents DESC;
-- QUERY 2: Documents per category

SELECT
    c.name AS category_name,
    COUNT(d.id) AS total_documents
FROM categories c
LEFT JOIN documents d
    ON c.id = d.category_id
GROUP BY c.id, c.name
ORDER BY total_documents DESC;
-- QUERY 3: Most frequently used tags

SELECT
    t.name AS tag_name,
    COUNT(dt.document_id) AS usage_count
FROM tags t
LEFT JOIN document_tags dt
    ON t.id = dt.tag_id
GROUP BY t.id, t.name
ORDER BY usage_count DESC;
-- QUERY 4: Users with more than three documents

SELECT
    u.username,
    COUNT(d.id) AS total_documents
FROM users u
JOIN documents d
    ON u.id = d.user_id
GROUP BY u.id, u.username
HAVING COUNT(d.id) > 3
ORDER BY total_documents DESC;
-- QUERY 5: Number of tags assigned to each document

SELECT
    d.title AS document_title,
    COUNT(dt.tag_id) AS total_tags
FROM documents d
LEFT JOIN document_tags dt
    ON d.id = dt.document_id
GROUP BY d.id, d.title
ORDER BY total_tags DESC;
