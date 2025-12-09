-- liquibase formatted sql
-- changeset HALODB:1764329170163 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_imdrf_map_meddra_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_imdrf_map_meddra_delete_log_deleted_rowid.sql:null:1a380c51ef6a0abaa4b7c8db9e639e59332f06a3:create

create index halodb.idx_imdrf_map_meddra_delete_log_deleted_rowid on
    halodb.imdrf_map_meddra_delete_log (
        deleted_rowid
    );

