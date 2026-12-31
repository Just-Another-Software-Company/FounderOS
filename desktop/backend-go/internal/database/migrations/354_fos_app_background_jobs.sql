-- FounderOS 2.2 connections: the connections repair job (and the other
-- fos_* jobs) enqueue through upstream's shared background_jobs table. The
-- fos_app role (migration 166) is granted its own fos_* tables and SELECT on
-- workspaces/workspace_members/"user", but nothing on background_jobs, so a
-- queue insert fails with "permission denied for table background_jobs"
-- (SQLSTATE 42501) and the route answers 500.
--
-- The numbers skip 352: migration 351's comment and spec/v3/workstreams/
-- S-security.md reserve 352 for the fos_share role migration.

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE background_jobs TO fos_app;
