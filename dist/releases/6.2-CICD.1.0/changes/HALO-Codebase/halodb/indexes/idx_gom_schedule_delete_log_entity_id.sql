-- liquibase formatted sql
-- changeset HALODB:1764329142344 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_schedule_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_schedule_delete_log_entity_id.sql:null:1c64d1162e1c3234bda43417c2c411c2e8753ec8:create

create index halodb.idx_gom_schedule_delete_log_entity_id on
    halodb.gom_schedule_delete_log (
        entity_id
    );

