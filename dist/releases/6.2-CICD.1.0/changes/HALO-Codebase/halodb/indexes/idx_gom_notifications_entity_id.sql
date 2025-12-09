-- liquibase formatted sql
-- changeset HALODB:1764329133480 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_notifications_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_notifications_entity_id.sql:null:a0f44b8a824e5e545c1d4438f767bf1873d83619:create

create index halodb.idx_gom_notifications_entity_id on
    halodb.gom_notifications (
        entity_id
    );

