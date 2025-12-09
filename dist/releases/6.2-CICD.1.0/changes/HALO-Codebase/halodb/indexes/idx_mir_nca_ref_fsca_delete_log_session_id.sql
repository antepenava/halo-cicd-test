-- liquibase formatted sql
-- changeset HALODB:1764329212698 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_nca_ref_fsca_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_nca_ref_fsca_delete_log_session_id.sql:null:cea161b7a584cc40ed2ddd30d82cf9ad9d732b76:create

create index halodb.idx_mir_nca_ref_fsca_delete_log_session_id on
    halodb.mir_nca_ref_fsca_delete_log (
        session_id
    );

