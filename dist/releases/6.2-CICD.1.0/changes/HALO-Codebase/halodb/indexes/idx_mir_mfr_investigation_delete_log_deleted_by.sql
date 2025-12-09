-- liquibase formatted sql
-- changeset HALODB:1764329211412 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_mfr_investigation_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_mfr_investigation_delete_log_deleted_by.sql:null:6848826427c9a93a95fabe9a6f9025f5669b89ee:create

create index halodb.idx_mir_mfr_investigation_delete_log_deleted_by on
    halodb.mir_mfr_investigation_delete_log (
        deleted_by
    );

