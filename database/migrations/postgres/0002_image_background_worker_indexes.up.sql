-- sdkwork:migration
-- id: 0002_image_background_worker_indexes
-- engine: postgres
-- module: sdkwork-image
-- purpose: Add partial global queue indexes for background workers that claim
--   due provider polls and pending notification outbox rows across tenants in
--   (next_poll_at/next_delivery_at NULLS FIRST, id) order while excluding
--   soft-deleted and non-pending rows. Existing tenant-leading indexes cannot
--   serve the global worker scan/sort.
-- reversible: true
-- rollback: down-migration
-- transactional: false
-- lock: share-update-exclusive (concurrent builds; does not block reads/writes)
-- lock_timeout: 5s
-- statement_timeout: 30min
--
-- Run each statement outside a transaction (CREATE INDEX CONCURRENTLY is
-- rejected inside one). An interrupted build may leave an invalid index; drop
-- that exact invalid index and rerun.

SET lock_timeout = '5s';
SET statement_timeout = '30min';

CREATE INDEX CONCURRENTLY IF NOT EXISTS idx_image_provider_task_due_poll
    ON image_provider_task (next_poll_at ASC NULLS FIRST, id)
    WHERE deleted_at IS NULL
      AND provider_task_id IS NOT NULL
      AND dispatch_status IN ('submitted', 'rendering', 'pending');

CREATE INDEX CONCURRENTLY IF NOT EXISTS idx_image_notification_outbox_due_delivery
    ON image_notification_outbox (next_delivery_at ASC NULLS FIRST, id)
    WHERE deleted_at IS NULL AND delivery_status = 'pending';
