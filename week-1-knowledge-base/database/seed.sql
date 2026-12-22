
-- ============================================
-- KNOWLEDGE BASE API
-- SAMPLE DATA
-- ============================================


-- 1. INSERT USERS

INSERT INTO users (username, email, password_hash)
VALUES
('azeb', 'azeb@example.com', 'hash_azeb'),
('sara', 'sara@example.com', 'hash_sara'),
('abebe', 'abebe@example.com', 'hash_abebe'),
('michael', 'michael@example.com', 'hash_michael'),
('hana', 'hana@example.com', 'hash_hana');


-- 2. INSERT CATEGORIES

INSERT INTO categories (name, description)
VALUES
('Programming', 'Programming languages and concepts'),
('Database', 'Database design and management'),
('Backend Development', 'Server-side development and APIs'),
('Testing', 'Software testing and quality assurance'),
('Software Engineering', 'Software development practices');


-- 3. INSERT TAGS

INSERT INTO tags (name)
VALUES
('Python'),
('Django'),
('PostgreSQL'),
('SQL'),
('REST API'),
('Authentication'),
('Testing'),
('Git'),
('JavaScript'),
('Beginner');


-- 4. INSERT DOCUMENTS

INSERT INTO documents
(title, content, user_id, category_id, is_published)
VALUES

('Introduction to Python',
 'Learn Python basics, variables, data types and functions.',
 (SELECT id FROM users WHERE username = 'azeb'),
 (SELECT id FROM categories WHERE name = 'Programming'),
 TRUE),

('Python Functions Explained',
 'Understand function definitions, parameters and return values.',
 (SELECT id FROM users WHERE username = 'sara'),
 (SELECT id FROM categories WHERE name = 'Programming'),
 TRUE),

('Understanding Python OOP',
 'An introduction to classes, objects, inheritance and encapsulation.',
 (SELECT id FROM users WHERE username = 'azeb'),
 (SELECT id FROM categories WHERE name = 'Programming'),
 TRUE),

('Introduction to Django',
 'Learn the fundamentals of the Django web framework.',
 (SELECT id FROM users WHERE username = 'abebe'),
 (SELECT id FROM categories WHERE name = 'Backend Development'),
 TRUE),

('Django REST Framework Guide',
 'Build REST APIs using Django REST Framework.',
 (SELECT id FROM users WHERE username = 'azeb'),
 (SELECT id FROM categories WHERE name = 'Backend Development'),
 TRUE),

('PostgreSQL Basics',
 'Introduction to PostgreSQL databases and their features.',
 (SELECT id FROM users WHERE username = 'michael'),
 (SELECT id FROM categories WHERE name = 'Database'),
 TRUE),

('Understanding SQL Joins',
 'Learn INNER JOIN, LEFT JOIN and other SQL joins.',
 (SELECT id FROM users WHERE username = 'sara'),
 (SELECT id FROM categories WHERE name = 'Database'),
 TRUE),

('Database Normalization',
 'Understand 1NF, 2NF and 3NF in relational databases.',
 (SELECT id FROM users WHERE username = 'azeb'),
 (SELECT id FROM categories WHERE name = 'Database'),
 TRUE),

('Designing REST APIs',
 'Learn REST principles and API endpoint design.',
 (SELECT id FROM users WHERE username = 'hana'),
 (SELECT id FROM categories WHERE name = 'Backend Development'),
 TRUE),

('API Authentication',
 'Understand authentication methods used in REST APIs.',
 (SELECT id FROM users WHERE username = 'azeb'),
 (SELECT id FROM categories WHERE name = 'Backend Development'),
 TRUE),

('JWT Authentication Guide',
 'Learn JSON Web Tokens and authentication workflows.',
 (SELECT id FROM users WHERE username = 'abebe'),
 (SELECT id FROM categories WHERE name = 'Backend Development'),
 TRUE),

('Password Security',
 'Learn password hashing and secure credential storage.',
 (SELECT id FROM users WHERE username = 'michael'),
 (SELECT id FROM categories WHERE name = 'Backend Development'),
 TRUE),

('Introduction to Software Testing',
 'Understand software testing fundamentals and test cases.',
 (SELECT id FROM users WHERE username = 'sara'),
 (SELECT id FROM categories WHERE name = 'Testing'),
 TRUE),

('Unit Testing in Python',
 'Learn how to write unit tests using Python.',
 (SELECT id FROM users WHERE username = 'azeb'),
 (SELECT id FROM categories WHERE name = 'Testing'),
 TRUE),

('API Testing Fundamentals',
 'Learn how to test API endpoints and responses.',
 (SELECT id FROM users WHERE username = 'hana'),
 (SELECT id FROM categories WHERE name = 'Testing'),
 TRUE),

('Introduction to Git',
 'Understand Git version control and basic commands.',
 (SELECT id FROM users WHERE username = 'abebe'),
 (SELECT id FROM categories WHERE name = 'Software Engineering'),
 TRUE),

('Git Branching Strategies',
 'Learn how to work with branches in collaborative projects.',
 (SELECT id FROM users WHERE username = 'sara'),
 (SELECT id FROM categories WHERE name = 'Software Engineering'),
 TRUE),

('Clean Code Principles',
 'Learn practices for writing readable and maintainable code.',
 (SELECT id FROM users WHERE username = 'michael'),
 (SELECT id FROM categories WHERE name = 'Software Engineering'),
 TRUE),

('JavaScript Fundamentals',
 'Learn variables, functions and basic JavaScript concepts.',
 (SELECT id FROM users WHERE username = 'hana'),
 (SELECT id FROM categories WHERE name = 'Programming'),
 TRUE),

('Introduction to Database Indexes',
 'Understand indexes and their role in database performance.',
 (SELECT id FROM users WHERE username = 'azeb'),
 (SELECT id FROM categories WHERE name = 'Database'),
 TRUE);


-- 5. INSERT DOCUMENT-TAG RELATIONSHIPS

INSERT INTO document_tags (document_id, tag_id)
SELECT d.id, t.id
FROM (
    VALUES
    ('Introduction to Python', 'Python'),
    ('Introduction to Python', 'Beginner'),
    ('Python Functions Explained', 'Python'),
    ('Python Functions Explained', 'Beginner'),
    ('Understanding Python OOP', 'Python'),
    ('Introduction to Django', 'Django'),
    ('Introduction to Django', 'Python'),
    ('Django REST Framework Guide', 'Django'),
    ('Django REST Framework Guide', 'REST API'),
    ('PostgreSQL Basics', 'PostgreSQL'),
    ('PostgreSQL Basics', 'SQL'),
    ('Understanding SQL Joins', 'SQL'),
    ('Database Normalization', 'SQL'),
    ('Designing REST APIs', 'REST API'),
    ('API Authentication', 'REST API'),
    ('API Authentication', 'Authentication'),
    ('JWT Authentication Guide', 'Authentication'),
    ('Password Security', 'Authentication'),
    ('Introduction to Software Testing', 'Testing'),
    ('Unit Testing in Python', 'Testing'),
    ('Unit Testing in Python', 'Python'),
    ('API Testing Fundamentals', 'Testing'),
    ('API Testing Fundamentals', 'REST API'),
    ('Introduction to Git', 'Git'),
    ('Git Branching Strategies', 'Git'),
    ('Clean Code Principles', 'Beginner'),
    ('JavaScript Fundamentals', 'JavaScript'),
    ('JavaScript Fundamentals', 'Beginner'),
    ('Introduction to Database Indexes', 'PostgreSQL'),
    ('Introduction to Database Indexes', 'SQL')
) AS relationships(document_title, tag_name)
JOIN documents d
    ON d.title = relationships.document_title
JOIN tags t
    ON t.name = relationships.tag_name;
