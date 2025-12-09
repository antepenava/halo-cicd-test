-- liquibase formatted sql
-- changeset HALODB:1764329210538 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_incident_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_incident_entity_id.sql:null:4e01176de2721c468be8202e3bd240b2a4e7ab91:create

create index halodb.idx_mir_incident_entity_id on
    halodb.mir_incident (
        entity_id
    );

