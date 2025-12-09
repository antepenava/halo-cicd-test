-- liquibase formatted sql
-- changeset HALODB:1764329133347 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_notifications_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_notifications_delete_log_entity_id.sql:null:f846dfff16ec1307ef5def6ca302ba4d79fe0f10:create

create index halodb.idx_gom_notifications_delete_log_entity_id on
    halodb.gom_notifications_delete_log (
        entity_id
    );

