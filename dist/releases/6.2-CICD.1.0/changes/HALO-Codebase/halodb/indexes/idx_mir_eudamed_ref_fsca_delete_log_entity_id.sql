-- liquibase formatted sql
-- changeset HALODB:1764329209290 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_eudamed_ref_fsca_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_eudamed_ref_fsca_delete_log_entity_id.sql:null:0e558648fa28ade91cdbe9dc5245c10e833dafec:create

create index halodb.idx_mir_eudamed_ref_fsca_delete_log_entity_id on
    halodb.mir_eudamed_ref_fsca_delete_log (
        entity_id
    );

