-- liquibase formatted sql
-- changeset HALODB:1764329252897 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_trend_batch_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_trend_batch_delete_log_entity_id.sql:null:a5f1302be4f96d350da0bfd91fc447fc8347d73f:create

create index halodb.idx_trend_batch_delete_log_entity_id on
    halodb.trend_batch_delete_log (
        entity_id
    );

