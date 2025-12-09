-- liquibase formatted sql
-- changeset HALODB:1764329212747 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_nca_ref_fsca_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_nca_ref_fsca_entity_id.sql:null:1e2bf85f5d8b36e9156b02e3fafecb9edd5a700e:create

create index halodb.idx_mir_nca_ref_fsca_entity_id on
    halodb.mir_nca_ref_fsca (
        entity_id
    );

