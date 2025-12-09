-- liquibase formatted sql
-- changeset HALODB:1764329211504 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_mfr_investigation_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_mfr_investigation_delete_log_deleted_timestamp.sql:null:46183be5cdf88f326f3f142024f753c4c0a5e4ad:create

create index halodb.idx_mir_mfr_investigation_delete_log_deleted_timestamp on
    halodb.mir_mfr_investigation_delete_log (
        deleted_timestamp
    );

