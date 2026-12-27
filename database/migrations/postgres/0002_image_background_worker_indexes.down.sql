-- sdkwork:migration
-- id: 0002_image_background_worker_indexes
-- engine: postgres
-- module: sdkwork-image
-- purpose: Revert the background worker queue indexes.
-- reversible: true
-- rollback: down-migration
-- transactional: false
-- lock: share-update-exclusive (DROP INDEX CONCURRENTLY does not block reads/writes)
-- lock_timeout: 5s
-- statement_timeout: 30min

SET lock_timeout = '5s';
SET statement_timeout = '30min';

DROP INDEX CONCURRENTLY IF EXISTS idx_image_provider_task_due_poll;
DROP INDEX CONCURRENTLY IF EXISTS idx_image_notification_outbox_due_delivery;
