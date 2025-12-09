-- liquibase formatted sql
-- changeset HALODB:1764329169231 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_imdrf_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_imdrf_delete_log_deleted_timestamp.sql:null:4a92c84461b3ba1393b57a2a8144faced45bb67d:create

create index halodb.idx_imdrf_delete_log_deleted_timestamp on
    halodb.imdrf_delete_log (
        deleted_timestamp
    );

