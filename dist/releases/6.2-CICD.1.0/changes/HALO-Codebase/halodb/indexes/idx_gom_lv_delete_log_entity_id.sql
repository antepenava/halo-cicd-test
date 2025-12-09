-- liquibase formatted sql
-- changeset HALODB:1764329130687 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_lv_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_lv_delete_log_entity_id.sql:null:60e4822d875fa74236157a7adb39396763da66f5:create

create index halodb.idx_gom_lv_delete_log_entity_id on
    halodb.gom_lv_delete_log (
        entity_id
    );

