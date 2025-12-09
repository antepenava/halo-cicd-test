-- liquibase formatted sql
-- changeset HALODB:1764329129601 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_event_listedness_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_event_listedness_delete_log_entity_id.sql:null:13319174dd0d44d70fc3de6c97a18622ab699f4c:create

create index halodb.idx_gom_event_listedness_delete_log_entity_id on
    halodb.gom_event_listedness_delete_log (
        entity_id
    );

