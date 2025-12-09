-- liquibase formatted sql
-- changeset HALODB:1764329128962 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_event_adjudication_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_event_adjudication_delete_log_entity_id.sql:null:495ddcf6aeaa6356f4eddc446e9ac0f1988e374a:create

create index halodb.idx_gom_event_adjudication_delete_log_entity_id on
    halodb.gom_event_adjudication_delete_log (
        entity_id
    );

