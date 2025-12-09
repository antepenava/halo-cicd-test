-- liquibase formatted sql
-- changeset HALODB:1764329209351 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_eudamed_ref_fsca_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_eudamed_ref_fsca_delete_log_session_id.sql:null:0b0a052347361d7f533168e7a3f9f131ce577234:create

create index halodb.idx_mir_eudamed_ref_fsca_delete_log_session_id on
    halodb.mir_eudamed_ref_fsca_delete_log (
        session_id
    );

