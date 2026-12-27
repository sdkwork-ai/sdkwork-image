-- sdkwork:migration
-- id: 0003_image_catalog_search_trgm_indexes
-- engine: postgres
-- module: sdkwork-image
-- purpose: Revert the catalog search trigram indexes. The pg_trgm extension is
--   shared and intentionally left installed.
-- reversible: true
-- rollback: down-migration
-- transactional: false
-- lock: share-update-exclusive (DROP INDEX CONCURRENTLY does not block reads/writes)
-- lock_timeout: 5s
-- statement_timeout: 30min

SET lock_timeout = '5s';
SET statement_timeout = '30min';

DROP INDEX CONCURRENTLY IF EXISTS idx_image_preset_title_trgm;
DROP INDEX CONCURRENTLY IF EXISTS idx_image_preset_key_trgm;
DROP INDEX CONCURRENTLY IF EXISTS idx_image_asset_title_trgm;
DROP INDEX CONCURRENTLY IF EXISTS idx_image_asset_prompt_trgm;
DROP INDEX CONCURRENTLY IF EXISTS idx_image_gallery_title_trgm;
DROP INDEX CONCURRENTLY IF EXISTS idx_image_gallery_key_trgm;
