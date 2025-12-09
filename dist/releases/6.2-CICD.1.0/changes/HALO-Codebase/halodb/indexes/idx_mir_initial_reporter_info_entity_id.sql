-- liquibase formatted sql
-- changeset HALODB:1764329210987 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_initial_reporter_info_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_initial_reporter_info_entity_id.sql:null:89231e2372ae8c924cfef946fbcd45b4e4a4f6c0:create

create index halodb.idx_mir_initial_reporter_info_entity_id on
    halodb.mir_initial_reporter_info (
        entity_id
    );

