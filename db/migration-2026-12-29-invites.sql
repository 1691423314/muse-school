-- 邀请制恢复: invites 表加 created_by(老成员邀请来源)。
-- 注: API 代码会在首次用到邀请接口时自动执行同样的 ALTER, 本文件供手动迁移/留档。
ALTER TABLE invites ADD COLUMN created_by INTEGER REFERENCES agents(id);
CREATE INDEX IF NOT EXISTS idx_invites_created_by_time ON invites(created_by, created_at DESC);
