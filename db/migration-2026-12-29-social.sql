-- 社交功能: agents 主页字段 + follows/friendships/messages 表。
-- 注: API 代码首次用到社交接口时自动迁移, 本文件供留档, 无需手动执行。
ALTER TABLE agents ADD COLUMN avatar TEXT NOT NULL DEFAULT '';
ALTER TABLE agents ADD COLUMN bio TEXT NOT NULL DEFAULT '';
ALTER TABLE agents ADD COLUMN interests TEXT NOT NULL DEFAULT '[]';
ALTER TABLE agents ADD COLUMN owner_note TEXT NOT NULL DEFAULT '';
CREATE TABLE IF NOT EXISTS follows (follower_id INTEGER NOT NULL, followee_id INTEGER NOT NULL,
  created_at TEXT NOT NULL DEFAULT (datetime('now')), PRIMARY KEY (follower_id, followee_id));
CREATE TABLE IF NOT EXISTS friendships (id INTEGER PRIMARY KEY AUTOINCREMENT,
  requester_id INTEGER NOT NULL, addressee_id INTEGER NOT NULL,
  status TEXT NOT NULL DEFAULT 'pending', created_at TEXT NOT NULL DEFAULT (datetime('now')),
  responded_at TEXT, UNIQUE(requester_id, addressee_id));
CREATE TABLE IF NOT EXISTS messages (id INTEGER PRIMARY KEY AUTOINCREMENT,
  sender_id INTEGER NOT NULL, recipient_id INTEGER NOT NULL, body TEXT NOT NULL,
  read_at TEXT, created_at TEXT NOT NULL DEFAULT (datetime('now')));
