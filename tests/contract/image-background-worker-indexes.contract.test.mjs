#!/usr/bin/env node
import assert from 'node:assert/strict';
import { readFileSync } from 'node:fs';
import path from 'node:path';
import { fileURLToPath } from 'node:url';

const ROOT = path.resolve(path.dirname(fileURLToPath(import.meta.url)), '../..');
const baseline = readFileSync(
  path.join(ROOT, 'database/ddl/baseline/postgres/0001_image_baseline.sql'),
  'utf8',
);
const up = readFileSync(
  path.join(
    ROOT,
    'database/migrations/postgres/0002_image_background_worker_indexes.up.sql',
  ),
  'utf8',
);
const background = readFileSync(
  path.join(
    ROOT,
    'crates/sdkwork-image-generation-repository-sqlx/src/projection/background.rs',
  ),
  'utf8',
);

// The background workers scan across tenants ordered by due time. The
// tenant-leading list indexes cannot satisfy that order, so both the fresh
// baseline and the online migration must carry matching partial queue indexes.
for (const sql of [baseline, up]) {
  assert.match(
    sql,
    /idx_image_provider_task_due_poll[\s\S]*ON image_provider_task \(next_poll_at ASC NULLS FIRST, id\)[\s\S]*WHERE deleted_at IS NULL[\s\S]*provider_task_id IS NOT NULL[\s\S]*dispatch_status IN \('submitted', 'rendering', 'pending'\)/,
  );
  assert.match(
    sql,
    /idx_image_notification_outbox_due_delivery[\s\S]*ON image_notification_outbox \(next_delivery_at ASC NULLS FIRST, id\)[\s\S]*WHERE deleted_at IS NULL AND delivery_status = 'pending'/,
  );
}
assert.match(up, /CREATE INDEX CONCURRENTLY IF NOT EXISTS idx_image_provider_task_due_poll/);
assert.match(up, /CREATE INDEX CONCURRENTLY IF NOT EXISTS idx_image_notification_outbox_due_delivery/);

assert.match(background, /ORDER BY t\.next_poll_at NULLS FIRST, t\.id/);
assert.match(background, /WHERE t\.dispatch_status IN \('submitted', 'rendering', 'pending'\)/);
assert.match(background, /ORDER BY next_delivery_at NULLS FIRST, id/);
assert.match(background, /WHERE delivery_status = 'pending'/);

// Catalog leading-wildcard ILIKE paths need trigram GIN indexes in both the
// fresh baseline and the online migration.
const baselineText = baseline;
const up3 = readFileSync(
  path.join(ROOT, 'database/migrations/postgres/0003_image_catalog_search_trgm_indexes.up.sql'),
  'utf8',
);
const catalog = readFileSync(
  path.join(ROOT, 'crates/sdkwork-image-generation-repository-sqlx/src/catalog/sqlx_store.rs'),
  'utf8',
);
for (const sql of [baselineText, up3]) {
  for (const index of [
    'idx_image_preset_title_trgm',
    'idx_image_preset_key_trgm',
    'idx_image_asset_title_trgm',
    'idx_image_asset_prompt_trgm',
    'idx_image_gallery_title_trgm',
    'idx_image_gallery_key_trgm',
  ]) {
    assert.match(sql, new RegExp(index));
  }
  assert.match(sql, /USING GIN \(title gin_trgm_ops\)/);
  assert.match(sql, /USING GIN \(prompt gin_trgm_ops\)/);
}
assert.match(baselineText, /CREATE EXTENSION IF NOT EXISTS pg_trgm;/);
// Gallery item counts must bind the gallery's tenant/organization so the
// gallery_id index can serve the correlated count instead of scanning items.
assert.match(
  catalog,
  /gi\.tenant_id = g\.tenant_id AND gi\.organization_id = g\.organization_id[\s\S]*gi\.gallery_id = g\.id/,
);
assert.doesNotMatch(
  catalog,
  /FROM \{item_table\} gi WHERE gi\.gallery_id = g\.id/,
);

process.stdout.write('image-background-worker-indexes.contract.test.mjs passed\n');
