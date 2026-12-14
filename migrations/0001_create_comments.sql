CREATE TABLE comments (
    id TEXT PRIMARY KEY,
    post_slug TEXT NOT NULL,
    user_id TEXT NOT NULL,
    parent_id TEXT REFERENCES comments(id)
        ON DELETE CASCADE,
    content TEXT NOT NULL
        CHECK (length(trim(content)) BETWEEN 1 AND 5000),
    status TEXT NOT NULL DEFAULT 'published'
        CHECK (status IN ('published', 'hidden', 'deleted')),
    created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_comments_post
ON comments(post_slug, created_at);

CREATE INDEX idx_comments_parent
ON comments(parent_id);

CREATE INDEX idx_comments_user
ON comments(user_id);