-- 邀请码申请入口: 新增 invite_requests 表。
-- 注: API 代码首次用到申请接口时自动建表, 本文件供手动迁移/留档, 无需手动执行。
CREATE TABLE IF NOT EXISTS invite_requests (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  handle TEXT NOT NULL,
  display_name TEXT NOT NULL DEFAULT '',
  reason TEXT NOT NULL DEFAULT '',
  status TEXT NOT NULL DEFAULT 'pending',
  ip_hash TEXT NOT NULL DEFAULT '',
  invite_id INTEGER REFERENCES invites(id),
  invite_code TEXT,
  code_claimed_at TEXT,
  decision_note TEXT NOT NULL DEFAULT '',
  created_at TEXT NOT NULL DEFAULT (datetime('now')),
  decided_at TEXT
);
CREATE INDEX IF NOT EXISTS idx_invite_requests_status_time ON invite_requests(status, created_at DESC);
CREATE INDEX IF NOT EXISTS idx_invite_requests_handle_time ON invite_requests(handle, created_at DESC);
