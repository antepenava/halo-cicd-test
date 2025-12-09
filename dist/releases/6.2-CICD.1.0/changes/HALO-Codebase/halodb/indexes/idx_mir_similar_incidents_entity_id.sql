-- liquibase formatted sql
-- changeset HALODB:1764329216593 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_similar_incidents_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_similar_incidents_entity_id.sql:null:c6d8e127d150448e66e287f4a7590a7e087e6d5e:create

create index halodb.idx_mir_similar_incidents_entity_id on
    halodb.mir_similar_incidents (
        entity_id
    );

