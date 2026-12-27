-- sdkwork:migration
-- id: 0003_image_catalog_search_trgm_indexes
-- engine: postgres
-- module: sdkwork-image
-- purpose: Enable pg_trgm and add GIN trigram indexes for the catalog list
--   leading-wildcard ILIKE searches on preset/asset/gallery title and key/prompt
--   columns. Without trigram indexes the scoped list filters scan and filter
--   every tenant row on each search request.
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

CREATE EXTENSION IF NOT EXISTS pg_trgm;

CREATE INDEX CONCURRENTLY IF NOT EXISTS idx_image_preset_title_trgm
    ON image_preset USING GIN (title gin_trgm_ops);
CREATE INDEX CONCURRENTLY IF NOT EXISTS idx_image_preset_key_trgm
    ON image_preset USING GIN (preset_key gin_trgm_ops);
CREATE INDEX CONCURRENTLY IF NOT EXISTS idx_image_asset_title_trgm
    ON image_asset USING GIN (title gin_trgm_ops);
CREATE INDEX CONCURRENTLY IF NOT EXISTS idx_image_asset_prompt_trgm
    ON image_asset USING GIN (prompt gin_trgm_ops);
CREATE INDEX CONCURRENTLY IF NOT EXISTS idx_image_gallery_title_trgm
    ON image_gallery USING GIN (title gin_trgm_ops);
CREATE INDEX CONCURRENTLY IF NOT EXISTS idx_image_gallery_key_trgm
    ON image_gallery USING GIN (gallery_key gin_trgm_ops);
