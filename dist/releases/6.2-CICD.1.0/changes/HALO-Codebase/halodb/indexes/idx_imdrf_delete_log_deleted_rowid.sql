-- liquibase formatted sql
-- changeset HALODB:1764329169167 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_imdrf_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_imdrf_delete_log_deleted_rowid.sql:null:2df6d4b0c585ebf8ea5fc23ea6340308dc006c66:create

create index halodb.idx_imdrf_delete_log_deleted_rowid on
    halodb.imdrf_delete_log (
        deleted_rowid
    );

