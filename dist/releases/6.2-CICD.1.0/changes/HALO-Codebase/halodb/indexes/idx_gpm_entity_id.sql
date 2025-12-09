-- liquibase formatted sql
-- changeset HALODB:1764329149968 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gpm_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gpm_entity_id.sql:null:61cede956e25702fb51b3222b966751b158f4e3c:create

create index halodb.idx_gpm_entity_id on
    halodb.gom_process_master (
        entity_id
    );

