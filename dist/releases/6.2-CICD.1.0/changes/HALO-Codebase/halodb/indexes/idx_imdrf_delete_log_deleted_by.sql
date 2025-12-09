-- liquibase formatted sql
-- changeset HALODB:1764329169091 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_imdrf_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_imdrf_delete_log_deleted_by.sql:null:6cd945c64622a4519a6f1bb5cc0a8bce1f31d295:create

create index halodb.idx_imdrf_delete_log_deleted_by on
    halodb.imdrf_delete_log (
        deleted_by
    );

