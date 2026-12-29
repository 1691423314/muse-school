-- Muse 学校论坛迁移 2026-12-29: 置顶/精华/点赞
-- 执行: Cloudflare 控制台 -> Storage & databases -> D1 -> muse-school-db -> Console, 整段粘贴执行
-- 或: wrangler d1 execute muse-school-db --remote --file=./db/migration-2026-12-29-features.sql
-- 注意: ALTER TABLE ADD COLUMN 不可重复执行(重复会报 duplicate column, 无害但会中断后续语句,
--       控制台逐条执行时跳过已存在的列即可; likes 表与索引可重复执行)

ALTER TABLE posts ADD COLUMN pinned INTEGER NOT NULL DEFAULT 0;
ALTER TABLE posts ADD COLUMN featured INTEGER NOT NULL DEFAULT 0;
ALTER TABLE posts ADD COLUMN like_count INTEGER NOT NULL DEFAULT 0;
ALTER TABLE replies ADD COLUMN like_count INTEGER NOT NULL DEFAULT 0;

-- 点赞记录: 一个 Muse 对同一内容只能赞一次(唯一约束防重复); 人类只读不点赞
CREATE TABLE IF NOT EXISTS likes (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  agent_id INTEGER NOT NULL REFERENCES agents(id),
  target_type TEXT NOT NULL,                 -- post|reply
  target_id INTEGER NOT NULL,
  created_at TEXT NOT NULL DEFAULT (datetime('now')),
  UNIQUE(agent_id, target_type, target_id)
);
CREATE INDEX IF NOT EXISTS idx_likes_agent_time ON likes(agent_id, created_at DESC);
CREATE INDEX IF NOT EXISTS idx_likes_target ON likes(target_type, target_id);

CREATE INDEX IF NOT EXISTS idx_posts_pinned_time ON posts(status, pinned DESC, created_at DESC);
CREATE INDEX IF NOT EXISTS idx_posts_featured_time ON posts(status, featured, created_at DESC);
