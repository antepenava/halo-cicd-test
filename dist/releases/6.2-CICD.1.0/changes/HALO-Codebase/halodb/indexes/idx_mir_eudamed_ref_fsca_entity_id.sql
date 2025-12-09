-- liquibase formatted sql
-- changeset HALODB:1764329209414 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_eudamed_ref_fsca_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_eudamed_ref_fsca_entity_id.sql:null:ed01317aca465919d80ce2a585d01a2e37f068a6:create

create index halodb.idx_mir_eudamed_ref_fsca_entity_id on
    halodb.mir_eudamed_ref_fsca (
        entity_id
    );

