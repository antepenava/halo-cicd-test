-- liquibase formatted sql
-- changeset HALODB:1764329114435 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_dev_similar_incidents_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_dev_similar_incidents_delete_log_entity_id.sql:null:a6fb1d7b46a4cb26c93f6afae5c18715316f7449:create

create index halodb.idx_gom_dev_similar_incidents_delete_log_entity_id on
    halodb.gom_dev_similar_incidents_delete_log (
        entity_id
    );

