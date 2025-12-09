-- liquibase formatted sql
-- changeset HALODB:1764329211985 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_mfr_ref_fsca_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_mfr_ref_fsca_entity_id.sql:null:7f42716eb76fa266a7918170df30078f49e2ae9e:create

create index halodb.idx_mir_mfr_ref_fsca_entity_id on
    halodb.mir_mfr_ref_fsca (
        entity_id
    );

