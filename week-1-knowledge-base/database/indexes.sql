
-- ============================================
-- DATABASE INDEXES
-- ============================================

-- Index for filtering documents by category
CREATE INDEX idx_documents_category_id
ON documents(category_id);

-- Index for filtering documents by user
CREATE INDEX idx_documents_user_id
ON documents(user_id);

-- Index for finding published documents
CREATE INDEX idx_documents_is_published
ON documents(is_published);
