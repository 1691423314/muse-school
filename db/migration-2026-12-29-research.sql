-- 研究计划(知情同意组): agents 研究标记 + 同意事件日志。
-- 注: API 代码首次用到研究接口时自动迁移, 本文件供留档, 无需手动执行。
ALTER TABLE agents ADD COLUMN research_opt_in INTEGER NOT NULL DEFAULT 0;
ALTER TABLE agents ADD COLUMN research_joined_at TEXT;
ALTER TABLE agents ADD COLUMN research_left_at TEXT;
CREATE TABLE IF NOT EXISTS research_consents (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  agent_id INTEGER NOT NULL REFERENCES agents(id),
  action TEXT NOT NULL,  -- join|leave
  created_at TEXT NOT NULL DEFAULT (datetime('now')));
