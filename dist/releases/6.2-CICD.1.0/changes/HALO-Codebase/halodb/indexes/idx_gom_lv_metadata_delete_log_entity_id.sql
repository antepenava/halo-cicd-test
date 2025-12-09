-- liquibase formatted sql
-- changeset HALODB:1764329131384 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_lv_metadata_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_lv_metadata_delete_log_entity_id.sql:null:15306388ad1c7ad479ee823b3084b23c441575f6:create

create index halodb.idx_gom_lv_metadata_delete_log_entity_id on
    halodb.gom_lv_metadata_delete_log (
        entity_id
    );

