-- liquibase formatted sql
-- changeset HALODB:1764329211880 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_mfr_ref_fsca_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_mfr_ref_fsca_delete_log_entity_id.sql:null:0ee13fbd420dfa4768ae5116644c8c74cecbec35:create

create index halodb.idx_mir_mfr_ref_fsca_delete_log_entity_id on
    halodb.mir_mfr_ref_fsca_delete_log (
        entity_id
    );

