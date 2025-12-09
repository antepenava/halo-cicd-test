-- liquibase formatted sql
-- changeset HALODB:1764329210367 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_incident_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_incident_delete_log_entity_id.sql:null:7ccfde5d7d7e4925863e5e690ff7acf2cf672410:create

create index halodb.idx_mir_incident_delete_log_entity_id on
    halodb.mir_incident_delete_log (
        entity_id
    );

