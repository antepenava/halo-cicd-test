-- liquibase formatted sql
-- changeset HALODB:1764329217255 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_trend_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_trend_delete_log_entity_id.sql:null:5a73f0bfcf0b471f21b24e93cf72c88ec8054b24:create

create index halodb.idx_mir_trend_delete_log_entity_id on
    halodb.mir_trend_delete_log (
        entity_id
    );

